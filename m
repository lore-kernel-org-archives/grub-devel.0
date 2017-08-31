Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dnQQq-0001gO-6X
	for mharc-grub-devel@gnu.org; Thu, 31 Aug 2017 10:26:56 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44448)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1dnQQn-0001eP-RU
	for grub-devel@gnu.org; Thu, 31 Aug 2017 10:26:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1dnQQi-0008W1-Rs
	for grub-devel@gnu.org; Thu, 31 Aug 2017 10:26:53 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:40729)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1dnQQi-0008VU-G7
	for grub-devel@gnu.org; Thu, 31 Aug 2017 10:26:48 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1804412AbdHaO0q (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 31 Aug 2017 16:26:46 +0200
Date: Thu, 31 Aug 2017 16:26:46 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: Daniel Kiper <dkiper@net-space.pl>, Alexander Graf <agraf@suse.de>,
	grub-devel@gnu.org, elliott@hpe.com, mchang@suse.com, phcoder@gmail.com
Subject: Re: [PATCH v5 2/2] efi: Free malloc regions on exit
Message-ID: <20170831142646.GB6732@router-fw-old.local.net-space.pl>
References: <20170829192648.55830-1-agraf@suse.de>
	<20170829192648.55830-3-agraf@suse.de>
	<20170830121159.GB25272@router-fw-old.local.net-space.pl>
	<20170830130352.kh4do53ez6o2qvsg@bivouac.eciton.net>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20170830130352.kh4do53ez6o2qvsg@bivouac.eciton.net>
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
X-List-Received-Date: Thu, 31 Aug 2017 14:26:54 -0000

On Wed, Aug 30, 2017 at 02:03:52PM +0100, Leif Lindholm wrote:
> On Wed, Aug 30, 2017 at 02:11:59PM +0200, Daniel Kiper wrote:
> > On Tue, Aug 29, 2017 at 09:26:48PM +0200, Alexander Graf wrote:
> > > +{
> > > +  grub_efi_boot_services_t *b;
> > > +  struct efi_allocation *alloc;
> > > +  grub_efi_status_t status;
> > > +
> > > +  b = grub_efi_system_table->boot_services;
> > > +  status = efi_call_3 (b->allocate_pool, GRUB_EFI_LOADER_DATA,
> > > +                           sizeof(*alloc), (void**)&alloc);
> > > +  if (status == GRUB_EFI_SUCCESS)
> > > +    {
> > > +      alloc->next = efi_allocated_memory;
> > > +      alloc->start_addr = address;
> > > +      alloc->pages = pages;
> > > +      efi_allocated_memory = alloc;
> > > +    }
> > > +  else
> > > +      grub_printf ("Could not malloc memory to remember EFI allocation. "
> > > +                   "Exiting grub2 won't free all memory.\n");
> >
> > s/grub2/GRUB2/
>
> Well, GRUB. Grub2 is a distro-ism.
> We shouldn't have to update individual message strings when we bump
> revisions.

I am OK with GRUB too.

Daniel

