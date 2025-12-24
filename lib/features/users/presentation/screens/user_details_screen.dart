import '/app/exports.dart';

class UserDetailsScreen extends StatefulWidget {
  static const String routeName = '/user-details';
  const UserDetailsScreen({super.key});

  @override
  State<UserDetailsScreen> createState() => _UserDetailsScreenState();
}

class _UserDetailsScreenState extends State<UserDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('User Details'),
        elevation: 0,
      ),
      body: Selector<UserDetailsScreenProvider, Users?>(
        selector: (_, provider) => provider.selectedUser,
        builder: (context, user, child) {
          if (user == null) {
            return const EmptyState();
          }

          return SingleChildScrollView(
            child: Column(
              children: [
                _header(user),
                SizedBox(height: 16.h),
                _infoSection(user),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _header(Users user) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isDark
              ? [
                  AppColors.darkSurface,
                  AppColors.darkSurfaceVariant,
                ]
              : [
                  AppColors.primary,
                  AppColors.primary.withOpacity(0.7),
                ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      padding: EdgeInsets.symmetric(vertical: 32.h),
      child: Column(
        children: [
          CircleAvatar(
            radius: 50.r,
            backgroundColor: AppColors.white,
            child: Text(
              user.name?.substring(0, 1).toUpperCase() ?? '?',
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 40.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(height: 16.h),
          Text(
            user.name ?? 'Unknown',
            style: TextStyle(
              fontSize: 24.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.white,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            '@${user.username ?? ''}',
            style: TextStyle(
              fontSize: 16.sp,
              color: AppColors.white.withOpacity(0.9),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoSection(Users user) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Contact Information',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).brightness == Brightness.dark ? AppColors.white : AppColors.primaryText,
            ),
          ),
          SizedBox(height: 12.h),
          InfoCard(
            icon: Icons.email,
            title: 'Email',
            value: user.email ?? '-',
            color: AppColors.blue,
          ),
          SizedBox(height: 12.h),
          InfoCard(
            icon: Icons.phone,
            title: 'Phone',
            value: user.phone ?? '-',
            color: AppColors.green,
          ),
          SizedBox(height: 12.h),
          InfoCard(
            icon: Icons.language,
            title: 'Website',
            value: user.website ?? '-',
            color: AppColors.orange,
          ),
          SizedBox(height: 24.h),
          Text(
            'Address',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).brightness == Brightness.dark ? AppColors.white : AppColors.primaryText,
            ),
          ),
          SizedBox(height: 12.h),
          _addressCard(user.address),
          SizedBox(height: 24.h),
          if (user.company != null) ...[
            Text(
              'Company',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).brightness == Brightness.dark ? AppColors.white : AppColors.primaryText,
              ),
            ),
            SizedBox(height: 12.h),
            _companyCard(user.company!),
            SizedBox(height: 24.h),
          ],
        ],
      ),
    );
  }

  Widget _addressCard(Address? address) {
    if (address == null) {
      return EmptyCard(message: 'No address available');
    }

    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.dark ? Colors.grey[800] : AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: Theme.of(context).brightness == Brightness.dark ? Colors.grey[700]! : AppColors.border,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(10.w),
            decoration: BoxDecoration(
              color: AppColors.purple.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Icon(
              Icons.location_on,
              color: AppColors.purple,
              size: 24.sp,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (address.street != null)
                  Text(
                    '${address.street}${address.suite != null ? ', ${address.suite}' : ''}',
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w500,
                      color: Theme.of(context).brightness == Brightness.dark ? AppColors.white : AppColors.primaryText,
                    ),
                  ),
                if (address.city != null || address.zipcode != null)
                  Text(
                    '${address.city ?? ''}${address.zipcode != null ? ', ${address.zipcode}' : ''}',
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: AppColors.secondaryText,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _companyCard(Company company) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.dark ? Colors.grey[800] : AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: Theme.of(context).brightness == Brightness.dark ? Colors.grey[700]! : AppColors.border,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(10.w),
            decoration: BoxDecoration(
              color: AppColors.deepPurple.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Icon(
              Icons.business,
              color: AppColors.deepPurple,
              size: 24.sp,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (company.name != null)
                  Text(
                    company.name!,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).brightness == Brightness.dark ? AppColors.white : AppColors.primaryText,
                    ),
                  ),
                if (company.catchPhrase != null) ...[
                  SizedBox(height: 4.h),
                  Text(
                    company.catchPhrase!,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontStyle: FontStyle.italic,
                      color: AppColors.secondaryText,
                    ),
                  ),
                ],
                if (company.bs != null) ...[
                  SizedBox(height: 4.h),
                  Text(
                    company.bs!,
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: AppColors.grey,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
