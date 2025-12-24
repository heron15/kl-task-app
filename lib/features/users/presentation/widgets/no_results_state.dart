import '/app/exports.dart';

class NoResultsState extends StatelessWidget {
  const NoResultsState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(32.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search_off,
              size: 64.sp,
              color: AppColors.grey,
            ),
            SizedBox(height: 16.h),
            Text(
              'No results found',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: AppColors.secondaryText,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              'Try adjusting your search',
              style: TextStyle(
                fontSize: 14.sp,
                color: AppColors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}