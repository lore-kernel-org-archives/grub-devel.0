Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ew6EY-0007hz-O2
	for mharc-grub-devel@gnu.org; Wed, 14 Mar 2018 09:14:22 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60737)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <samuel.thibault@ens-lyon.org>) id 1ew6ES-0007hL-Dp
	for grub-devel@gnu.org; Wed, 14 Mar 2018 09:14:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <samuel.thibault@ens-lyon.org>) id 1ew6ER-00025Q-Kf
	for grub-devel@gnu.org; Wed, 14 Mar 2018 09:14:16 -0400
Received: from hera.aquilenet.fr ([185.233.100.1]:48000)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <samuel.thibault@ens-lyon.org>)
	id 1ew6ER-00025D-EW
	for grub-devel@gnu.org; Wed, 14 Mar 2018 09:14:15 -0400
Received: from localhost (localhost [127.0.0.1])
	by hera.aquilenet.fr (Postfix) with ESMTP id 8EA12129F2
	for <grub-devel@gnu.org>; Wed, 14 Mar 2018 14:14:14 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at aquilenet.fr
Received: from hera.aquilenet.fr ([127.0.0.1])
	by localhost (hera.aquilenet.fr [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id hh59ejz6_AHh for <grub-devel@gnu.org>;
	Wed, 14 Mar 2018 14:14:14 +0100 (CET)
Received: from var.youpi.perso.aquilenet.fr (dhcp-13-158.lip.ens-lyon.fr
	[140.77.13.158])
	by hera.aquilenet.fr (Postfix) with ESMTPSA id 05C39129EF
	for <grub-devel@gnu.org>; Wed, 14 Mar 2018 14:14:14 +0100 (CET)
Received: from samy by var.youpi.perso.aquilenet.fr with local (Exim 4.90_1)
	(envelope-from <samuel.thibault@ens-lyon.org>) id 1ew6EP-0005St-Q3
	for grub-devel@gnu.org; Wed, 14 Mar 2018 14:14:13 +0100
Date: Wed, 14 Mar 2018 14:14:13 +0100
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] os-prober: Fix translating device to mach format
Message-ID: <20180314131413.di6vocjw74ihgdxg@var.youpi.perso.aquilenet.fr>
References: <20180311205820.6314-1-samuel.thibault@ens-lyon.org>
	<20180314125851.GB21143@router-fw-old.local.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180314125851.GB21143@router-fw-old.local.net-space.pl>
Organization: I am not organized
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 185.233.100.1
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
X-List-Received-Date: Wed, 14 Mar 2018 13:14:22 -0000

Hello,

Daniel Kiper, on mer. 14 mars 2018 13:58:51 +0100, wrote:
> On Sun, Mar 11, 2018 at 09:58:20PM +0100, Samuel Thibault wrote:
> > "hostdisk//dev/sda,msdos1", i.e. not something we can translate.  We can
> 
> Are you sure that this happens upstream?

It happens with plain build from git yes.

> On which arch?

Linux x86, simply

> Could you provide more details in the commit message?

Done so in v2.

Samuel

