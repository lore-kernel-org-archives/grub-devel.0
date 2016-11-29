Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cBeYp-0006Lx-Cf
	for mharc-grub-devel@gnu.org; Tue, 29 Nov 2016 04:18:47 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40536)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1cBeYl-0006Js-B8
	for grub-devel@gnu.org; Tue, 29 Nov 2016 04:18:44 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1cBeYi-0007Li-0E
	for grub-devel@gnu.org; Tue, 29 Nov 2016 04:18:43 -0500
Received: from boksu.net-space.pl ([185.15.1.105]:36079)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1cBeYh-0007LN-KG
	for grub-devel@gnu.org; Tue, 29 Nov 2016 04:18:39 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1677626AbcK2JS1 (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 29 Nov 2016 10:18:27 +0100
Date: Tue, 29 Nov 2016 10:18:27 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: arvidjaar@gmail.com, grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, xen-devel@lists.xenproject.org,
	jgross@suse.com, eric.snowberg@oracle.com,
	andrew.cooper3@citrix.com, seth.goldberg@oracle.com, phcoder@gmail.com
Subject: Re: [MULTIBOOT2 DOC PATCH v2 06/11] multiboot2: Add description of
	EFI image handle tags
Message-ID: <20161129091827.GD1485@router-fw-old.local.net-space.pl>
References: <1480020010-18421-1-git-send-email-daniel.kiper@oracle.com>
	<1480020010-18421-7-git-send-email-daniel.kiper@oracle.com>
	<cf26b4bb-8f36-a1bb-4845-135bb06b0454@gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cf26b4bb-8f36-a1bb-4845-135bb06b0454@gmail.com>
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
X-List-Received-Date: Tue, 29 Nov 2016 09:18:44 -0000

On Mon, Nov 28, 2016 at 08:59:38PM +0300, Andrei Borzenkov wrote:
> 24.11.2016 23:40, Daniel Kiper ?????:
> > Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> > ---
> >  doc/multiboot.texi |   28 ++++++++++++++++++++++++++++
> >  doc/multiboot2.h   |   16 ++++++++++++++++
> >  2 files changed, 44 insertions(+)
> >
> > diff --git a/doc/multiboot.texi b/doc/multiboot.texi
> > index cc1edab..dca3e62 100644
> > --- a/doc/multiboot.texi
> > +++ b/doc/multiboot.texi
> > @@ -1288,6 +1288,34 @@ u32     | size = 8          |
> >
> >  This tag indicates ExitBootServices wasn't called
> >
> > +@subsection EFI 32-bit image handle pointer
> > +@example
> > +@group
> > +        +-------------------+
> > +u32     | type = 19         |
> > +u32     | size = 12         |
> > +u32     | pointer           |
>
> Why it is not u_phys or u_virt as appropriate?

Because I mimic EFI 32-bit/64-bit system table pointer definitions.

> > +        +-------------------+
> > +@end group
> > +@end example
> > +
> > +This tag contains pointer to EFI i386 image handle.
> > +Usually it is boot loader image handle.
> > +
> > +@subsection EFI 64-bit image handle pointer
> > +@example
> > +@group
> > +        +-------------------+
> > +u32     | type = 20         |
> > +u32     | size = 16         |
> > +u64     | pointer           |
>
> Same. Again, why there are two tags in the first place? It sounds like

Ditto.

> perfect fit for "data of the same size as target architecture
> [virtual|physical] address size".

Well, I agree that we should remove u_phys/u_virt mess. However, I prefer
to do that later (after 2.02 release) as a part of larger cleanup.

Daniel

