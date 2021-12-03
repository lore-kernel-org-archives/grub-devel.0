Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mt8fK-0003lG-Pr
	for mharc-grub-devel@gnu.org; Fri, 03 Dec 2021 08:31:54 -0500
Received: from eggs.gnu.org ([209.51.188.92]:35058)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mt8fI-0003g3-5B
 for grub-devel@gnu.org; Fri, 03 Dec 2021 08:31:52 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:57284)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mt8fG-00032z-GP
 for grub-devel@gnu.org; Fri, 03 Dec 2021 08:31:51 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58496 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2119218AbhLCN3Y (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 3 Dec 2021 14:29:24 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 3 Dec 2021 14:29:21 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>,
 Patrick Steinhardt <ps@pks.im>,
 James Bottomley <James.Bottomley@HansenPartnership.com>
Subject: Re: [PATCH v3 4/4] cryptodisk: Remove unneeded found_uuid from
 cryptomount args
Message-ID: <20211203132921.d3r57q3nrtyoj5yi@tomti.i.net-space.pl>
References: <cover.1634081029.git.development@efficientek.com>
 <85470992977ad3ed88903e03f8c38b0ef9784106.1634081029.git.development@efficientek.com>
 <20211118142544.t3z3fvsrnpca5jfb@tomti.i.net-space.pl>
 <20211202005109.58be173f@crass-HP-ZBook-15-G2>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20211202005109.58be173f@crass-HP-ZBook-15-G2>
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
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 03 Dec 2021 13:31:52 -0000

On Thu, Dec 02, 2021 at 12:51:09AM -0600, Glenn Washburn wrote:
> On Thu, 18 Nov 2021 15:25:44 +0100
> Daniel Kiper <dkiper@net-space.pl> wrote:
>
> > On Tue, Oct 12, 2021 at 06:26:29PM -0500, Glenn Washburn wrote:
> > > The member found_uuid was never used by the crypto-backends, but was used to
> >
> > Ha! Could you make this patch second in this patch series? Then we could
> > avoid carrying over have_it/found_uuid cruft over succeeding patches.
>
> Sure, I was avoiding do that work, but since you've requested it, I'll
> take a stab at it. I'm thinking I'll make it the first patch though, so
> its independent from the rest of the series.

If you want it to be the first I am OK with it.

> > > determine if a crypto-backend successfully mounted a cryptodisk with a given
> > > uuid. This is not needed however, because grub_device_iterate will return 1
> > > iff grub_cryptodisk_scan_device returns 1. And grub_cryptodisk_scan_device
> >
> > s/iff/if/
>
> "iff" is short hand for "if and only if". I'll expand it.

Yeah, that would be better.

Daniel

