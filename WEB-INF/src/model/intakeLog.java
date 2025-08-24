package model;

import java.sql.Timestamp;

public class intakeLog {
    private int id;
    private int userId;
    private int mealItemId;
    private String mealType;
    private Timestamp takenAt;

    // Default constructor
    public intakeLog() {}

    // Getters and Setters

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public int getMealItemId() {
        return mealItemId;
    }

    public void setMealItemId(int mealItemId) {
        this.mealItemId = mealItemId;
    }

    public String getMealType() {
        return mealType;
    }

    public void setMealType(String mealType) {
        this.mealType = mealType;
    }

    public Timestamp getTakenAt() {
        return takenAt;
    }

    public void setTakenAt(Timestamp takenAt) {
        this.takenAt = takenAt;
    }

    @Override
    public String toString() {
        return "intakeLog{" +
                "id=" + id +
                ", userId=" + userId +
                ", mealItemId=" + mealItemId +
                ", mealType='" + mealType + '\'' +
                ", takenAt=" + takenAt +
                '}';
    }
}
