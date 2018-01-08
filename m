Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eYWjM-00030B-3S
	for mharc-grub-devel@gnu.org; Mon, 08 Jan 2018 07:40:44 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49214)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1eYWjJ-0002zo-9n
	for grub-devel@gnu.org; Mon, 08 Jan 2018 07:40:42 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1eYWjF-0002Gh-9k
	for grub-devel@gnu.org; Mon, 08 Jan 2018 07:40:41 -0500
Received: from boksu.net-space.pl ([185.15.1.105]:36722)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1eYWjE-0002FF-V3
	for grub-devel@gnu.org; Mon, 08 Jan 2018 07:40:37 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1765809AbeAHMka (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 8 Jan 2018 13:40:30 +0100
Date: Mon, 8 Jan 2018 13:40:30 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: sf@sfritsch.de
Cc: grub-devel@gnu.org, michel.hermier@gmail.com, phcoder@gmail.com
Subject: Re: [PATCH] Better ahci error handling
Message-ID: <20180108124030.GA21935@router-fw-old.local.net-space.pl>
References: <alpine.DEB.2.11.1801021056460.16418@manul.sfritsch.de>
	<CAAZ5spAsgcX_PLKOPsx8gVBsVo6dc4V-Wn7Gt9uxb8=LyMTAiA@mail.gmail.com>
	<CAAZ5spAm2KEEjZJRDrPGH+GGdcw14HE8H4WreU3zKvXxOeyDqQ@mail.gmail.com>
	<alpine.DEB.2.11.1801031134040.15503@manul.sfritsch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <alpine.DEB.2.11.1801031134040.15503@manul.sfritsch.de>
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
X-List-Received-Date: Mon, 08 Jan 2018 12:40:42 -0000

On Wed, Jan 03, 2018 at 11:36:29AM +0100, Stefan Fritsch wrote:
> On Tue, 2 Jan 2018, Michel Hermier wrote:
>
> > Hi,
> > IS_FATAL_ERROR sounds like a utility macro, I would add a parameter to test
> > the flags and make it return a Bool compatible value.
> > My 2 cents comments.
> > Cheers
>
> Yes, the IS_FATAL_ERROR name is not good. I have renamed it to
> GRUB_AHCI_HBA_PORT_IS_FATAL_MASK.

May I ask you to repost the patch with suggested fixes with your SOB and CC me?

Daniel

