package com.springboot.model;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

import jakarta.persistence.*;

@Entity
@Table(
    name = "crop_monitoring",
    uniqueConstraints = {
        @UniqueConstraint(
            name = "uk_monitoring_register_week",
            columnNames = {
                "register_id",
                "week_number"
            }
        )
    }
)
public class CropMonitoring {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "monitoring_id")
    private int monitoringId;


    @Column(
        name = "week_number"
    )
    private int weekNumber;


    @Column(
        name = "monitoring_date"   )
    private LocalDate monitoringDate;


    @Column(
        name = "field_condition",
        length = 30
    )
    private String fieldCondition;


 

    @Column(
        name = "note",
        length = 500
    )
    private String note;
    
    @Column(
    	    name = "problem_type",
    	    length = 150
    	)
    private String problemType;
    
    @Column(name = "other_problem", length = 150)
    private String otherProblem;

    @Column(
    	    name = "broker_reply",
    	    length = 1000
    	)
	private String brokerReply;


	@Column(
	    name = "broker_reply_date"
	)
	private LocalDateTime brokerReplyDate;	

    
    
 String getOtherProblem() {
		return otherProblem;
	}


	public void setOtherProblem(String otherProblem) {
		this.otherProblem = otherProblem;
	}

	@ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(
        name = "register_id",
        nullable = false
    )
    private CycleRegister cycleRegister;


    /*
     * =========================================
     * MONITORING IMAGES
     * =========================================
     */

    @OneToMany(
        mappedBy = "monitoring",
        cascade = CascadeType.ALL,
        orphanRemoval = true
    )
    private List<CropMonitoringImage> images =
            new ArrayList<>();


    public CropMonitoring() {
    }


    public CropMonitoring(
            int monitoringId,
            int weekNumber,
            LocalDate monitoringDate,
            String fieldCondition,
            String note,
            CycleRegister cycleRegister) {

        this.monitoringId = monitoringId;
        this.weekNumber = weekNumber;
        this.monitoringDate = monitoringDate;
        this.fieldCondition = fieldCondition;
        this.note = note;
        this.cycleRegister = cycleRegister;
    }


    public int getMonitoringId() {
        return monitoringId;
    }


    public void setMonitoringId(
            int monitoringId) {

        this.monitoringId =
                monitoringId;
    }


    public int getWeekNumber() {
        return weekNumber;
    }


    public void setWeekNumber(
            int weekNumber) {

        this.weekNumber =
                weekNumber;
    }


    public LocalDate getMonitoringDate() {
        return monitoringDate;
    }


    public void setMonitoringDate(
            LocalDate monitoringDate) {

        this.monitoringDate =
                monitoringDate;
    }


    public String getFieldCondition() {
        return fieldCondition;
    }


    public void setFieldCondition(
            String fieldCondition) {

        this.fieldCondition =
                fieldCondition;
    }


   

    public String getNote() {
        return note;
    }


    public void setNote(
            String note) {

        this.note =
                note;
    }


    public CycleRegister getCycleRegister() {
        return cycleRegister;
    }


    public void setCycleRegister(
            CycleRegister cycleRegister) {

        this.cycleRegister =
                cycleRegister;
    }


    public List<CropMonitoringImage> getImages() {
        return images;
    }


    public void setImages(
            List<CropMonitoringImage> images) {

        this.images =
                images;
    }


    public void addImage(
            CropMonitoringImage image) {

        images.add(image);

        image.setMonitoring(this);
    }


    public void removeImage(
            CropMonitoringImage image) {

        images.remove(image);

        image.setMonitoring(null);
    }
    
    public String getProblemType() {
	    return problemType;
	}

	public void setProblemType(String problemType) {
	    this.problemType = problemType;
	}
	
	public String getBrokerReply() {
	    return brokerReply;
	}

	public void setBrokerReply(String brokerReply) {
	    this.brokerReply = brokerReply;
	}


	public LocalDateTime getBrokerReplyDate() {
	    return brokerReplyDate;
	}

	public void setBrokerReplyDate(LocalDateTime brokerReplyDate) {
	    this.brokerReplyDate = brokerReplyDate;
	}

}