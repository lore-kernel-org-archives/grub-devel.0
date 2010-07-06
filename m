Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OWGS4-0001kO-7M
	for mharc-grub-devel@gnu.org; Tue, 06 Jul 2010 18:17:16 -0400
Received: from [140.186.70.92] (port=47653 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OWFuC-0006yV-Ic
	for grub-devel@gnu.org; Tue, 06 Jul 2010 17:42:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <tino.keitel@tikei.de>) id 1OWFuB-00016V-7b
	for grub-devel@gnu.org; Tue, 06 Jul 2010 17:42:16 -0400
Received: from eazy.amigager.de ([213.239.192.238]:43718)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <tino.keitel@tikei.de>) id 1OWFuB-000162-2Z
	for grub-devel@gnu.org; Tue, 06 Jul 2010 17:42:15 -0400
Received: from mac.home (port-92-206-33-36.dynamic.qsc.de [92.206.33.36])
	by eazy.amigager.de (Postfix) with ESMTPA id 301BBFA8017
	for <grub-devel@gnu.org>; Tue,  6 Jul 2010 23:42:13 +0200 (CEST)
Received: from scorpion (uid 1001) (envelope-from tino.keitel@tikei.de)
	id 1f843 by mac.home (DragonFly Mail Agent)
	Tue, 06 Jul 2010 23:42:07 +0200
Date: Tue, 6 Jul 2010 23:42:07 +0200
From: Tino Keitel <tino.keitel@tikei.de>
To: Isaac Dupree <ml@isaac.cedarswampstudios.org>
Message-ID: <20100706214207.GA6571@mac.home>
References: <20100706063751.2639.80213.reportbug@mac.home>
	<20100706085437.GF12396@riva.ucam.org>
	<4C337E39.1010408@isaac.cedarswampstudios.org>
	<20100706203608.GA15130@mac.home>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20100706203608.GA15130@mac.home>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Mailman-Approved-At: Tue, 06 Jul 2010 18:17:13 -0400
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	588208-forwarded@bugs.debian.org, Colin Watson <cjwatson@ubuntu.com>
Subject: Re: Bug#588208: grub-efi-ia32: breaks video of Mac Mini Core 2 Duo
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 06 Jul 2010 21:42:17 -0000

Hi,

just FYI, I tried again the instructions to reset the PMU, SMC and run
nvram -c, changed video resolution settings in OS X, and at the end I
got working video back. *phew*

Thanks for your help and regards,
Tino

