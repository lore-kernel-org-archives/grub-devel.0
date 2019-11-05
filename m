Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iS07I-0004Ab-7Q
	for mharc-grub-devel@gnu.org; Tue, 05 Nov 2019 09:47:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:56179)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1iS07F-00045a-9U
 for grub-devel@gnu.org; Tue, 05 Nov 2019 09:47:30 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1iS07E-0004PK-4b
 for grub-devel@gnu.org; Tue, 05 Nov 2019 09:47:29 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:52946)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1iS07D-0004Oq-PX
 for grub-devel@gnu.org; Tue, 05 Nov 2019 09:47:28 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:50954 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1930914AbfKEOrR (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 5 Nov 2019 15:47:17 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 5 Nov 2019 15:47:15 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Mark Salter <msalter@redhat.com>, leif.lindholm@linaro.org, agraf@csgraf.de
Cc: Javier Martinez Canillas <javierm@redhat.com>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH] arm64: make sure fdt has #address-cells and #size-cells
 properties
Message-ID: <20191105144715.o7zb2vmkoot52bw6@tomti.i.net-space.pl>
References: <20191031103740.5400-1-javierm@redhat.com>
 <CAEaD8JOw610Mqy3QnS=xTeE1xAoLuXxya0=qa_xUDTB18yy7TQ@mail.gmail.com>
 <8a4c2abd-cf49-53dc-3e64-49d676de7f64@redhat.com>
 <33b0c93e7388970d1398e8580df4f8c4a4df2ac3.camel@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <33b0c93e7388970d1398e8580df4f8c4a4df2ac3.camel@redhat.com>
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
X-List-Received-Date: Tue, 05 Nov 2019 14:47:30 -0000

Adding Leif and Alex...

On Thu, Oct 31, 2019 at 01:24:01PM -0400, Mark Salter wrote:
> On Thu, 2019-10-31 at 16:59 +0100, Javier Martinez Canillas wrote:
> > On 10/31/19 12:56 PM, Vladimir 'phcoder' Serbinenko wrote:
> > > This patch looks incomplete. What if "chosen" is there but does not contain
> > > the relevant fields?
> > >
> >
> > My understanding is that if there's a chosen node already defined in the
> > Device Tree but without #address-cells and #size-cells properties, then
> > is a malformed DT and is not up to GRUB to correct it.
>
> Right. IIRC, this was the case where firmware only has ACPI tables and grub
> has to create a DT with just a chosen node.
>
> >
> > But if GRUB is adding a child node as is the case of the chosen node, then
> > is up to GRUB to make sure that there are #address-cells and #size-cells
> > properties also defined so the child nodes are addressed correctly.
> >
> > But maybe I'm wrong on this, so I'll let Mark comment since he authored
> > the patch and knows better what's the problem that's fixing.
> >
> > > On Thu, 31 Oct 2019, 11:39 Javier Martinez Canillas, <javierm@redhat.com>
> > > wrote:
> > >
> > > > From: Mark Salter <msalter@redhat.com>
> > > >
> > > > Recent upstream changes to kexec-tools relies on #address-cells
> > > > and #size-cells properties in the FDT. If grub2 needs to create
> > > > a chosen node, it is likely because firmware did not provide one.
> > > > In that case, set #address-cells and #size-cells properties to
> > > > make sure they exist.
> > > >
> > > > Signed-off-by: Mark Salter <msalter@redhat.com>
> > > > Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
> > > > ---
> > > >
> > > >  grub-core/loader/arm64/linux.c | 16 +++++++++++++++-
> > > >  1 file changed, 15 insertions(+), 1 deletion(-)
> > > >
> > > > diff --git grub-core/loader/arm64/linux.c grub-core/loader/arm64/linux.c
> > > > index ef3e9f9444c..24d73732d89 100644
> > > > --- grub-core/loader/arm64/linux.c
> > > > +++ grub-core/loader/arm64/linux.c
> > > > @@ -78,7 +78,21 @@ finalize_params_linux (void)
> > > >
> > > >    node = grub_fdt_find_subnode (fdt, 0, "chosen");
> > > >    if (node < 0)
> > > > -    node = grub_fdt_add_subnode (fdt, 0, "chosen");
> > > > +    {
> > > > +      /*
> > > > +       * If we have to create a chosen node, Make sure we
> > > > +       * have #address-cells and #size-cells properties.
> > > > +       */
> > > > +      retval = grub_fdt_set_prop32(fdt, 0, "#address-cells", 2);
> > > > +      if (retval)
> > > > +        goto failure;
> > > > +
> > > > +      retval = grub_fdt_set_prop32(fdt, 0, "#size-cells", 2);
> > > > +      if (retval)
> > > > +        goto failure;
> > > > +
> > > > +      node = grub_fdt_add_subnode (fdt, 0, "chosen");
> > > > +    }
> > > >
> > > >    if (node < 1)
> > > >      goto failure;
> > > > --
> > > > 2.21.0
> > > >
> > > >
> >
> > Best regards,

