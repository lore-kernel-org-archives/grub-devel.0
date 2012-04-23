Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SMJBV-0002YT-PF
	for mharc-grub-devel@gnu.org; Mon, 23 Apr 2012 09:20:05 -0400
Received: from eggs.gnu.org ([208.118.235.92]:38778)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Leo.Baltus+grub2@tech.omroep.nl>) id 1SMJBO-00028S-5p
	for grub-devel@gnu.org; Mon, 23 Apr 2012 09:20:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Leo.Baltus+grub2@tech.omroep.nl>) id 1SMJBH-0002dF-QB
	for grub-devel@gnu.org; Mon, 23 Apr 2012 09:19:57 -0400
Received: from out1a.mail.omroep.nl ([145.58.30.184]:41993)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Leo.Baltus+grub2@tech.omroep.nl>) id 1SMJBH-0002RO-Ju
	for grub-devel@gnu.org; Mon, 23 Apr 2012 09:19:51 -0400
Received: from localhost (ou1aclean [10.10.30.156])
	by out1a.mail.omroep.nl (Postfix MTA - NPO ICT) with ESMTP id
	24AE28002FA
	for <grub-devel@gnu.org>; Mon, 23 Apr 2012 15:19:43 +0200 (CEST)
X-Virus-Scanned: NPO ICT
Received: from tech1a.mail.omroep.nl (tech1a.mail.omroep.nl
	[IPv6:2a02:458:101:71::6c])
	by out1a.mail.omroep.nl (Postfix MTA - NPO ICT) with ESMTP id
	1040D8002C8
	for <grub-devel@gnu.org>; Mon, 23 Apr 2012 15:19:43 +0200 (CEST)
Received: from localhost (unknown [IPv6:2a02:458:101:13:21f:29ff:fe39:5d45])
	by tech1a.mail.omroep.nl (Postfix MTA - NPO ICT) with ESMTPSA id
	E9DE52015AC0
	for <grub-devel@gnu.org>; Mon, 23 Apr 2012 15:19:42 +0200 (CEST)
Date: Mon, 23 Apr 2012 15:19:42 +0200
From: Leo Baltus <Leo.Baltus+grub2@tech.omroep.nl>
To: grub-devel@gnu.org
Subject: grub2 md-linear unsupported?
Message-ID: <20120423131942.GB31280@omroep.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Disclaimer: Geregistreerd bij Kamer van Koophandel Gooi & Eemland onder nr
	32043579 Registered at the Chamber of Commerce
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 145.58.30.184
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 23 Apr 2012 13:20:04 -0000

Hi,

I just tested with grub2-1.99-13 (fedora16) on an md-device with raid-
level 'linear'. 

On grub2-install is says:

error: unsupported RAID level: -1.
/sbin/grub2-probe: error: no such disk.
Auto-detection of a filesystem of /dev/md0 failed.

Is this really unsupported?

-- 
Leo Baltus, internetbeheerder                         /\
NPO ICT Internet Services                            /NPO/\
Sumatralaan 45, 1217 GP Hilversum, Filmcentrum, west \  /\/
beheer@omroep.nl, 035-6773555                         \/

