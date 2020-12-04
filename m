Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1klAoG-0002SB-Nk
	for mharc-grub-devel@gnu.org; Fri, 04 Dec 2020 08:07:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:35254)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1klAoE-0002Rw-KV
 for grub-devel@gnu.org; Fri, 04 Dec 2020 08:07:38 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:40011)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1klAoA-0002ei-6n
 for grub-devel@gnu.org; Fri, 04 Dec 2020 08:07:38 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:45666 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2086445AbgLDNH0 (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 4 Dec 2020 14:07:26 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 4 Dec 2020 14:07:24 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Patrick Steinhardt <ps@pks.im>
Subject: Re: [PATCH v6 10/12] mips: Enable __clzdi2()
Message-ID: <20201204130724.rvtcjvq7bppplbfs@tomti.i.net-space.pl>
References: <cover.1604723348.git.development@efficientek.com>
 <cover.1606467382.git.development@efficientek.com>
 <d71d26701edbceb522c53042a34cccbdabec5113.1606467382.git.development@efficientek.com>
 <20201203140014.2grzydt2ml22fk45@tomti.i.net-space.pl>
 <20201203095840.36b18e17@crass-HP-ZBook-15-G2>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20201203095840.36b18e17@crass-HP-ZBook-15-G2>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 04 Dec 2020 13:07:38 -0000

On Thu, Dec 03, 2020 at 09:58:40AM -0600, Glenn Washburn wrote:
> On Thu, 3 Dec 2020 15:00:14 +0100
> Daniel Kiper <dkiper@net-space.pl> wrote:
>
> > On Fri, Nov 27, 2020 at 03:03:42AM -0600, Glenn Washburn wrote:
> > > This patch is similiar to commit 9dab2f51e (sparc: Enable
> > > __clzsi2() and __clzdi2()) but for MIPS target and __clzdi2 only,
> > > __clzsi2 was already enabled.
> > >
> > > Signed-off-by: Daniel Kiper <dkiper@net-space.pl>
> >
> > This should be replaced with:
> >
> >   Suggested-by: Daniel Kiper <daniel.kiper@oracle.com>
> >   Signed-off-by: Glenn Washburn <development@efficientek.com>
> >
> > In general if somebody suggests you something and you use they idea
> > then you should use Suggested-by instead of SOB.
> >
> > Anyway, I can fix it before committing the patch if you are OK with me
> > adding your SOB.
>
> Sure, I'm fine with you adding my SOB. I don't know if you're not
> taking finished patches that come after unfinished patches, so I was
> just going to fix and include in my next iteration.  If you're ready to
> take these patches, then go ahead and I'll have less patches in the v7
> series.

Usually I try to take the patches which got my RB. I am going to take
your patches together with many others next week. If you want to repost
v7 before that go ahead. Just add my RB to the patches which got one.

Daniel

