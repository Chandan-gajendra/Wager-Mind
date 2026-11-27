package com.wagermind.model;

import java.math.BigDecimal;
import java.sql.Timestamp;

public class QuizResult {

    private int resultId;
    private int attemptId;
    private int userId;
    private int quizId;
    private BigDecimal score;
    private BigDecimal totalMarks;
    private BigDecimal accuracy;
    private int timeTakenSeconds;
    private Timestamp completedAt;

    public QuizResult() {
    }

    public QuizResult(int resultId, int attemptId, int userId,
                      int quizId, BigDecimal score, BigDecimal totalMarks,
                      BigDecimal accuracy, int timeTakenSeconds,
                      Timestamp completedAt) {

        this.resultId = resultId;
        this.attemptId = attemptId;
        this.userId = userId;
        this.quizId = quizId;
        this.score = score;
        this.totalMarks = totalMarks;
        this.accuracy = accuracy;
        this.timeTakenSeconds = timeTakenSeconds;
        this.completedAt = completedAt;
    }

    public int getResultId() {
        return resultId;
    }

    public void setResultId(int resultId) {
        this.resultId = resultId;
    }

    public int getAttemptId() {
        return attemptId;
    }

    public void setAttemptId(int attemptId) {
        this.attemptId = attemptId;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public int getQuizId() {
        return quizId;
    }

    public void setQuizId(int quizId) {
        this.quizId = quizId;
    }

    public BigDecimal getScore() {
        return score;
    }

    public void setScore(BigDecimal bigDecimal) {
        this.score = bigDecimal;
    }

    public BigDecimal getTotalMarks() {
        return totalMarks;
    }

    public void setTotalMarks(BigDecimal bigDecimal) {
        this.totalMarks = bigDecimal;
    }

    public BigDecimal getAccuracy() {
        return accuracy;
    }

    public void setAccuracy(BigDecimal bigDecimal) {
        this.accuracy = bigDecimal;
    }

    public int getTimeTakenSeconds() {
        return timeTakenSeconds;
    }

    public void setTimeTakenSeconds(int timeTakenSeconds) {
        this.timeTakenSeconds = timeTakenSeconds;
    }

    public Timestamp getCompletedAt() {
        return completedAt;
    }

    public void setCompletedAt(Timestamp completedAt) {
        this.completedAt = completedAt;
    }
}