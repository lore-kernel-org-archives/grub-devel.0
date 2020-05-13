Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jZ193-0000fB-6n
	for mharc-grub-devel@gnu.org; Wed, 13 May 2020 19:50:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51116)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zide.chen@intel.com>)
 id 1jZ191-0000bd-5r
 for grub-devel@gnu.org; Wed, 13 May 2020 19:50:35 -0400
Received: from mga04.intel.com ([192.55.52.120]:61987)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zide.chen@intel.com>)
 id 1jZ190-0002Ew-09
 for grub-devel@gnu.org; Wed, 13 May 2020 19:50:34 -0400
IronPort-SDR: AjKw2tfAHRgAOkTq7krtajIwLvKGd09+y5ZEXYKWMLjjpBXsJaLh1LKuYHyibRnr6W6pwE2KJ0
 7eC/MY1DfGyg==
X-Amp-Result: SKIPPED(no attachment in message)
X-Amp-File-Uploaded: False
Received: from orsmga003.jf.intel.com ([10.7.209.27])
 by fmsmga104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 13 May 2020 16:50:32 -0700
IronPort-SDR: FYuf0bR4v8wlTHEgqqoRyZrC5vsBMbTigdB4oKwocwrCs8wfw62RcCqcv3PI8bAK1zmUlPzUSX
 +oYUdkbakyjg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="5.73,389,1583222400"; d="scan'208";a="262653981"
Received: from orsmsx109.amr.corp.intel.com ([10.22.240.7])
 by orsmga003.jf.intel.com with ESMTP; 13 May 2020 16:50:31 -0700
Received: from orsmsx102.amr.corp.intel.com ([169.254.3.107]) by
 ORSMSX109.amr.corp.intel.com ([169.254.11.125]) with mapi id 14.03.0439.000;
 Wed, 13 May 2020 16:50:31 -0700
From: "Chen, Zide" <zide.chen@intel.com>
To: Daniel Kiper <dkiper@net-space.pl>
CC: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: RE: [MULTIBOOT2 SPEC PATCH V2] multiboot2: Add module load and
 preference tag
Thread-Topic: [MULTIBOOT2 SPEC PATCH V2] multiboot2: Add module load and
 preference tag
Thread-Index: AQHWJLwyPmYPKdn5Q0eFyMSukkPBj6imqS2A///x/bCAAB1/8A==
Date: Wed, 13 May 2020 23:50:30 +0000
Message-ID: <636297D5EBADD745BF4BDD83AA58243931FFCBD1@ORSMSX102.amr.corp.intel.com>
References: <20200507220923.271-1-zide.chen@intel.com>
 <20200513155331.rnwjyoqjxd6j4f65@tomti.i.net-space.pl>
 <636297D5EBADD745BF4BDD83AA58243931FFCA36@ORSMSX102.amr.corp.intel.com>
In-Reply-To: <636297D5EBADD745BF4BDD83AA58243931FFCA36@ORSMSX102.amr.corp.intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
dlp-product: dlpe-windows
dlp-version: 11.2.0.6
dlp-reaction: no-action
x-originating-ip: [10.22.254.140]
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Received-SPF: pass client-ip=192.55.52.120; envelope-from=zide.chen@intel.com;
 helo=mga04.intel.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/05/13 19:50:32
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
X-List-Received-Date: Wed, 13 May 2020 23:50:35 -0000

Hi Daniel,

> -----Original Message-----
> From: Chen, Zide
> Sent: Wednesday, May 13, 2020 3:39 PM
> To: 'Daniel Kiper' <dkiper@net-space.pl>
> Cc: grub-devel@gnu.org
> Subject: RE: [MULTIBOOT2 SPEC PATCH V2] multiboot2: Add module load and p=
reference tag
> > >
> > > @@ -730,6 +731,46 @@ Boot loader should follow it. @samp{0} means non=
e, @samp{1} means
> > >  load image at lowest possible address but not lower than min_addr
> > >  and @samp{2} means load image at highest possible address but not
> > >  higher than max_addr.
> > > +
> > > +@node Module load preferences tag
> > > +@subsection Module load preferences tag
> > > +
> > > +@example
> > > +@group
> > > +        +-------------------+
> > > +u16     | type =3D 11         |
> > > +u16     | flags             |
> > > +u32     | size =3D 20         |
> > > +u32     | min_addr          |
> > > +u32     | max_addr          |
> >
> > I have an itching to add "align" member here like in the relocatable
> > header tag. I can imagine that some kernels may want aligned modules. I=
f
> > you do that then we have to resolve conflict with the module alignment
> > tag. I think if both tags are in the image header then the bootloader
> > should use max(align, PAGE_SIZE). This behavior should be described in
> > one way or another next to both tags.
>=20
> Yes, I thought about the align member.
> Sure, I can add the it to the spec. Since we give user the flexibility to=
 specify alignment,
> why we would overwrite user's choice to force it to minimum PAGE_SIZE ali=
gned?
> How about pick the maximum alignment of the two tags?
>=20
> But in GRUB's implementation, since GRUB ignores the module alignment tag=
, the behavior
> Could be these:
>=20
> If align is zero in this tag: module alignment is PAGE_SIZE (
>=20
> If align is none-zero, Grub will use whatever value it is to load modules=
.

You are right. Please ignore my previous comments. I have sent out the upda=
ted patch for review.

-Zide


