Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jJH1r-0002iL-04
	for mharc-grub-devel@gnu.org; Tue, 31 Mar 2020 09:34:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43684)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jJH1o-0002dc-Bx
 for grub-devel@gnu.org; Tue, 31 Mar 2020 09:34:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jJH1n-000338-74
 for grub-devel@gnu.org; Tue, 31 Mar 2020 09:34:04 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:44297)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jJH1m-00032T-S1
 for grub-devel@gnu.org; Tue, 31 Mar 2020 09:34:03 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:39592 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1948114AbgCaNd4 (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 31 Mar 2020 15:33:56 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 31 Mar 2020 15:33:54 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Olaf Hering <olaf@aepfle.de>, phcoder@gmail.com
Subject: Re: [PATCH v1] fix kernel cmdline corruption
Message-ID: <20200331133354.m2sys2ozuc6uxwsg@tomti.i.net-space.pl>
References: <20200318111312.21684-1-olaf@aepfle.de>
 <20200319074828.GA3325@mazu>
 <20200326213301.rkjeb3ljdlaywgmd@tomti.i.net-space.pl>
 <20200330090442.GC6065@mercury>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200330090442.GC6065@mercury>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Tue, 31 Mar 2020 13:34:05 -0000

On Mon, Mar 30, 2020 at 05:04:42PM +0800, Michael Chang wrote:
> On Thu, Mar 26, 2020 at 10:33:01PM +0100, Daniel Kiper wrote:
> > CC-ing Vladimir...
> >
> > On Thu, Mar 19, 2020 at 03:48:28PM +0800, Michael Chang wrote:
> > > Hi Olaf,
> > >
> > > The patch rang a bell to me and eventually I figured out that I had
> > > similar patch posted.
> > >
> > > https://lists.gnu.org/archive/html/grub-devel/2018-04/msg00038.html
> >
> > Yeah, it looks that it fell through the cracks...
> >
> > > In short, the issue is not only in the fix itself, but also to take care
> > > and provide a measure to avoid incompatible grub.cfg before and after
> > > the patch.
> > >
> > > To recap, there were two options provided to deal with the compatibilty
> > > issue.
> > >
> > > 1. Introduce a shell variable to disable the change, whenever anything
> > > goes wrong.
> > >
> > > 2. Use readonly feature variable similar to $feature_menuentry_id that
> > > can be used to detect capability and apply settings accordingly, thus
> > > still fulfill the requirement of one grub.cfg can work for all versions
> > > IMHO.
> > >
> > > I am in favour of #2, but still they didn't seem to have upstream's
> > > consent yet.
> >
> > Michael, please prepare a patch and CC Olaf and Vladimir on it.
>
> OK. I will do so. May I ask is it for 2.06 release material or not ? As
> the deadline is drawing very near I'd better to have confirmation first.

I want to get it fixed in 2.06. Or let's say I would like to have an
option for an user/distro/... to change current behavior if he/she/...
wants to do that. Hence, the patch cannot change the default for 2.06.
We can change that after the release. IMO it is too late for that kind of
experiments...

Daniel

