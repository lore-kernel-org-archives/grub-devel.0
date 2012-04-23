Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SMKDM-0001P5-Q9
	for mharc-grub-devel@gnu.org; Mon, 23 Apr 2012 10:26:04 -0400
Received: from eggs.gnu.org ([208.118.235.92]:37958)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Leo.Baltus+grub2@tech.omroep.nl>) id 1SMKDA-0001OF-VO
	for grub-devel@gnu.org; Mon, 23 Apr 2012 10:26:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Leo.Baltus+grub2@tech.omroep.nl>) id 1SMKD4-0001kp-Iz
	for grub-devel@gnu.org; Mon, 23 Apr 2012 10:25:52 -0400
Received: from out1a.mail.omroep.nl ([145.58.30.184]:36355)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Leo.Baltus+grub2@tech.omroep.nl>) id 1SMKD4-0001ki-9w
	for grub-devel@gnu.org; Mon, 23 Apr 2012 10:25:46 -0400
Received: from localhost (ou1aclean [10.10.30.156])
	by out1a.mail.omroep.nl (Postfix MTA - NPO ICT) with ESMTP id
	561E3800430; Mon, 23 Apr 2012 16:25:44 +0200 (CEST)
X-Virus-Scanned: NPO ICT
Received: from tech1a.mail.omroep.nl (tech1a.mail.omroep.nl [145.58.71.108])
	by out1a.mail.omroep.nl (Postfix MTA - NPO ICT) with ESMTP id
	3EF738000B9; Mon, 23 Apr 2012 16:25:44 +0200 (CEST)
Received: from localhost (unknown [IPv6:2a02:458:101:13:21f:29ff:fe39:5d45])
	by tech1a.mail.omroep.nl (Postfix MTA - NPO ICT) with ESMTPSA id
	2034E2015AC0; Mon, 23 Apr 2012 16:25:44 +0200 (CEST)
Date: Mon, 23 Apr 2012 16:25:44 +0200
From: Leo Baltus <Leo.Baltus+grub2@tech.omroep.nl>
To: Mads Kiilerich <mads@kiilerich.com>
Subject: Re: grub2 md-linear unsupported?
Message-ID: <20120423142543.GD31280@omroep.nl>
References: <20120423131942.GB31280@omroep.nl> <4F95607A.8070300@kiilerich.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4F95607A.8070300@kiilerich.com>
X-Disclaimer: Geregistreerd bij Kamer van Koophandel Gooi & Eemland onder nr
	32043579 Registered at the Chamber of Commerce
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 145.58.30.184
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Mon, 23 Apr 2012 14:26:03 -0000

Op 23/04/2012 om 16:00:26 +0200, schreef Mads Kiilerich:
> On 04/23/2012 03:19 PM, Leo Baltus wrote:
> >Hi,
> >
> >I just tested with grub2-1.99-13 (fedora16) on an md-device with raid-
> >level 'linear'.
> >
> >On grub2-install is says:
> 
> Exactly which full command is it that fails?

Im am working from a busybox shell, prepare my disk, mount on /mnt,
polulate it with rsync, bind mount dev on it and do

	chroot /mnt grub2-install /dev/sda
> 
> What do you have in /boot/grub2/device.map?
> 

I'm not using a device.map

> 
> >error: unsupported RAID level: -1.
> >/sbin/grub2-probe: error: no such disk.
> >Auto-detection of a filesystem of /dev/md0 failed.
> >
> >Is this really unsupported?
> >
> 

-- 
Leo Baltus, internetbeheerder                         /\
NPO ICT Internet Services                            /NPO/\
Sumatralaan 45, 1217 GP Hilversum, Filmcentrum, west \  /\/
beheer@omroep.nl, 035-6773555                         \/

