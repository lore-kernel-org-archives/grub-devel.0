Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K5jTY-00042H-Mz
	for mharc-grub-devel@gnu.org; Mon, 09 Jun 2008 11:40:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K5jTX-000429-Q9
	for grub-devel@gnu.org; Mon, 09 Jun 2008 11:40:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K5jTV-00041c-5l
	for grub-devel@gnu.org; Mon, 09 Jun 2008 11:40:02 -0400
Received: from [199.232.76.173] (port=37493 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K5jTV-00041Y-2M
	for grub-devel@gnu.org; Mon, 09 Jun 2008 11:40:01 -0400
Received: from lvps87-230-0-242.dedicated.hosteurope.de ([87.230.0.242]:57299)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <mike@it-loops.com>) id 1K5jTU-00010O-E3
	for grub-devel@gnu.org; Mon, 09 Jun 2008 11:40:00 -0400
Received: (qmail 22916 invoked from network); 9 Jun 2008 17:39:57 +0200
Received: from 88-117-13-7.adsl.highway.telekom.at (HELO trillian.comsick.at)
	(88.117.13.7) by lvps87-230-0-242.dedicated.hosteurope.de with SMTP;
	9 Jun 2008 17:39:57 +0200
Message-Id: <FAE63F05-20CA-42DA-93A7-039435A67800@it-loops.com>
From: Guntsche Michael <mike@it-loops.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed; delsp=yes
Content-Transfer-Encoding: 7bit
Mime-Version: 1.0 (Apple Message framework v924)
Date: Mon, 9 Jun 2008 17:39:55 +0200
X-Mailer: Apple Mail (2.924)
X-detected-kernel: by monty-python.gnu.org: Linux 2.4-2.6
Subject: Latest LVM/RAID patch in CVS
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
X-List-Received-Date: Mon, 09 Jun 2008 15:40:04 -0000

Hi,

Looking at the latest change in CVS

2008-06-08  Robert Millan  <rmh@aybabtu.com>

   * util/i386/pc/grub-setup.c (main): If install drive is an LVM,
   don't append the RAID prefix afterwards.
   Reported by Clint Adams.


I noticed that this might cause problems with LVM on RAID setups.
If you have LVM on a RAID "setup" needs to be called for every disk  
that is part of the RAID.
Now in this case, setup is only called once and not for every disk. I  
haven't looked if setup takes care of this situation itself but I  
doubt that.
If you look in the archives you find emails dating back to April that  
already took care of this problem. I wonder what happened to these  
changes.

http://lists.gnu.org/archive/html/grub-devel/2008-04/msg00052.html

Right now I am running a simple Boot on RAID setup so I do not have a  
problem here.

Kind regards,
Michael




