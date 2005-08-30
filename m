Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EABGN-000222-Qv
	for mharc-grub-devel@gnu.org; Tue, 30 Aug 2005 14:55:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EABGJ-00020K-UE
	for grub-devel@gnu.org; Tue, 30 Aug 2005 14:55:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EABD8-0001F3-JX
	for grub-devel@gnu.org; Tue, 30 Aug 2005 14:51:55 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EABD6-00014D-FK
	for grub-devel@gnu.org; Tue, 30 Aug 2005 14:51:52 -0400
Received: from [194.224.100.132] (helo=smtp1.movistar.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EAAsw-0000aV-UX
	for grub-devel@gnu.org; Tue, 30 Aug 2005 14:31:03 -0400
Received: from binefar-052219f ([82.213.233.160]) by
	smtp1.movistar.com (Netscape Messaging Server 4.15 smtp1 Mar 14
	2002 21:29:48) with ESMTP id IM1SNH02.44F for
	<grub-devel@gnu.org>; Tue, 30 Aug 2005 20:28:29 +0200 
Date: Tue, 30 Aug 2005 20:28:29 +0200
From: "adrian15" <adrian15@raulete.net>
To: grub-devel@gnu.org
Message-ID: <jbm.20050830202829.685ad4b8@binefar-052219f>
X-Mailer: JBMail 3.2
Subject: gsd grub2 option proposal
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 30 Aug 2005 18:55:14 -0000

Well, 

	Here I am subscribed to devel grub mailing list.

I supposed that my former email
(grub2 grub super disk proposals, remember?)
 you have decided that is good idea to implement commands called:

grub_title
echo

and some other ideas.

I wanted to talk about user interaction.
User Interaction is very important on Grub Super Disk.

I need the user to choose some options some variables.

Just below a option line there has to be a
command which is neither title
neither option.

Once every option is read (till next title or till end of file)
the options are presented (in a menu):

2nd hard disk
3rd hard disk
4th hard disk

and once one of them is selected the lines which are
below the selected option and the next one are
executed.

In my example when we choose 2nd hard disk
the line:

swapped_hd_value=(hd1)
is executed.


So I am going to write you a hipotetical grub2 menu.lst
grub2.cfg you call it now?
with the option idea and you tell me
if you have already developed something similar
or if you're planning to do it.


# Default values of swapped disks and devices to boot

swapped_hd=2nd hard disk
swapped_hd_value=(hd1)
boot_dev=(fd0)

# grub_title is the variable for showing the grub title (in place of free 
mem and grub version)
grub_title=Swap 1st hard disk with $swapped_hd and boot $boot_dev

title Select Swapped hard disk
option 2nd hard disk
swapped_hd=2nd hard disk
swapped_hd_value=(hd1)
option 3rd hard disk
swapped_hd=3rd hard disk
swapped_hd_value=(hd2)
option 4th hard disk
swapped_hd_value=(hd3)
swapped_hd=4th hard disk

title Select device to boot
option 1st partition 2nd hard disk
boot_dev=(hd1,0)
option floppy
boot_dev=(fd0)
option cdrom
boot_dev=(cd)

title Go!
map (hd0) $swap_hd_value
map $swap_hd_value (hd0)
rootnoverify $boot_dev
boot




That's all folks!

adrian15



