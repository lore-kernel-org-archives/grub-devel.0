Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jDsoC-0004WJ-2G
	for mharc-grub-devel@gnu.org; Mon, 16 Mar 2020 12:41:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:46391)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jDso9-0004PX-Ao
 for grub-devel@gnu.org; Mon, 16 Mar 2020 12:41:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jDso8-0008K8-AK
 for grub-devel@gnu.org; Mon, 16 Mar 2020 12:41:41 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:41355)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jDso7-0007Rl-TQ
 for grub-devel@gnu.org; Mon, 16 Mar 2020 12:41:40 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54750 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S704611AbgCPQle (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 16 Mar 2020 17:41:34 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 16 Mar 2020 17:41:29 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: grub-devel@gnu.org
Subject: Re: GRUB 2.06 release
Message-ID: <20200316164129.vd2ujvqim3bcnzjt@tomti.i.net-space.pl>
References: <20200219150138.sq76t2oyed6xa62y@tomti.i.net-space.pl>
 <20200303172603.2dm67gmy7ga7hj6k@tomti.i.net-space.pl>
 <20200311104735.3kzh5pqtln5h5dxq@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200311104735.3kzh5pqtln5h5dxq@tomti.i.net-space.pl>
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
X-List-Received-Date: Mon, 16 Mar 2020 16:41:42 -0000

On Wed, Mar 11, 2020 at 11:47:35AM +0100, Daniel Kiper wrote:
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
>
> Less than a week left... This is final call...

Freeze in force! No new features are accepted at this point!

I will be reviewing all patches posted before the end of Sunday. All of
them will be considered for inclusion in the release. Additionally, all
features under active development and discussed on grub-devel still can
be considered for inclusion. However, if there is a substantial danger
of destabilizing the code or delaying the release I may reject any patch
at any point.

I am especially interested in fixes and cleanups at this point...

I am going to cut an RC in 2-4 weeks.

Daniel

