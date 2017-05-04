Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1d6JC1-0000MF-Dq
	for mharc-grub-devel@gnu.org; Thu, 04 May 2017 12:01:25 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43140)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1d6JBz-0000KX-H2
	for grub-devel@gnu.org; Thu, 04 May 2017 12:01:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1d6JBw-000428-GH
	for grub-devel@gnu.org; Thu, 04 May 2017 12:01:23 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:44249)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1d6JBv-0003sq-Te
	for grub-devel@gnu.org; Thu, 04 May 2017 12:01:20 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1781078AbdEDQAu (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 4 May 2017 18:00:50 +0200
Date: Thu, 4 May 2017 18:00:50 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: fu.wei@linaro.org
Cc: dkiper@net-space.pl, grub-devel@gnu.org, arvidjaar@gmail.com,
	phcoder@gmail.com, linaro-uefi@lists.linaro.org,
	Ian.Campbell@citrix.com, julien.grall@arm.com,
	xen-devel@lists.xensource.com, jcm@redhat.com,
	leif.lindholm@linaro.org, sstabellini@kernel.org
Subject: Re: [PATCH v7 0/3] arm64, xen: add xen_boot support into grup-mkconfig
Message-ID: <20170504160050.GA9401@router-fw-old.local.net-space.pl>
References: <20170502070627.11389-1-fu.wei@linaro.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20170502070627.11389-1-fu.wei@linaro.org>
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
X-List-Received-Date: Thu, 04 May 2017 16:01:24 -0000

Hey,

On Tue, May 02, 2017 at 03:06:24PM +0800, fu.wei@linaro.org wrote:
> From: Fu Wei <fu.wei@linaro.org>
>
> This patchset add xen_boot support into grup-mkconfig for
> generating xen boot entrances automatically
>
> Also update the docs/grub.texi for new xen_boot commands.

Slowly recovering after long weekend in Poland.
I will take a look at this probably next week.

Daniel

