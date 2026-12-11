# AESTHETIC Store

## Run locally

Install Node.js 18 or newer, then open PowerShell in this folder and run:

```powershell
npm run setup-admin
npm start
```

Admin setup asks for a username and a password of at least 12 characters. The password is entered as a hidden prompt and saved only as a salted password hash in `.private-data`. Open `http://127.0.0.1:3003` and select the shield icon to log in and add products.

On Windows, if PowerShell blocks `npm start`, double-click `start-store.bat` instead.

Products are saved in `.private-data/products.json` and remain available after restarting the server. Admins can upload JPG, PNG or WebP product photos up to 5 MB; uploaded photos are stored in `.private-data/uploads`.

Checkout collects the customer's name, phone, email and delivery address. Submitted orders are stored in `.private-data/orders.json` and can only be viewed after admin login.

After logging in, set the admin WhatsApp number (including its country code) in the WhatsApp Orders section. After checkout, customers can open a prefilled WhatsApp message containing their order and delivery details; they must confirm sending it in WhatsApp.

Customers can create an account with their phone number, email and password, then sign in with their phone number and password from the Profile page. Accounts created before phone sign-in can use their registered email and password once, then add a phone number in their profile.

## Hosting

This site needs a Node.js server; static-only hosting will not provide account registration, admin login, or product storage. A Render Blueprint is provided in `render.yaml`.

To deploy on Render:

1. Push this project to a private GitHub repository, without `.private-data`.
2. In Render, create a new Blueprint and connect that repository.
3. Set the prompted `ADMIN_USERNAME` and `ADMIN_PASSWORD` values in Render. Use a unique password of at least 12 characters; never put credentials in the repository.
4. Deploy the Blueprint. It configures HTTPS, the public network binding, and a persistent disk at `/var/data`.

The app stores customer accounts, orders, admin credentials, settings, product data, and uploaded images under `DATA_DIR`. Keep this directory on persistent storage and never publicly serve or commit it. The disk keeps data across deploys, but maintain separate backups.
