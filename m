Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cAOE6-0002Xq-6I
	for mharc-grub-devel@gnu.org; Fri, 25 Nov 2016 16:40:10 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46423)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1cAOE4-0002Un-1M
	for grub-devel@gnu.org; Fri, 25 Nov 2016 16:40:09 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1cAODz-0004LE-5R
	for grub-devel@gnu.org; Fri, 25 Nov 2016 16:40:08 -0500
Received: from boksu.net-space.pl ([185.15.1.105]:50230)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1cAODy-0004Ia-Q3
	for grub-devel@gnu.org; Fri, 25 Nov 2016 16:40:03 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1676739AbcKYVj5 (ORCPT <rfc822;grub-devel@gnu.org>);
	Fri, 25 Nov 2016 22:39:57 +0100
Date: Fri, 25 Nov 2016 22:39:57 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: bjorn.forsman@gmail.com, grub-devel@gnu.org
Cc: dkiper@net-space.pl
Subject: Re: xHCI driver
Message-ID: <20161125213957.GA3237@router-fw-old.local.net-space.pl>
References: <CAEYzJUG9ExzfAqaRCh0RDqSD89t0iJ0YyKKcUB=dZX3kzDXBOQ@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAEYzJUG9ExzfAqaRCh0RDqSD89t0iJ0YyKKcUB=dZX3kzDXBOQ@mail.gmail.com>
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
X-List-Received-Date: Fri, 25 Nov 2016 21:40:09 -0000

Hi Bjorn,

On Fri, Nov 25, 2016 at 01:43:21PM +0100, Bjorn Forsman wrote:
> Hi GRUB developers,
>
> My name is Bjorn Forsman, first time poster. I've been tasked to make
> an xHCI driver for GRUB at my $dayjob. The end goal is to have smart
> card (CCID) reader functionality. We already have a working CCID
> driver on top of EHCI. I have no prior experience with xHCI (nor EHCI
> for that matter), so this is quite the learning experience :-)
>
> I looked in the GRUB mailing list archive and found a couple of old
> threads about xHCI[1], but it looks like there has never been an
> attempt at writing that driver.
>
> Some questions:
>
> * Is there interest in xHCI driver for GRUB? If so I can post patches
> when there is something that works (more or less).

Why not, go ahead. However, this will not be considered as 2.02 release material.

> * I see the iPXE project has an xHCI driver. Any thoughts on using
> that as a basis? I'm a bit unsure about the licensing, whether iPXE is

I have not checked GRUB and iPXE USB code but I have a feeling that
simple copy paste will not work. Though I think that we can use some
ideas or even some code chunks. At first I would check currently
existing GRUB EHCI and OHCI code. There is a chance that a lot of
stuff can be reused in new xHCI driver. If it is true then I would
check details in iPXE USB code.

> GPLv2 *only* or "at your option, any later version". I guess if it's
> GPLv2+ it is compatible with GRUB's GPLv3+, or else not. Correct?

Ohhh... This is difficult. At first please check licenses for source code
which you are going to use as a base/(source of knowledge) for GRUB xHCI
driver development and drop me a line. Then I will ask legal guys what
we should do.

Have a nice weekend,

Daniel

