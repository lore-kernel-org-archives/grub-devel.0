Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JUTTP-0005R9-JM
	for mharc-grub-devel@gnu.org; Wed, 27 Feb 2008 16:05:55 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JUTTN-0005Qj-6S
	for grub-devel@gnu.org; Wed, 27 Feb 2008 16:05:53 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JUTTL-0005QK-Jd
	for grub-devel@gnu.org; Wed, 27 Feb 2008 16:05:52 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JUTTL-0005QH-Fs
	for grub-devel@gnu.org; Wed, 27 Feb 2008 16:05:51 -0500
Received: from smtp8-g19.free.fr ([212.27.42.65])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fpiat@bigfoot.com>) id 1JUTTL-0007sF-6s
	for grub-devel@gnu.org; Wed, 27 Feb 2008 16:05:51 -0500
Received: from smtp8-g19.free.fr (localhost [127.0.0.1])
	by smtp8-g19.free.fr (Postfix) with ESMTP id 2304517F559;
	Wed, 27 Feb 2008 22:02:49 +0100 (CET)
Received: from [192.168.0.20] (klabs.be [82.224.65.140])
	by smtp8-g19.free.fr (Postfix) with ESMTP id B9B2A17F510;
	Wed, 27 Feb 2008 22:02:46 +0100 (CET)
From: Franklin PIAT <fpiat@bigfoot.com>
To: Robert Millan <rmh@aybabtu.com>, GRUB Dev Mailing List <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="=-N8sASvNnWBpF2vly2CzT"
Date: Wed, 27 Feb 2008 22:02:46 +0100
Message-Id: <1204146166.4950.7.camel@solid.paris.klabs.be>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.3 
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Cc: 
Subject: Commented /etc/default/grub [for Debian, and others]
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
X-List-Received-Date: Wed, 27 Feb 2008 21:05:53 -0000


--=-N8sASvNnWBpF2vly2CzT
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hello,

I've attached a commented /etc/default/grub file for Debian.

I post it here as it can be useful for other distros too.

Franklin

P.S. Of course, it's licensed under GPL.

--=-N8sASvNnWBpF2vly2CzT
Content-Disposition: attachment; filename=etc_default_grub
Content-Type: text/plain; name=etc_default_grub; charset=UTF-8
Content-Transfer-Encoding: 7bit

# This file is sourced by update-grub, and its variables are propagated
# to its children in /etc/grub.d/

# Menu entry to be booted on timeout
GRUB_DEFAULT=0

# Menu timeout ( -1 to wait forever )
GRUB_TIMEOUT=5

# Distributor's name (for labels of menu entries)
GRUB_DISTRIBUTOR=Debian

# Parameters to be appended to Linux menu-entries.
#GRUB_CMDLINE_LINUX=

# Force Grub terminal mode. "console" disable graphic
# mode. (read the manual before using "serial")
#GRUB_TERMINAL=console


--=-N8sASvNnWBpF2vly2CzT--



