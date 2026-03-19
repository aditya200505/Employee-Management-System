package com.ems.dao;

import com.ems.model.LeaveRequest;
import com.ems.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;
import java.util.List;

public class LeaveDao {
    public void saveLeaveRequest(LeaveRequest leaveRequest) {
        Transaction transaction = null;
        Session session = null;
        try {
            session = HibernateUtil.getSessionFactory().openSession();
            transaction = session.beginTransaction();
            session.persist(leaveRequest);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null && transaction.isActive()) transaction.rollback();
            e.printStackTrace();
        } finally {
            if (session != null) session.close();
        }
    }

    public List<LeaveRequest> getLeavesByEmployee(int employeeId) {
        Session session = null;
        try {
            session = HibernateUtil.getSessionFactory().openSession();
            Query<LeaveRequest> query = session.createQuery("from LeaveRequest where employeeId = :empId", LeaveRequest.class);
            query.setParameter("empId", employeeId);
            return query.list();
        } finally {
            if (session != null) session.close();
        }
    }

    public List<LeaveRequest> getAllLeaves() {
        Session session = null;
        try {
            session = HibernateUtil.getSessionFactory().openSession();
            return session.createQuery("from LeaveRequest", LeaveRequest.class).list();
        } finally {
            if (session != null) session.close();
        }
    }

    public void updateLeaveStatus(int leaveId, String status) {
        Transaction transaction = null;
        Session session = null;
        try {
            session = HibernateUtil.getSessionFactory().openSession();
            transaction = session.beginTransaction();
            LeaveRequest leave = session.get(LeaveRequest.class, leaveId);
            if (leave != null) {
                leave.setStatus(status);
                session.merge(leave);
            }
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null && transaction.isActive()) transaction.rollback();
            e.printStackTrace();
        } finally {
            if (session != null) session.close();
        }
    }
}
