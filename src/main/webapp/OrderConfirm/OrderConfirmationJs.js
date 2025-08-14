document.addEventListener('DOMContentLoaded', () => {
    setTimeout(() => {
        // Update progress bar
        const progressFill = document.querySelector('.progress-fill');
        progressFill.style.width = '100%';

        // Get the steps container width
        const stepsContainer = document.querySelector('.steps');
        const finalPosition = stepsContainer.offsetWidth - 80; // Adjust for bike width

        // Move bike to the end
        const bikeContainer = document.querySelector('.bike-container');
        bikeContainer.style.transform = 'translate(' + finalPosition + 'px, -50%)';

        // Update completion icon
        const completionIcon = document.querySelector('.completion-icon');
        completionIcon.style.backgroundColor = '#22c55e';
    }, 300);
});