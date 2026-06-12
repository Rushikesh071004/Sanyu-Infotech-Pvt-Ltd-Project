package com.skills;

public class user {
	private String subscriptionPlan; // free, monthly, yearly

	public String getSubscriptionPlan() { return subscriptionPlan; }
	public void setSubscriptionPlan(String subscriptionPlan) { this.subscriptionPlan = subscriptionPlan; }
    private int userId;
    private String firstName;
    private String lastName;
    private String email;
    private String role;
    private boolean isPlus;

    // Getters and Setters
    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }

    public String getFirstName() { return firstName; }
    public void setFirstName(String firstName) { this.firstName = firstName; }

    public String getLastName() { return lastName; }
    public void setLastName(String lastName) { this.lastName = lastName; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getRole() { return role; }
    public void setRole(String role) { this.role = role; }

    public boolean getIsPlus() { return isPlus; }
    public void setIsPlus(boolean isPlus) { this.isPlus = isPlus; }
}