Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1BlIMo-0001HR-2Z
	for mharc-grub-devel@gnu.org; Thu, 15 Jul 2004 22:22:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1BlIMm-0001HL-Ak
	for grub-devel@gnu.org; Thu, 15 Jul 2004 22:22:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1BlIMk-0001GL-OR
	for grub-devel@gnu.org; Thu, 15 Jul 2004 22:22:28 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1BlIMk-0001GA-Ka
	for grub-devel@gnu.org; Thu, 15 Jul 2004 22:22:26 -0400
Received: from [216.136.226.41] (helo=web20104.mail.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1BlIJj-0006hY-KG
	for grub-devel@gnu.org; Thu, 15 Jul 2004 22:19:19 -0400
Message-ID: <20040716021919.2831.qmail@web20104.mail.yahoo.com>
Received: from [202.153.38.106] by web20104.mail.yahoo.com via HTTP;
	Thu, 15 Jul 2004 19:19:19 PDT
Date: Thu, 15 Jul 2004 19:19:19 -0700 (PDT)
From: mathan gopal <mvgpal1@yahoo.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Subject: a security bug..........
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
X-List-Received-Date: Fri, 16 Jul 2004 02:22:28 -0000

Hello everyone,
               Actually i'm using grub-0.93 version.As
a matter of security,i tried to password protect my
grub.conf by adding a line password=<mypasswd> to the
kernel definition in the grub.conf file.Now i thought
everyhting is o.k.But when i rebooted my system and
pressed 'e' on the grub interface,the entire
definition of my kernel image,along with the line
password was diplayed!!!!!!!!!!!Now,anyone can read
the password and use tht passwd to pass kernel
paramaeters.
Although,there is one way to password protect the menu
itself,i feel tht it'd be better if we can protect the
password of the kernel definition from being diplayed
on the interface.

Hope someone would hav found this mistake already.
i have not worked with the updated versions of grub.
do anyone know whether this mitake was rectified in
the latest version??????????

Also i had gone thru' the source code of grub0.93.
We can modify it to rectify this mistake by modifying
the print_entries() funtion of stage2.c file.

If not,pls do the change in th GRUB 2.0.
Hope,i'll get a reply from someone regarding this. 

with regards
mathan


		
__________________________________
Do you Yahoo!?
Yahoo! Mail - 50x more storage than other providers!
http://promotions.yahoo.com/new_mail


