Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EExUd-00042x-LK
	for mharc-grub-devel@gnu.org; Mon, 12 Sep 2005 19:13:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EExUa-00041d-Qq
	for grub-devel@gnu.org; Mon, 12 Sep 2005 19:13:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EExUZ-000415-LL
	for grub-devel@gnu.org; Mon, 12 Sep 2005 19:13:39 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EExSY-00031h-7P
	for grub-devel@gnu.org; Mon, 12 Sep 2005 19:11:34 -0400
Received: from [83.84.143.91] (helo=localhost.localdomain)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1EExM0-0004on-P2
	for grub-devel@gnu.org; Mon, 12 Sep 2005 19:04:49 -0400
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by localhost.localdomain (8.13.1/8.13.1) with ESMTP id j8CN3uju023745
	for <grub-devel@gnu.org>; Tue, 13 Sep 2005 01:03:56 +0200
Received: (from jans2@localhost)
	by localhost.localdomain (8.13.1/8.13.1/Submit) id j8CN3ueP023744
	for grub-devel@gnu.org; Tue, 13 Sep 2005 01:03:56 +0200
X-Authentication-Warning: localhost.localdomain: jans2 set sender to
	burley@zonnet.nl using -f
From: Henk Jansen <burley@zonnet.nl>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="=-QjTluUF5XALpcWgH4IlG"
Date: Tue, 13 Sep 2005 01:03:56 +0200
Message-Id: <1126566236.14350.44.camel@localhost.localdomain>
Mime-Version: 1.0
X-Mailer: Evolution 2.0.4 (2.0.4-4) 
Subject: grub-install problem (grub2)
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
X-List-Received-Date: Mon, 12 Sep 2005 23:13:41 -0000


--=-QjTluUF5XALpcWgH4IlG
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Some help dearly needed! I'm having problems setting up a dual-boot
configuration (XP & FC4) on my laptop (Thinkpad R52). XP preinstalled,
NTLDR in MBR (which I believe one should leave it there
nowadays...). /dev/sda1 (NTFS), /dev/sda2 (FAT), /dev/sda3
(ext3; /boot), /dev/sda4 (ext3; /). I have compiled the latest (today)
grub2 source from the cvs trunk. I'm using the Knoppix live CD to setup
the dual-boot configuration; /dev/sda3 is mounted
under /ramdisk/home/knoppix/boot. However when I run

./grub-install ---root-directory=/ramdisk/home/knoppix /dev/sda

or (with partition number)

./grub-install ---root-directory=/ramdisk/home/knoppix /dev/sda3

the response is:

cannot find a GRUB device for /ramdisk/home/knoppix/boot/grub.
./grub-install: line 213: unexpected EOF while looking for matching ``'
./grub-install: line 237: syntax error: unexpected end of file

Anyone an idea what's going wrong? Thanks.

--Burley

--=-QjTluUF5XALpcWgH4IlG
Content-Type: text/html; charset=utf-8

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 TRANSITIONAL//EN">
<HTML>
<HEAD>
  <META HTTP-EQUIV="Content-Type" CONTENT="text/html; CHARSET=UTF-8">
  <META NAME="GENERATOR" CONTENT="GtkHTML/3.3.2">
</HEAD>
<BODY>
Some help dearly needed! I'm having problems setting up a dual-boot configuration (XP &amp; FC4) on my laptop (Thinkpad R52). XP preinstalled, NTLDR in MBR (which I believe one should leave it there nowadays...). /dev/sda1 (NTFS), /dev/sda2 (FAT), /dev/sda3 (ext3; /boot), /dev/sda4 (ext3; /). I have compiled the latest (today) grub2 source from the cvs trunk. I'm using the Knoppix live CD to setup the dual-boot configuration; /dev/sda3 is mounted under /ramdisk/home/knoppix/boot. However when I run<BR>
<BR>
./grub-install ---root-directory=/ramdisk/home/knoppix /dev/sda<BR>
<BR>
or (with partition number)<BR>
<BR>
./grub-install ---root-directory=/ramdisk/home/knoppix /dev/sda3<BR>
<BR>
the response is:<BR>
<BR>
cannot find a GRUB device for /ramdisk/home/knoppix/boot/grub.<BR>
./grub-install: line 213: unexpected EOF while looking for matching ``'<BR>
./grub-install: line 237: syntax error: unexpected end of file<BR>
<BR>
Anyone an idea what's going wrong? Thanks.<BR>
<BR>
--Burley
</BODY>
</HTML>

--=-QjTluUF5XALpcWgH4IlG--


