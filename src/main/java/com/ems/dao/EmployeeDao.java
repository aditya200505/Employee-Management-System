package com.ems.dao;

import com.ems.model.Employee;
import com.ems.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

public class EmployeeDao {
    public void saveEmployee(Employee employee) {
        Transaction transaction = null;
        Session session = null;
        try {
            session = HibernateUtil.getSessionFactory().openSession();
            transaction = session.beginTransaction();
            session.persist(employee);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null && transaction.isActive()) transaction.rollback();
            e.printStackTrace();
        } finally {
            if (session != null) session.close();
        }
    }

    public Employee validate(String email, String password) {
        Employee employee = null;
        Session session = null;
        try {
            session = HibernateUtil.getSessionFactory().openSession();
            Query<Employee> query = session.createQuery("from Employee where email = :email and password = :password", Employee.class);
            query.setParameter("email", email);
            query.setParameter("password", password);
            employee = query.uniqueResult();
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            if (session != null) session.close();
        }
        return employee;
    }
}
