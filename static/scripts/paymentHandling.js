document.addEventListener('DOMContentLoaded',async function() {
    scanBtn = document.querySelector('.scan-btn');
    user_data = await authFunc();
    imageInput = document.getElementById('image-input');
    
    scanBtn.addEventListener('click', function() {
        console.log("clicked")
        imageInput.click();
    })

    imageInput.addEventListener('change', async function(event) {
        const file = event.target.files[0];
        if (file){
            result = await processQRImage(file);
            if (result){
                reciever_name = document.querySelector('#reciever-name');
                reciever_name.textContent = result.username;
                reciever_id = document.querySelector('#reciever-id');
                reciever_id.textContent = result.device_id;

                completeWindow = document.querySelector('.complete-window');

                completeWindow.style.display = 'block';
                completeWindow.style.left = '50%';
                completeWindow.style.top = '50%';
                completeWindow.style.transform = 'translate(-50%, -50%)';
            }
        }
    })

     async function processQRImage(file){

        try{
            const formData = new FormData()
            formData.append('image',file)

            const response = await fetch("/api/users/verifyqr",{
                method: 'POST',
                body: formData
            })

            const result = await response.json();
            console.log(result)
            
            if (result.status == "success") {
                console.log("returning result")
                return result.user_data; 
                
            }
        }catch(error) {
            console.error('Error processing QR code:', error);
            return false; 
        }
    }


    confirmBtn = document.querySelector('.confirm-amount-btn');
    

    confirmBtn.addEventListener('click', async function() {
        description = document.querySelector('.complete-description-input');
   
    amount = document.querySelector('.complete-amount-input');
        if (description.value === '' || amount.value === '') {
            alert('Please fill in all fields.');
            return;
        }

        if ((amount.value <= 0) || (amount.value > user_data.balance)) {
            alert('Please enter a valid amount.');
            return;
        }

        amountValue = parseFloat(amount.value);
        descriptionValue = description.value;
        sender_id = parseInt(user_data.device_id);
        reciever_id = parseInt(document.querySelector('#reciever-id').textContent)

        const formData = new FormData();
        formData.append('amount', amountValue);
        formData.append('Type', descriptionValue);
        formData.append('sender_id', sender_id);
        formData.append('reciever_id', reciever_id);

        const response = await fetch('/api/transactions/attempt', {
            method: 'POST',
            body: formData
        });

        const result = await response.json();
       
        if (result.status === 'success') {
            alert('Transaction successful!');
            window.location.href = '/transactions';
        } else {
            alert('Transaction failed: ' + result.message);
            window.location.href = '/transactions';
        }


    });
})