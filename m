Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Nzsf6-0005Pg-OI
	for mharc-grub-devel@gnu.org; Thu, 08 Apr 2010 10:24:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Nzsf3-0005Oi-28
	for grub-devel@gnu.org; Thu, 08 Apr 2010 10:24:49 -0400
Received: from [140.186.70.92] (port=59719 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Nzsf1-0005Ny-M1
	for grub-devel@gnu.org; Thu, 08 Apr 2010 10:24:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <jelledejong@powercraft.nl>) id 1Nzsey-0005vF-Ou
	for grub-devel@gnu.org; Thu, 08 Apr 2010 10:24:47 -0400
Received: from relay01.cambriumhosting.nl ([217.19.16.173]:54347)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <jelledejong@powercraft.nl>) id 1Nzsey-0005ua-KT
	for grub-devel@gnu.org; Thu, 08 Apr 2010 10:24:44 -0400
Received: from relay01.cambriumhosting.nl (localhost [127.0.0.1])
	by relay01.cambriumhosting.nl (Postfix) with ESMTP id 026DB60002DC
	for <grub-devel@gnu.org>; Thu,  8 Apr 2010 16:24:40 +0200 (CEST)
Received: from ashley.powercraft.nl (84-245-3-195.dsl.cambrium.nl
	[84.245.3.195])
	by relay01.cambriumhosting.nl (Postfix) with ESMTP id E619560002DA
	for <grub-devel@gnu.org>; Thu,  8 Apr 2010 16:24:39 +0200 (CEST)
Received: from [192.168.1.210] (unknown [192.168.1.210])
	by ashley.powercraft.nl (Postfix) with ESMTPSA id B3BE8215A00A
	for <grub-devel@gnu.org>; Thu,  8 Apr 2010 16:24:39 +0200 (CEST)
Message-ID: <4BBDE727.4060609@powercraft.nl>
Date: Thu, 08 Apr 2010 16:24:39 +0200
From: Jelle de Jong <jelledejong@powercraft.nl>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US;
	rv:1.9.1.9) Gecko/20100405 Icedove/3.0.4
MIME-Version: 1.0
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-Virus-Scanned: by ClamAV (clamav.cambrium.nl) at relay.cambriumhosting.nl
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: grub 1.98-1 mdadm lvm ext4 error: no mapping exists
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 08 Apr 2010 14:24:49 -0000

Hello everybody,

I read some mails in the grub-devel and debian-bugs mailing list
archives but did not find a solution. Most stuff I read was about
issues in November 2009, but it is now April 2010 so I don't know what
I am doing wrong.

# update-grub
Generating grub.cfg ...
/usr/sbin/grub-probe: error: no mapping exists for `lvm0-vol-root'.

# cat /etc/default/grub
http://debian.pastebin.com/QzDjub0P

# grub-probe --version
grub-probe (GRUB) 1.98-1

# mdadm -Q --detail /dev/md1
Version : 01.01
http://debian.pastebin.com/ys4yey1A

# grub-install --debug /dev/md0
http://debian.pastebin.com/pi3GbEFz

# blkid /dev/lvm0-vol/*
http://debian.pastebin.com/GQxfjEhN

# grub-install --modules=raid,mdraid,lvm,ext2 --recheck --debug
--root-directory=/ '(hd1)'
http://debian.pastebin.com/he37JyvD

How can I get a working grub to be installed on my system?

I hope somebody can help me out? I am hanging on this issue to get a
new system ready.

Thanks in advance,

Best regards,

Jelle de Jong


