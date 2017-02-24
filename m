Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1chJbW-0000VC-HD
	for mharc-grub-devel@gnu.org; Fri, 24 Feb 2017 12:24:26 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60540)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <93sam@debian.org>) id 1chJbU-0000U3-Ue
	for grub-devel@gnu.org; Fri, 24 Feb 2017 12:24:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <93sam@debian.org>) id 1chJbS-0004OT-5T
	for grub-devel@gnu.org; Fri, 24 Feb 2017 12:24:24 -0500
Received: from cheddar.halon.org.uk ([93.93.131.118]:56543)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <93sam@debian.org>) id 1chJbR-0004Mr-Uw
	for grub-devel@gnu.org; Fri, 24 Feb 2017 12:24:22 -0500
Received: from bsmtp by cheddar.halon.org.uk with local-bsmtp (Exim 4.84_2)
	(envelope-from <93sam@debian.org>)
	id 1chJbH-0007Q1-0M; Fri, 24 Feb 2017 17:24:11 +0000
Received: from steve by tack.local with local (Exim 4.84_2)
	(envelope-from <93sam@debian.org>)
	id 1chJap-0000X2-17; Fri, 24 Feb 2017 17:23:43 +0000
Date: Fri, 24 Feb 2017 17:23:38 +0000
From: Steve McIntyre <93sam@debian.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Leif Lindholm <leif.lindholm@linaro.org>
Subject: Re: [PATCH] Make grub-install check for errors from efibootmgr
Message-ID: <20170224172327.GC3398@einval.com>
References: <1485803091-13678-1-git-send-email-93sam@debian.org>
	<86064712-98a6-0d06-4c53-b7889c3c3d26@gmail.com>
	<20170211151216.GT16034@bivouac.eciton.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20170211151216.GT16034@bivouac.eciton.net>
X-attached: none
User-Agent: Mutt/1.5.23 (2014-03-12)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 93.93.131.118
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 24 Feb 2017 17:24:25 -0000

Hi folks,

It would be nice to see this clear bug fixed for the upcoming release
- any chance of getting it reviewed please?

-- 
Steve McIntyre, Cambridge, UK.                                steve@einval.com
You raise the blade, you make the change... You re-arrange me 'til I'm sane...


