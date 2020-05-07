Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jWo7Q-0003hM-22
	for mharc-grub-devel@gnu.org; Thu, 07 May 2020 17:31:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60176)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zide.chen@intel.com>)
 id 1jWo7O-0003hC-OL
 for grub-devel@gnu.org; Thu, 07 May 2020 17:31:46 -0400
Received: from mga14.intel.com ([192.55.52.115]:57208)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zide.chen@intel.com>)
 id 1jWo7M-0005vx-Mf
 for grub-devel@gnu.org; Thu, 07 May 2020 17:31:45 -0400
IronPort-SDR: 98H35/HSjY+gfYu4bUIrdlZivDsLYDKWiQJ3/vFsdqXru98CJtC+F8UOg2yYc9E8hPjzEwgV1B
 0oGJ62IDEiNA==
X-Amp-Result: SKIPPED(no attachment in message)
X-Amp-File-Uploaded: False
Received: from fmsmga006.fm.intel.com ([10.253.24.20])
 by fmsmga103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 May 2020 14:31:27 -0700
IronPort-SDR: cYSKnbXbh8mY4bmnPKMBxiSSttbHzKjrhKqk8yKOxLMX2tDGczr9C6Pod8WanNsKACpuVtA38N
 +m65PGe00RWA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="5.73,365,1583222400"; d="scan'208";a="462295894"
Received: from orsmsx110.amr.corp.intel.com ([10.22.240.8])
 by fmsmga006.fm.intel.com with ESMTP; 07 May 2020 14:31:26 -0700
Received: from orsmsx102.amr.corp.intel.com ([169.254.3.107]) by
 ORSMSX110.amr.corp.intel.com ([169.254.10.248]) with mapi id 14.03.0439.000;
 Thu, 7 May 2020 14:31:25 -0700
From: "Chen, Zide" <zide.chen@intel.com>
To: Daniel Kiper <dkiper@net-space.pl>
CC: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: RE: [PATCH] multiboot2: Add module relocatable tag to support
 modules relocation
Thread-Topic: [PATCH] multiboot2: Add module relocatable tag to support
 modules relocation
Thread-Index: AQHWFEJms+1Mslzfv0S3C41kI8Jr2qidKeMAgAATaIA=
Date: Thu, 7 May 2020 21:31:24 +0000
Message-ID: <636297D5EBADD745BF4BDD83AA58243931FF7572@ORSMSX102.amr.corp.intel.com>
References: <20200416225609.1049-1-zide.chen@intel.com>
 <20200507125340.agjqjyz3dzt2akff@tomti.i.net-space.pl>
In-Reply-To: <20200507125340.agjqjyz3dzt2akff@tomti.i.net-space.pl>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
dlp-product: dlpe-windows
dlp-version: 11.2.0.6
dlp-reaction: no-action
x-originating-ip: [10.22.254.139]
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Received-SPF: pass client-ip=192.55.52.115; envelope-from=zide.chen@intel.com;
 helo=mga14.intel.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/05/07 17:31:32
X-ACL-Warn: Detected OS   = FreeBSD 9.x or newer [fuzzy]
X-Spam_score_int: -68
X-Spam_score: -6.9
X-Spam_bar: ------
X-Spam_report: (-6.9 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_HI=-5,
 SPF_PASS=-0.001, URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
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
X-List-Received-Date: Thu, 07 May 2020 21:31:47 -0000

Hi Daniel,

Thank you very much for your review! Comments inline:

Best Regards,
Zide

> -----Original Message-----
> From: Daniel Kiper <dkiper@net-space.pl>
> Sent: Thursday, May 7, 2020 5:54 AM
> To: Chen, Zide <zide.chen@intel.com>
> Cc: grub-devel@gnu.org
> Subject: Re: [PATCH] multiboot2: Add module relocatable tag to support mo=
dules relocation
>=20
> On Thu, Apr 16, 2020 at 03:56:08PM -0700, Zide Chen wrote:
> > Also change the name from "relocatable header tag" to "kernel relocatab=
le
> > tag" to make it less confusing. These two tags are independent from eac=
h
> > other.
>=20
> First of all, the commit message should say what the patch does and why.
> Just in a few words. You do not need to repeat everything from below.
> Though it have to be clear what happens without looking at the patch cont=
ent.

Yes, will do.

> Additionally, may I ask you to send new patch for Multiboo2 spec with
> "[MULTIBOOT2 SPEC PATCH]" subject prefix instead of normal "[PATCH]" one?

Yes, will do.
=20
> > Signed-off-by: Zide Chen <zide.chen@intel.com>
> > ---
> >  doc/multiboot.texi | 51 +++++++++++++++++++++++++++++++++++++++++-----
> >  doc/multiboot2.h   | 11 ++++++++++
> >  2 files changed, 57 insertions(+), 5 deletions(-)
> >
> > diff --git a/doc/multiboot.texi b/doc/multiboot.texi
> > index df8a0d056e76..bf0150dc86a0 100644
> > --- a/doc/multiboot.texi
> > +++ b/doc/multiboot.texi
> > @@ -355,7 +355,8 @@ executable header.
> >  * Console header tags::
> >  * Module alignment tag::
> >  * EFI boot services tag::
> > -* Relocatable header tag::
> > +* Kernel relocatable tag::
> > +* Module relocatable tag::
>=20
> IMO this is not "Module relocatable tag". It is rather "Module load
> preferences tag".

Sure, I can change the name. I chose this name because the contain of this =
new tag is almost identical to the
relocatable header tag.=20

> >  @end menu
> >
> > @@ -691,8 +692,8 @@ u32     | size =3D 8          |
> >  This tag indicates that payload supports starting without
> >  terminating boot services.
> >
> > -@node Relocatable header tag
> > -@subsection Relocatable header tag
> > +@node Kernel relocatable tag
> > +@subsection Kernel relocatable tag
>=20
> I am OK with this change. However, it should be done in separate patch.

If this new tag is not named as "module relocatable tag", then I don't thin=
k it's needed to do this name changing any more,
since now these two names are not confusing any more.

>=20
> >  @example
> >  @group
> > @@ -708,7 +709,7 @@ u32     | preference        |
> >  @end group
> >  @end example
> >
> > -This tag indicates that image is relocatable.
> > +This tag indicates that kernel image is relocatable.
>=20
> Ditto. However, if you want to change this then whole description of
> relocatable header tag requires more editing too.

Ditto. Seems no need to change name for relocatable header tag any more.

> > +@table @code
> > +@item min_addr
> > +Lowest possible physical address at which any modules should be
> > +loaded. The bootloader cannot load any part of any modules below
> > +this address.
> > +
> > +@item max_addr
> > +Highest possible physical address at which any loaded modules should
> > +end. The bootloader cannot load any part of any modules above this
> > +address.
> > +
> > +@item preference
> > +It contains load address placement suggestion for Multiboot2 modules
>=20
> s/Multiboot2 modules/the boot loader./

Yes, will do.
=20
> > +Boot loader should follow it. @samp{0} means load modules not lower
> > +than min_addr, and not higher than max_addr, but no preference on eith=
er
>=20
> s/,//g

Yes, will do.

>=20
> > +lower or higher address; @samp{1} means load modules at lowest possibl=
e
>=20
> s/;/./

Yes, will do.

> > +address but not lower than min_addr; @samp{2} means load modules at
>=20
> s/;/./

Yes, will do.

> > +highest possible address but not higher than max_addr.
>=20
> After reading all threads related to this change somehow I got an
> impression that you want to use this tag to ask the booloader to load
> the modules above the kernel. Am I right? If this is true then we should
> have another value, 4, which says: please load modules above the kernel.
> ...and maybe 8 for below the kernel... Or vice versa would be better.
> Otherwise IMO you will be playing games with relocatable tag and this
> new tag to gain what you want. This will be not nice and maybe not very
> reliable.

Not really. My purpose is to load modules not in the lower address and it d=
oesn't
Matter whether it's loaded before or after kernel image.

I chose quirk-modules-after-kernel just because this quirk is supported in =
multiboot,
and it seems naturally to bring it to multiboot2 as well.

> Daniel

