Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cUnvD-0006sN-Q2
	for mharc-grub-devel@gnu.org; Sat, 21 Jan 2017 00:09:03 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48058)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <keng-yu.lin@hpe.com>) id 1cUnvB-0006sF-Aa
	for grub-devel@gnu.org; Sat, 21 Jan 2017 00:09:02 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <keng-yu.lin@hpe.com>) id 1cUnv7-0005ZS-1j
	for grub-devel@gnu.org; Sat, 21 Jan 2017 00:09:01 -0500
Received: from mail-cys01nam02on0129.outbound.protection.outlook.com
	([104.47.37.129]:5792
	helo=NAM02-CY1-obe.outbound.protection.outlook.com)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <keng-yu.lin@hpe.com>) id 1cUnv6-0005UO-Ot
	for grub-devel@gnu.org; Sat, 21 Jan 2017 00:08:56 -0500
Received: from TU4PR84MB0254.NAMPRD84.PROD.OUTLOOK.COM (10.162.186.12) by
	TU4PR84MB0207.NAMPRD84.PROD.OUTLOOK.COM (10.162.187.21) with Microsoft
	SMTP Server (version=TLS1_2,
	cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384_P384) id
	15.1.860.13; Sat, 21 Jan 2017 03:37:48 +0000
Received: from TU4PR84MB0254.NAMPRD84.PROD.OUTLOOK.COM ([10.162.186.12]) by
	TU4PR84MB0254.NAMPRD84.PROD.OUTLOOK.COM ([10.162.186.12]) with mapi id
	15.01.0845.021; Sat, 21 Jan 2017 03:37:46 +0000
From: "Lin, Keng-Yu" <keng-yu.lin@hpe.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>, The development of GNU GRUB
	<grub-devel@gnu.org>
CC: "Lin, Ken (HPS OE-Linux TDC)" <ken.lin@hpe.com>, "Chang, Clay (HPS
	OE-Linux TDC)" <clayc@hpe.com>, "Knippers,
	Linda" <linda.knippers@hpe.com>, 
	"Ruan, Michael (HPS OE-Linux/VMware TDC)" <michael.ruan@hpe.com>
Subject: Re: [RFC 0/2] UEFI-based HTTP Boot
Thread-Topic: [RFC 0/2] UEFI-based HTTP Boot
Thread-Index: AQHScvR5IBLaEWyw3UOwXjuuQEHY86FBc0wAgADTC0U=
Date: Sat, 21 Jan 2017 03:37:46 +0000
Message-ID: <TU4PR84MB02546227C003EEB4E1E79BE4AB700@TU4PR84MB0254.NAMPRD84.PROD.OUTLOOK.COM>
References: <1484874801-15420-1-git-send-email-ken.lin@hpe.com>,
	<CAA91j0VtpjBk2GzXUR8U_k4sOYpfu2KuNp0gRqwhvApDZCX+RQ@mail.gmail.com>
In-Reply-To: <CAA91j0VtpjBk2GzXUR8U_k4sOYpfu2KuNp0gRqwhvApDZCX+RQ@mail.gmail.com>
Accept-Language: en-US, zh-TW
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: spf=none (sender IP is )
	smtp.mailfrom=keng-yu.lin@hpe.com; 
x-ms-exchange-messagesentrepresentingtype: 1
x-originating-ip: [59.115.43.34]
x-microsoft-exchange-diagnostics: 1; TU4PR84MB0207;
	7:PBE2WDlcqYBiZgR6KdmTgMZ92gIQwwkvg4w1v9InxjJBhOTz9Rdr/pWAd0Gf2vAVO2ZnXjJof9SCLyvr3MvDGoR1rtF7onjSGNtG9b7Hk4fMv3FbSp40HFF0kRQ7C/aiVYOZ4QjabN2bFHv8S9UFeTcFwbeY2rI+j1ryk1gPeHc5Bu/akLqsCXwZ2ZBd9tYTckdC3f3Z6u3nuUY/5xpAx4zKoY5d15uTtXkWBE4Rytv2gFZ69bMoj6PT3hYgsbnFxqHYnhV42ypSXqQBosbVmMk4rMTZlD3N0NwamVMHcBga6qkDqI/GULxtNxbcuDrm7WMiLVLVdZ+k9AcmBWKN34nApsS4SDMy0qUzPBmvtv6faS2ClBQpR1TH4N6VAn4xBPyV+rzIcHXb9jtUh5sesCswgC/g+hDC6SPAwrykuTzRwCPKJ1zkbinrqtNJ6TUa3MlntUsSJSh4LoqhZvR00A==
x-forefront-antispam-report: SFV:SKI; SCL:-1SFV:NSPM;
	SFS:(10019020)(6009001)(7916002)(189002)(377454003)(199003)(24454002)(92566002)(53936002)(5001770100001)(3280700002)(102836003)(2900100001)(4326007)(122556002)(2906002)(66066001)(106356001)(8936002)(68736007)(105586002)(3846002)(8676002)(6116002)(2950100002)(3660700001)(81156014)(86362001)(106116001)(7696004)(6506006)(76176999)(9686003)(38730400001)(54356999)(39060400001)(97736004)(77096006)(81166006)(229853002)(6306002)(6436002)(74316002)(50986999)(305945005)(5660300001)(101416001)(189998001)(7736002)(54906002)(33656002)(55016002);
	DIR:OUT; SFP:1102; SCL:1; SRVR:TU4PR84MB0207;
	H:TU4PR84MB0254.NAMPRD84.PROD.OUTLOOK.COM; FPR:; SPF:None;
	PTR:InfoNoRecords; MX:1; A:1; LANG:en; 
x-ms-office365-filtering-correlation-id: 853749e8-b910-430c-df56-08d441aeddca
x-microsoft-antispam: UriScan:;BCL:0;PCL:0;RULEID:(22001);SRVR:TU4PR84MB0207;
x-microsoft-antispam-prvs: <TU4PR84MB02071988FEC708DB9588D426AB700@TU4PR84MB0207.NAMPRD84.PROD.OUTLOOK.COM>
x-exchange-antispam-report-test: UriScan:(227479698468861)(226959686518644)(22074186197030)(166708455590820);
x-exchange-antispam-report-cfa-test: BCL:0; PCL:0;
	RULEID:(6040375)(601004)(2401047)(5005006)(8121501046)(3002001)(10201501046)(6055026)(6041248)(20161123564025)(20161123560025)(20161123562025)(20161123555025)(6072148)(6042181);
	SRVR:TU4PR84MB0207; BCL:0; PCL:0; RULEID:; SRVR:TU4PR84MB0207; 
x-forefront-prvs: 01949FE337
received-spf: None (protection.outlook.com: hpe.com does not designate
	permitted sender hosts)
spamdiagnosticoutput: 1:99
spamdiagnosticmetadata: NSPM
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-OriginatorOrg: hpe.com
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Jan 2017 03:37:46.5986 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 105b2061-b669-4b31-92ac-24d304d195dc
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TU4PR84MB0207
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8 [fuzzy]
X-Received-From: 104.47.37.129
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
X-List-Received-Date: Sat, 21 Jan 2017 05:09:02 -0000


The main reason is HTTPS. We've been looking at it for a while. Recently a =
few patches of HTTPS Boot were already merge in the EDK2 main tree (before =
this, it was in the EDK2-staging tree).

Please see: https://github.com/tianocore/edk2/search?q=3Dtls&type=3DCommits

For the software-based implementation, it will be a lot of works to support=
 this, e.g. interfaces to import or remove certificates, grub has to depend=
 on GnuTLS or OpenSSL libraries. This means that grub has to release a new =
version once GnuTLS or OpenSSL bump their ABIs, etc.

The ideal picture from us is as below:
 * For the UEFI firmware v2.4 and older: use the software-based HTTP boot. =
The limitation is this does not include HTTPS.

 * For the UEFI firmware v2.5 and newer: use the UEFI-based HTTP(S) boot (t=
his RFC patchset). Both HTTP and HTTPS are supported.

I hope this help you and the other maintainers understand the background of=
 the HTTP(s) Boot patches from us.
________________________________________
From: Andrei Borzenkov <arvidjaar@gmail.com>
Sent: Friday, January 20, 2017 10:50:56 PM
To: The development of GNU GRUB
Cc: Lin, Ken (HPS OE-Linux TDC); Chang, Clay (HPS OE-Linux TDC); Lin, Keng-=
Yu; Knippers, Linda; Ruan, Michael (HPS OE-Linux/VMware TDC)
Subject: Re: [RFC 0/2] UEFI-based HTTP Boot

On Fri, Jan 20, 2017 at 4:13 AM, Ken Lin <ken.lin@hpe.com> wrote:
> This RFC patchset is stacked on the previous HTTP boot patchset:
> https://lists.gnu.org/archive/html/grub-devel/2016-12/msg00088.html
> It re-uses some code from it, e.g. the DCHPACK
> with vendor_class_identifier=3DHTTPClient.
>
> Instead of implementing HTTP and HTTPS boot totally from software,
> UEFI firmware already defines APIs for HTTP(s).
> Please check UEFI spec. 2.5 and plus for the detail:
>
> 28.6 EFI HTTP Protocols
>

Without reviewing patches themselves - we usually prefer to rely on
firmware as little as possible. We already have HTTP support, so what
is missing in grub that requires what amounts to full
re-implementation? Cannot we rather fix our HTTP support instead? This
will automatically benefit all supported platforms, of which EFI is
just one.

> Then why two implementations? For older UEFI firmwares (UEFI 2.4 and olde=
r),
> the HTTP(s) APIs are not available. In the case,
> Grub can fall back to the software-based implementation.
> In the first patch of this patchset, grub-core/net/drivers/efi/efihttp.c:=
76 to 81
> is the code to query if the HTTP Protocol is supported by the UEFI firmwa=
re.
>
> This patchset was tested on QEMU+OVMF and it works flawlessly.
>
> The main goals of this RFC is to ask for opinions and suggestion to make
> the first patch modularized as much as possible.
> In the second patch, there is some codes related TCP re-transmission
> that need to pass by for the HTTP Boot to work.
>
> More details are described in the logs of each patch.
>
>
> Ken Lin (2):
>   net: add efihttp to do HTTP(S) Boot by UEFI HTTP Protocol
>   net: workaround to bypass corruption of the efihttp function pointer
>
>  grub-core/Makefile.core.def         |   1 +
>  grub-core/net/bootp.c               |   6 +
>  grub-core/net/drivers/efi/efihttp.c | 386 ++++++++++++++++++++++++++++++=
++++++
>  grub-core/net/drivers/efi/efinet.c  |   1 +
>  grub-core/net/net.c                 |  39 +++-
>  include/grub/efi/api.h              |  17 ++
>  include/grub/efi/http.h             | 221 +++++++++++++++++++++
>  include/grub/err.h                  |   3 +-
>  include/grub/net.h                  |   1 +
>  9 files changed, 672 insertions(+), 3 deletions(-)
>  create mode 100755 grub-core/net/drivers/efi/efihttp.c
>  create mode 100755 include/grub/efi/http.h
>
> --
> 2.7.4
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

