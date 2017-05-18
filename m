Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dBSc1-0005kQ-Gp
	for mharc-grub-devel@gnu.org; Thu, 18 May 2017 17:05:33 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53440)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1dBSby-0005jk-NG
	for grub-devel@gnu.org; Thu, 18 May 2017 17:05:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1dBSbv-0008Md-Iz
	for grub-devel@gnu.org; Thu, 18 May 2017 17:05:30 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:47341)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1dBSbv-0008M1-6B
	for grub-devel@gnu.org; Thu, 18 May 2017 17:05:27 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1783186AbdERVFN (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 18 May 2017 23:05:13 +0200
Date: Thu, 18 May 2017 23:05:13 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Julien Grall <julien.grall@arm.com>, fu.wei@linaro.org,
	grub-devel@gnu.org, arvidjaar@gmail.com, phcoder@gmail.com,
	linaro-uefi@lists.linaro.org, ian.campbell@docker.com,
	xen-devel@lists.xensource.com, jcm@redhat.com,
	leif.lindholm@linaro.org, sstabellini@kernel.org
Subject: Re: [PATCH v8 0/3] arm64, xen: add xen_boot support into grub-mkconfig
Message-ID: <20170518210513.GA1204@router-fw-old.local.net-space.pl>
References: <20170514074347.18787-1-fu.wei@linaro.org>
	<20170515133834.GA26883@router-fw-old.local.net-space.pl>
	<5dc7212b-a1e6-b10d-8691-e97d31a113fe@arm.com>
	<20170515134655.GA27088@router-fw-old.local.net-space.pl>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20170515134655.GA27088@router-fw-old.local.net-space.pl>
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
X-List-Received-Date: Thu, 18 May 2017 21:05:31 -0000

On Mon, May 15, 2017 at 03:46:55PM +0200, Daniel Kiper wrote:
> Hi Julien,
>
> On Mon, May 15, 2017 at 02:43:28PM +0100, Julien Grall wrote:
> > Hi Daniel,
> >
> > On 15/05/17 14:38, Daniel Kiper wrote:
> > >On Sun, May 14, 2017 at 03:43:44PM +0800, fu.wei@linaro.org wrote:
> > >>From: Fu Wei <fu.wei@linaro.org>
> > >>
> > >>This patchset add xen_boot support into grub-mkconfig for
> > >>generating xen boot entrances automatically
> > >>
> > >>Also update the docs/grub.texi for new xen_boot commands.
> > >
> > >LGTM, if there are no objections I will commit it at the end
> > >of this week or the beginning of next one.
> >
> > Thank you!
> >
> > Can you also please commit patch [1] which has been sitting on the grub
> > ML for more than a year? This is preventing to boot Xen ARM with GRUB.
> >
> > Cheers,
> >
> > [1] https://lists.gnu.org/archive/html/grub-devel/2016-02/msg00205.html
>
> Will do with this patch series.

Committed...

Daniel

