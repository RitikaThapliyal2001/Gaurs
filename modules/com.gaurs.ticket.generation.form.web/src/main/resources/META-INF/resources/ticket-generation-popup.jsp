<div class="popup-overlay" id="popupOverlay" style="display:none;">
    <div class="popup-box">
        <span class="close-btn" onclick="closePopup()">×</span>
        <div class="popup-heading">Application Details</div>

        <div class="popup-item">
            <span>Name of Applicant:</span> <span id="applicant_name"></span>
        </div>

        <div class="popup-item">
            <span>Name of Department:</span> <span id="department_name"></span>
        </div>

        <div class="popup-item">
            <span>Reference Number:</span> <span id="reference_number"></span>
        </div>
    </div>
</div>


<style>
  /* Overlay background */
.popup-overlay {
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background-color: rgba(0, 0, 0, 0.5); /* Dim background */
    display: none;
    z-index: 999;
}

/* Popup box */
.popup-box {
    background-color: #fff;
    width: 400px;
    padding: 20px;
    border-radius: 12px;
    box-shadow: 0 0 20px rgba(0, 0, 0, 0.3);
    position: relative;
    top: 50%;
    left: 50%;
    transform: translate(-50%, -50%);
}

/* Heading */
.popup-heading {
    font-size: 20px;
    font-weight: bold;
    margin-bottom: 15px;
    text-align: center;
    color: #333;
}

/* Each item */
.popup-item {
    margin-bottom: 12px;
    font-size: 16px;
    color: #555;
}

.popup-item span:first-child {
    font-weight: 600;
}

/* Close button */
.close-btn {
    position: absolute;
    top: 8px;
    right: 12px;
    font-size: 24px;
    cursor: pointer;
    color: #333;
}

.close-btn:hover {
    color: red;
}

</style>