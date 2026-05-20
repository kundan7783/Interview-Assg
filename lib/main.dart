import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Admin Dashboard',
      theme: ThemeData(
        fontFamily: 'Poppins',
        scaffoldBackgroundColor: const Color(0xffF5F7FB),
      ),
      home: const DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isDesktop = constraints.maxWidth > 1100;

        return Scaffold(

          backgroundColor: Colors.white,
          drawer: !isDesktop ? const Drawer(child: Sidebar()) : null,
          body: SafeArea(
            child: Row(
              children: [
                if (isDesktop) const Sidebar(),
                Expanded(
                  child: Column(
                    children: [
                      TopBar(isDesktop: isDesktop),
                      Expanded(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              /// HEADER
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  /// LEFT SIDE
                                  Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: const [
                                      Text(
                                        "Unit & Rate Management",
                                        style: TextStyle(
                                          fontSize: 28,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),

                                      SizedBox(height: 5),

                                      Text(
                                        "Define and manage all units, rates and pricing data.",
                                        style: TextStyle(color: Colors.grey),
                                      ),
                                    ],
                                  ),

                                  /// AUTOMATIC SPACE
                                  const Spacer(),

                                  /// RIGHT SIDE BUTTONS
                                  Wrap(
                                    spacing: 12,
                                    runSpacing: 12,
                                    children: [
                                      customButton(
                                        icon: Icons.download,
                                        text: "Import (Excel)",
                                        isBlue: false,
                                      ),

                                      customButton(
                                        icon: Icons.add,
                                        text: "Add New",
                                        isBlue: true,
                                        showArrow: true,
                                      ),
                                    ],
                                  ),
                                ],
                              ),

                              const SizedBox(height: 25),

                              IntrinsicHeight(
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    /// LEFT SIDE CONTAINER
                                    Expanded(
                                      flex: 2,
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 18,
                                          vertical: 10,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                          border: Border.all(
                                            color: Colors.grey.shade200,
                                          ),
                                        ),

                                        /// NOW HEIGHT AUTOMATICALLY
                                        child: SingleChildScrollView(
                                          child: Column(
                                            crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                            children: [
                                              const Text(
                                                "Settings",
                                                style: TextStyle(
                                                  fontSize: 32,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),

                                              const SizedBox(height: 30),

                                              sectionTitle("GENERAL"),

                                              const SizedBox(height: 18),

                                              sideMenuItem(
                                                icon: Icons.home_outlined,
                                                title: "Company Profile",
                                              ),

                                              sideMenuItem(
                                                icon: Icons.settings_outlined,
                                                title: "Project Settings",
                                              ),

                                              sideMenuItem(
                                                icon: Icons
                                                    .calendar_month_outlined,
                                                title: "Financial Year",
                                              ),

                                              sideMenuItem(
                                                icon: Icons.hexagon_outlined,
                                                title: "Tax Settings",
                                              ),

                                              sideMenuItem(
                                                icon: Icons
                                                    .remove_red_eye_outlined,
                                                title: "Status Master",
                                              ),

                                              const SizedBox(height: 28),

                                              sectionTitle("MASTER DATA"),

                                              const SizedBox(height: 18),

                                              sideMenuItem(
                                                icon: Icons.analytics_outlined,
                                                title: "Unit & Rate Management",
                                                active: true,
                                              ),

                                              sideMenuItem(
                                                icon:
                                                Icons.inventory_2_outlined,
                                                title: "Material Master",
                                              ),

                                              sideMenuItem(
                                                icon: Icons.storage_outlined,
                                                title: "Hardware Master",
                                              ),

                                              sideMenuItem(
                                                icon: Icons.people_outline,
                                                title: "Vendor Master",
                                              ),

                                              sideMenuItem(
                                                icon:
                                                Icons.shopping_bag_outlined,
                                                title: "Product Master",
                                              ),

                                              sideMenuItem(
                                                icon: Icons.error_outline,
                                                title: "Labor Master",
                                              ),

                                              sideMenuItem(
                                                icon: Icons.list_alt_outlined,
                                                title: "BOQ Master",
                                              ),

                                              sideMenuItem(
                                                icon:
                                                Icons.check_circle_outline,
                                                title: "Checklist Master",
                                              ),

                                              const SizedBox(height: 28),

                                              sectionTitle("SYSTEM"),

                                              const SizedBox(height: 18),

                                              sideMenuItem(
                                                icon: Icons.group_outlined,
                                                title: "Users & Roles",
                                              ),

                                              sideMenuItem(
                                                icon: Icons.lock_outline,
                                                title: "Permissions",
                                              ),

                                              sideMenuItem(
                                                icon: Icons.mail_outline,
                                                title: "Email Templates",
                                              ),

                                              sideMenuItem(
                                                icon: Icons
                                                    .confirmation_number_outlined,
                                                title: "Numbering Series",
                                              ),

                                              sideMenuItem(
                                                icon: Icons.backup_outlined,
                                                title: "Backup & Restore",
                                              ),

                                              sideMenuItem(
                                                icon: Icons.info_outline,
                                                title: "Activity Log",
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),

                                    const SizedBox(width: 20),

                                    /// RIGHT SIDE
                                    Expanded(
                                      flex: 10,
                                      child: Column(
                                        children: [
                                          /// FIRST CONTAINER
                                          Container(
                                            width: double.infinity,
                                            padding: const EdgeInsets.all(20),
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius:
                                              BorderRadius.circular(20),
                                              border: Border.all(
                                                color: Colors.grey.shade200,
                                              ),
                                            ),

                                            /// YOUR FULL CONTENT HERE
                                            child: Column(
                                              children: [
                                                /// TOP TABS
                                                Row(
                                                  children: [
                                                    tabItem("Units"),
                                                    tabItem(
                                                      "Rates",
                                                      active: true,
                                                    ),
                                                    tabItem("Rate Categories"),
                                                    tabItem("Rate History"),
                                                  ],
                                                ),

                                                const SizedBox(height: 12),

                                                /// FILTER ROW
                                                Row(
                                                  children: [
                                                    Expanded(
                                                      flex: 2,
                                                      child: filterBox(
                                                        "All Categories",
                                                      ),
                                                    ),

                                                    const SizedBox(width: 15),

                                                    Expanded(
                                                      flex: 3,
                                                      child: filterBox(
                                                        "All Sub Categories",
                                                      ),
                                                    ),

                                                    const SizedBox(width: 15),

                                                    Expanded(
                                                      flex: 3,
                                                      child: searchBox(),
                                                    ),

                                                    const SizedBox(width: 15),

                                                    Expanded(
                                                      flex: 2,
                                                      child: filterBox(
                                                        "Rate Type",
                                                      ),
                                                    ),

                                                    const SizedBox(width: 15),

                                                    Expanded(
                                                      flex: 2,
                                                      child: filterBox(
                                                        "Status",
                                                      ),
                                                    ),

                                                    const SizedBox(width: 15),

                                                    Container(
                                                      height: 50,
                                                      padding:
                                                      const EdgeInsets.symmetric(
                                                        horizontal: 18,
                                                      ),
                                                      decoration: BoxDecoration(
                                                        border: Border.all(
                                                          color: Colors
                                                              .grey
                                                              .shade300,
                                                        ),
                                                        borderRadius:
                                                        BorderRadius.circular(
                                                          12,
                                                        ),
                                                      ),
                                                      child: Row(
                                                        children: const [
                                                          Icon(
                                                            Icons
                                                                .filter_alt_outlined,
                                                            size: 18,
                                                          ),
                                                          SizedBox(width: 8),
                                                          Text(
                                                            "Filter",
                                                            style: TextStyle(
                                                              fontWeight:
                                                              FontWeight
                                                                  .w500,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),

                                                const SizedBox(height: 20),

                                                /// INFO BAR
                                                Container(
                                                  width: double.infinity,
                                                  padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 16,
                                                    vertical: 14,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    color: const Color(
                                                      0xffF8FAFF,
                                                    ),
                                                    borderRadius:
                                                    BorderRadius.circular(
                                                      12,
                                                    ),
                                                    border: Border.all(
                                                      color:
                                                      Colors.blue.shade50,
                                                    ),
                                                  ),
                                                  child: Row(
                                                    children: const [
                                                      Icon(
                                                        Icons.info,
                                                        color: Color(
                                                          0xff2563EB,
                                                        ),
                                                        size: 20,
                                                      ),

                                                      SizedBox(width: 10),

                                                      Expanded(
                                                        child: Text(
                                                          "These rates will be used in quotation calculation. Make sure to update rates regularly.",
                                                          style: TextStyle(
                                                            fontSize: 14,
                                                            color: Color(
                                                              0xff334155,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),

                                                const SizedBox(height: 20),

                                                /// TABLE CONTAINER
                                                Container(
                                                  width: double.infinity,
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                    BorderRadius.circular(
                                                      16,
                                                    ),
                                                    border: Border.all(
                                                      color:
                                                      Colors.grey.shade200,
                                                    ),
                                                  ),
                                                  child: SingleChildScrollView(
                                                    scrollDirection:
                                                    Axis.horizontal,
                                                    child: DataTable(
                                                      headingRowHeight: 58,
                                                      dataRowHeight: 64,
                                                      columnSpacing: 40,
                                                      headingRowColor:
                                                      MaterialStateProperty.all(
                                                        const Color(
                                                          0xffFAFAFA,
                                                        ),
                                                      ),
                                                      columns: const [
                                                        DataColumn(
                                                          label: Text(
                                                            "Item Code",
                                                            style: TextStyle(
                                                              fontWeight:
                                                              FontWeight
                                                                  .bold,
                                                            ),
                                                          ),
                                                        ),

                                                        DataColumn(
                                                          label: Text(
                                                            "Item Name",
                                                            style: TextStyle(
                                                              fontWeight:
                                                              FontWeight
                                                                  .bold,
                                                            ),
                                                          ),
                                                        ),

                                                        DataColumn(
                                                          label: Text(
                                                            "Category",
                                                            style: TextStyle(
                                                              fontWeight:
                                                              FontWeight
                                                                  .bold,
                                                            ),
                                                          ),
                                                        ),

                                                        DataColumn(
                                                          label: Text(
                                                            "Sub Category",
                                                            style: TextStyle(
                                                              fontWeight:
                                                              FontWeight
                                                                  .bold,
                                                            ),
                                                          ),
                                                        ),

                                                        DataColumn(
                                                          label: Text(
                                                            "Unit",
                                                            style: TextStyle(
                                                              fontWeight:
                                                              FontWeight
                                                                  .bold,
                                                            ),
                                                          ),
                                                        ),

                                                        DataColumn(
                                                          label: Text(
                                                            "Rate Type",
                                                            style: TextStyle(
                                                              fontWeight:
                                                              FontWeight
                                                                  .bold,
                                                            ),
                                                          ),
                                                        ),

                                                        DataColumn(
                                                          label: Text(
                                                            "Rate (₹)",
                                                            style: TextStyle(
                                                              fontWeight:
                                                              FontWeight
                                                                  .bold,
                                                            ),
                                                          ),
                                                        ),

                                                        DataColumn(
                                                          label: Text(
                                                            "Effective From",
                                                            style: TextStyle(
                                                              fontWeight:
                                                              FontWeight
                                                                  .bold,
                                                            ),
                                                          ),
                                                        ),
                                                        DataColumn(
                                                          label: Text(
                                                            "Effective To",
                                                            style: TextStyle(
                                                              fontWeight:
                                                              FontWeight
                                                                  .bold,
                                                            ),
                                                          ),
                                                        ),

                                                        DataColumn(
                                                          label: Text(
                                                            "Status",
                                                            style: TextStyle(
                                                              fontWeight:
                                                              FontWeight
                                                                  .bold,
                                                            ),
                                                          ),
                                                        ),

                                                        DataColumn(
                                                          label: Text(
                                                            "Actions",
                                                            style: TextStyle(
                                                              fontWeight:
                                                              FontWeight
                                                                  .bold,
                                                            ),
                                                          ),
                                                        ),
                                                      ],

                                                      rows: List.generate(9, (
                                                          index,
                                                          ) {
                                                        return DataRow(
                                                          cells: [
                                                            const DataCell(
                                                              Text(
                                                                "PAN-PLY-18MM",
                                                              ),
                                                            ),

                                                            const DataCell(
                                                              Text(
                                                                "Plywood 18mm (BWP)",
                                                              ),
                                                            ),

                                                            const DataCell(
                                                              Text("Boards"),
                                                            ),

                                                            const DataCell(
                                                              Text("Plywood"),
                                                            ),

                                                            const DataCell(
                                                              Text("Sq.ft"),
                                                            ),

                                                            const DataCell(
                                                              Text(
                                                                "Basic Rate",
                                                              ),
                                                            ),

                                                            const DataCell(
                                                              Text("95.00"),
                                                            ),

                                                            const DataCell(
                                                              Text(
                                                                "01 May 2024",
                                                              ),
                                                            ),
                                                            const DataCell(
                                                              Text(" - "),
                                                            ),

                                                            DataCell(
                                                              Container(
                                                                padding:
                                                                const EdgeInsets.symmetric(
                                                                  horizontal:
                                                                  12,
                                                                  vertical:
                                                                  6,
                                                                ),
                                                                decoration: BoxDecoration(
                                                                  color: Colors
                                                                      .green
                                                                      .shade50,
                                                                  borderRadius:
                                                                  BorderRadius.circular(
                                                                    30,
                                                                  ),
                                                                ),
                                                                child: const Text(
                                                                  "Active",
                                                                  style: TextStyle(
                                                                    color: Colors
                                                                        .green,
                                                                    fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                  ),
                                                                ),
                                                              ),
                                                            ),

                                                            DataCell(
                                                              Row(
                                                                children: [
                                                                  Icon(
                                                                    Icons
                                                                        .edit_outlined,
                                                                    size: 20,
                                                                    color: Colors
                                                                        .grey
                                                                        .shade700,
                                                                  ),

                                                                  const SizedBox(
                                                                    width: 12,
                                                                  ),

                                                                  const Icon(
                                                                    Icons
                                                                        .delete_outline,
                                                                    size: 20,
                                                                    color: Colors
                                                                        .red,
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ],
                                                        );
                                                      }),
                                                    ),
                                                  ),
                                                ),

                                                const SizedBox(height: 10),

                                                /// FOOTER
                                                Row(
                                                  mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                                  children: [
                                                    const Text(
                                                      "Showing 1 to 13 of 13 entries",
                                                      style: TextStyle(
                                                        color: Colors.grey,
                                                      ),
                                                    ),

                                                    Row(
                                                      children: [
                                                        footerButton(
                                                          Icons.chevron_left,
                                                        ),

                                                        const SizedBox(
                                                          width: 10,
                                                        ),

                                                        Container(
                                                          height: 36,
                                                          width: 36,
                                                          alignment:
                                                          Alignment.center,
                                                          decoration: BoxDecoration(
                                                            borderRadius:
                                                            BorderRadius.circular(
                                                              10,
                                                            ),
                                                            border: Border.all(
                                                              color:
                                                              const Color(
                                                                0xff2563EB,
                                                              ),
                                                            ),
                                                          ),
                                                          child: const Text(
                                                            "1",
                                                            style: TextStyle(
                                                              color: Color(
                                                                0xff2563EB,
                                                              ),
                                                              fontWeight:
                                                              FontWeight
                                                                  .bold,
                                                            ),
                                                          ),
                                                        ),

                                                        const SizedBox(
                                                          width: 10,
                                                        ),

                                                        footerButton(
                                                          Icons.chevron_right,
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),

                                          const SizedBox(height: 20),

                                          /// SECOND CONTAINER
                                          Container(
                                            width: double.infinity,
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 20,
                                              vertical: 18,
                                            ),
                                            decoration: BoxDecoration(
                                              color: const Color(0xffF8FAFC),
                                              borderRadius:
                                              BorderRadius.circular(20),
                                              border: Border.all(
                                                color: Colors.grey.shade200,
                                              ),
                                            ),
                                            child: Column(
                                              crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                              children: [
                                                /// TITLE
                                                const Text(
                                                  "Quick Add Rate",
                                                  style: TextStyle(
                                                    fontSize: 24,
                                                    fontWeight: FontWeight.bold,
                                                    color: Color(0xff0F172A),
                                                  ),
                                                ),

                                                const SizedBox(height: 20),

                                                /// FORM ROW
                                                Row(
                                                  children: [
                                                    Expanded(
                                                      flex: 2,
                                                      child: quickField(
                                                        hint: "Select Category",
                                                        isDropdown: true,
                                                      ),
                                                    ),

                                                    const SizedBox(width: 15),

                                                    Expanded(
                                                      flex: 2,
                                                      child: quickField(
                                                        hint:
                                                        "Select Sub Category",
                                                        isDropdown: true,
                                                      ),
                                                    ),

                                                    const SizedBox(width: 15),

                                                    Expanded(
                                                      flex: 2,
                                                      child: quickField(
                                                        hint: "Item Name",
                                                      ),
                                                    ),

                                                    const SizedBox(width: 15),

                                                    Expanded(
                                                      flex: 1,
                                                      child: quickField(
                                                        hint: "Unit",
                                                        isDropdown: true,
                                                      ),
                                                    ),

                                                    const SizedBox(width: 15),

                                                    Expanded(
                                                      flex: 1,
                                                      child: quickField(
                                                        hint: "Rate (₹)",
                                                      ),
                                                    ),

                                                    const SizedBox(width: 15),

                                                    Expanded(
                                                      flex: 1,
                                                      child: quickField(
                                                        hint: "Rate Type",
                                                        isDropdown: true,
                                                      ),
                                                    ),

                                                    const SizedBox(width: 15),

                                                    Expanded(
                                                      flex: 1,
                                                      child: quickField(
                                                        hint: "Effective From",
                                                        icon: Icons
                                                            .calendar_today_outlined,
                                                      ),
                                                    ),

                                                    const SizedBox(width: 15),

                                                    /// BUTTON
                                                    Container(
                                                      height: 50,
                                                      padding:
                                                      const EdgeInsets.symmetric(
                                                        horizontal: 24,
                                                      ),
                                                      decoration: BoxDecoration(
                                                        color: const Color(
                                                          0xff2563EB,
                                                        ),
                                                        borderRadius:
                                                        BorderRadius.circular(
                                                          12,
                                                        ),
                                                        boxShadow: [
                                                          BoxShadow(
                                                            color: Colors.blue
                                                                .withOpacity(
                                                              0.15,
                                                            ),
                                                            blurRadius: 10,
                                                            offset:
                                                            const Offset(
                                                              0,
                                                              4,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      child: const Center(
                                                        child: Text(
                                                          "Add Rate",
                                                          style: TextStyle(
                                                            color: Colors.white,
                                                            fontWeight:
                                                            FontWeight.w600,
                                                            fontSize: 15,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget filterBox(String title) {
    return Container(
      width: 180,
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              softWrap: false,
              style: const TextStyle(fontSize: 14),
            ),
          ),

          const SizedBox(width: 6),

          const Icon(Icons.keyboard_arrow_down_rounded, size: 20),
        ],
      ),
    );
  }

  Widget searchBox() {
    return Container(
      width: 260,
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: const [
          Icon(Icons.search, color: Colors.grey, size: 20),

          SizedBox(width: 8),

          Expanded(
            child: Text(
              "Search by item name...",
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              softWrap: false,
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  Widget tabItem(String title, {bool active = false}) {
    return Container(
      margin: const EdgeInsets.only(right: 30),
      padding: const EdgeInsets.only(bottom: 5),
      decoration: BoxDecoration(
        border: active
            ? const Border(bottom: BorderSide(color: Colors.blue, width: 3))
            : null,
      ),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 15,
          color: active ? Colors.blue : Colors.black87,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget customButton({
    required IconData icon,
    required String text,
    required bool isBlue,
    bool showArrow = false,
  }) {
    return Container(
      height: 43,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: isBlue ? const Color(0xff2563EB) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isBlue ? Colors.transparent : Colors.grey.shade300,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: isBlue ? Colors.white : Colors.black87, size: 18),

          const SizedBox(width: 10),

          Text(
            text,
            style: TextStyle(
              color: isBlue ? Colors.white : Colors.black87,
              fontWeight: FontWeight.w600,
            ),
          ),

          /// DROPDOWN ARROW
          if (showArrow) ...[
            const SizedBox(width: 8),

            Icon(
              Icons.keyboard_arrow_down,
              color: isBlue ? Colors.white : Colors.black87,
              size: 20,
            ),
          ],
        ],
      ),
    );
  }
}

/// COMPLETED
class Sidebar extends StatelessWidget {
  const Sidebar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      color: const Color(0xff032B66),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
        child: Column(
          children: [
            /// LOGO
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                children: [
                  Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.network(
                          "https://static.vecteezy.com/system/resources/thumbnails/023/742/431/small/distressed-grunge-triangle-stamp-in-green-png.png",
                          height: 38,
                          width: 38,
                          fit: BoxFit.cover,
                        ),
                      ),

                      const SizedBox(width: 10),

                      Expanded(
                        child: Text(
                          "SiteTriangle",
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.inter(
                            color: Colors.white,
                            fontSize: 21,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  Container(
                    height: 1,
                    width: double.infinity,
                    color: Colors.white.withOpacity(.08),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            /// MENU
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  menuItem(icon: Icons.home_outlined, title: "Dashboard"),

                  menuItem(icon: Icons.folder_open_outlined, title: "Projects"),

                  menuItem(icon: Icons.support_agent_outlined, title: "Leads"),

                  menuItem(icon: Icons.task_alt_outlined, title: "Tasks"),

                  menuItem(
                    icon: Icons.description_outlined,
                    title: "Documents",
                  ),

                  menuItem(
                    icon: Icons.system_update_alt_outlined,
                    title: "Site Updates",
                  ),

                  const SizedBox(height: 15),

                  heading("QUOTATIONS"),

                  menuItem(
                    icon: Icons.fact_check_outlined,
                    title: "Modular Quotations",
                  ),

                  menuItem(
                    icon: Icons.inventory_2_outlined,
                    title: "Non Modular Quotations",
                  ),

                  const SizedBox(height: 15),

                  heading("EXECUTION"),

                  menuItem(
                    icon: Icons.layers_outlined,
                    title: "Material Tracking",
                  ),

                  menuItem(
                    icon: Icons.shopping_bag_outlined,
                    title: "Purchase Orders",
                  ),

                  menuItem(
                    icon: Icons.shopping_basket_outlined,
                    title: "Production",
                  ),

                  menuItem(
                    icon: Icons.construction_outlined,
                    title: "Installation",
                  ),

                  const SizedBox(height: 15),

                  heading("FINANCE"),

                  menuItem(icon: Icons.payments_outlined, title: "Payments"),

                  menuItem(
                    icon: Icons.account_balance_wallet_outlined,
                    title: "Expenses",
                  ),

                  const SizedBox(height: 15),

                  heading("REPORTS"),

                  menuItem(
                    icon: Icons.analytics_outlined,
                    title: "Reports & Analytics",
                  ),

                  const SizedBox(height: 15),

                  heading("SETTINGS"),

                  menuItem(icon: Icons.group_outlined, title: "Users & Roles"),

                  menuItem(
                    icon: Icons.settings_outlined,
                    title: "Settings",
                    active: true,
                  ),

                  const SizedBox(height: 15),

                  /// HELP CARD
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 6),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 15,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(.06),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: [
                        Container(
                          height: 42,
                          width: 42,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(.08),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.headset_mic_outlined,
                            color: Colors.white,
                            size: 22,
                          ),
                        ),

                        const SizedBox(width: 14),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Need Help?",
                                style: GoogleFonts.inter(
                                  color: Colors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),

                              const SizedBox(height: 4),

                              Text(
                                "View Help Docs",
                                style: GoogleFonts.inter(
                                  color: Colors.white70,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget heading(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 14, bottom: 7, top: 2),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: GoogleFonts.inter(
            color: Colors.white70,
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 1,
          ),
        ),
      ),
    );
  }

  Widget menuItem({
    required IconData icon,
    required String title,
    bool active = false,
  }) {
    return Container(
      height: 42,
      decoration: BoxDecoration(
        gradient: active
            ? const LinearGradient(
          colors: [Color(0xff2563EB), Color(0xff1D4ED8)],
        )
            : null,
        borderRadius: BorderRadius.circular(12),
      ),

      /// CENTER ALIGN
      child: Center(
        child: ListTile(
          dense: true,

          /// YE IMPORTANT HAI
          minVerticalPadding: 0,
          horizontalTitleGap: 10,

          contentPadding: const EdgeInsets.symmetric(horizontal: 14),

          leading: Icon(icon, color: Colors.white, size: 18),

          title: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              title,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.inter(
                color: Colors.white,
                fontSize: 13,
                height: 1, // TEXT V CENTER
                fontWeight: active ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class TopBar extends StatelessWidget {
  final bool isDesktop;

  const TopBar({super.key, required this.isDesktop});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 75,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Color(0xffE5E7EB))),
      ),
      child: Row(
        children: [
          if (!isDesktop)
            Builder(
              builder: (context) {
                return IconButton(
                  onPressed: () {
                    Scaffold.of(context).openDrawer();
                  },
                  icon: const Icon(Icons.menu),
                );
              },
            ),

          if (isDesktop) const Icon(Icons.menu),

          const SizedBox(width: 15),

          const Expanded(
            child: Text(
              "Settings / Unit & Rate Management",
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
            ),
          ),

          if (isDesktop)
            Container(
              width: 280,
              height: 45,
              padding: const EdgeInsets.symmetric(horizontal: 15),
              decoration: BoxDecoration(
                color: const Color(0xffF5F7FB),
                borderRadius: BorderRadius.circular(5),
                border: Border.all(color: Colors.grey),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: const [
                  Icon(Icons.search, color: Colors.grey),
                  SizedBox(width: 10),
                  Text(
                    "Search anything...",
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),

          const SizedBox(width: 20),

          Stack(
            children: [
              const Icon(Icons.notifications_none_rounded, size: 28),
              Positioned(
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  child: const Text(
                    "12",
                    style: TextStyle(color: Colors.white, fontSize: 9),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 20),
          Icon(Icons.help_outline),

          const SizedBox(width: 20),

          const CircleAvatar(
            radius: 22,
            backgroundImage: NetworkImage(
              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQW9yqQdIvR0kfQXeYNMg_KyfyHGOHPZQ02Og&s",
            ),
          ),

          if (isDesktop) ...[
            const SizedBox(width: 10),

            const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Karan Singh",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  "Super Admin",
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ],
          const SizedBox(width: 20),
          Icon(Icons.keyboard_arrow_down),
        ],
      ),
    );
  }
}

/// SECTION TITLE
Widget sectionTitle(String title) {
  return Text(
    title,
    style: TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w700,
      color: Colors.grey.shade700,
      letterSpacing: 0.5,
    ),
  );
}

/// MENU ITEM
Widget sideMenuItem({
  required IconData icon,
  required String title,
  bool active = false,
}) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10.71),
    decoration: BoxDecoration(
      color: active ? const Color(0xffEEF4FF) : Colors.transparent,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Row(
      children: [
        Icon(
          icon,
          size: 20,
          color: active ? const Color(0xff2563EB) : const Color(0xff334155),
        ),

        const SizedBox(width: 14),

        Expanded(
          child: Text(
            title,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: active ? const Color(0xff2563EB) : const Color(0xff0F172A),
            ),
          ),
        ),
      ],
    ),
  );
}

/// TAB ITEM
Widget tabItem(String title, {bool active = false}) {
  return Container(
    margin: const EdgeInsets.only(right: 30),
    padding: const EdgeInsets.only(bottom: 10),
    decoration: active
        ? const BoxDecoration(
      border: Border(
        bottom: BorderSide(color: Color(0xff2563EB), width: 3),
      ),
    )
        : null,
    child: Text(
      title,
      style: TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: active ? const Color(0xff2563EB) : const Color(0xff0F172A),
      ),
    ),
  );
}

/// FILTER BOX
Widget filterBox(String title) {
  return Container(
    height: 50,
    padding: const EdgeInsets.symmetric(horizontal: 16),
    decoration: BoxDecoration(
      border: Border.all(color: Colors.grey.shade300),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
        const Icon(Icons.keyboard_arrow_down_rounded),
      ],
    ),
  );
}

/// SEARCH BOX
Widget searchBox() {
  return Container(
    height: 50,
    padding: const EdgeInsets.symmetric(horizontal: 16),
    decoration: BoxDecoration(
      border: Border.all(color: Colors.grey.shade300),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Row(
      children: const [
        Icon(Icons.search, color: Colors.grey),

        SizedBox(width: 10),

        Expanded(
          child: Text(
            "Search by item name or code...",
            overflow: TextOverflow.ellipsis,
            style: TextStyle(color: Colors.grey),
          ),
        ),
      ],
    ),
  );
}

/// FOOTER BUTTON
Widget footerButton(IconData icon) {
  return Container(
    height: 40,
    width: 40,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: Colors.grey.shade300),
    ),
    child: Icon(icon, size: 20, color: Colors.grey.shade700),
  );
}

/// QUICK FIELD
Widget quickField({
  required String hint,
  bool isDropdown = false,
  IconData? icon,
}) {
  return Container(
    height: 50,
    padding: const EdgeInsets.symmetric(horizontal: 12),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: Colors.grey.shade300),
    ),
    child: Row(
      children: [
        // TEXT AREA (ALWAYS SAFE)
        Flexible(
          fit: FlexFit.loose,
          child: Text(
            hint,
            maxLines: 1,
            overflow: TextOverflow.ellipsis, // cut ho jayega but crash nahi
            softWrap: false,
            style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
          ),
        ),

        const SizedBox(width: 6),

        // DROPDOWN ICON
        if (isDropdown)
          const Icon(
            Icons.keyboard_arrow_down_rounded,
            color: Colors.grey,
            size: 20,
          ),

        // EXTRA ICON
        if (icon != null)
          Padding(
            padding: const EdgeInsets.only(left: 4),
            child: Icon(icon, size: 18, color: Colors.grey),
          ),
      ],
    ),
  );
}
