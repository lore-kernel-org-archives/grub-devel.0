Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fYsqp-00032m-GQ
	for mharc-grub-devel@gnu.org; Fri, 29 Jun 2018 08:50:11 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50844)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Arindam.Nath@amd.com>) id 1fYsMI-0006si-Rt
	for grub-devel@gnu.org; Fri, 29 Jun 2018 08:18:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Arindam.Nath@amd.com>) id 1fYsME-0005s8-Pe
	for grub-devel@gnu.org; Fri, 29 Jun 2018 08:18:38 -0400
Received: from mail-sn1nam02on0084.outbound.protection.outlook.com
	([104.47.36.84]:30125
	helo=NAM02-SN1-obe.outbound.protection.outlook.com)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <Arindam.Nath@amd.com>)
	id 1fYsME-0005pK-EK
	for grub-devel@gnu.org; Fri, 29 Jun 2018 08:18:34 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=amdcloud.onmicrosoft.com; s=selector1-amd-com;
	h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
	bh=ha7RzhzkKIoZuqnfbep9MnOzr0jTgancdC/j6TwxgOs=;
	b=NkBmYbvFI4cfPx4P9RYx3O7kjHvfG2B+T/NHkyHLraXIr4GWk3tdSHkxcQwt/jp2x7J4cgk+UYM7R9dYNfakmmfQ8V2Xfoipvee+z8DNHo+jTecPWseHNVgWbkCHP/WYEdal/K5QVczSQCiL6YmEokfTGCvOdUh7mEPWfSW9fbY=
Received: from MWHPR12MB1518.namprd12.prod.outlook.com (10.172.53.150) by
	MWHPR12MB1581.namprd12.prod.outlook.com (10.172.55.151) with Microsoft
	SMTP
	Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
	15.20.906.24; Fri, 29 Jun 2018 12:18:31 +0000
Received: from MWHPR12MB1518.namprd12.prod.outlook.com
	([fe80::5193:cc0:58a5:6c31]) by MWHPR12MB1518.namprd12.prod.outlook.com
	([fe80::5193:cc0:58a5:6c31%8]) with mapi id 15.20.0906.023;
	Fri, 29 Jun 2018 12:18:30 +0000
From: "Nath, Arindam" <Arindam.Nath@amd.com>
To: "phcoder@gmail.com" <phcoder@gmail.com>, "Nath, Arindam"
	<Arindam.Nath@amd.com>, "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: RE: [PATCH] i386/linux: add support for ext_lfb_base
Thread-Topic: [PATCH] i386/linux: add support for ext_lfb_base
Thread-Index: AQHUDib2DqC+x7fBo0S0OELiWAR9vqR3KL9A
Date: Fri, 29 Jun 2018 12:18:29 +0000
Message-ID: <MWHPR12MB151856BE5AE4D70ACAD82A639C4E0@MWHPR12MB1518.namprd12.prod.outlook.com>
References: <20180627145541.3652-1-arindam.nath@amd.com>
In-Reply-To: <20180627145541.3652-1-arindam.nath@amd.com>
Accept-Language: en-IN, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: spf=none (sender IP is )
	smtp.mailfrom=Arindam.Nath@amd.com; 
x-originating-ip: [202.56.249.162]
x-ms-publictraffictype: Email
x-microsoft-exchange-diagnostics: 1; MWHPR12MB1581;
	7:VKbyNnqxHP32K2XeOnGoqDUYz5ciIr4wdcHOefu3X1MXvGbgtCcN2BV32kVJpzpUc0mZwP4eJ1wBY8oA22lfXBC7kcVL+q7nxdACXRKSU5e3oJjmnhGqaQkyLoFQiaZeGKvY27mjRHNhpIi5HL4jiECqa4hD29BKwdl/HWYh3Z2eU+i75sbjmmBDjDic5ABljTI+H+FbrprW40CIwzDvaZVjtSU9H7sAMMfKHrMPFwXobQ1cbaVcGxebHzW+fCrR;
	20:tWUvkFMcM0FwGMyvwtVhybNqXBI5KHJZ9QXiFnkw5pZ32K/p3qNYK+6SlfZ74AEUyYBdY3uKv63223DJVrXUoY2VcoRrBsfKQVRUIVXqxb0phhWIywmXOZjkPG9vamUkUSv7Z+Cf5QhBQuhCKvE/1UU98RZmPefRUdomae+gDyxrlUsqQobf9w4nL/2E7w1F3WNuUq0ojzatojki+Pkgk1OcoKWPDAec+PPGtJoyZshTdMYP6ZvpIkmwOwkcjFJC
x-ms-exchange-antispam-srfa-diagnostics: SOS;SOR;
x-forefront-antispam-report: SFV:SKI; SCL:-1; SFV:NSPM;
	SFS:(10009020)(346002)(136003)(396003)(366004)(39860400002)(376002)(189003)(199004)(13464003)(6246003)(68736007)(5660300001)(102836004)(229853002)(55016002)(316002)(7696005)(99286004)(76176011)(2501003)(5250100002)(97736004)(14444005)(110136005)(53546011)(6436002)(256004)(6506007)(9686003)(3846002)(8936002)(446003)(186003)(26005)(478600001)(2900100001)(33656002)(14454004)(72206003)(53936002)(39060400002)(6116002)(105586002)(305945005)(486006)(74316002)(476003)(7736002)(2906002)(8676002)(81156014)(81166006)(86362001)(575784001)(106356001)(11346002)(25786009)(66066001);
	DIR:OUT; SFP:1101; SCL:1; SRVR:MWHPR12MB1581;
	H:MWHPR12MB1518.namprd12.prod.outlook.com; FPR:; SPF:None;
	LANG:en; PTR:InfoNoRecords; MX:1; A:1; 
x-ms-office365-filtering-correlation-id: 2c03bde1-ce2d-4745-145b-08d5ddba6cd6
x-ms-office365-filtering-ht: Tenant
x-microsoft-antispam: UriScan:; BCL:0; PCL:0;
	RULEID:(7020095)(4652040)(8989117)(4534165)(4627221)(201703031133081)(201702281549075)(8990107)(5600026)(711020)(48565401081)(2017052603328)(7153060)(7193020);
	SRVR:MWHPR12MB1581; 
x-ms-traffictypediagnostic: MWHPR12MB1581:
x-microsoft-antispam-prvs: <MWHPR12MB1581C441968ECFB9DF964DA19C4E0@MWHPR12MB1581.namprd12.prod.outlook.com>
x-exchange-antispam-report-test: UriScan:(22074186197030)(85827821059158)(767451399110); 
x-ms-exchange-senderadcheck: 1
x-exchange-antispam-report-cfa-test: BCL:0; PCL:0;
	RULEID:(8211001083)(6040522)(2401047)(8121501046)(5005006)(3002001)(10201501046)(93006095)(93001095)(3231254)(944501410)(52105095)(6055026)(149027)(150027)(6041310)(20161123560045)(201703131423095)(201702281528075)(20161123555045)(201703061421075)(201703061406153)(20161123564045)(20161123558120)(20161123562045)(6072148)(201708071742011)(7699016);
	SRVR:MWHPR12MB1581; BCL:0; PCL:0; RULEID:; SRVR:MWHPR12MB1581; 
x-forefront-prvs: 0718908305
received-spf: None (protection.outlook.com: amd.com does not designate
	permitted sender hosts)
x-microsoft-antispam-message-info: t/00xrLMnCyBP8eYId0w6rzPBbuWmFjOdmIofgopFiq5JUWYpTvYCuHkecTyF/n/FL+IVfyyuAseoEQntN1F5s9SbVp2UuDG2IlSFJkFlf1pcmfaV49QyGpgpzo8JKJ49hwj9SlG+U0rFyGSTkm91Onx8CLRpImdfLSBaGBULTlILePW0KBxF26MN5Alo9JlNR+4UDqNJr3zmQwN0miA5dBZ0qgge2GTDDgQZ3iRoMeNp/BYZzSpRomdJ+5XIFZ//4QVHoYC4c4Cd+vElS7Lj1Ta0kUx7Qge0MoKB8Ygq+vqdjbFY0aqJwmUvypu8GNAxMAe77DLS3VRiEyVH1qd0kwmh+wsp7amexxwtLb5h5k=
spamdiagnosticoutput: 1:99
spamdiagnosticmetadata: NSPM
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2c03bde1-ce2d-4745-145b-08d5ddba6cd6
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Jun 2018 12:18:30.1297 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MWHPR12MB1581
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8 [fuzzy]
X-Received-From: 104.47.36.84
X-Mailman-Approved-At: Fri, 29 Jun 2018 08:50:10 -0400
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
X-List-Received-Date: Fri, 29 Jun 2018 12:18:40 -0000

> -----Original Message-----
> From: Arindam Nath <anath.amd@gmail.com> On Behalf Of Arindam Nath
> Sent: Wednesday, June 27, 2018 8:26 PM
> To: grub-devel@gnu.org
> Cc: Nath, Arindam <Arindam.Nath@amd.com>
> Subject: [PATCH] i386/linux: add support for ext_lfb_base
>=20
> The EFI Graphics Output Protocol can return a 64-bit
> linear frame buffer address in some firmware/BIOS
> implementations. We currently only store the lower
> 32-bits in the lfb_base. This will eventually be
> passed to Linux kernel and the efifb driver will
> incorrectly interpret the framebuffer address as
> 32-bit address.
>=20
> The Linux kernel has already added support to handle
> 64-bit linear framebuffer address in the efifb driver
> since quite some time now.
>=20
> This patch adds the support for 64-bit linear frame
> buffer address in GRUB to address the above mentioned
> scenario.
>=20
> Signed-off-by: Arindam Nath <arindam.nath@amd.com>
> ---
>  grub-core/loader/i386/linux.c | 2 ++
>  include/grub/i386/linux.h     | 5 ++++-
>  2 files changed, 6 insertions(+), 1 deletion(-)
>=20
> diff --git a/grub-core/loader/i386/linux.c b/grub-core/loader/i386/linux.=
c
> index 083f9417c..1644e8132 100644
> --- a/grub-core/loader/i386/linux.c
> +++ b/grub-core/loader/i386/linux.c
> @@ -306,6 +306,8 @@ grub_linux_setup_video (struct linux_kernel_params
> *params)
>    params->lfb_line_len =3D mode_info.pitch;
>=20
>    params->lfb_base =3D (grub_size_t) framebuffer;
> +  params->ext_lfb_base =3D (grub_size_t) (((grub_uint64_t)(grub_size_t)
> framebuffer) >> 32);
> +  params->capabilities |=3D VIDEO_CAPABILITY_64BIT_BASE;
>    params->lfb_size =3D ALIGN_UP (params->lfb_line_len * params->lfb_heig=
ht,
> 65536);
>=20
>    params->red_mask_size =3D mode_info.red_mask_size;
> diff --git a/include/grub/i386/linux.h b/include/grub/i386/linux.h
> index da0ca3b83..e3f91e7c0 100644
> --- a/include/grub/i386/linux.h
> +++ b/include/grub/i386/linux.h
> @@ -188,8 +188,11 @@ struct linux_kernel_params
>    grub_uint16_t lfb_pages;		/* 32 */
>    grub_uint16_t vesa_attrib;		/* 34 */
>    grub_uint32_t capabilities;		/* 36 */
> +#define VIDEO_CAPABILITY_SKIP_QUIRKS	(1 << 0)
> +#define VIDEO_CAPABILITY_64BIT_BASE	(1 << 1)	/* Frame buffer base
> is 64-bit */
> +  grub_uint32_t ext_lfb_base;		/* 3a */
>=20
> -  grub_uint8_t padding3[0x40 - 0x3a];
> +  grub_uint8_t padding3[0x40 - 0x3e];
>=20
>    grub_uint16_t apm_version;		/* 40 */
>    grub_uint16_t apm_code_segment;	/* 42 */
> --
> 2.17.1

Could you help review the changes?

Thanks,
Arindam

