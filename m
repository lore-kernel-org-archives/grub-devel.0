Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fbVSI-0008Ld-Ij
	for mharc-grub-devel@gnu.org; Fri, 06 Jul 2018 14:27:42 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35862)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Arindam.Nath@amd.com>) id 1fbVSH-0008LX-8r
	for grub-devel@gnu.org; Fri, 06 Jul 2018 14:27:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Arindam.Nath@amd.com>) id 1fbVSC-0000iU-QO
	for grub-devel@gnu.org; Fri, 06 Jul 2018 14:27:41 -0400
Received: from mail-sn1nam02on0051.outbound.protection.outlook.com
	([104.47.36.51]:56167
	helo=NAM02-SN1-obe.outbound.protection.outlook.com)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <Arindam.Nath@amd.com>)
	id 1fbVSC-0000hm-H7
	for grub-devel@gnu.org; Fri, 06 Jul 2018 14:27:36 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=amdcloud.onmicrosoft.com; s=selector1-amd-com;
	h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
	bh=98WgwtE0+I7cm+fqOGk6Ge2Lkty1fAoWO5H5Npojl+8=;
	b=tjpGjM1Cmd4GNgck+PW8HU51AbVtxUlD4GECIcHPSzLZZTFMtEtfn08xF0oJPcpkxoRkbZtYwf18S9Pzpmk06zCs+HzRgIwG7+8Jecq2cAKX8s68gcaPGoVCXyV+XLBI7XUSroj9zqr0tSUpYScTgwnb/dN0Y17AM3ZCGP6IdYY=
Received: from MWHPR12MB1518.namprd12.prod.outlook.com (10.172.53.150) by
	MWHPR12MB1342.namprd12.prod.outlook.com (10.169.205.143) with Microsoft
	SMTP
	Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
	15.20.930.19; Fri, 6 Jul 2018 18:27:33 +0000
Received: from MWHPR12MB1518.namprd12.prod.outlook.com
	([fe80::5193:cc0:58a5:6c31]) by MWHPR12MB1518.namprd12.prod.outlook.com
	([fe80::5193:cc0:58a5:6c31%8]) with mapi id 15.20.0930.016;
	Fri, 6 Jul 2018 18:27:33 +0000
From: "Nath, Arindam" <Arindam.Nath@amd.com>
To: Daniel Kiper <dkiper@net-space.pl>, The development of GNU GRUB
	<grub-devel@gnu.org>
Subject: RE: [PATCH] i386/linux: add support for ext_lfb_base
Thread-Topic: [PATCH] i386/linux: add support for ext_lfb_base
Thread-Index: AQHUDib2DqC+x7fBo0S0OELiWAR9vqSCjWgAgAADl3A=
Date: Fri, 6 Jul 2018 18:27:32 +0000
Message-ID: <MWHPR12MB15186ABE096FD165A75867739C470@MWHPR12MB1518.namprd12.prod.outlook.com>
References: <20180627145541.3652-1-arindam.nath@amd.com>
	<20180706181210.GD14342@router-fw-old.local.net-space.pl>
In-Reply-To: <20180706181210.GD14342@router-fw-old.local.net-space.pl>
Accept-Language: en-IN, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: spf=none (sender IP is )
	smtp.mailfrom=Arindam.Nath@amd.com; 
x-originating-ip: [202.56.249.162]
x-ms-publictraffictype: Email
x-microsoft-exchange-diagnostics: 1; MWHPR12MB1342;
	7:W6FclcuDK81sgb/X+u4HqyrXhwqsrK7GtnlAB1560jP/hvkJVD9fc/ZmdvwEvF3eJIIXOSJDuXKtuW+8IdiwrpW7j7zSyQvIbaXSGdw5B/q/TlKC0LD41ihCU5MY5e2CRG/GxLxgZCkeyPxot3nkFQzE4TmTs3A5mg13wtBL3lm0JR/pO7qH+2UIAERgeR28gCzhSaICipqz2z7A7L07i+moetcTeYJFw18TNfeI9Mr8KLVIQbzZfRUD+crn1bnO;
	20:B0FO5FJffr0AaMuLvnyJkVAuuhsWJ+xRyEqhhckin2nwbo5KCt/r47VL2jMYvZbsZeXFroOkc1hw4UZXYM25V+e3ECfdzoLxeEsJV/YRJ7ZkvVhPTasgtU+6/njGAINN83LA8w8LwicCo92K/qqA9JIH2+vZT5zkSWNI5EH63YtfXfcGLcZk2RnSgYZBAyGRnJ8nIi1F54aZS8YC+mkUeU5MTleHD21hXrNNXE0IeUuJlvRHLWL3vdzgvnggbkTx
x-ms-exchange-antispam-srfa-diagnostics: SOS;
x-ms-office365-filtering-correlation-id: 658a16dc-de8f-4593-9c9d-08d5e36e23da
x-ms-office365-filtering-ht: Tenant
x-microsoft-antispam: UriScan:; BCL:0; PCL:0;
	RULEID:(7020095)(4652040)(8989117)(5600053)(711020)(48565401081)(4534165)(4627221)(201703031133081)(201702281549075)(8990107)(2017052603328)(7153060)(7193020);
	SRVR:MWHPR12MB1342; 
x-ms-traffictypediagnostic: MWHPR12MB1342:
x-microsoft-antispam-prvs: <MWHPR12MB134252365B42A74C8BF0B23C9C470@MWHPR12MB1342.namprd12.prod.outlook.com>
x-exchange-antispam-report-test: UriScan:(22074186197030)(767451399110);
x-ms-exchange-senderadcheck: 1
x-exchange-antispam-report-cfa-test: BCL:0; PCL:0;
	RULEID:(8211001083)(6040522)(2401047)(8121501046)(5005006)(93006095)(93001095)(10201501046)(3002001)(3231254)(944501410)(52105095)(6055026)(149027)(150027)(6041310)(201703131423095)(201702281528075)(20161123555045)(201703061421075)(201703061406153)(20161123560045)(20161123562045)(20161123558120)(20161123564045)(6072148)(201708071742011)(7699016);
	SRVR:MWHPR12MB1342; BCL:0; PCL:0; RULEID:; SRVR:MWHPR12MB1342; 
x-forefront-prvs: 0725D9E8D0
x-forefront-antispam-report: SFV:NSPM;
	SFS:(10009020)(376002)(136003)(346002)(366004)(396003)(39860400002)(51444003)(189003)(199004)(13464003)(66066001)(81166006)(3846002)(81156014)(478600001)(55016002)(8676002)(5660300001)(68736007)(305945005)(6116002)(7736002)(97736004)(6246003)(229853002)(53936002)(74316002)(25786009)(33656002)(72206003)(6436002)(9686003)(8936002)(14454004)(575784001)(86362001)(102836004)(486006)(53546011)(6506007)(99286004)(5250100002)(106356001)(2906002)(76176011)(11346002)(7696005)(105586002)(476003)(186003)(256004)(446003)(2900100001)(110136005)(26005)(316002)(14444005);
	DIR:OUT; SFP:1101; SCL:1; SRVR:MWHPR12MB1342;
	H:MWHPR12MB1518.namprd12.prod.outlook.com; FPR:; SPF:None;
	LANG:en; PTR:InfoNoRecords; MX:1; A:1; 
received-spf: None (protection.outlook.com: amd.com does not designate
	permitted sender hosts)
x-microsoft-antispam-message-info: 7QKGKW1kw6guFu4FrVsJAT29T47o/En8sufSQHYpRbP6WGy6q8bl1xeZuSy1UFbv075/XnoImUvlANR8bV77XiehJdzQLo74+ME6Ci+RSzJy5VBFx8p3oJgM0V4BQjQOoSgC533bsTPAhuryIbJpr8rNjpJOwc8zW6/1kq/F1LzWsSzURp0E1Lm5aHma0wgngmThbRv982i0g3A6wqBUvkdTdSX9++4dNMtUvqVQV/9davLzGUa7QDrWGsAkq/o/9pERf6PJuWVfiZP5mJ30l5wShREee29eUnad5XpQB82jVg3jT8fDSVjzagG+VvN4Np9UrIWQJSmbKHcnCFhvmIPM6ip7GOiWxPpHJZxEBOA=
spamdiagnosticoutput: 1:99
spamdiagnosticmetadata: NSPM
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 658a16dc-de8f-4593-9c9d-08d5e36e23da
X-MS-Exchange-CrossTenant-originalarrivaltime: 06 Jul 2018 18:27:32.8388 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MWHPR12MB1342
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8 [fuzzy]
X-Received-From: 104.47.36.51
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
X-List-Received-Date: Fri, 06 Jul 2018 18:27:42 -0000

> -----Original Message-----
> From: Daniel Kiper <dkiper@net-space.pl>
> Sent: Friday, July 6, 2018 11:42 PM
> To: The development of GNU GRUB <grub-devel@gnu.org>
> Cc: Nath, Arindam <Arindam.Nath@amd.com>
> Subject: Re: [PATCH] i386/linux: add support for ext_lfb_base
>=20
> On Wed, Jun 27, 2018 at 08:25:41PM +0530, Arindam Nath wrote:
> > The EFI Graphics Output Protocol can return a 64-bit
> > linear frame buffer address in some firmware/BIOS
> > implementations. We currently only store the lower
> > 32-bits in the lfb_base. This will eventually be
> > passed to Linux kernel and the efifb driver will
> > incorrectly interpret the framebuffer address as
> > 32-bit address.
> >
> > The Linux kernel has already added support to handle
> > 64-bit linear framebuffer address in the efifb driver
> > since quite some time now.
> >
> > This patch adds the support for 64-bit linear frame
> > buffer address in GRUB to address the above mentioned
> > scenario.
> >
> > Signed-off-by: Arindam Nath <arindam.nath@amd.com>
> > ---
> >  grub-core/loader/i386/linux.c | 2 ++
> >  include/grub/i386/linux.h     | 5 ++++-
> >  2 files changed, 6 insertions(+), 1 deletion(-)
> >
> > diff --git a/grub-core/loader/i386/linux.c b/grub-core/loader/i386/linu=
x.c
> > index 083f9417c..1644e8132 100644
> > --- a/grub-core/loader/i386/linux.c
> > +++ b/grub-core/loader/i386/linux.c
> > @@ -306,6 +306,8 @@ grub_linux_setup_video (struct
> linux_kernel_params *params)
> >    params->lfb_line_len =3D mode_info.pitch;
> >
> >    params->lfb_base =3D (grub_size_t) framebuffer;
>=20
> I think that you should add this:
>=20
> #if defined (GRUB_MACHINE_EFI) && defined (__x86_64__)
>=20
> > +  params->ext_lfb_base =3D (grub_size_t) (((grub_uint64_t)(grub_size_t=
)
> framebuffer) >> 32);
> > +  params->capabilities |=3D VIDEO_CAPABILITY_64BIT_BASE;
>=20
> #endif

That makes sense. Will add the #if in next version of patch.

>=20
> .. or at least #ifdef __x86_64__...
>=20
> >    params->lfb_size =3D ALIGN_UP (params->lfb_line_len * params-
> >lfb_height, 65536);
> >
> >    params->red_mask_size =3D mode_info.red_mask_size;
> > diff --git a/include/grub/i386/linux.h b/include/grub/i386/linux.h
> > index da0ca3b83..e3f91e7c0 100644
> > --- a/include/grub/i386/linux.h
> > +++ b/include/grub/i386/linux.h
> > @@ -188,8 +188,11 @@ struct linux_kernel_params
> >    grub_uint16_t lfb_pages;		/* 32 */
> >    grub_uint16_t vesa_attrib;		/* 34 */
> >    grub_uint32_t capabilities;		/* 36 */
> > +#define VIDEO_CAPABILITY_SKIP_QUIRKS	(1 << 0)
> > +#define VIDEO_CAPABILITY_64BIT_BASE	(1 << 1)	/* Frame buffer base
> is 64-bit */
>=20
> My I ask you to put this constants definitions at the
> beginning of the file together with other constants?

Will do. Thanks.

Arindam
>=20
> Daniel

