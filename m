Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YKsIR-0005GS-LF
	for mharc-grub-devel@gnu.org; Mon, 09 Feb 2015 12:38:55 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40951)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rajatjain@juniper.net>) id 1YKsIL-00058Q-Sb
	for grub-devel@gnu.org; Mon, 09 Feb 2015 12:38:54 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rajatjain@juniper.net>) id 1YKsII-000635-Jd
	for grub-devel@gnu.org; Mon, 09 Feb 2015 12:38:49 -0500
Received: from mail-bl2on0120.outbound.protection.outlook.com
	([65.55.169.120]:5184
	helo=na01-bl2-obe.outbound.protection.outlook.com)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rajatjain@juniper.net>) id 1YKsII-00062V-BB
	for grub-devel@gnu.org; Mon, 09 Feb 2015 12:38:46 -0500
Received: from DM2PR05MB975.namprd05.prod.outlook.com (10.141.176.28) by
	DM2PR05MB365.namprd05.prod.outlook.com (10.141.98.13) with Microsoft
	SMTP Server (TLS) id 15.1.81.19; Mon, 9 Feb 2015 17:38:43 +0000
Received: from DM2PR05MB975.namprd05.prod.outlook.com ([10.141.176.28]) by
	DM2PR05MB975.namprd05.prod.outlook.com ([10.141.176.28]) with mapi id
	15.01.0081.018; Mon, 9 Feb 2015 17:38:43 +0000
From: Rajat Jain <rajatjain@juniper.net>
To: Prarit Bhargava <prarit@redhat.com>
Subject: RE: [PATCH v2] Add a module for retrieving SMBIOS information
Thread-Topic: [PATCH v2] Add a module for retrieving SMBIOS information
Thread-Index: AQHQRIV3Vpv+YTIfjU2SpYLDBkUjjpzoknmw
Date: Mon, 9 Feb 2015 17:38:43 +0000
Message-ID: <DM2PR05MB975EEB8FCC484E548D11D9BB4270@DM2PR05MB975.namprd05.prod.outlook.com>
References: <87wq3s5j49.fsf@gmail.com> <54D8AB80.9000804@redhat.com>
	<DM2PR05MB975471230039CDE56338CBFB4270@DM2PR05MB975.namprd05.prod.outlook.com>
	<54D8E032.4040206@redhat.com>
In-Reply-To: <54D8E032.4040206@redhat.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [66.129.239.16]
authentication-results: redhat.com; dkim=none (message not signed)
	header.d=none;
x-microsoft-antispam: BCL:0;PCL:0;RULEID:;SRVR:DM2PR05MB365;
x-exchange-antispam-report-test: UriScan:;
x-exchange-antispam-report-cfa-test: BCL:0;PCL:0;RULEID:;SRVR:DM2PR05MB365;
x-forefront-prvs: 04825EA361
x-forefront-antispam-report: SFV:NSPM;
	SFS:(10019020)(6009001)(24454002)(164054003)(13464003)(377454003)(479174004)(40100003)(2900100001)(2950100001)(66066001)(102836002)(122556002)(1720100001)(15975445007)(77096005)(76176999)(33656002)(93886004)(50986999)(54356999)(86362001)(46102003)(110136001)(62966003)(92566002)(19580405001)(19580395003)(99286002)(106116001)(77156002)(74316001)(87936001)(76576001)(2656002);
	DIR:OUT; SFP:1102; SCL:1; SRVR:DM2PR05MB365;
	H:DM2PR05MB975.namprd05.prod.outlook.com; FPR:; SPF:None;
	MLV:sfv; LANG:en; 
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-OriginatorOrg: juniper.net
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Feb 2015 17:38:43.0962 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: bea78b3c-4cdb-4130-854a-1d193232e5f4
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM2PR05MB365
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8
X-Received-From: 65.55.169.120
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>,
	David Michael <fedora.dm0@gmail.com>,
	Raghuraman Thirumalairajan <rthirumal@juniper.net>, Andrei
	Borzenkov <arvidjaar@gmail.com>, Leif Lindholm <leif.lindholm@linaro.org>,
	Sanjay Jain <sanjayj@juniper.net>, Stu Grossman <grossman@juniper.net>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 09 Feb 2015 17:38:54 -0000

Hello Prarit,

> -----Original Message-----
> From: Prarit Bhargava [mailto:prarit@redhat.com]
> Sent: Monday, February 09, 2015 8:29 AM
> To: Rajat Jain
> Cc: David Michael; grub-devel@gnu.org; Leif Lindholm; Andrei Borzenkov;
> Sanjay Jain; Raghuraman Thirumalairajan; Stu Grossman
> Subject: Re: [PATCH v2] Add a module for retrieving SMBIOS information
>=20
>=20
>=20
> On 02/09/2015 10:27 AM, Rajat Jain wrote:
> > Hello,
> >
> >>> 1) We have a board that boots Linux and this board itself can be
> >>> plugged
> >> into one of different chassis types. We need to pass different
> >> parameters to the kernel based on the "CHASSIS_TYPE" information that
> >> is passed by the bios in the DMI / SMBIOS tables.
> >
> > Actually, I had simplified the problem statement, to avoid complicating=
 the
> discussion. Basically, we have enhanced the grub with a "devicetree"
> command that supplies a flattened device tree to the kernel (just like u-=
boot
> or others do in embedded world).
> >
> > http://www.denx.de/wiki/view/DULG/LinuxFDTBlob
> >
> > However, we need to pass different flattened device tree to the kernel
> based on different CHASSIS_TYPE. (because different chassis have differen=
t
> hardware components, slots etc that need to be handled differently).
> >
> >>>
> >>
> >> Whups ... somehow stripped all the cc's on my original reply.
> >>
> >> why isn't 1) already in the kernel itself?
> >
> > I hope my problem statement clarification above makes it clearer.
> However, I think the problem is more generic - essentially depending on t=
he
> current machine type, we may have to do different things on different
> platforms, such as:
> > * Loading different kernels / initrd / device tree etc.
> > * Passing different kernel parameters for:
> > 	- different root fs mount points (root=3D/dev/sda[a/b/c/d]......)
> > 	- enabling disabling different kernel features / drivers / subsystem
> (pci=3D[nocrs/use_crs]...)
> > 	- etc.
> >
>=20
> Well I understand the request for different kernels, but 1) implies that =
you're
> adding additional kernel parameters based on the CHASSIS type?  So I'm
> wondering why you're not making some boot time decision based on the
> CHASSIS type instead of a bootloader time decision.

Oh OK. I guess you are saying why not read the CHASSIS_TYPE in the kernel a=
nd take different paths depending on the value? The reason is because we ma=
y want to pass different kernel options that *exist today*. (E.g. different=
 root file systems, or hw tuning parametes etc). Ideally once deployed, we =
neither want to change the bootloader, nor the kernel since that would requ=
ire a recompilation which is best avoided. If something changes, it is much=
 easier to change the grub config file which can be changed anytime, and th=
us we are requesting the *capability* to do it in a grub script or config f=
ile.

>=20
> /me is not against the patchset.  I think the idea of booting different k=
ernels
> based on the HW sounds reasonable from a administration perspective.

Yup, understood.=20

Also from admin perspective, I'm suggesting that we may need tune the kerne=
l differently depending on the HW.

Thanks,

Rajat

>=20
> P.
> > Thanks,
> >
> > Rajat
> >
> >
> >
> >> -----Original Message-----
> >> From: Prarit Bhargava [mailto:prarit@redhat.com]
> >> Sent: Monday, February 09, 2015 4:44 AM
> >> To: David Michael
> >> Cc: grub-devel@gnu.org; Leif Lindholm; Andrei Borzenkov; Rajat Jain;
> >> Sanjay Jain; Raghuraman Thirumalairajan; Stu Grossman
> >> Subject: Re: [PATCH v2] Add a module for retrieving SMBIOS
> >> information
> >>
> >> On 02/08/2015 01:54 PM, David Michael wrote:
> >>> The following are two use cases from Rajat Jain <rajatjain@juniper.ne=
t>:
> >>>
> >>> 1) We have a board that boots Linux and this board itself can be
> >>> plugged
> >> into one of different chassis types. We need to pass different
> >> parameters to the kernel based on the "CHASSIS_TYPE" information that
> >> is passed by the bios in the DMI / SMBIOS tables.
> >>>
> >>
> >> Whups ... somehow stripped all the cc's on my original reply.
> >>
> >> why isn't 1) already in the kernel itself?
> >>
> >> P.
> >

