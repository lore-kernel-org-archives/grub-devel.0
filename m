Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lWfTt-0004gx-S5
	for mharc-grub-devel@gnu.org; Wed, 14 Apr 2021 09:22:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50222)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lWfTs-0004gQ-1p
 for grub-devel@gnu.org; Wed, 14 Apr 2021 09:22:56 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:42043)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lWfTq-0000PR-Ch
 for grub-devel@gnu.org; Wed, 14 Apr 2021 09:22:55 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34000 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2090482AbhDNNWj (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 14 Apr 2021 15:22:39 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 14 Apr 2021 15:22:35 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang via Grub-devel <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, Colin Watson <cjwatson@debian.org>,
 Glenn Washburn <development@efficientek.com>,
 Marco A Benatto <mbenatto@redhat.com>,
 Javier Martinez Canillas <javierm@redhat.com>
Subject: Re: [PATCH v2] i386-pc: build verifiers API as module
Message-ID: <20210414132235.pr3jl32qb3op2e57@tomti.i.net-space.pl>
References: <20210318113026.24963-1-mchang@suse.com>
 <20210322152000.ebheegnkkhpqa4d3@tomti.i.net-space.pl>
 <20210322161626.GN26923@riva.ucam.org>
 <20210322151906.5946fb23@crass-HP-ZBook-15-G2>
 <20210322204527.GO26923@riva.ucam.org>
 <20210323163312.xmhzcsxfqovgm27y@tomti.i.net-space.pl>
 <20210324044452.GB4620@mercury>
 <20210326170101.bjup2bcu3trlyh6v@tomti.i.net-space.pl>
 <20210412131553.xd7qejacnadm2nwn@tomti.i.net-space.pl>
 <20210413041302.GA24779@mercury>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210413041302.GA24779@mercury>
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
X-List-Received-Date: Wed, 14 Apr 2021 13:22:56 -0000

On Tue, Apr 13, 2021 at 12:13:02PM +0800, Michael Chang via Grub-devel wrote:
> On Mon, Apr 12, 2021 at 03:15:53PM +0200, Daniel Kiper wrote:
> > On Fri, Mar 26, 2021 at 06:01:01PM +0100, Daniel Kiper wrote:
> > > On Wed, Mar 24, 2021 at 12:44:52PM +0800, Michael Chang via Grub-devel wrote:
> > > > On Tue, Mar 23, 2021 at 05:33:12PM +0100, Daniel Kiper wrote:
> > > > > On Mon, Mar 22, 2021 at 08:45:27PM +0000, Colin Watson wrote:
>
> [snip]
>
> > > After some thinking it seems to me we can do this. I can take "i386-pc:
> > > build verifiers API as module", "kern/misc: Move grub_printf_fmt_check
> > > to gfxmenu" and similar patches into 2.06. I will revert after the
> > > release all the patches which adds ifdefery or make code ugly and do not
> > > benefit other platforms than i386-pc. This way you will have support for
> > > small MBR gaps in 2.06 and I will have clean code after 2.06 release.
> > >
> > > Does it work for you guys?
> >
> > Does anybody care?
>
> Could you please consider not reverting them ? For me it is worse than
> keeping them as distribution specific patch, as we will have a hard time
> to explain what's going on when we have to reintroduce them in rebasing
> to commits later to 2.06.

Colin, Michael, how long are you going to support small MBR gaps?

Daniel

