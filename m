Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1BbpGc-0000UZ-Sa
	for mharc-grub-devel@gnu.org; Sat, 19 Jun 2004 19:28:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1BbpGb-0000T7-E4
	for grub-devel@gnu.org; Sat, 19 Jun 2004 19:28:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1BbpGY-0000Sl-OJ
	for grub-devel@gnu.org; Sat, 19 Jun 2004 19:28:57 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1BbpGY-0000Sb-Mh
	for grub-devel@gnu.org; Sat, 19 Jun 2004 19:28:54 -0400
Received: from [212.186.54.30] (helo=blue.net.co.at)
	by monty-python.gnu.org with esmtp (TLSv1:DES-CBC3-SHA:168)
	(Exim 4.34) id 1BbpF6-00059t-L8
	for grub-devel@gnu.org; Sat, 19 Jun 2004 19:27:25 -0400
Received: (qmail 12589 invoked from network); 19 Jun 2004 23:27:19 -0000
Received: from localhost (HELO www.net.co.at) (127.0.0.1)
	by localhost with SMTP; 19 Jun 2004 23:27:19 -0000
Received: from red.lan ([192.168.0.11])
	(SquirrelMail authenticated user wilhelm.moser@demos.at)
	by www.net.co.at with HTTP; Sun, 20 Jun 2004 01:27:19 +0200 (CEST)
Message-ID: <1705.192.168.0.11.1087687639.squirrel@www.net.co.at>
Date: Sun, 20 Jun 2004 01:27:19 +0200 (CEST)
From: "MOSER, Wilhelm" <wilhelm.moser@demos.at>
To: grub-devel@gnu.org
User-Agent: SquirrelMail/1.4.2-1.qvcs.1
MIME-Version: 1.0
Content-Type: text/plain;charset=iso-8859-1
Content-Transfer-Encoding: 8bit
X-Priority: 3
Importance: Normal
Subject: Grub menu.1st - Feature request
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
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
X-List-Received-Date: Sat, 19 Jun 2004 23:28:57 -0000

Hello,

maybe I miss some information. I use Grub 0.93 (as it is patched for
splashimages - debian)

I use pxegrub and think I am nearly through with config. BUT there is one
feature I darely miss:

GRUB Start....
...
dhcp...
YES I have a mac address....
tftp... OK got it.
# mymac (best) myhostname, myip (not so good)
load configfile (nd)/boot/somedir/mymac/menu.1st
failed?
ok let us use (nd)/boot/menu.1st instead
...

Yes - there is a work around using pxelinux and load Grub from there somehow
but this is not really homed in - isn't it.

Thank you for comments...

willi moser


p.s:
Besides the lack of CD support - consider the same procedure as the bios
uses.
Try Grub config, if it fails boot as configured with the bios (usually
floppy,cdrom,hd0, - other devices including usb...


