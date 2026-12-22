<%@include file="connect.jsp" %>

<%
    if(session.getAttribute("username")==null)
    {
        response.sendRedirect("index1.jsp");
    }
    else
    {
        String username=(String)session.getAttribute("username");
    }
    %> 
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
  <head>
    <meta charset="UTF-8">
    <title>AdminLTE 2 | Dashboard</title>
    <meta content='width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no' name='viewport'>
    <!-- Bootstrap 3.3.2 -->
    <link href="bootstrap/css/bootstrap.min.css" rel="stylesheet" type="text/css" />
    <link  href="style1.css" rel="stylesheet" type="text/css">
    <!-- Font Awesome Icons -->
    <link href="https://maxcdn.bootstrapcdn.com/font-awesome/4.3.0/css/font-awesome.min.css" rel="stylesheet" type="text/css" />
    <!-- Ionicons -->
    
    <link href="http://code.ionicframework.com/ionicons/2.0.0/css/ionicons.min.css" rel="stylesheet" type="text/css" />
    <!-- Morris chart -->
    <link href="plugins/morris/morris.css" rel="stylesheet" type="text/css" />
    <!-- jvectormap -->
    <link href="plugins/jvectormap/jquery-jvectormap-1.2.2.css" rel="stylesheet" type="text/css" />
    <!-- Daterange picker -->
    <link href="plugins/daterangepicker/daterangepicker-bs3.css" rel="stylesheet" type="text/css" />
    <!-- Theme style -->
    <link href="dist/css/AdminLTE.min.css" rel="stylesheet" type="text/css" />
    <!-- AdminLTE Skins. Choose a skin from the css/skins 
         folder instead of downloading all of them to reduce the load. -->
    <link href="dist/css/skins/_all-skins.min.css" rel="stylesheet" type="text/css" />

    <!-- HTML5 Shim and Respond.js IE8 support of HTML5 elements and media queries -->
    <!-- WARNING: Respond.js doesn't work if you view the page via file:// -->
    <!--[if lt IE 9]>
        <script src="https://oss.maxcdn.com/libs/html5shiv/3.7.0/html5shiv.js"></script>
        <script src="https://oss.maxcdn.com/libs/respond.js/1.3.0/respond.min.js"></script>
    <![endif]-->
  </head>
  <body class="skin-blue">
    <div class="wrapper">
      
      <header class="main-header">
         
        <!-- Logo -->
        <img src="logo2.png" style="margin-left:40px; margin-top:2px;"class="" height="90px" width="145px" alt="User Image"/>
        <!-- Header Navbar: style can be found in header.less -->
       
          <!-- Sidebar toggle button-->
        
          <!-- Navbar Right Menu -->
          <div class="navbar-custom-menu">
            <ul class="nav navbar-nav">
              <!-- Messages: style can be found in dropdown.less-->
              <li class="dropdown messages-menu">
                <a href="#" class="dropdown-toggle" data-toggle="dropdown">
                 
                  <span class="label label-success"></span>
                </a>
                <ul class="dropdown-menu">
                  <li class="header"></li>
                  <li>
                    <!-- inner menu: contains the actual data -->
                    
              </li>
              <!-- Tasks: style can be found in dropdown.less -->
              <li class="dropdown tasks-menu">
                <a href="#" class="dropdown-toggle" data-toggle="dropdown">
                  <i class="fa fa-flag-o"></i>
                  <span class="label label-danger">9</span>
                </a>
                <ul class="dropdown-menu">
                  <li class="header">You have 9 tasks</li>
                  <li>
                    <!-- inner menu: contains the actual data -->
                    <ul class="menu">
                      <li><!-- Task item -->
                        <a href="#">
                          <h3>
                            Design some buttons
                            <small class="pull-right">20%</small>
                          </h3>
                          <div class="progress xs">
                            <div class="progress-bar progress-bar-aqua" style="width: 20%" role="progressbar" aria-valuenow="20" aria-valuemin="0" aria-valuemax="100">
                              <span class="sr-only">20% Complete</span>
                            </div>
                          </div>
                        </a>
                      </li><!-- end task item -->
                      <li><!-- Task item -->
                        <a href="#">
                          <h3>
                            Create a nice theme
                            <small class="pull-right">40%</small>
                          </h3>
                          <div class="progress xs">
                            <div class="progress-bar progress-bar-green" style="width: 40%" role="progressbar" aria-valuenow="20" aria-valuemin="0" aria-valuemax="100">
                              <span class="sr-only">40% Complete</span>
                            </div>
                          </div>
                        </a>
                      </li><!-- end task item -->
                      <li><!-- Task item -->
                        <a href="#">
                          <h3>
                            Some task I need to do
                            <small class="pull-right">60%</small>
                          </h3>
                          <div class="progress xs">
                            <div class="progress-bar progress-bar-red" style="width: 60%" role="progressbar" aria-valuenow="20" aria-valuemin="0" aria-valuemax="100">
                              <span class="sr-only">60% Complete</span>
                            </div>
                          </div>
                        </a>
                      </li><!-- end task item -->
                      <li><!-- Task item -->
                        <a href="#">
                          <h3>
                            Make beautiful transitions
                            <small class="pull-right">80%</small>
                          </h3>
                          <div class="progress xs">
                            <div class="progress-bar progress-bar-yellow" style="width: 80%" role="progressbar" aria-valuenow="20" aria-valuemin="0" aria-valuemax="100">
                              <span class="sr-only">80% Complete</span>
                            </div>
                          </div>
                        </a>
                      </li><!-- end task item -->
                    </ul>
                  </li>
                  <li class="footer">
                    <a href="#">View all tasks</a>
                  </li>
                </ul>
              </li>
              <!-- User Account: style can be found in dropdown.less -->
              <li class="dropdown user user-menu">
                <a href="#" class="dropdown-toggle" data-toggle="dropdown">
                  <img src="dist/img/user2-160x160.jpg" class="user-image" alt="User Image"/>
                  <span class="hidden-xs">Alexander Pierce</span>
                </a>
                <ul class="dropdown-menu">
                  <!-- User image -->
                  
                  <!-- Menu Body -->
                  <li class="user-body">
                    <div class="col-xs-4 text-center">
                      <a href="#">Followers</a>
                    </div>
                    <div class="col-xs-4 text-center">
                      <a href="#">Sales</a>
                    </div>
                    <div class="col-xs-4 text-center">
                      <a href="#">Friends</a>
                    </div>
                  </li>
                  <!-- Menu Footer-->
                  <li class="user-footer">
                    <div class="pull-left">
                      <a href="#" class="btn btn-default btn-flat">Profile</a>
                    </div>
                   
                  </li>
                </ul>
              </li>
            </ul>
          </div>
        </nav>
      </header>
      <!-- Left side column. contains the logo and sidebar -->
      <aside class="main-sidebar">
        <!-- sidebar: style can be found in sidebar.less -->
        <section class="sidebar">
          <!-- Sidebar user panel -->
          <div class="user-panel">
            <div class="pull-left image">
              
            </div>
            <div class="pull-left info">
             

             
            </div>
          </div>
          <br>
        
   
          <!-- search form -->
         
          <!-- /.search form -->
          <!-- sidebar menu: : style can be found in sidebar.less -->
          <ul class="sidebar-menu">
            
            <li class="active treeview">
              <a href="university_home.jsp">
                <i class="fa fa-dashboard"></i> <span  >Dashboard</span> <i class="fa fa-angle-left pull-right"></i>
              </a>
              
            </li>
            <li class="treeview">
                 <a href="#">
                <i class="fa fa-files-o"></i>
                <span>Subject</span>
                
                 </a>
               <ul class="treeview-menu">
                <li><a href="subject_master.jsp"><i class="fa fa-circle-o"></i> Add</a></li>
                <li><a href="subject_view.jsp"><i class="fa fa-circle-o"></i> View</a></li>
                </ul>
            </li>
            
            <li class="treeview">
              <a href="#">
                <i class="fa fa-files-o"></i>
                <span>Course</span>
               
              </a>
              <ul class="treeview-menu">
                <li><a href="course_master.jsp"><i class="fa fa-circle-o"></i> Add</a></li>
                <li><a href="course_view.jsp"><i class="fa fa-circle-o"></i> View</a></li>
                </ul>
            </li>
            
            <li class="treeview">
              <a href="#">
                <i class="fa fa-files-o"></i>
                <span>Department</span>
                
              </a>
              <ul class="treeview-menu">
                <li><a href="department_master.jsp"><i class="fa fa-circle-o"></i> Add</a></li>
                <li><a href="department_view.jsp"><i class="fa fa-circle-o"></i> View</a></li>
                </ul>
            </li>
            
             <li class="treeview">
              <a href="#">
                <i class="fa fa-files-o"></i>
                <span>College</span>
               
              </a>
              <ul class="treeview-menu">
                <li><a href="clg_master.jsp"><i class="fa fa-circle-o"></i> Add</a></li>
                <li><a href="clg_view.jsp"><i class="fa fa-circle-o"></i> View</a></li>
                </ul>
            </li>
            
             <li class="treeview">
              <a href="#">
                <i class="fa fa-files-o"></i>
                <span>Semester</span>
                
              </a>
              <ul class="treeview-menu">
                <li><a href="semester_master.jsp"><i class="fa fa-circle-o"></i> Add</a></li>
                <li><a href="semester_view.jsp"><i class="fa fa-circle-o"></i> View</a></li>
                </ul>
            </li>
            
            <li class="treeview">
              <a href="#">
                <i class="fa fa-files-o"></i>
                <span>Examiner</span>
              
              </a>
              <ul class="treeview-menu">
                <li><a href="examiner_master.jsp"><i class="fa fa-circle-o"></i> Add</a></li>
                <li><a href="examiner_view.jsp"><i class="fa fa-circle-o"></i> View</a></li>
                </ul>
            </li>
            
           
            <li class="treeview">
              <a href="#">
               <i class="fa fa-files-o"></i>
                <span>Examiner order</span>
               
              </a>
              <ul class="treeview-menu">
                <li><a href="examiner_order_master.jsp"><i class="fa fa-circle-o"></i> ADD</a></li>
                <li><a href="examiner_order_view.jsp"><i class="fa fa-circle-o"></i>View</a></li>
                </ul>
            </li>
            
             <li class="treeview">
              <a href="#">
               <i class="fa fa-files-o"></i>
                <span>Exam Time-Table</span>
               
              </a>
              <ul class="treeview-menu">
                <li><a href="et_master.jsp"><i class="fa fa-circle-o"></i>ADD</a></li>
                <li><a href="et_view.jsp"><i class="fa fa-circle-o"></i>View</a></li>
                </ul>
            </li>
            
          <li><a href="logout.jsp"><i class="fa fa-circle-o"></i>Logout</a></li>
           
              
            
        </section>
        
      </aside>
 
       
       
   
