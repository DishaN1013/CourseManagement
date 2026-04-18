package com.dao;
import java.sql.*;
import java.util.*;
import com.bean.Student;

public class StudentDao {
    public static Connection getConnection(){
        Connection con=null;
        try{
            Class.forName("com.mysql.cj.jdbc.Driver");
            con=DriverManager.getConnection("jdbc:mysql://localhost:3306/CourseDB","root","disha");
        }catch(Exception e){System.out.println(e);}
        return con;
    }

    public static int save(Student s){
        int status=0;
        try{
            Connection con=getConnection();
            PreparedStatement ps=con.prepareStatement("insert into students(name,course,email,fees) values(?,?,?,?)");
            ps.setString(1,s.getName());
            ps.setString(2,s.getCourse());
            ps.setString(3,s.getEmail());
            ps.setDouble(4,s.getFees());
            status=ps.executeUpdate();
            con.close();
        }catch(Exception e){System.out.println(e);}
        return status;
    }

    public static List<Student> getAllRecords(){
        List<Student> list=new ArrayList<Student>();
        try{
            Connection con=getConnection();
            PreparedStatement ps=con.prepareStatement("select * from students");
            ResultSet rs=ps.executeQuery();
            while(rs.next()){
                Student s=new Student();
                s.setId(rs.getInt("id"));
                s.setName(rs.getString("name"));
                s.setCourse(rs.getString("course"));
                s.setEmail(rs.getString("email"));
                s.setFees(rs.getDouble("fees"));
                list.add(s);
            }
            con.close();
        }catch(Exception e){System.out.println(e);}
        return list;
    }

    public static int delete(int id){
        int status=0;
        try{
            Connection con=getConnection();
            PreparedStatement ps=con.prepareStatement("delete from students where id=?");
            ps.setInt(1,id);
            status=ps.executeUpdate();
            con.close();
        }catch(Exception e){System.out.println(e);}
        return status;
    }
    
 // Add this to StudentDao.java
    public static Student getRecordById(int id){
        Student s=null;
        try{
            Connection con=getConnection();
            PreparedStatement ps=con.prepareStatement("select * from students where id=?");
            ps.setInt(1,id);
            ResultSet rs=ps.executeQuery();
            while(rs.next()){
                s=new Student();
                s.setId(rs.getInt(1));
                s.setName(rs.getString(2));
                s.setCourse(rs.getString(3));
                s.setEmail(rs.getString(4));
                s.setFees(rs.getDouble(5));
            }
            con.close();
        }catch(Exception e){System.out.println(e);}
        return s;
    }

    public static int update(Student s){
        int status=0;
        try{
            Connection con=getConnection();
            PreparedStatement ps=con.prepareStatement("update students set name=?, course=?, email=?, fees=? where id=?");
            ps.setString(1,s.getName());
            ps.setString(2,s.getCourse());
            ps.setString(3,s.getEmail());
            ps.setDouble(4,s.getFees());
            ps.setInt(5,s.getId());
            status=ps.executeUpdate();
            con.close();
        }catch(Exception e){System.out.println(e);}
        return status;
    }
}