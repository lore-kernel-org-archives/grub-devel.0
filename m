Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jZ09L-0001WD-8S
	for mharc-grub-devel@gnu.org; Wed, 13 May 2020 18:46:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43840)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zide.chen@intel.com>)
 id 1jZ09I-0001W6-N7
 for grub-devel@gnu.org; Wed, 13 May 2020 18:46:48 -0400
Received: from mga18.intel.com ([134.134.136.126]:47635)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zide.chen@intel.com>)
 id 1jZ09E-0003nh-69
 for grub-devel@gnu.org; Wed, 13 May 2020 18:46:48 -0400
IronPort-SDR: lhHS5VGwQPb2JXXFRrwGpQBkNcN+ym9jEWv5g33ctYQWmKmEwhvqsoEH7oOe9SziyhhVIaj4mW
 BtUaZ1uHgvcw==
X-Amp-Result: SKIPPED(no attachment in message)
X-Amp-File-Uploaded: False
Received: from fmsmga006.fm.intel.com ([10.253.24.20])
 by orsmga106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 13 May 2020 15:46:35 -0700
IronPort-SDR: S+qViH8LNj4dSO3yUSSSjh8UrI0UrOegOogKYryGqRFvHlk/2RipLn53jCyi+s1aURcLqEa4mz
 +vvtuTwcEDKw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="5.73,389,1583222400"; d="scan'208";a="464301683"
Received: from orsmsx104.amr.corp.intel.com ([10.22.225.131])
 by fmsmga006.fm.intel.com with ESMTP; 13 May 2020 15:46:34 -0700
Received: from orsmsx116.amr.corp.intel.com (10.22.240.14) by
 ORSMSX104.amr.corp.intel.com (10.22.225.131) with Microsoft SMTP Server (TLS)
 id 14.3.439.0; Wed, 13 May 2020 15:46:34 -0700
Received: from orsmsx102.amr.corp.intel.com ([169.254.3.107]) by
 ORSMSX116.amr.corp.intel.com ([169.254.7.87]) with mapi id 14.03.0439.000;
 Wed, 13 May 2020 15:46:34 -0700
From: "Chen, Zide" <zide.chen@intel.com>
To: Daniel Kiper <dkiper@net-space.pl>
CC: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: RE: [MULTIBOOT2 SPEC PATCH V2] multiboot2: Add module load and
 preference tag
Thread-Topic: [MULTIBOOT2 SPEC PATCH V2] multiboot2: Add module load and
 preference tag
Thread-Index: AQHWJLwyPmYPKdn5Q0eFyMSukkPBj6imqS2A///x/bA=
Date: Wed, 13 May 2020 22:46:33 +0000
Message-ID: <636297D5EBADD745BF4BDD83AA58243931FFCA36@ORSMSX102.amr.corp.intel.com>
References: <20200507220923.271-1-zide.chen@intel.com>
 <20200513155331.rnwjyoqjxd6j4f65@tomti.i.net-space.pl>
In-Reply-To: <20200513155331.rnwjyoqjxd6j4f65@tomti.i.net-space.pl>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
dlp-product: dlpe-windows
dlp-version: 11.2.0.6
dlp-reaction: no-action
x-originating-ip: [10.22.254.138]
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Received-SPF: pass client-ip=134.134.136.126; envelope-from=zide.chen@intel.com;
 helo=mga18.intel.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/05/13 18:46:35
X-ACL-Warn: Detected OS   = FreeBSD 9.x or newer [fuzzy]
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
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
X-List-Received-Date: Wed, 13 May 2020 22:46:49 -0000

Hi Daniel,

> -----Original Message-----
> From: Daniel Kiper <dkiper@net-space.pl>
> Sent: Wednesday, May 13, 2020 8:54 AM
> To: Chen, Zide <zide.chen@intel.com>
> Cc: grub-devel@gnu.org
> Subject: Re: [MULTIBOOT2 SPEC PATCH V2] multiboot2: Add module load and p=
reference tag
>=20
> > diff --git a/doc/multiboot.texi b/doc/multiboot.texi
> > index df8a0d056e76..758ef7fd1e2d 100644
> > --- a/doc/multiboot.texi
> > +++ b/doc/multiboot.texi
> > @@ -356,6 +356,7 @@ executable header.
> >  * Module alignment tag::
> >  * EFI boot services tag::
> >  * Relocatable header tag::
> > +* Module load preferences tag::
>=20
> Please bump spec version to 2.1.

OK, will do it, also will add 2020 to the copyright in configure.ac.

=20
> >  @end menu
> >
> > @@ -730,6 +731,46 @@ Boot loader should follow it. @samp{0} means none,=
 @samp{1} means
> >  load image at lowest possible address but not lower than min_addr
> >  and @samp{2} means load image at highest possible address but not
> >  higher than max_addr.
> > +
> > +@node Module load preferences tag
> > +@subsection Module load preferences tag
> > +
> > +@example
> > +@group
> > +        +-------------------+
> > +u16     | type =3D 11         |
> > +u16     | flags             |
> > +u32     | size =3D 20         |
> > +u32     | min_addr          |
> > +u32     | max_addr          |
>=20
> I have an itching to add "align" member here like in the relocatable
> header tag. I can imagine that some kernels may want aligned modules. If
> you do that then we have to resolve conflict with the module alignment
> tag. I think if both tags are in the image header then the bootloader
> should use max(align, PAGE_SIZE). This behavior should be described in
> one way or another next to both tags.

Yes, I thought about the align member.
Sure, I can add the it to the spec. Since we give user the flexibility to s=
pecify alignment,
why we would overwrite user's choice to force it to minimum PAGE_SIZE align=
ed?
How about pick the maximum alignment of the two tags?

But in GRUB's implementation, since GRUB ignores the module alignment tag, =
the behavior=20
Could be these:

If align is zero in this tag: module alignment is PAGE_SIZE (

If align is none-zero, Grub will use whatever value it is to load modules.
=20
> > +u32     | preference        |
> > +        +-------------------+
> > +@end group
> > +@end example
> > +
>=20
> Please describe shortly what this tag does. You can find good example in
> relocatable header tag.

OK.

> > +This tag is independent to the relocatable header tag. All of the
>=20
> This sentence should go to the end of the tag description.

OK.

=20
> > +address fields in this tag are physical addresses.
> > +
> > +The meaning of each field is as follows:
> > +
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
> > +It contains load address placement suggestion for boot loader.
> > +Boot loader should follow it. @samp{0} means load modules not lower
> > +than min_addr and not higher than max_addr, but no preference on eithe=
r
> > +lower or higher address. @samp{1} means load modules at lowest possibl=
e
> > +address but not lower than min_addr. @samp{2} means load modules at
> > +highest possible address but not higher than max_addr.
>=20
> Please copy preference description from relocatable header tag and
> replace "image" with "module".

Will do.

Best Regards,
Zide

> Daniel



