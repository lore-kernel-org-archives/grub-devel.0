Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1afZw7-0007WA-HW
	for mharc-grub-devel@gnu.org; Mon, 14 Mar 2016 17:21:59 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39595)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <aluft@lifesize.com>) id 1afZw5-0007Vf-1x
	for grub-devel@gnu.org; Mon, 14 Mar 2016 17:21:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <aluft@lifesize.com>) id 1afZw0-0003ea-2p
	for grub-devel@gnu.org; Mon, 14 Mar 2016 17:21:56 -0400
Received: from mail-bn1bn0107.outbound.protection.outlook.com
	([157.56.110.107]:37426
	helo=na01-bn1-obe.outbound.protection.outlook.com)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <aluft@lifesize.com>) id 1afZvz-0003eV-Or
	for grub-devel@gnu.org; Mon, 14 Mar 2016 17:21:52 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lifesize.onmicrosoft.com; s=selector1-lifesize-com;
	h=From:To:Date:Subject:Message-ID:Content-Type:MIME-Version;
	bh=h7RLVtrE9EHbId9pY844y5cilLJq4FZPYW7d+w2vL7M=;
	b=C7BJ0qTdqf5GKcydiuOCZG9uhlJfwv3I6Vkk6Z7eo1DpWSzTs42o0sIAS4i+ldn1iWJK3HtCD/eMNEMLtlavJINA6AVnABVA5XGbdVpAN3GpCtOMaog65wr0XqsLoMIRb1j3MRaHDT1uTQbarSymHIGMU3KARLAbboN/mPMQ1UE=
Received: from BLUPR15MB0420.namprd15.prod.outlook.com (10.163.214.153) by
	BLUPR15MB0417.namprd15.prod.outlook.com (10.163.214.150) with Microsoft
	SMTP Server (TLS) id 15.1.434.16; Mon, 14 Mar 2016 21:21:50 +0000
Received: from BLUPR15MB0420.namprd15.prod.outlook.com ([10.163.214.153]) by
	BLUPR15MB0420.namprd15.prod.outlook.com ([10.163.214.153]) with mapi id
	15.01.0434.016; Mon, 14 Mar 2016 21:21:49 +0000
From: Aaron Luft <aluft@lifesize.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Subject: Re: 2.02-beta3 remove attempt to free stack space and initialize
	variable before possible use
Thread-Topic: 2.02-beta3 remove attempt to free stack space and initialize
	variable before possible use
Thread-Index: AQHRff7+EFuxryTmn06QAz0q9/xVMJ9ZM8GAgAA/S4A=
Date: Mon, 14 Mar 2016 21:21:49 +0000
Message-ID: <90AB4A90-8A7B-429C-9EA7-B6E337A492EA@lifesize.com>
References: <37E3C737-047D-4F32-9A09-CC2F154C45DF@lifesize.com>
	<56E6F655.8090207@gmail.com>
In-Reply-To: <56E6F655.8090207@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator: 
authentication-results: gmail.com; dkim=none (message not signed)
	header.d=none; gmail.com;
	dmarc=none action=none header.from=lifesize.com; 
x-ms-exchange-messagesentrepresentingtype: 1
x-originating-ip: [73.209.56.21]
x-ms-office365-filtering-correlation-id: c085d30b-8daf-491d-6994-08d34c4ea7fd
x-microsoft-exchange-diagnostics: 1; BLUPR15MB0417;
	5:FFCPjfgLRJiUOmFoGNRpQi0IiDBKi33Cd1dvvLlSSdfU6fwdpzMoEx5qIX7F5Niwg4vVZYuKHITML5Mug0i2bUzqcJLBjKRfs0i3QHF/kdr6zsKnnk+4UJYJnm4K3fC70JM1cC5pja6enCzvdZjruQ==;
	24:1zDwMkTYhVCeMnZQXAZciC8xbCJVaBoLQ/tCOt0nh1OYFQwFHRkp7PYiIS3b3sGM1iqnXBX5/Ps6EaONMUVMotFRPt5acw1BFBg8pifTrNk=
x-microsoft-antispam: UriScan:;BCL:0;PCL:0;RULEID:;SRVR:BLUPR15MB0417;
x-microsoft-antispam-prvs: <BLUPR15MB041717DEE337EB240E77DBCDDC880@BLUPR15MB0417.namprd15.prod.outlook.com>
x-exchange-antispam-report-test: UriScan:;
x-exchange-antispam-report-cfa-test: BCL:0; PCL:0;
	RULEID:(102415293)(102615271)(601004)(2401047)(8121501046)(5005006)(10201501046)(3002001);
	SRVR:BLUPR15MB0417; BCL:0; PCL:0; RULEID:; SRVR:BLUPR15MB0417; 
x-forefront-prvs: 0881A7A935
x-forefront-antispam-report: SFV:NSPM;
	SFS:(10019020)(6009001)(24454002)(377454003)(2906002)(5008740100001)(76176999)(92566002)(4326007)(54356999)(81166005)(50986999)(99936001)(110136002)(82746002)(19580395003)(19580405001)(189998001)(5890100001)(86362001)(1096002)(1220700001)(3660700001)(6116002)(3280700002)(3846002)(102836003)(106116001)(586003)(1411001)(99286002)(2950100001)(2900100001)(122556002)(10400500002)(36756003)(83716003)(33656002)(5002640100001)(77096005)(87936001)(66066001)(104396002);
	DIR:OUT; SFP:1102; SCL:1; SRVR:BLUPR15MB0417;
	H:BLUPR15MB0420.namprd15.prod.outlook.com; FPR:; SPF:None;
	MLV:sfv; LANG:en; 
spamdiagnosticoutput: 1:23
spamdiagnosticmetadata: NSPM
Content-Type: multipart/mixed;
	boundary="_002_90AB4A908A7B429C9EA7B6E337A492EAlifesizecom_"
MIME-Version: 1.0
X-OriginatorOrg: lifesize.com
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Mar 2016 21:21:49.6434 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 1d8e6215-577d-492c-9fe9-b3c9e7d65fdd
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BLUPR15MB0417
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8
X-Received-From: 157.56.110.107
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>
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
X-List-Received-Date: Mon, 14 Mar 2016 21:21:58 -0000

--_002_90AB4A908A7B429C9EA7B6E337A492EAlifesizecom_
Content-Type: text/plain; charset="us-ascii"
Content-ID: <1D1460D0D28C0444927D6C368D289CC7@namprd15.prod.outlook.com>
Content-Transfer-Encoding: quoted-printable


> On Mar 14, 2016, at 1:35 PM, Andrei Borzenkov <arvidjaar@gmail.com> wrote=
:
> Yes, this is one correct. Please resend as attached patch generated by
> "git format-patch" with suitable commit message. Do not expand tabs when
> editing.
>=20
Ok, attaching the patch to this mail.

>=20
> Well ... it cannot really reach code where mdnobj is used if
> grub_zfs_getmdnobj() fails but static analyzer may not know it.
>=20
> How do you compile it? I cannot reproduce it using gcc 5.3.1 nor did it
> fail previously. Do you use non-standard compiler flags?

Yes, non-standard command line.
I found an extra -Wall that the standard build doesn't have.

Appreciate your comments and time,
Aaron


--_002_90AB4A908A7B429C9EA7B6E337A492EAlifesizecom_
Content-Type: application/octet-stream;
	name="grub-dont-free-stack-plus-one.patch"
Content-Description: grub-dont-free-stack-plus-one.patch
Content-Disposition: attachment;
	filename="grub-dont-free-stack-plus-one.patch"; size=1943;
	creation-date="Mon, 14 Mar 2016 21:21:49 GMT";
	modification-date="Mon, 14 Mar 2016 21:21:49 GMT"
Content-ID: <7FAAAE5B0D8A0C4283721E4A6C8C6FEF@namprd15.prod.outlook.com>
Content-Transfer-Encoding: base64

RnJvbSBmZjdkYzI1NTBmMjg5ZjBlYWQzZTRlZTZhNzQwMDNiZTdjOTgxNTJmIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBBYXJvbiBMdWZ0IDxhbHVmdEBsaWZlc2l6ZS5jb20+CkRhdGU6
IE1vbiwgMTQgTWFyIDIwMTYgMTY6NDg6MzMgLTA0MDAKU3ViamVjdDogW1BBVENIIDEvMl0gUmVt
b3ZlIHRoZSB2YXJpYWJsZSBvbGRuYW1lIHdoaWNoIGlzIGF0dGVtcHRpbmcgdG8gZnJlZQogc3Rh
Y2sgc3BhY2UuCgotLS0KIGdydWItY29yZS9mcy9pc285NjYwLmMgfCA4ICsrLS0tLS0tCiAxIGZp
bGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCA2IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBh
L2dydWItY29yZS9mcy9pc285NjYwLmMgYi9ncnViLWNvcmUvZnMvaXNvOTY2MC5jCmluZGV4IDY3
YTY3Y2YuLmM5YzgzNzQgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9mcy9pc285NjYwLmMKKysrIGIv
Z3J1Yi1jb3JlL2ZzL2lzbzk2NjAuYwpAQCAtNzUwLDE5ICs3NTAsMTUgQEAgZ3J1Yl9pc285NjYw
X2l0ZXJhdGVfZGlyIChncnViX2ZzaGVscF9ub2RlX3QgZGlyLAogCiAgICAgICAgIGlmIChkaXIt
PmRhdGEtPmpvbGlldCAmJiAhY3R4LmZpbGVuYW1lKQogICAgICAgICAgIHsKLSAgICAgICAgICAg
IGNoYXIgKm9sZG5hbWUsICpzZW1pY29sb247CisgICAgICAgICAgICBjaGFyICpzZW1pY29sb247
CiAKLSAgICAgICAgICAgIG9sZG5hbWUgPSBuYW1lOwogICAgICAgICAgICAgY3R4LmZpbGVuYW1l
ID0gZ3J1Yl9pc285NjYwX2NvbnZlcnRfc3RyaW5nCi0gICAgICAgICAgICAgICAgICAoKGdydWJf
dWludDhfdCAqKSBvbGRuYW1lLCBkaXJlbnQubmFtZWxlbiA+PiAxKTsKKyAgICAgICAgICAgICAg
ICAgICgoZ3J1Yl91aW50OF90ICopIG5hbWUsIGRpcmVudC5uYW1lbGVuID4+IDEpOwogCiAJICAg
IHNlbWljb2xvbiA9IGdydWJfc3RycmNociAoY3R4LmZpbGVuYW1lLCAnOycpOwogCSAgICBpZiAo
c2VtaWNvbG9uKQogCSAgICAgICpzZW1pY29sb24gPSAnXDAnOwogCi0gICAgICAgICAgICBpZiAo
Y3R4LmZpbGVuYW1lX2FsbG9jKQotICAgICAgICAgICAgICBncnViX2ZyZWUgKG9sZG5hbWUpOwot
CiAgICAgICAgICAgICBjdHguZmlsZW5hbWVfYWxsb2MgPSAxOwogICAgICAgICAgIH0KIAotLSAK
Mi41LjAKCgpGcm9tIGM1MGY0MTY3YzU5YWRlZmQzMGE2MTc5ZmM5NjdmZWNmMzNjN2E4OTUgTW9u
IFNlcCAxNyAwMDowMDowMCAyMDAxCkZyb206IEFhcm9uIEx1ZnQgPGFsdWZ0QGxpZmVzaXplLmNv
bT4KRGF0ZTogTW9uLCAxNCBNYXIgMjAxNiAxNjo0ODo1NiAtMDQwMApTdWJqZWN0OiBbUEFUQ0gg
Mi8yXSBJbml0aWFsaXplIHRoZSB2YWx1ZSBvZiBtZG5vYmogdG8gc2lsZW5jZSB0aGUgY29tcGls
ZXIKIHdhcm5pbmcKCi0tLQogZ3J1Yi1jb3JlL2ZzL3pmcy96ZnNpbmZvLmMgfCAyICstCiAxIGZp
bGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9n
cnViLWNvcmUvZnMvemZzL3pmc2luZm8uYyBiL2dydWItY29yZS9mcy96ZnMvemZzaW5mby5jCmlu
ZGV4IGM4YTI4YWMuLjkyNmY5NjYgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9mcy96ZnMvemZzaW5m
by5jCisrKyBiL2dydWItY29yZS9mcy96ZnMvemZzaW5mby5jCkBAIC0zNTIsNyArMzUyLDcgQEAg
Z3J1Yl9jbWRfemZzX2Jvb3RmcyAoZ3J1Yl9jb21tYW5kX3QgY21kIF9fYXR0cmlidXRlX18gKCh1
bnVzZWQpKSwgaW50IGFyZ2MsCiAgIGNoYXIgKmZzbmFtZTsKICAgY2hhciAqYm9vdGZzOwogICBj
aGFyICpwb29sbmFtZTsKLSAgZ3J1Yl91aW50NjRfdCBtZG5vYmo7CisgIGdydWJfdWludDY0X3Qg
bWRub2JqID0gMDsKIAogICBpZiAoYXJnYyA8IDEpCiAgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdS
VUJfRVJSX0JBRF9BUkdVTUVOVCwgTl8oIm9uZSBhcmd1bWVudCBleHBlY3RlZCIpKTsKLS0gCjIu
NS4wCgo=

--_002_90AB4A908A7B429C9EA7B6E337A492EAlifesizecom_--

