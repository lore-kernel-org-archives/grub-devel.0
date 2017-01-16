Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cT8k2-0000Lw-Kf
	for mharc-grub-devel@gnu.org; Mon, 16 Jan 2017 09:58:38 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46362)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <keng-yu.lin@hpe.com>) id 1cT5ez-00079H-1p
	for grub-devel@gnu.org; Mon, 16 Jan 2017 06:41:14 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <keng-yu.lin@hpe.com>) id 1cT5ev-00054K-Ty
	for grub-devel@gnu.org; Mon, 16 Jan 2017 06:41:13 -0500
Received: from mail-dm3nam03on0136.outbound.protection.outlook.com
	([104.47.41.136]:11040
	helo=NAM03-DM3-obe.outbound.protection.outlook.com)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <keng-yu.lin@hpe.com>) id 1cT5ev-00053X-MC
	for grub-devel@gnu.org; Mon, 16 Jan 2017 06:41:09 -0500
Received: from TU4PR84MB0254.NAMPRD84.PROD.OUTLOOK.COM (10.162.186.12) by
	TU4PR84MB0174.NAMPRD84.PROD.OUTLOOK.COM (10.162.187.155) with Microsoft
	SMTP Server (version=TLS1_2,
	cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384_P384) id
	15.1.845.12; Mon, 16 Jan 2017 09:07:54 +0000
Received: from TU4PR84MB0254.NAMPRD84.PROD.OUTLOOK.COM ([10.162.186.12]) by
	TU4PR84MB0254.NAMPRD84.PROD.OUTLOOK.COM ([10.162.186.12]) with mapi id
	15.01.0845.013; Mon, 16 Jan 2017 09:07:53 +0000
From: "Lin, Keng-Yu (HPS OE-Linux TDC)" <keng-yu.lin@hpe.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>, "arvidjaar@gmail.com"
	<arvidjaar@gmail.com>, "phcoder@gmail.com" <phcoder@gmail.com>,
	"daniel.kiper@oracle.com" <daniel.kiper@oracle.com>
CC: "mchang@suse.com" <mchang@suse.com>, "Lin, Ken (HPS OE-Linux TDC)"
	<ken.lin@hpe.com>, "Knippers, Linda" <linda.knippers@hpe.com>, "Ruan,
	Michael (HPS OE-Linux/VMware TDC)" <michael.ruan@hpe.com>, "Chang,
	Clay (HPS OE-Linux TDC)" <clayc@hpe.com>
Subject: RE: [PATCH v2 0/9] Add UEFI HTTP Boot support for IPv4 and IPv6
Thread-Topic: [PATCH v2 0/9] Add UEFI HTTP Boot support for IPv4 and IPv6
Thread-Index: AQHSXPo1yqL0JOJdi0qAsCD/4Vu29KE69FEQ
Date: Mon, 16 Jan 2017 09:07:53 +0000
Message-ID: <TU4PR84MB0254541DEC7F767D9244282BAB7D0@TU4PR84MB0254.NAMPRD84.PROD.OUTLOOK.COM>
References: <1482483252-8710-1-git-send-email-kengyu@hpe.com>
In-Reply-To: <1482483252-8710-1-git-send-email-kengyu@hpe.com>
Accept-Language: en-US, zh-TW
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: spf=none (sender IP is )
	smtp.mailfrom=keng-yu.lin@hpe.com; 
x-originating-ip: [15.203.233.84]
x-microsoft-exchange-diagnostics: 1; TU4PR84MB0174;
	7:dhUMT3Sn9MXV1g0sZ/kK1SJt6xQz4WnfBLOBKSKPrPOkld0Ce9ttvPwu9U9Qgv5TLWg8OF09DwnMgnXDR7+5cnzjH0h4xBOHwyU83m09uJrUKCxcB/TWjeGJhA7AHSQcjr3tlizPRDtDXrHKNKmRlDWoQEzjPWZjIxUH/uP5z8i7lo5/BIDBWL2QSbRCo7mF/VnXkZXZw4Zo1oyznPOb4k4JfmIG10NRyJz7pDEtK1op8Jy07T3gE4HcYp0sIobFe2rZumN6jVfmrenEZZ2+WMkMwdCZhgGE5iMX0Qwhc1mzz8Az4CgsrA+/tvEdVbpjT5r6wytgWe0t0CUx1+qQnLoyuFmSy3KD7vcZcymD2x23OZWD1nmd1fFp7eNwENjeOqazV2aa2LMGxehz44NRAciR7YgTS3GEbU9WxAEo2bqECI1eVTvvwexv1uiUGhJJ5ratL1I+v1NoE6OUxWx2LQ==
x-forefront-antispam-report: SFV:SKI; SCL:-1SFV:NSPM;
	SFS:(10019020)(6009001)(7916002)(39410400002)(39850400002)(39840400002)(39860400002)(39450400003)(51914003)(377454003)(189002)(199003)(13464003)(76176999)(50986999)(2900100001)(54356999)(81166006)(77096006)(105586002)(39060400001)(66066001)(8676002)(6436002)(81156014)(106356001)(3280700002)(101416001)(3660700001)(305945005)(2906002)(2201001)(55016002)(8936002)(6506006)(7736002)(54906002)(3900700001)(86362001)(74316002)(27001)(33656002)(106116001)(6116002)(102836003)(5001770100001)(92566002)(4326007)(2950100002)(122556002)(97736004)(3846002)(68736007)(9686003)(7696004)(189998001)(5660300001)(229853002)(38730400001)(2501003)(217873001);
	DIR:OUT; SFP:1102; SCL:1; SRVR:TU4PR84MB0174;
	H:TU4PR84MB0254.NAMPRD84.PROD.OUTLOOK.COM; FPR:; SPF:None;
	PTR:InfoNoRecords; MX:1; A:1; LANG:en; 
x-ms-office365-filtering-correlation-id: 36782ecd-e6c5-4f29-1dc3-08d43def2799
x-microsoft-antispam: UriScan:;BCL:0;PCL:0;RULEID:(22001);SRVR:TU4PR84MB0174;
x-microsoft-antispam-prvs: <TU4PR84MB0174B39A5C68D7EA495C9FF6AB7D0@TU4PR84MB0174.NAMPRD84.PROD.OUTLOOK.COM>
x-exchange-antispam-report-test: UriScan:(227479698468861)(158342451672863)(22074186197030); 
x-exchange-antispam-report-cfa-test: BCL:0; PCL:0;
	RULEID:(6040375)(601004)(2401047)(5005006)(8121501046)(10201501046)(3002001)(6055026)(6041248)(20161123555025)(20161123560025)(20161123564025)(20161123562025)(6072148);
	SRVR:TU4PR84MB0174; BCL:0; PCL:0; RULEID:; SRVR:TU4PR84MB0174; 
x-forefront-prvs: 01894AD3B8
received-spf: None (protection.outlook.com: hpe.com does not designate
	permitted sender hosts)
spamdiagnosticoutput: 1:99
spamdiagnosticmetadata: NSPM
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-OriginatorOrg: hpe.com
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Jan 2017 09:07:53.4404 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 105b2061-b669-4b31-92ac-24d304d195dc
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TU4PR84MB0174
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8 [fuzzy]
X-Received-From: 104.47.41.136
X-Mailman-Approved-At: Mon, 16 Jan 2017 09:58:37 -0500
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
X-List-Received-Date: Mon, 16 Jan 2017 11:41:14 -0000

Hi there,
  There has been a while since the patchset is sent. There is no comment so=
 far.
  Wonder if it is in a good shape and will be merged soon?

    Thanks for the reviewing effort. :-)
-kengyu

-----Original Message-----
From: Lin, Keng-Yu (HPS OE-Linux TDC)=20
Sent: Friday, December 23, 2016 4:54 PM
To: grub-devel@gnu.org
Cc: mchang@suse.com; Lin, Ken (HPS OE-Linux TDC) <ken.lin@hpe.com>; Knipper=
s, Linda <linda.knippers@hpe.com>; Ruan, Michael (HPS OE-Linux/VMware TDC) =
<michael.ruan@hpe.com>; Chang, Clay (HPS OE-Linux TDC) <clayc@hpe.com>; Lin=
, Keng-Yu (HPS OE-Linux TDC) <keng-yu.lin@hpe.com>
Subject: [PATCH v2 0/9] Add UEFI HTTP Boot support for IPv4 and IPv6

The patchset is a follow-up to the previous one sent in Auguest.
After talking with Michael Chang, he is happy that we pick up this.

This patchset was tested on a machine with EDK2-derived ROM.
Both ipv4 and ipv6 are tested. The default http port (80) and a specified p=
ort (we chose 79) are also tested. All passed.

See below for more explanation for each patch.

Aaron Miller (1):
  net: read bracketed ipv6 addrs and port numbers

Keng-Yu Lin (1):
  Add default port in grub_net_app_protocol

This one is the main one in reply the last review.
Besides adding the default port grub_net_app_protocol, this patch also shor=
tened the port string and add a comment to the code for adding the brackets=
 for un-brackted ipv6 address. The brackets are required based on the testi=
ng result on the real machine.

For port 0, this is not realistic for the real use, because there is no way=
 for the http server to know in advance which port the client will get. How=
ever, I removed all port 0 checking. From the source-level, port 0 should w=
ork.

Michael Chang (6):
  bootp: New net_bootp6 command
  efinet: UEFI IPv6 PXE support
  grub.texi: Add net_bootp6 doument
  bootp: Add processing DHCPACK packet from HTTP Boot
  efinet: Setting network from UEFI device path
  efinet: Setting DNS server from UEFI protocol

Vladimir Serbinenko (1):
  strtoull: Fix behaviour on chars between '9' and 'a'.

Dropped Aaron Miller's patch and use this one since it is now in the grub/n=
ext branch. One thing to notice is that the test case is missing. It causes=
 compiling to fail. We teporarily removed the test case from grub-core/Make=
file.core.def in our testing.


 docs/grub.texi                        |  17 +
 grub-core/Makefile.core.def           |   5 +
 grub-core/kern/misc.c                 |  13 +-
 grub-core/net/bootp.c                 | 975 ++++++++++++++++++++++++++++++=
+++-
 grub-core/net/drivers/efi/efinet.c    | 445 +++++++++++++++-
 grub-core/net/http.c                  |  21 +-
 grub-core/net/ip.c                    |  39 ++
 grub-core/net/net.c                   |  91 +++-
 grub-core/net/tftp.c                  |   9 +-
 grub-core/tests/lib/functional_test.c |  13 +-
 include/grub/efi/api.h                | 142 ++++-
 include/grub/net.h                    |  75 +++
 12 files changed, 1809 insertions(+), 36 deletions(-)

--
1.8.3.1


