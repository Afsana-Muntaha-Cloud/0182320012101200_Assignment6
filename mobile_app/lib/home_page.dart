import 'package:flutter/material.dart'; 
import 'new_page.dart'; 
 
class HomePage extends StatelessWidget { 
  const HomePage({super.key}); 
 
  void _navigateToNewPage(BuildContext context) { 
    Navigator.push( 
      context, 
      MaterialPageRoute(builder: (context) => const NewPage()), 
    ); 
  } 
 
  @override 
  Widget build(BuildContext context) { 
    return Scaffold( 
      appBar: AppBar( 
        backgroundColor: const Color.fromARGB(255, 81, 136, 163), 
        foregroundColor: Colors.tealAccent, 
        title: const Text("Flutter App"), 
        actions: [ 
          IconButton(onPressed: () {}, icon: const Icon(Icons.search)), 
          IconButton(onPressed: () {}, icon: const Icon(Icons.settings)), 
        ], 
      ), 
      drawer: Drawer( 
        child: ListView( 
          padding: EdgeInsets.zero, 
          children: [ 
            const UserAccountsDrawerHeader( 
              decoration: BoxDecoration(color: Colors.blueGrey), 
              accountName: Text("Name"), 
              accountEmail: Text("Email"), 
            ), 
            ListTile( 
              onTap: () { 
                Navigator.pop(context); 
              }, 
              title: const Text("Home Page"), 
              leading: const Icon(Icons.home), 
            ), 
            const Divider(), 
            ListTile( 
              onTap: () { 
                Navigator.pop(context);  
                _navigateToNewPage(context); 
              }, 
              title: const Text("Contact Page"), 
              leading: const Icon(Icons.contact_mail), 
            ), 
            ListTile( 
              onTap: () { 
                 Navigator.pop(context); 
              },  
              title: const Text("Profile"), 
              leading: const Icon(Icons.person), 
            ), 
          ], 
        ), 
      ), 
      floatingActionButton: FloatingActionButton( 
        onPressed: () {}, 
        tooltip: "Add", 
        child: const Icon(Icons.add), 
      ), 
      body: _buildBody(context), 
    ); 
  } 
 
  Widget _buildBody(BuildContext context) { 
    return Center( 
      child: SingleChildScrollView( 
        padding: const EdgeInsets.all(16.0), 
        child: Column( 
          mainAxisAlignment: MainAxisAlignment.center, 
          children: [ 
            _buildButtonRow(context), 
            const SizedBox(height: 20), 
            _buildStyledContainer(), 
            const SizedBox(height: 10), 
            _buildInfoCard(), 
            const SizedBox(height: 20), 
            Image.asset('assets/images/flutter.png', height: 100), 
          ], 
        ), 
      ), 
    ); 
  } 
 
  Widget _buildButtonRow(BuildContext context) { 
    return Wrap( 
      spacing: 20, 
      runSpacing: 10, 
      alignment: WrapAlignment.center, 
      children: [ 
        ElevatedButton( 
          onPressed: () => _navigateToNewPage(context), 
          style: ElevatedButton.styleFrom( 
            elevation: 10, 
          ), 
          child: const Text("NewPage"), 
        ), 
        TextButton( 
          onPressed: () {}, 
          style: TextButton.styleFrom( 
            backgroundColor: Colors.blueGrey, 
            foregroundColor: Colors.white, 
          ), 
          child: const Text("Texted"), 
        ), 
        OutlinedButton( 
          onPressed: () {},  
          child: const Text("Outlined") 
        ), 
      ], 
    ); 
  } 
 
  Widget _buildStyledContainer() { 
    return Container( 
      width: double.infinity, 
      constraints: const BoxConstraints(maxWidth: 400), 
      padding: const EdgeInsets.all(20), 
      alignment: Alignment.center, 
      decoration: BoxDecoration( 
        color: Colors.blueGrey, 
        border: Border.all(color: Colors.white.withOpacity(0.8)), 
        borderRadius: BorderRadius.circular(20), 
        boxShadow: const [ 
          BoxShadow( 
            color: Colors.black26, 
            blurRadius: 8, 
            offset: Offset(0, 4), 
          ) 
        ], 
      ), 
      child: const Text( 
        "Hello World", 
        style: TextStyle(color: Colors.white, fontSize: 18), 
      ), 
    ); 
  } 
 
  Widget _buildInfoCard() { 
    return Card( 
      color: Colors.blueGrey.shade700, 
      elevation: 10, 
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)), 
      child: Container( 
        width: 200, 
        height: 150, 
        padding: const EdgeInsets.all(16.0), 
        child: const Center( 
          child: Text( 
            "Hello", 
            style: TextStyle(color: Colors.white, fontSize: 22), 
          ), 
        ), 
      ), 
    ); 
  } 
} 
 