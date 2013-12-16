Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VsZO6-0008T6-VW
	for mharc-grub-devel@gnu.org; Mon, 16 Dec 2013 09:43:14 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49237)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VsZNy-0008Sb-Ot
	for grub-devel@gnu.org; Mon, 16 Dec 2013 09:43:13 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VsZNq-0003v5-VV
	for grub-devel@gnu.org; Mon, 16 Dec 2013 09:43:06 -0500
Received: from weald.air.saab.se ([136.163.212.3]:52529)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VsZNq-0003uo-L8
	for grub-devel@gnu.org; Mon, 16 Dec 2013 09:42:58 -0500
Received: from mailhub2.air.saab.se ([136.163.213.5])
	by weald.air.saab.se (8.14.4/8.14.4) with ESMTP id rBGEgviL021143
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Mon, 16 Dec 2013 15:42:57 +0100
Received: from corpappl740.corp.saab.se ([136.163.101.15])
	by mailhub2.air.saab.se (8.13.8/8.13.8) with ESMTP id rBGEglNc026345
	for <grub-devel@gnu.org>; Mon, 16 Dec 2013 15:42:47 +0100
Received: from CORPAPPL747.corp.saab.se ([169.254.4.13]) by
	corpappl740.corp.saab.se ([136.163.101.15]) with mapi id 14.03.0158.001;
	Mon, 16 Dec 2013 15:42:46 +0100
From: "Melki Christian (consultant)" <Christian.melki@saabgroup.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: RE: [PATCH] EHCI/USBMS corrections
Thread-Topic: [PATCH] EHCI/USBMS corrections
Thread-Index: AQHO9+M0Z9KSp5OdukaQgjPWZOh0+ZpWy0ewgAACEoCAAByA8A==
Date: Mon, 16 Dec 2013 14:42:46 +0000
Message-ID: <BBCDB0B9B472124D9EED8CB900AA04CA1F95D1AD@corpappl747.corp.saab.se>
References: <52AACEDA.9060201@volny.cz>
	<BBCDB0B9B472124D9EED8CB900AA04CA1F95D181@corpappl747.corp.saab.se>
	<20131216145849.4912F50C@volny.cz>
In-Reply-To: <20131216145849.4912F50C@volny.cz>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [139.58.76.39]
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-Saab-MailScanner-Information: Please contact the ISP for more information
X-Saab-MailScanner-ID: rBGEglNc026345
X-Saab-MailScanner: Found to be clean
X-Saab-MailScanner-SpamCheck: not spam (whitelisted),
	SpamAssassin (not cached, score=1.793, required 5, PB_NE_FROMS 1.00,
	RDNS_NONE 0.79)
X-Saab-MailScanner-From: christian.melki@saabgroup.com
X-Saab-MailScanner-Watermark: 1387809767.78789@VUiiNFYaNnjgvyUgTE94Cg
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-4.2.7
	(weald.air.saab.se [136.163.212.3]);
	Mon, 16 Dec 2013 15:42:57 +0100 (CET)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 136.163.212.3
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
X-List-Received-Date: Mon, 16 Dec 2013 14:43:13 -0000

SSB0aGluayB0aGVyZSB3YXMgbW9yZSB0aGFuIHRoYXQuDQpTZXZlcmFsIGxpbmVzIHdhcyBtb3Jl
IHRoYW4gODAgY2hhcnMgbG9uZyB3aXRoIGRpZmYgYWRkaXRpb25zLiBDdXR0aW5nIGFuZCBwYXN0
aW5nIHRoZW0gdGhhdCB3YXMgd3JhcHBlZCBieSBzb21lIGNsaWVudCBsZWFkcyB0byBlcnJvcnMu
DQoNClJlZ2FyZHMsDQpDaHJpc3RpYW4NCg0KPiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0K
PiBGcm9tOiBncnViLWRldmVsLWJvdW5jZXMrY2hyaXN0aWFuLm1lbGtpPXNhYWJncm91cC5jb21A
Z251Lm9yZw0KPiBbbWFpbHRvOmdydWItZGV2ZWwtYm91bmNlcytjaHJpc3RpYW4ubWVsa2k9c2Fh
Ymdyb3VwLmNvbUBnbnUub3JnXSBPbg0KPiBCZWhhbGYgT2Ygc3Rhcm91c0B2b2xueS5jeg0KPiBT
ZW50OiBkZW4gMTYgZGVjZW1iZXIgMjAxMyAxNDo1OQ0KPiBUbzogVGhlIGRldmVsb3BtZW50IG9m
IEdOVSBHUlVCDQo+IFN1YmplY3Q6IFJFOiBbUEFUQ0hdIEVIQ0kvVVNCTVMgY29ycmVjdGlvbnMN
Cj4gDQo+IEhpIENocmlzdGlhbiwNCj4gc29ycnksIEkgYW0gY3VycmVudGx5IG90IG9mIHRoZSBQ
QyB3aXRoIEdSVUIgZGV2ZWxvcG1lbnQsIEkgd2lsbCByZXNlbmQgdGhlDQo+IHBhdGNoIGluIGJl
dHRlciBmb3JtIGxhdGVyLCBhcyBhdHRhY2htZW50Lg0KPiBCdXQgaXQgbG9va3MgbGlrZSB0aGVy
ZSBhcmUgc29tZSB0d28gc3RyYW5nZSBjaGFyYWN0ZXJzIGF0IHRoZSBlbmQgb2YgZS1tYWlsDQo+
ICgiMEEiIG9yICJPQSIpIHdoaWNoIGFyZSBzdXJlbHkgbm90IHBhcnQgb2YgdGhlIHBhdGNoIC0g
dHJ5IHRvIGRlbGV0ZSB0aGVtIGFuZA0KPiBJIGhvcGUgdGhlIHBhdGNoIHdpbGwgd29yay4NCj4g
QlIsDQo+IEFsZXMNCj4gDQo+IF9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18NCj4gX19fXw0KPiA+IE9kOiAiTWVsa2kgQ2hyaXN0aWFuIChj
b25zdWx0YW50KSIgPENocmlzdGlhbi5tZWxraUBzYWFiZ3JvdXAuY29tPg0KPiA+IEtvbXU6IFRo
ZSBkZXZlbG9wbWVudCBvZiBHTlUgR1JVQiA8Z3J1Yi1kZXZlbEBnbnUub3JnPg0KPiA+IERhdHVt
OiAxNi4xMi4yMDEzIDEzOjU2DQo+ID4gUMWZZWRtxJt0OiBSRTogW1BBVENIXSBFSENJL1VTQk1T
IGNvcnJlY3Rpb25zDQo+ID4NCj4gPkFsZcWhLA0KPiA+DQo+ID5PbiBteSBjbGllbnQsIHRoZSBw
YXRjaCBsb29rcyB0cnVuY2F0ZWQuIEkgZG9uJ3QgZmVlbCBsaWtlIHJld3JpdGluZyBpdCBieSBo
YW5kLg0KPiA+Q2FuIHlvdSBlbmNhcHN1bGF0ZSBpdCBzb21laG93PyBJJ2QgbGlrZSB0byB0cnkg
dG9vLiBKdXN0IHRvIGdldCBzb21lDQo+IGdlbmVyaWMgZmVlbCBmb3IgdGhlIHBhdGNoLCBub3Qg
dGhhdCBJIGhhdmUgYW55IGN1cnJlbnQgbWFqb3IgcHJvYmxlbXMuDQo+ID4NCj4gPlJlZ2FyZHMs
DQo+ID5DaHJpc3RpYW4NCj4gPg0KPiA+X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18NCj4gPkdydWItZGV2ZWwgbWFpbGluZyBsaXN0DQo+ID5HcnViLWRldmVs
QGdudS5vcmcNCj4gPmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwNCj4gPg0KPiANCj4gX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18NCj4gR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QNCj4gR3J1Yi1kZXZlbEBnbnUub3Jn
DQo+IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwNCg==

