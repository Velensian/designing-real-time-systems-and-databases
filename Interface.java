import javax.swing.*;
import javax.swing.table.DefaultTableModel;
import javax.swing.table.TableRowSorter;
import java.awt.*;
import java.awt.event.*;
import java.sql.*;
import java.util.*;
import java.util.List;

public class SofaProductionGUI extends JFrame {
    // Настройки БД
    private final String url = "jdbc:mysql://localhost:3306/mydb";
    private final String user = "root";
    private final String password = "0987s0987S";

    private Connection connection;
    private String currentTable = null;
    private JTable dataTable;
    private DefaultTableModel tableModel;
    private JLabel tableTitleLabel;
    private JTextField searchField;
    private TableRowSorter<DefaultTableModel> sorter;

    // Словари для названий
    private final Map<String, String> tableTranslations = new LinkedHashMap<>();
    private final Map<String, String> viewsDict = new LinkedHashMap<>();

    public SofaProductionGUI() {
        initDataMaps();
        setupMainFrame();
        connectToDB();
        
        // Левая панель
        JPanel leftPanel = createLeftPanel();
        add(leftPanel, BorderLayout.WEST);

        // Правая панель
        JPanel rightPanel = createRightPanel();
        add(rightPanel, BorderLayout.CENTER);

        setVisible(true);
    }

    private void initDataMaps() {
        tableTranslations.put("equipment", "🛠️ Оборудование");
        tableTranslations.put("Calendar_plan", "📅 Календарный план");
        tableTranslations.put("Data_after_finished", "📦 Склад деталей");
        tableTranslations.put("Production_plan", "📝 Планы производства");
        tableTranslations.put("standarts", "📜 Стандарты и ГОСТы");
        tableTranslations.put("detals", "⚙️ Детали в работе");
        tableTranslations.put("Quality_check", "✅ Контроль качества");
        tableTranslations.put("defects", "❌ Реестр дефектов");
        tableTranslations.put("technical_tasks", "📋 Тех. задания");
        tableTranslations.put("wood_gosts", "🌲 Справочник ГОСТов");
        tableTranslations.put("type_of_raw_materials", "🪵 Сырье");
        tableTranslations.put("new_material_report", "📈 Отчет по каркасам");
        tableTranslations.put("staff", "👥 Персонал");
        tableTranslations.put("production_log", "📜 Журнал событий");

        viewsDict.put("v_equipment_availability", "Доступность станков");
        viewsDict.put("v_staff_availability", "Занятость персонала");
        viewsDict.put("v_new_material_report", "Расчет выхода каркасов");
    }

    private void setupMainFrame() {
        setTitle("Производство каркасов для дивана (Java Edition)");
        setSize(1400, 850);
        setDefaultCloseOperation(EXIT_ON_CLOSE);
        setLayout(new BorderLayout());
        
        // Установка современной темы (аналог flatly)
        try {
            UIManager.setLookAndFeel(new javax.swing.plaf.nimbus.NimbusLookAndFeel());
        } catch (Exception ignored) {}
    }

    private JPanel createLeftPanel() {
        JPanel panel = new JPanel();
        panel.setPreferredSize(new Dimension(300, 0));
        panel.setBackground(new Color(44, 62, 80));
        panel.setLayout(new BoxLayout(panel, BoxLayout.Y_AXIS));
        panel.setBorder(BorderFactory.createEmptyBorder(20, 10, 20, 10));

        JLabel logo = new JLabel("🛋️ ПРОИЗВОДСТВО");
        logo.setForeground(Color.WHITE);
        logo.setFont(new Font("Segoe UI", Font.BOLD, 18));
        logo.setAlignmentX(Component.CENTER_ALIGNMENT);
        panel.add(logo);
        panel.add(Box.createRigidArea(new Dimension(0, 20)));

        JButton globalSearchBtn = new JButton("🔍 ГЛОБАЛЬНЫЙ ПОИСК");
        globalSearchBtn.setMaximumSize(new Dimension(Integer.MAX_VALUE, 40));
        globalSearchBtn.addActionListener(e -> globalDBSearchDialog());
        panel.add(globalSearchBtn);
        panel.add(Box.createRigidArea(new Dimension(0, 10)));

        // Список таблиц
        for (String tableId : tableTranslations.keySet()) {
            JButton btn = new JButton(tableTranslations.get(tableId));
            btn.setAlignmentX(Component.CENTER_ALIGNMENT);
            btn.setMaximumSize(new Dimension(Integer.MAX_VALUE, 35));
            btn.setFocusPainted(false);
            btn.addActionListener(e -> loadTableData(tableId, false));
            panel.add(btn);
            panel.add(Box.createRigidArea(new Dimension(0, 2)));
        }

        return panel;
    }

    private JPanel createRightPanel() {
        JPanel panel = new JPanel(new BorderLayout(10, 10));
        panel.setBorder(BorderFactory.createEmptyBorder(20, 20, 20, 20));

        // Header
        JPanel header = new JPanel(new BorderLayout());
        tableTitleLabel = new JLabel("Выберите раздел");
        tableTitleLabel.setFont(new Font("Segoe UI", Font.BOLD, 24));
        header.add(tableTitleLabel, BorderLayout.WEST);

        JPanel btnGroup = new JPanel(new FlowLayout(FlowLayout.RIGHT));
        JButton btnAddOrder = new JButton("🚀 Добавить заказ");
        JButton btnAdd = new JButton("➕ Добавить");
        JButton btnEdit = new JButton("✏️ Редактировать");
        JButton btnDel = new JButton("🗑️ Удалить");

        btnAddOrder.addActionListener(e -> addOrderDialog());
        btnAdd.addActionListener(e -> addRecordGeneric());
        btnEdit.addActionListener(e -> editRecordDialog());
        btnDel.addActionListener(e -> deleteRecord());

        btnGroup.add(btnAddOrder);
        btnGroup.add(btnAdd);
        btnGroup.add(btnEdit);
        btnGroup.add(btnDel);
        header.add(btnGroup, BorderLayout.EAST);

        panel.add(header, BorderLayout.NORTH);

        // Search and Table
        JPanel centerPanel = new JPanel(new BorderLayout(0, 10));
        searchField = new JTextField();
        searchField.setBorder(BorderFactory.createTitledBorder("🔎 Быстрый фильтр"));
        searchField.addKeyListener(new KeyAdapter() {
            public void keyReleased(KeyEvent e) {
                String text = searchField.getText();
                if (sorter != null) {
                    sorter.setRowFilter(RowFilter.regexFilter("(?i)" + text));
                }
            }
        });

        tableModel = new DefaultTableModel();
        dataTable = new JTable(tableModel);
        sorter = new TableRowSorter<>(tableModel);
        dataTable.setRowSorter(sorter);
        
        centerPanel.add(searchField, BorderLayout.NORTH);
        centerPanel.add(new JScrollPane(dataTable), BorderLayout.CENTER);

        panel.add(centerPanel, BorderLayout.CENTER);
        return panel;
    }

    private void connectToDB() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            connection = DriverManager.getConnection(url, user, password);
        } catch (Exception e) {
            JOptionPane.showMessageDialog(this, "Ошибка подключения: " + e.getMessage());
        }
    }

    private void loadTableData(String tableName, boolean isView) {
        this.currentTable = tableName;
        tableTitleLabel.setText(isView ? viewsDict.get(tableName) : tableTranslations.get(tableName));
        
        try (Statement stmt = connection.createStatement();
             ResultSet rs = stmt.executeQuery("SELECT * FROM `" + tableName + "`")) {
            
            ResultSetMetaData metaData = rs.getMetaData();
            int columnCount = metaData.getColumnCount();

            // Очистка и настройка колонок
            tableModel.setRowCount(0);
            tableModel.setColumnCount(0);
            for (int i = 1; i <= columnCount; i++) {
                tableModel.addColumn(metaData.getColumnName(i));
            }

            // Добавление строк
            while (rs.next()) {
                Object[] row = new Object[columnCount];
                for (int i = 1; i <= columnCount; i++) {
                    row[i - 1] = rs.getObject(i);
                }
                tableModel.addRow(row);
            }
        } catch (SQLException e) {
            JOptionPane.showMessageDialog(this, "Ошибка загрузки: " + e.getMessage());
        }
    }

    private void addRecordGeneric() {
        if (currentTable == null) return;
        if (currentTable.equals("production_log")) {
            JOptionPane.showMessageDialog(this, "В журнал записи вносятся только через 'Новый заказ'");
            return;
        }

        // Создаем динамическое окно на основе колонок таблицы
        JDialog dialog = new JDialog(this, "Добавление записи", true);
        dialog.setLayout(new BorderLayout());
        JPanel formPanel = new JPanel(new GridLayout(0, 1, 5, 5));
        Map<String, JTextField> fields = new HashMap<>();

        for (int i = 0; i < tableModel.getColumnCount(); i++) {
            String colName = tableModel.getColumnName(i);
            if (colName.equalsIgnoreCase("id")) continue;
            
            formPanel.add(new JLabel(colName + ":"));
            JTextField tf = new JTextField();
            fields.put(colName, tf);
            formPanel.add(tf);
        }

        JButton saveBtn = new JButton("✅ Сохранить");
        saveBtn.addActionListener(e -> {
            // Логика INSERT INTO ...
            // Аналогично Python-коду формируем SQL
            saveToDB(fields);
            dialog.dispose();
            loadTableData(currentTable, false);
        });

        dialog.add(new JScrollPane(formPanel), BorderLayout.CENTER);
        dialog.add(saveBtn, BorderLayout.SOUTH);
        dialog.setSize(400, 600);
        dialog.setVisible(true);
    }

    private void saveToDB(Map<String, JTextField> fields) {
        String columns = String.join("`, `", fields.keySet());
        String placeholders = String.join(",", Collections.nCopies(fields.size(), "?"));
        String sql = "INSERT INTO `" + currentTable + "` (`" + columns + "`) VALUES (" + placeholders + ")";

        try (PreparedStatement pstmt = connection.prepareStatement(sql)) {
            int idx = 1;
            for (JTextField tf : fields.values()) {
                pstmt.setString(idx++, tf.getText());
            }
            pstmt.executeUpdate();
        } catch (SQLException e) {
            JOptionPane.showMessageDialog(this, "Ошибка сохранения: " + e.getMessage());
        }
    }

    private void deleteRecord() {
        int row = dataTable.getSelectedRow();
        if (row == -1) return;
        
        Object id = dataTable.getValueAt(row, 0);
        String idCol = dataTable.getColumnName(0);

        int confirm = JOptionPane.showConfirmDialog(this, "Удалить запись ID: " + id + "?");
        if (confirm == JOptionPane.YES_OPTION) {
            try (PreparedStatement pstmt = connection.prepareStatement(
                    "DELETE FROM `" + currentTable + "` WHERE `" + idCol + "` = ?")) {
                pstmt.setObject(1, id);
                pstmt.executeUpdate();
                loadTableData(currentTable, false);
            } catch (SQLException e) {
                JOptionPane.showMessageDialog(this, "Ошибка: " + e.getMessage());
            }
        }
    }

    private void addOrderDialog() {
        // Пример вызова хранимой процедуры
        String name = JOptionPane.showInputDialog(this, "Название изделия:");
        String days = JOptionPane.showInputDialog(this, "Срок готовности (дни):");

        if (name != null && days != null) {
            try (CallableStatement cstmt = connection.prepareCall("{call start_new_task(?, ?)}")) {
                cstmt.setString(1, name);
                cstmt.setInt(2, Integer.parseInt(days));
                cstmt.execute();
                loadTableData("production_log", false);
            } catch (Exception e) {
                JOptionPane.showMessageDialog(this, "Ошибка: " + e.getMessage());
            }
        }
    }

    private void editRecordDialog() { /* Аналогично addRecordGeneric, но с UPDATE и заполнением полей */ }
    private void globalDBSearchDialog() { /* Цикл по таблицам и поиск через LIKE */ }

    public static void main(String[] args) {
        SwingUtilities.invokeLater(SofaProductionGUI::new);
    }
}
