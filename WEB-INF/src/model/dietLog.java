package model;

import java.util.Date;

public class dietLog {
    private int id;
    private int user_id;       // added user_id
    private Date date;
    private String food_name;
    private String status; // "eat" or "skip"

    // Constructors
    public dietLog() {}

    public dietLog(int id, int user_id, Date date, String food_name, String status) {
        this.id = id;
        this.user_id = user_id;
        this.date = date;
        this.food_name = food_name;
        this.status = status;
    }

    // Getters & Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getUser_id() { return user_id; }
    public void setUser_id(int user_id) { this.user_id = user_id; }

    public Date getDate() { return date; }
    public void setDate(Date date) { this.date = date; }

    public String getFood_name() { return food_name; }
    public void setFood_name(String food_name) { this.food_name = food_name; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}
