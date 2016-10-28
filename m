Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c0AKm-0001nV-Oe
	for mharc-grub-devel@gnu.org; Fri, 28 Oct 2016 12:48:48 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55630)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1c0AKj-0001lL-Gc
	for grub-devel@gnu.org; Fri, 28 Oct 2016 12:48:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1c0AKf-0000vl-QQ
	for grub-devel@gnu.org; Fri, 28 Oct 2016 12:48:45 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:60681)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1c0AKf-0000ux-GA
	for grub-devel@gnu.org; Fri, 28 Oct 2016 12:48:41 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1651053AbcJ1Qsi (ORCPT <rfc822;grub-devel@gnu.org>);
	Fri, 28 Oct 2016 18:48:38 +0200
Date: Fri, 28 Oct 2016 18:48:38 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [GRUB2 PATCH v6 0/4] multiboot2: Add two extensions
Message-ID: <20161028164838.GA20569@router-fw-old.local.net-space.pl>
References: <1459350380-29313-1-git-send-email-daniel.kiper@oracle.com>
	<20161027144359.GW24377@olila.local.net-space.pl>
	<6FBDE6E2-DA49-41D0-9278-137889A9401F@me.com>
	<5319B14D-004D-4A2B-86D9-8A512BFCA48D@oracle.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5319B14D-004D-4A2B-86D9-8A512BFCA48D@oracle.com>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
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
X-List-Received-Date: Fri, 28 Oct 2016 16:48:46 -0000

On Thu, Oct 27, 2016 at 12:27:57PM -0700, Seth Goldberg wrote:
> > On Oct 27, 2016, at 12:18 PM, Toomas Soome <tsoome@me.com> wrote:
> >> On 27. okt 2016, at 17:43, Daniel Kiper <daniel.kiper@oracle.com <mailto:daniel.kiper@oracle.com>> wrote:
> >> On Wed, Mar 30, 2016 at 05:06:15PM +0200, Daniel Kiper wrote:
> >>> Hi,
> >>>
> >>> This patch series:
> >>>  - enables EFI boot services usage in loaded images
> >>>    by multiboot2 protocol,
> >>>  - add support for multiboot2 protocol compatible
> >>>    relocatable images.
> >>
> >> FYI, applied...
> >>
> >> Daniel
> >>
> >
> > nice??? I have one question, however;)  Is there updated multiboot2 spec around?;)
> > The http://nongnu.askapache.com/grub/phcoder/multiboot.pdf is getting quite outdated???
>
> There used to be a requirement that any changes to the multiboot2 implementation
> required updating the multiboot2 spec in lockstep. Since GRUB2 is the canonical
> implementation of multiboot2, I think it???s essential that the spec be well-maintained
> and that it reflect the GRUB2 implementation.

Check multiboot2 branch in GRUB tree and this thread:
http://lists.gnu.org/archive/html/grub-devel/2016-06/msg00004.html

I am going to release v2 of updated spec, later (probably after 2.02
release) merge doc branch with master and publish official multiboot2
spec in more convinet place.

I hope that helps.

Daniel

