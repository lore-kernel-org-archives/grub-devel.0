Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JBeAJ-0007l6-Uw
	for mharc-grub-devel@gnu.org; Sun, 06 Jan 2008 17:40:23 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JBeAG-0007iY-P1
	for grub-devel@gnu.org; Sun, 06 Jan 2008 17:40:21 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JBeAE-0007gb-6n
	for grub-devel@gnu.org; Sun, 06 Jan 2008 17:40:18 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JBeAD-0007gM-AL
	for grub-devel@gnu.org; Sun, 06 Jan 2008 17:40:17 -0500
Received: from bay0-omc1-s2.bay0.hotmail.com ([65.54.246.74])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <rog_per@hotmail.com>) id 1JBeAD-0000go-9H
	for grub-devel@gnu.org; Sun, 06 Jan 2008 17:40:17 -0500
Received: from BAY114-W28 ([65.54.169.128]) by bay0-omc1-s2.bay0.hotmail.com
	with Microsoft SMTPSVC(6.0.3790.3959); 
	Sun, 6 Jan 2008 14:40:15 -0800
Message-ID: <BAY114-W28CEF96F3A359CBB4BE1158D4E0@phx.gbl>
X-Originating-IP: [80.216.161.68]
From: roger p <rog_per@hotmail.com>
To: <grub-devel@gnu.org>
Date: Sun, 6 Jan 2008 23:40:15 +0100
Importance: Normal
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-OriginalArrivalTime: 06 Jan 2008 22:40:15.0454 (UTC)
	FILETIME=[1B2177E0:01C850B5]
X-detected-kernel: by monty-python.gnu.org: Windows 2000 SP4, XP SP1+
Subject: Problems with GRUB + LVM + RAID-6 in Fedora Core 8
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
X-List-Received-Date: Sun, 06 Jan 2008 22:40:22 -0000


I have installed Fedora Core 8 in a machine with 4 disks each 200 GBytes; s=
da, sdb, sdc, sdd

the partitioning is the following:

md0: /boot     (Raid-0 (2 disks + 2 spare disks))
md1: /            (RAID-6, (4 disks) + LVM)
- the LVM has logical volumes:
  - / for the linux (00)
  - /home the rest (02)
  - swap (01)

When I now start the server it stops without any GRUB menu coming up, the e=
rror message "GRUB hard disk error" is displayed.

When I start through the linux rescue it works fine. It reads the hard disk=
 and no problem when I do the chroot /mnt/sysimage

What is the problem? It seems that the hard disk ctructure can not be read =
by GRUB.

What to do?

CK
_________________________________________________________________
Spara, redigera och organisera dina foton enkelt med Photo Gallery!
http://get.live.com/photogallery/overview=


