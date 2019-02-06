Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1grLYO-0001Ew-10
	for mharc-grub-devel@gnu.org; Wed, 06 Feb 2019 06:39:44 -0500
Received: from eggs.gnu.org ([209.51.188.92]:57897)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1grLYL-0001EW-10
	for grub-devel@gnu.org; Wed, 06 Feb 2019 06:39:41 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1grLYJ-000294-9H
	for grub-devel@gnu.org; Wed, 06 Feb 2019 06:39:40 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:45117)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1grLYF-00026t-7V
	for grub-devel@gnu.org; Wed, 06 Feb 2019 06:39:38 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:40044 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1889381AbfBFLjb (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 6 Feb 2019 12:39:31 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Wed, 6 Feb 2019 12:39:28 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Richard Laager <rlaager@wiktel.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] ZFS: Ignore replacing-* devices
Message-ID: <20190206113928.ivp4yrdhtq7i6cdq@tomti.i.net-space.pl>
References: <a0f61bdb-dd0f-9153-8436-de7c4f7e0f4a@wiktel.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a0f61bdb-dd0f-9153-8436-de7c4f7e0f4a@wiktel.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Wed, 06 Feb 2019 11:39:42 -0000

On Sat, Feb 02, 2019 at 05:06:39PM -0600, Richard Laager wrote:
> I submitted this patch to Ubuntu some time ago, but apparently never
> submitted it directly to the GRUB project.
>
> I have copied the information from my Ubuntu bug report (including
> attachments) into this email. If you wish to see the original bug
> report, it is available here:
> https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/1639209:
>
> Replace a drive in a pool.
> zpool replace grape1 sdg1 sdf1
>
> Note that this creates a replacing-0 line in the zpool status output:
>
> root@grape:~# zpool status
>   pool: grape1
>  state: ONLINE
> status: One or more devices is currently being resilvered. The pool will
>  continue to function, possibly in a degraded state.
> action: Wait for the resilver to complete.
>   scan: resilver in progress since Fri Nov 4 04:58:55 2016
>     37.4G scanned out of 4.06T at 17.6M/s, 66h42m to go
>     5.26G resilvered, 0.90% done
> config:
>
>  NAME STATE READ WRITE CKSUM
>  grape1 ONLINE 0 0 0
>    raidz3-0 ONLINE 0 0 0
>      replacing-0 ONLINE 0 0 0
>        sdg1 ONLINE 0 0 0
>        sdf1 ONLINE 0 0 0 (resilvering)
>      sdd1 ONLINE 0 0 0
>      sdc1 ONLINE 0 0 0
>      sdb1 ONLINE 0 0 0
>      sdh1 ONLINE 0 0 0
>      sde1 ONLINE 0 0 0
>      sda1 ONLINE 0 0 0
>
> errors: No known data errors
>
> Then try to install GRUB to that drive:
>
> root@grape:~# grub-install /dev/sdf
> Installing for i386-pc platform.
> grub-install: error: failed to get canonical path of `/dev/replacing-0'.
>
> The attached patch fixes this.
>
> Unfortunately, then I get this:
>
> root@grape:~# grub-install /dev/sdf
> Installing for i386-pc platform.
> grub-install: error: unknown filesystem.

So, AIUI this patch does not solve the problem or just does it partially.
Should not we update the docs instead and say that grub-install should
be called when resilvering is finished?

> Once the resilver completed, I was able to grub-install successfully.
> Looking at the grub-install debug output, it seems that GRUB looks
> primarily at the first device. I have a hunch that my patch would fix
> the case where the first device is not the one being resilvered. But we
> still need to fix the case where the first device is being resilvered.

I have a feeling that I do not understand last two sentences.

Daniel

