Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dAGD6-0000bH-M7
	for mharc-grub-devel@gnu.org; Mon, 15 May 2017 09:38:52 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45168)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1dAGD4-0000bA-HO
	for grub-devel@gnu.org; Mon, 15 May 2017 09:38:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1dAGD1-0006pr-DR
	for grub-devel@gnu.org; Mon, 15 May 2017 09:38:50 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:38517)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1dAGD1-0006kg-0D
	for grub-devel@gnu.org; Mon, 15 May 2017 09:38:47 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1782376AbdEONie (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 15 May 2017 15:38:34 +0200
Date: Mon, 15 May 2017 15:38:34 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: fu.wei@linaro.org
Cc: dkiper@net-space.pl, grub-devel@gnu.org, arvidjaar@gmail.com,
	phcoder@gmail.com, linaro-uefi@lists.linaro.org,
	ian.campbell@docker.com, julien.grall@arm.com,
	xen-devel@lists.xensource.com, jcm@redhat.com,
	leif.lindholm@linaro.org, sstabellini@kernel.org
Subject: Re: [PATCH v8 0/3] arm64, xen: add xen_boot support into grub-mkconfig
Message-ID: <20170515133834.GA26883@router-fw-old.local.net-space.pl>
References: <20170514074347.18787-1-fu.wei@linaro.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20170514074347.18787-1-fu.wei@linaro.org>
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
X-List-Received-Date: Mon, 15 May 2017 13:38:51 -0000

On Sun, May 14, 2017 at 03:43:44PM +0800, fu.wei@linaro.org wrote:
> From: Fu Wei <fu.wei@linaro.org>
>
> This patchset add xen_boot support into grub-mkconfig for
> generating xen boot entrances automatically
>
> Also update the docs/grub.texi for new xen_boot commands.

LGTM, if there are no objections I will commit it at the end
of this week or the beginning of next one.

Daniel

