Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j9qtl-0000bE-5s
	for mharc-grub-devel@gnu.org; Thu, 05 Mar 2020 08:50:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:55110)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1j9qti-0000Wp-Vj
 for grub-devel@gnu.org; Thu, 05 Mar 2020 08:50:47 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1j9qth-0005Uk-Tw
 for grub-devel@gnu.org; Thu, 05 Mar 2020 08:50:46 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:47969)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1j9qth-0005NY-J9
 for grub-devel@gnu.org; Thu, 05 Mar 2020 08:50:45 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57032 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S83135AbgCENum (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 5 Mar 2020 14:50:42 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 5 Mar 2020 14:50:39 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Patrick Steinhardt <ps@pks.im>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: GRUB 2.06 release
Message-ID: <20200305135039.pyzcdnpx3psymh7p@tomti.i.net-space.pl>
References: <20200219150138.sq76t2oyed6xa62y@tomti.i.net-space.pl>
 <20200303172603.2dm67gmy7ga7hj6k@tomti.i.net-space.pl>
 <20200304043910.GA9469@xps>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200304043910.GA9469@xps>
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
X-List-Received-Date: Thu, 05 Mar 2020 13:50:48 -0000

On Wed, Mar 04, 2020 at 05:39:10AM +0100, Patrick Steinhardt wrote:
> On Tue, Mar 03, 2020 at 06:26:03PM +0100, Daniel Kiper wrote:
> > On Wed, Feb 19, 2020 at 04:01:38PM +0100, Daniel Kiper wrote:
> > > Hi all,
> > >
> > > As I told during my FOSDEM 2020 presentation we are preparing for
> > > GRUB 2.06 release. Tentative schedule is below:
> > >   - code freeze: 15th of March, 23:59:59 UTC; everything posted after
> > >     that date will not be considered as a release material,
> >
> > Just a kind reminder... Less than two weeks left...
> >
> > Daniel
>
> Any chance to get the Arogn2 changes in? As far as I remember we were

Let's try... We will see how it goes. If you run over the freeze date
then I can give you an exception. However, not so long...

> pending some legal issues where you've reached out to GNU, right? Please

Yeah, I sent your question to FSF folks a few days ago. Sadly, still no reply...

> correct me if I'm wrong here and you're waiting for me on anything
> there.

What about this UEFI allocator thing? Anyway, I would suggest posting
next version for review now. Then we should have code quite quickly
hammered out. Legal stuff should not take long if we get a reply which
we more or less expect what it will be.

Daniel

