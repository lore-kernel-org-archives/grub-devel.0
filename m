Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fdweh-0007ae-Vl
	for mharc-grub-devel@gnu.org; Fri, 13 Jul 2018 07:54:36 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51416)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Arindam.Nath@amd.com>) id 1fdwef-0007aY-TP
	for grub-devel@gnu.org; Fri, 13 Jul 2018 07:54:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Arindam.Nath@amd.com>) id 1fdwec-00083B-PC
	for grub-devel@gnu.org; Fri, 13 Jul 2018 07:54:33 -0400
Received: from mail-co1nam03on0073.outbound.protection.outlook.com
	([104.47.40.73]:52796
	helo=NAM03-CO1-obe.outbound.protection.outlook.com)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <Arindam.Nath@amd.com>)
	id 1fdwec-00082R-AI
	for grub-devel@gnu.org; Fri, 13 Jul 2018 07:54:30 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=amdcloud.onmicrosoft.com; s=selector1-amd-com;
	h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
	bh=6nP2JgoV4EWScRPirotOiiZV53AqzGTFgoeZolBI8z0=;
	b=KRsa3Dxn1WGqXHVXdN1SpmEe/A5/eNQ1Z64KSo2EGv1YDl92G8AogOICj5ubkv2Y2+aRxyHwgVrps/h87NDLBDN4QoJXqKQEr3iaFiIm+m+VkcMn/XOqnBb183bOZH2C1aalsnTrryMVZI8tmo7mg/VH3wSiCtIHHK2V03c0lQU=
Received: from MWHPR12MB1518.namprd12.prod.outlook.com (10.172.53.150) by
	MWHPR12MB1709.namprd12.prod.outlook.com (10.175.54.148) with Microsoft
	SMTP
	Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
	15.20.930.21; Fri, 13 Jul 2018 11:54:27 +0000
Received: from MWHPR12MB1518.namprd12.prod.outlook.com
	([fe80::5193:cc0:58a5:6c31]) by MWHPR12MB1518.namprd12.prod.outlook.com
	([fe80::5193:cc0:58a5:6c31%8]) with mapi id 15.20.0930.016;
	Fri, 13 Jul 2018 11:54:27 +0000
From: "Nath, Arindam" <Arindam.Nath@amd.com>
To: Daniel Kiper <dkiper@net-space.pl>
CC: "grub-devel@gnu.org" <grub-devel@gnu.org>, Arindam Nath
	<anath.amd@gmail.com>
Subject: RE: [PATCH v3] i386/linux: add support for ext_lfb_base
Thread-Topic: [PATCH v3] i386/linux: add support for ext_lfb_base
Thread-Index: AQHUGeTftAbyVp3geUmY/nFGjLF5ZqSNC1WAgAAAx8A=
Date: Fri, 13 Jul 2018 11:54:27 +0000
Message-ID: <MWHPR12MB1518B44D9705587D2BF3A1909C580@MWHPR12MB1518.namprd12.prod.outlook.com>
References: <20180712115419.GA6526@router-fw-old.local.net-space.pl>
	<20180712133249.21381-1-arindam.nath@amd.com>
	<20180713114931.GA16864@router-fw-old.local.net-space.pl>
In-Reply-To: <20180713114931.GA16864@router-fw-old.local.net-space.pl>
Accept-Language: en-IN, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: spf=none (sender IP is )
	smtp.mailfrom=Arindam.Nath@amd.com; 
x-originating-ip: [202.56.249.162]
x-ms-publictraffictype: Email
x-microsoft-exchange-diagnostics: 1; MWHPR12MB1709;
	7:8wzjCar0nt8+XIrUGG3at8fNZ/3DhNfNWmebYXtNiWe9W+YgZC1LgCSDK3ya19fsDADNPFf+heKhR3qzmiIEsPx9Bw3VOYJ5Q1gtdNKbVnBeHgp2LUgNrYiK/g9E45YRbaYADEPP3xMONqKgWd4xP6knNHXbx1NMBTM3JTkf2e3JjKJ/na0YxU8Et2U/ElFL5YI7dtTh9zu9RyELYGeDwloK2NuKZM4+mQ5gr3dN6gqn7XJCmg9pvjfYrHceZP3l;
	20:T6j96Pk68fiVjOz+n1gCLgM5kY0iCRtI+ytVMCXBP7gLnKx2+x2askiBXIShtf4XTUOWfryFKCWOPEHoEWmrjUTu5y91bV3d+/sEzJPD2tnP3OVyyznZ9TkNrmZd58YKB2jUkF8MlBRAvxxWUA0SlQNa0V8IijDIkJTnMCWmA4NZHEiTufaKnQQn4BFVNrk6Dmkhrg1ZaymzedFmNscf6QaYcZi/jsbl78ojx5SD7RHOCEfRu2L8hGTu4YnCmkT3
x-ms-exchange-antispam-srfa-diagnostics: SOS;
x-ms-office365-filtering-correlation-id: 2258d9da-feb8-4869-64d0-08d5e8b7629d
x-ms-office365-filtering-ht: Tenant
x-microsoft-antispam: UriScan:; BCL:0; PCL:0;
	RULEID:(7020095)(4652040)(8989117)(5600053)(711020)(4534165)(4627221)(201703031133081)(201702281549075)(8990107)(48565401081)(2017052603328)(7153060)(7193020);
	SRVR:MWHPR12MB1709; 
x-ms-traffictypediagnostic: MWHPR12MB1709:
x-microsoft-antispam-prvs: <MWHPR12MB1709D56B61622F78595BF7929C580@MWHPR12MB1709.namprd12.prod.outlook.com>
x-exchange-antispam-report-test: UriScan:(22074186197030)(85827821059158)(767451399110); 
x-ms-exchange-senderadcheck: 1
x-exchange-antispam-report-cfa-test: BCL:0; PCL:0;
	RULEID:(8211001083)(6040522)(2401047)(8121501046)(5005006)(10201501046)(93006095)(93001095)(3231311)(944501410)(52105095)(3002001)(6055026)(149027)(150027)(6041310)(201703131423095)(201702281528075)(20161123555045)(201703061421075)(201703061406153)(20161123560045)(20161123562045)(20161123558120)(20161123564045)(6072148)(201708071742011)(7699016);
	SRVR:MWHPR12MB1709; BCL:0; PCL:0; RULEID:; SRVR:MWHPR12MB1709; 
x-forefront-prvs: 07326CFBC4
x-forefront-antispam-report: SFV:NSPM;
	SFS:(10009020)(366004)(346002)(376002)(136003)(396003)(39860400002)(13464003)(189003)(199004)(76176011)(74316002)(5250100002)(39060400002)(55016002)(102836004)(11346002)(476003)(54906003)(6246003)(26005)(53546011)(6116002)(105586002)(3846002)(6916009)(99286004)(6506007)(106356001)(14454004)(186003)(486006)(53936002)(33656002)(66066001)(7736002)(6436002)(8936002)(2906002)(68736007)(81156014)(8676002)(97736004)(81166006)(86362001)(25786009)(305945005)(316002)(5660300001)(229853002)(478600001)(7696005)(345774005)(446003)(72206003)(256004)(4326008)(2900100001)(9686003);
	DIR:OUT; SFP:1101; SCL:1; SRVR:MWHPR12MB1709;
	H:MWHPR12MB1518.namprd12.prod.outlook.com; FPR:; SPF:None;
	LANG:en; PTR:InfoNoRecords; MX:1; A:1; 
received-spf: None (protection.outlook.com: amd.com does not designate
	permitted sender hosts)
x-microsoft-antispam-message-info: 1niapzjDicgErv/u0XLFk88/J9Qhvaar+/BKr0naqMq6sALUTTZX29DBYVq9fPo8dKFm473H9rnR70pneZijiep7zunOUjx5byJRz6oJetATyD1CUEiUF64kghvVjfRLXdeV2UeSK6AeKfejvtJPr5vKh7MzBd3fhDRvI2vE0faUMf/zA8ZnX/FUsjAdNyiIR+hsgqjX3fXUlClEZFq/RKhFN051+nfnLqlGnZMElYpC65accnWJJ9MrNZJ4Vl6zbDglVGOPxURETx6Qes/Ha2gk+XowjctW4qXTElZwA8c4aZ4kzH0P6jzcVlUSNhQJBFfWk+N/t5jKA+PH86jcXfjry9TRBxxzi5gCquprTsM=
spamdiagnosticoutput: 1:99
spamdiagnosticmetadata: NSPM
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2258d9da-feb8-4869-64d0-08d5e8b7629d
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Jul 2018 11:54:27.2713 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MWHPR12MB1709
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8 [fuzzy]
X-Received-From: 104.47.40.73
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
X-List-Received-Date: Fri, 13 Jul 2018 11:54:35 -0000

> -----Original Message-----
> From: Daniel Kiper <dkiper@net-space.pl>
> Sent: Friday, July 13, 2018 5:20 PM
> To: Nath, Arindam <Arindam.Nath@amd.com>
> Cc: grub-devel@gnu.org; Daniel Kiper <dkiper@net-space.pl>; Arindam Nath
> <anath.amd@gmail.com>
> Subject: Re: [PATCH v3] i386/linux: add support for ext_lfb_base
>=20
> On Thu, Jul 12, 2018 at 07:02:49PM +0530, Arindam Nath wrote:
> > From: Arindam Nath <anath.amd@gmail.com>
> >
> > Signed-off-by: Arindam Nath <arindam.nath@amd.com>
> > ---
> > Cc: Daniel Kiper <dkiper@net-space.pl>
> > ---
> > v1:
> >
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
> > v2: changes suggested by Daniel
> >
> >   - added #if defined (GRUB_MACHINE_EFI) && defined (__x86_64__)
> >   - moved constant definitions to the beginning of header file
> >
> > v3: changes suggested by Daniel
> >
> >   - moved patch version info below SOB
> >   - added empty lines above and below the modified lines
> >   - removed unnecessary #if and #endif from header file
>=20
> Code looks good but the commit message is a mess. The commit message
> should look like this in your editor.
>=20
>=20
> i386/linux: add support for ext_lfb_base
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
> Cc: Daniel Kiper <dkiper@net-space.pl>
>=20
> v2: changes suggested by Daniel
>   - added #if defined (GRUB_MACHINE_EFI) && defined (__x86_64__)
>   - moved constant definitions to the beginning of header file
>=20
> v3: changes suggested by Daniel
>   - moved patch version info below SOB
>   - added empty lines above and below the modified lines
>   - removed unnecessary #if and #endif from header file
>=20
>=20
> I will fix that before committing the patch. I will do
> that in a week or so if there are no objections.

Thanks.

>=20
> Next time please adhere to the commit message layout presented above.

Will do.

Arindam
>=20
> Thank you for doing the work.
>=20
> Daniel

