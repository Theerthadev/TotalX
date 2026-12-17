import 'package:flutter/material.dart';
import 'package:flutter_example/providers/user_provider.dart';
import 'package:flutter_example/widgets/add_user_dialog.dart';
import 'package:flutter_example/widgets/age_filter_sheet.dart';
import 'package:flutter_example/widgets/user_card.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  void openAddUserDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => const AddUserDialog(),
    );
  }

  void openAgeFilterSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (sheetContext) => const AgeFilterSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final users = context.watch<UserProvider>().filteredUsers;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        toolbarHeight: 69,
        centerTitle: false,
        backgroundColor: const Color(0xFF100E09),
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('assets/images/maps.png', width: 15, height: 15),
            const SizedBox(width: 3),
            Text(
              'Nilambur',
              style: GoogleFonts.montserrat(
                color: const Color(0xFFFFFFFF),
                fontSize: 14,
                fontWeight: FontWeight.w500,
                letterSpacing: 0,
                height: 1.0,
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => openAddUserDialog(context),
        backgroundColor: const Color(0xFF100E09),
        foregroundColor: Colors.white,
        shape: const CircleBorder(),
        child: const Icon(Icons.add, size: 28),
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 12, left: 10, right: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 44,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFFFFF),
                      borderRadius: BorderRadius.circular(36),
                      border: Border.all(
                        width: 1,
                        color: const Color(0xFF000000).withValues(alpha: 0.3),
                      ),
                    ),
                    child: TextField(
                      onChanged: (value) {
                        context.read<UserProvider>().searchUsers(value);
                      },
                      style: GoogleFonts.montserrat(
                        fontSize: 13,
                        color: const Color(0xFF000000),
                      ),
                      decoration: InputDecoration(
                        hintText: 'search by name',
                        hintStyle: GoogleFonts.montserrat(
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                          color: const Color(0xFF000000).withValues(alpha: 0.4),
                        ),
                        prefixIcon: Icon(
                          Icons.search,
                          size: 18,
                          color: const Color(0xFF000000).withValues(alpha: 0.5),
                        ),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 11,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () => openAgeFilterSheet(context),
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: const Color(0xFF100E09),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.filter_list,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
            Text(
              'Users Lists',
              style: GoogleFonts.montserrat(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                height: 1.0,
                letterSpacing: 0,
                color: const Color(0xFF000000).withValues(alpha: 0.7),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: users.isEmpty
                  ? Center(
                      child: Text(
                        'No users found',
                        style: GoogleFonts.montserrat(
                          fontSize: 13,
                          color: const Color(0xFF000000).withValues(alpha: 0.5),
                        ),
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.only(bottom: 84),
                      itemCount: users.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        return UserCard(user: users[index]);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
