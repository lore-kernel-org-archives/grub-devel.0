Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dxfhh-0003Tv-V1
	for mharc-grub-devel@gnu.org; Thu, 28 Sep 2017 16:46:41 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55284)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1dxfhf-0003RZ-CG
	for grub-devel@gnu.org; Thu, 28 Sep 2017 16:46:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1dxfhb-0000QJ-EL
	for grub-devel@gnu.org; Thu, 28 Sep 2017 16:46:39 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:45006)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1dxfhb-0000OB-2t
	for grub-devel@gnu.org; Thu, 28 Sep 2017 16:46:35 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1808796AbdI1Uqb (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 28 Sep 2017 22:46:31 +0200
Date: Thu, 28 Sep 2017 22:46:31 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: glaubitz@physik.fu-berlin.de
Cc: grub-devel@gnu.org, debian-sparc@lists.debian.org
Subject: Re: State of the SPARC patches for GRUB
Message-ID: <20170928204631.GA7201@router-fw-old.local.net-space.pl>
References: <86437299-ef04-916e-01f6-9e95299768ca@physik.fu-berlin.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <86437299-ef04-916e-01f6-9e95299768ca@physik.fu-berlin.de>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 185.15.1.105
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
X-List-Received-Date: Thu, 28 Sep 2017 20:46:40 -0000

Hi Adrian,

On Thu, Sep 28, 2017 at 10:25:54AM +0200, John Paul Adrian Glaubitz wrote:
> Hi!
>
> Last year, Eric Snowberg from Oracle posted a number of patches [1] to
> improve SPARC support in GRUB. Unfortunately, most of the patches have
> not been merged as of today, so that users on SPARC are still stuck on
> SILO which is old and effectively unmaintained and lacks many of the
> convenience features of GRUB.
>
> Can anyone tell me what is currently preventing the patches from being
> merged? Eric is maintaining an external git repository [2] where he
> keeps rebasing the patches, so it shouldn't be too much of a problem to
> get the patches merged.
>
> We have already tested the patches in Debian in unofficial builds of
> the GRUB package and GRUB works as expected on modern SPARC machines.
>
> Would be great if we could finally get rid of SILO in Debian.

If you are OK with rebasing and reposting relevant patches then
I am OK with reviewing them. Though please do not assume that I/we
will apply all/some of them at the first stab. Anyway, please do
not forget to CC me.

Thanks,

Daniel

