import 'package:flutter/material.dart';

class DashboardView extends StatefulWidget {
  const DashboardView({super.key});

  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width - (20 * 2) - (18 * 2);
    var columnWidth = width / 3.0;
    return Container(
      margin: const EdgeInsets.only(left: 20, right: 20),
      child: Card(
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.0),
        ),
        margin: EdgeInsets.zero,
        child: GridView.count(
          primary: false,
          shrinkWrap: true,
          childAspectRatio: columnWidth / 85.0,
          padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 10.0),
          crossAxisCount: 4,
          mainAxisSpacing: 24,
          children: [
            GestureDetector(
              onTap: () {},
              child: const Column(
                children: [
                  Text(
                    'Total Ibu Hamil',
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 10.0,
                      color: Colors.grey,
                    ),
                  ),
                  Text(
                    '101',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 24.0,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
            GestureDetector(
              onTap: () {},
              child: const Column(
                children: [
                  Text(
                    'Total Pemeriksaan',
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 10.0,
                      color: Colors.grey,
                    ),
                  ),
                  Text(
                    '104',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 24.0,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
            GestureDetector(
              onTap: () {},
              child: const Column(
                children: [
                  Text(
                    'Pasien Baru',
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 10.0,
                      color: Colors.grey,
                    ),
                  ),
                  Text(
                    '32',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 24.0,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
            GestureDetector(
              onTap: () {},
              child: const Column(
                children: [
                  Text(
                    'Jumlah Kelahiran',
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 10.0,
                      color: Colors.grey,
                    ),
                  ),
                  Text(
                    '11',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 24.0,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
            GestureDetector(
              onTap: () {},
              child: const Column(
                children: [
                  Card(
                    margin: EdgeInsets.only(bottom: 6.0),
                    elevation: 1.0,
                    child: Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.dangerous,
                              size: 32,
                              color: Colors.redAccent,
                            ),
                            Text(
                              '2',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 24.0,
                                color: Colors.black,
                              ),
                            )
                          ],
                        )),
                  ),
                  Text(
                    'Resiko Sangat Tinggi',
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 10.0,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
            GestureDetector(
              onTap: () {},
              child: const Column(
                children: [
                  Card(
                    margin: EdgeInsets.only(bottom: 6.0),
                    elevation: 1.0,
                    child: Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.warning,
                              size: 32,
                              color: Colors.yellow,
                            ),
                            Text(
                              '11',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 24.0,
                                color: Colors.black,
                              ),
                            )
                          ],
                        )),
                  ),
                  Text(
                    'Resiko Tinggi',
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 10.0,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
            GestureDetector(
              onTap: () {},
              child: const Column(
                children: [
                  Card(
                    margin: EdgeInsets.only(bottom: 6.0),
                    elevation: 1.0,
                    child: Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.check,
                              size: 32,
                              color: Colors.greenAccent,
                            ),
                            Text(
                              '22',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 24.0,
                                color: Colors.black,
                              ),
                            )
                          ],
                        )),
                  ),
                  Text(
                    'Normal',
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 10.0,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
            GestureDetector(
              onTap: () {},
              child: const Column(
                children: [
                  Card(
                    margin: EdgeInsets.only(bottom: 6.0),
                    elevation: 1.0,
                    child: Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.notifications,
                              size: 32,
                              color: Colors.grey,
                            ),
                            Text(
                              '3',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 24.0,
                                color: Colors.black,
                              ),
                            )
                          ],
                        )),
                  ),
                  Text(
                    'HPL',
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 10.0,
                      color: Colors.black,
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
}
