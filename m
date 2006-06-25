Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FuU2n-00041h-MP
	for mharc-grub-devel@gnu.org; Sun, 25 Jun 2006 08:48:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FuU2m-00041U-3a
	for grub-devel@gnu.org; Sun, 25 Jun 2006 08:48:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FuU2k-00041E-0x
	for grub-devel@gnu.org; Sun, 25 Jun 2006 08:48:51 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FuU2j-000418-UF
	for grub-devel@gnu.org; Sun, 25 Jun 2006 08:48:49 -0400
Received: from [217.72.192.243] (helo=fmmailgate05.web.de)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FuUEO-0005Tb-5m
	for grub-devel@gnu.org; Sun, 25 Jun 2006 09:00:52 -0400
Reveived: from web.de by fmmailgate05.web.de (Postfix) with SMTP id 5CE941FFAB
	for <grub-devel@gnu.org>; Sun, 25 Jun 2006 14:48:48 +0200 (CEST)
Received: from [80.133.191.147] by freemailng0601.web.de with HTTP;
	Sun, 25 Jun 2006 14:48:48 +0200
Date: Sun, 25 Jun 2006 14:48:48 +0200
Message-Id: <622834765@web.de>
MIME-Version: 1.0
From: Christian Demmer <cdemmer@web.de>
To: grub-devel@gnu.org
Precedence: fm-user
Organization: http://freemail.web.de/
Content-Type: text/plain; charset=iso-8859-15
Content-Transfer-Encoding: 7bit
Subject: initrd in menu and command line
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 25 Jun 2006 12:48:52 -0000

Hi,

I have the same problem as mentioned earlier regarding initrd:

If I place initrd in the grub.cfg file, it will not be loaded. Using the command line, I can easily boot my system:

Athlon XP with 1 GB memory booting of the first IDE drive, /dev/hda1 aka. hd0,0 is grub's root and linux /boot, /dev/hda2 aka. hd0,1 is linux root

My grub.cfg:

set timeout=3
set default

menuentry "Linux" {
linux /vmlinuz quiet root=/dev/hda2
initrd /initrd 
}

I tried to use the mem= option discussed in an earlier thread, but couldn't find any docs about it ...

Any suggestions?

Bye,

Christian

P.S.: I am only a user of grub2 ... and have very limited coding knowledge .. however I use a EPOX board with SATA which does not work with legcy grub ....
______________________________________________________________
Verschicken Sie romantische, coole und witzige Bilder per SMS!
Jetzt bei WEB.DE FreeMail: http://f.web.de/?mc=021193



