Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bw8Xq-0003kT-CI
	for mharc-grub-devel@gnu.org; Mon, 17 Oct 2016 10:05:38 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48611)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sakar.arora@nxp.com>) id 1bw8Xl-0003gb-5a
	for grub-devel@gnu.org; Mon, 17 Oct 2016 10:05:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sakar.arora@nxp.com>) id 1bw8Xh-0008FA-5x
	for grub-devel@gnu.org; Mon, 17 Oct 2016 10:05:33 -0400
Received: from mail-db5eur01on0061.outbound.protection.outlook.com
	([104.47.2.61]:34987
	helo=EUR01-DB5-obe.outbound.protection.outlook.com)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <sakar.arora@nxp.com>) id 1bw8Xg-0008Ed-Oy
	for grub-devel@gnu.org; Mon, 17 Oct 2016 10:05:29 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
	h=From:Date:Subject:Message-ID:Content-Type:MIME-Version;
	bh=C2jjG3HfXNjNB+lSlpBZ/HU21th35bSS8w8gy3YeDNE=;
	b=srKGe6REVlP4YeXdr73IYq9AzMbseatNraMkkuUy2Q4qN4LZEPd1hk2UCEfW2C9l9mXdrZQpzEJwWwWBvj/zLbduRYIUjSx13kslorQefj8eE4WGy0z68VmSwEKp/a7w/omnVK3V0upYkPX2QGh5U8hzOG9a81bwt7vR62lM8R0=
Received: from VI1PR04MB2173.eurprd04.prod.outlook.com (10.166.43.147) by
	VI1PR04MB2176.eurprd04.prod.outlook.com (10.166.43.150) with Microsoft
	SMTP Server (version=TLS1_2,
	cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384_P384) id
	15.1.659.8; Mon, 17 Oct 2016 05:30:43 +0000
Received: from VI1PR04MB2173.eurprd04.prod.outlook.com ([10.166.43.147]) by
	VI1PR04MB2173.eurprd04.prod.outlook.com ([10.166.43.147]) with mapi id
	15.01.0659.025; Mon, 17 Oct 2016 05:30:43 +0000
From: Sakar Arora <sakar.arora@nxp.com>
To: Sakar Arora <sakar.arora@nxp.com>, "grub-devel@gnu.org"
	<grub-devel@gnu.org>
CC: Bhupesh Sharma <bhupesh.sharma@nxp.com>
Subject: RE: [PATCH] net/ip: Fix limit_time calculation in freeing old
	fragments
Thread-Topic: [PATCH] net/ip: Fix limit_time calculation in freeing old
	fragments
Thread-Index: AQHSJiPYYYm5To8/dEiRXgMapZ27h6CsIopg
Date: Mon, 17 Oct 2016 05:30:43 +0000
Message-ID: <VI1PR04MB2173DFA6AE234C8DF799A597F8D00@VI1PR04MB2173.eurprd04.prod.outlook.com>
References: <1476474982-7603-1-git-send-email-sakar.arora@nxp.com>
In-Reply-To: <1476474982-7603-1-git-send-email-sakar.arora@nxp.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator: 
authentication-results: spf=none (sender IP is )
	smtp.mailfrom=sakar.arora@nxp.com; 
x-originating-ip: [192.88.169.1]
x-ms-office365-filtering-correlation-id: bbb2798a-510f-4eb6-e7fa-08d3f64ebdaa
x-microsoft-exchange-diagnostics: 1; VI1PR04MB2176;
	7:6dDe+4cLQhxoTieAErgyjX4xC6/PqQaQPQAbEZTl6l0Bz/p1sqXMrAL0MgY/eYKeSzoQoE2sCR/3rrEQIDDI9ew/DwGzMrJ8ej5x7dpiHTj5dFdsQ+w3Vfg6cJ4O5JY4viV47QRG8jBJbeXF2DieKXKLxnwBneXoXe5yEUrSwm5I0Cnk1JCJI4/wt/B5vvvBDBTfh8VosRmq0m3XMevmAA0vO6ACBHNF7uylRclPzJOdScr6uK7d9On//po2VgmA1lbc9eOO8cum1Rmg8UHSzkYJlQwsm/XjnFcXmGSnKvbNxzJIF6PLnB4dVfGv/0SR6QpY0d9nEFtDSWsy7+bmngfqSRwIWMmR3ewnay3i5dU=
x-microsoft-antispam: UriScan:;BCL:0;PCL:0;RULEID:;SRVR:VI1PR04MB2176;
x-microsoft-antispam-prvs: <VI1PR04MB2176006EE139620BA12218F0F8D00@VI1PR04MB2176.eurprd04.prod.outlook.com>
x-exchange-antispam-report-test: UriScan:(22074186197030)(185117386973197);
x-exchange-antispam-report-cfa-test: BCL:0; PCL:0;
	RULEID:(102415321)(6040176)(601004)(2401047)(8121501046)(5005006)(3002001)(10201501046)(6055026);
	SRVR:VI1PR04MB2176; BCL:0; PCL:0; RULEID:; SRVR:VI1PR04MB2176; 
x-forefront-prvs: 0098BA6C6C
x-forefront-antispam-report: SFV:NSPM;
	SFS:(10009020)(6009001)(7916002)(377454003)(199003)(13464003)(189002)(2950100002)(2906002)(33656002)(54356999)(305945005)(81166006)(101416001)(122556002)(66066001)(77096005)(5890100001)(2501003)(92566002)(7846002)(19580405001)(19580395003)(81156014)(87936001)(2900100001)(8676002)(7736002)(5001770100001)(586003)(76576001)(86362001)(3846002)(7696004)(102836003)(6116002)(4326007)(189998001)(50986999)(76176999)(74316002)(5002640100001)(5660300001)(10400500002)(3660700001)(8936002)(11100500001)(106356001)(68736007)(3280700002)(9686002)(99936001)(450100001)(105586002)(106116001)(97736004);
	DIR:OUT; SFP:1101; SCL:1; SRVR:VI1PR04MB2176;
	H:VI1PR04MB2173.eurprd04.prod.outlook.com; FPR:; SPF:None;
	PTR:InfoNoRecords; A:1; MX:1; LANG:en; 
received-spf: None (protection.outlook.com: nxp.com does not designate
	permitted sender hosts)
spamdiagnosticoutput: 1:99
spamdiagnosticmetadata: NSPM
Content-Type: multipart/mixed;
	boundary="_002_VI1PR04MB2173DFA6AE234C8DF799A597F8D00VI1PR04MB2173eurp_"
MIME-Version: 1.0
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Oct 2016 05:30:43.6866 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB2176
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8 [fuzzy]
X-Received-From: 104.47.2.61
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
X-List-Received-Date: Mon, 17 Oct 2016 14:05:37 -0000

--_002_VI1PR04MB2173DFA6AE234C8DF799A597F8D00VI1PR04MB2173eurp_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Hi

Sending the below mentioned patch as an attachment. Please review.

Thanks,
Sakar

-----Original Message-----
From: Sakar Arora [mailto:sakar.arora@nxp.com]=20
Sent: Saturday, October 15, 2016 1:26 AM
To: grub-devel@gnu.org
Cc: Bhupesh Sharma <bhupesh.sharma@nxp.com>; Sakar Arora <sakar.arora@nxp.c=
om>
Subject: [PATCH] net/ip: Fix limit_time calculation in freeing old fragment=
s

From: Sakar Arora <Sakar.Arora@nxp.com>

limit_time underflows when current time is less than 90000ms.
This causes packet fragments received during this time, i.e., till 90000ms =
pass since timer init, to be rejected.

Hence, set it to 0 if its less than 90000.

Signed-off-by: Sakar Arora <Sakar.Arora@nxp.com>
---
 grub-core/net/ip.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/grub-core/net/ip.c b/grub-core/net/ip.c index 8c56baa..4dae207=
 100644
--- a/grub-core/net/ip.c
+++ b/grub-core/net/ip.c
@@ -363,7 +363,9 @@ static void
 free_old_fragments (void)
 {
   struct reassemble *rsm, **prev;
-  grub_uint64_t limit_time =3D grub_get_time_ms () - 90000;
+  grub_uint64_t limit_time =3D grub_get_time_ms ();
+
+  limit_time =3D (limit_time > 90000)?limit_time - 90000:0;
=20
   for (prev =3D &reassembles, rsm =3D *prev; rsm; rsm =3D *prev)
     if (rsm->last_time < limit_time)
--
1.9.1


--_002_VI1PR04MB2173DFA6AE234C8DF799A597F8D00VI1PR04MB2173eurp_
Content-Type: application/octet-stream;
	name="0001-net-ip-Fix-limit_time-calculation-in-freeing-old-fra.patch"
Content-Description: 0001-net-ip-Fix-limit_time-calculation-in-freeing-old-fra.patch
Content-Disposition: attachment;
	filename="0001-net-ip-Fix-limit_time-calculation-in-freeing-old-fra.patch";
	size=1091; creation-date="Mon, 17 Oct 2016 05:29:40 GMT";
	modification-date="Mon, 17 Oct 2016 05:27:14 GMT"
Content-Transfer-Encoding: base64

RnJvbSAyYjIzMTBiODExYTViODRmMDZiYjNmYzlkYzAxNGM1NGZmMTAzMzExIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBTYWthciBBcm9yYSA8U2FrYXIuQXJvcmFAbnhwLmNvbT4KRGF0
ZTogVHVlLCAyMCBTZXAgMjAxNiAwMTowMToxNyArMDUzMApTdWJqZWN0OiBbUEFUQ0hdIG5ldC9p
cDogRml4IGxpbWl0X3RpbWUgY2FsY3VsYXRpb24gaW4gZnJlZWluZyBvbGQgZnJhZ21lbnRzCgps
aW1pdF90aW1lIHVuZGVyZmxvd3Mgd2hlbiBjdXJyZW50IHRpbWUgaXMgbGVzcyB0aGFuIDkwMDAw
bXMuClRoaXMgY2F1c2VzIHBhY2tldCBmcmFnbWVudHMgcmVjZWl2ZWQgZHVyaW5nIHRoaXMgdGlt
ZSwgaS5lLiwKdGlsbCA5MDAwMG1zIHBhc3Mgc2luY2UgdGltZXIgaW5pdCwgdG8gYmUgcmVqZWN0
ZWQuCgpIZW5jZSwgc2V0IGl0IHRvIDAgaWYgaXRzIGxlc3MgdGhhbiA5MDAwMC4KClNpZ25lZC1v
ZmYtYnk6IFNha2FyIEFyb3JhIDxTYWthci5Bcm9yYUBueHAuY29tPgotLS0KIGdydWItY29yZS9u
ZXQvaXAuYyB8IDQgKysrLQogMSBmaWxlIGNoYW5nZWQsIDMgaW5zZXJ0aW9ucygrKSwgMSBkZWxl
dGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9uZXQvaXAuYyBiL2dydWItY29yZS9uZXQv
aXAuYwppbmRleCA4YzU2YmFhLi40ZGFlMjA3IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbmV0L2lw
LmMKKysrIGIvZ3J1Yi1jb3JlL25ldC9pcC5jCkBAIC0zNjMsNyArMzYzLDkgQEAgc3RhdGljIHZv
aWQKIGZyZWVfb2xkX2ZyYWdtZW50cyAodm9pZCkKIHsKICAgc3RydWN0IHJlYXNzZW1ibGUgKnJz
bSwgKipwcmV2OwotICBncnViX3VpbnQ2NF90IGxpbWl0X3RpbWUgPSBncnViX2dldF90aW1lX21z
ICgpIC0gOTAwMDA7CisgIGdydWJfdWludDY0X3QgbGltaXRfdGltZSA9IGdydWJfZ2V0X3RpbWVf
bXMgKCk7CisKKyAgbGltaXRfdGltZSA9IChsaW1pdF90aW1lID4gOTAwMDApP2xpbWl0X3RpbWUg
LSA5MDAwMDowOwogCiAgIGZvciAocHJldiA9ICZyZWFzc2VtYmxlcywgcnNtID0gKnByZXY7IHJz
bTsgcnNtID0gKnByZXYpCiAgICAgaWYgKHJzbS0+bGFzdF90aW1lIDwgbGltaXRfdGltZSkKLS0g
CjEuOS4xCgo=

--_002_VI1PR04MB2173DFA6AE234C8DF799A597F8D00VI1PR04MB2173eurp_--

