# quick notes, run the script using sudo /bin/bash setup.sh AND the same for the check.sh to see if were right

 #!/bin/bash
# This script creates multiple users based on an array of usernames.
# Username array
usernames=("atanaka" "alee" "rpatel")

# create the users by looping through the array
for username in "${usernames[@]}"
do 
    sudo rm -rf "/home/$username"
    sudo userdel "$username"
    sudo useradd -m "$username"
done

# removes home directory from all user's & deletes users while re-adding them
sudo rm -rf /home/atanaka
sudo userdel atanaka
sudo sudo useradd -m atanaka
sudo rm -rf /home/alee
sudo userdel alee
sudo useradd -m alee
sudo rm -rf /home/rpatel
sudo userdel rpatel
sudo useradd -m rpatel

# adds homework directories & projects directory, all under the users' home directory
sudo mkdir /home/atanaka/homework
sudo mkdir /home/atanaka/projects
sudo mkdir /home/alee/homework
sudo mkdir /home/alee/projects
sudo mkdir /home/rpatel/homework
sudo mkdir /home/rpatel/projects
echo "Created all user's sub-directories"

# creates the file within the homework directory for atanaka
sudo touch /home/atanaka/homework/homework1

# prints My Answers in the file of homework1
echo "My Answers" > /home/atanaka/homework/homework1

# makes a hard link for user 2 
ln /home/atanaka/homework/homework1 /home/alee/homework/homework1
echo "succesful hardlink made"

# makes a symbolic link for user 3
ln -s /home/atanaka/homework/homework1 /home/rpatel/homework/homework1
echo "succesful symbolic-link made"

# The cat statements to print whats within the files; relying on the hardlinks/symbolic ( continues below)
# ^ links used to copy the information originally from atanaka's homework1 file
cat /home/atanaka/homework/homework1
cat /home/alee/homework/homework1
cat /home/rpatel/homework/homework1

echo "Concluding.. Finished Assignment properly"