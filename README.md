Internet Activity Monitoring and Apache Installation Script

1. Introduction:
The purpose of this is to document the development and functionality of a Bash script designed to monitor internet activity and automate the installation of Apache Web Server on a Linux system. This script aims to provide continuous internet activity monitoring, automatic installation of Apache, and detailed logging for troubleshooting and analysis.

2. Script Overview:
The script is structured to perform the following tasks:

Monitor internet connectivity using a ping to google.com.
Log internet activity status and timestamps into the INTERNET_LOG_FILE.
If internet connectivity is detected, attempt to install Apache Web Server.
Log the Apache installation process, including any errors or failures, into the APACHE_LOG_FILE.
Sleep for 60 seconds and repeat the process to monitor internet activity continuously.
3. Thought Process:

Internet Connectivity Check: The script employs a simple ping test to check internet connectivity. If the ping test is successful, the script interprets it as an active internet connection.
Apache Installation: The script uses the package manager (pacman in this case) to install Apache and its dependencies non-interactively. It then verifies Apache's status and logs the installation outcome.
Logging: Timestamped logs are generated for both internet activity and Apache installation. This logging is essential for tracking events, diagnosing issues, and ensuring transparency in the process.
4. Sources and Inspirations:

The script's basic structure and logic are derived from standard Bash scripting practices and Linux command usage.
Online Bash scripting documentation and tutorials, such as Bash scripting guides on Linux websites and forums, stackoverflow, google, youtube , co-workers provided essential knowledge on writing robust and efficient Bash scripts.
Inspiration for the continuous monitoring approach and logging mechanisms was drawn from similar scripts and automation tools used in system administration and monitoring practices.
5. Conclusion:
In conclusion, this script offers a reliable solution for automating the installation of Apache Web Server based on internet connectivity status. The continuous monitoring of internet activity and detailed logging enable real-time insights into network connectivity and server installation processes. Further enhancements could include additional error handling, customization options, and integration with other system administration tasks.
