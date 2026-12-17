document.addEventListener(
    "DOMContentLoaded",
    function(){

        const button =
            document.getElementById(
                "farmerNotificationButton"
            );

        const dropdown =
            document.getElementById(
                "farmerNotificationDropdown"
            );


        if(!button || !dropdown){
            return;
        }


        /*
         * =========================================
         * OPEN / CLOSE
         * =========================================
         */

        button.addEventListener(
            "click",
            function(event){

                event.preventDefault();

                event.stopPropagation();

                dropdown.classList.toggle(
                    "show"
                );

            }
        );


        /*
         * คลิกใน dropdown
         * ไม่ให้ dropdown ปิดเอง
         */

        dropdown.addEventListener(
            "click",
            function(event){

                event.stopPropagation();

            }
        );


        /*
         * คลิกด้านนอก
         */

        document.addEventListener(
            "click",
            function(){

                dropdown.classList.remove(
                    "show"
                );

            }
        );


        /*
         * ESC
         */

        document.addEventListener(
            "keydown",
            function(event){

                if(event.key === "Escape"){

                    dropdown.classList.remove(
                        "show"
                    );

                }

            }
        );

    }
);