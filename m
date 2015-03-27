Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YbXOt-0001qH-KY
	for mharc-grub-devel@gnu.org; Fri, 27 Mar 2015 12:46:27 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40073)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rajatjain@juniper.net>) id 1YbXOn-0001nv-7b
	for grub-devel@gnu.org; Fri, 27 Mar 2015 12:46:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rajatjain@juniper.net>) id 1YbXOe-0005ur-WE
	for grub-devel@gnu.org; Fri, 27 Mar 2015 12:46:21 -0400
Received: from mail-bn1on0140.outbound.protection.outlook.com
	([157.56.110.140]:55521
	helo=na01-bn1-obe.outbound.protection.outlook.com)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rajatjain@juniper.net>) id 1YbXOe-0005ud-Qm
	for grub-devel@gnu.org; Fri, 27 Mar 2015 12:46:12 -0400
Received: from DM2PR05MB975.namprd05.prod.outlook.com (10.141.176.28) by
	DM2PR05MB365.namprd05.prod.outlook.com (10.141.98.13) with Microsoft
	SMTP Server (TLS) id 15.1.118.21; Fri, 27 Mar 2015 16:46:09 +0000
Received: from DM2PR05MB975.namprd05.prod.outlook.com ([10.141.176.28]) by
	DM2PR05MB975.namprd05.prod.outlook.com ([10.141.176.28]) with mapi id
	15.01.0118.022; Fri, 27 Mar 2015 16:46:09 +0000
From: Rajat Jain <rajatjain@juniper.net>
To: Andrei Borzenkov <arvidjaar@gmail.com>, David Michael
	<fedora.dm0@gmail.com>
Subject: RE: [PATCH v3] Add a module for retrieving SMBIOS information
Thread-Topic: [PATCH v3] Add a module for retrieving SMBIOS information
Thread-Index: AQHQaKIbSBb2vtR6MUyPOIXHi7xRVZ0wiWKA
Date: Fri, 27 Mar 2015 16:46:09 +0000
Message-ID: <DM2PR05MB9759716A6B3B92A63053A90B4090@DM2PR05MB975.namprd05.prod.outlook.com>
References: <87384w4gky.fsf@gmail.com> <20150327182416.1aa0b625@opensuse.site>
In-Reply-To: <20150327182416.1aa0b625@opensuse.site>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [66.129.239.10]
authentication-results: gmail.com; dkim=none (message not signed)
	header.d=none;
x-microsoft-antispam: UriScan:;BCL:0;PCL:0;RULEID:;SRVR:DM2PR05MB365;
x-forefront-antispam-report: BMV:1; SFV:NSPM;
	SFS:(10019020)(6009001)(51704005)(13464003)(164054003)(377454003)(92566002)(19580405001)(2900100001)(2950100001)(62966003)(54356999)(66066001)(122556002)(19580395003)(74316001)(40100003)(76176999)(2656002)(87936001)(50986999)(46102003)(106116001)(76576001)(77156002)(102836002)(77096005)(86362001)(33656002);
	DIR:OUT; SFP:1102; SCL:1; SRVR:DM2PR05MB365;
	H:DM2PR05MB975.namprd05.prod.outlook.com; FPR:; SPF:None;
	MLV:sfv; LANG:en; 
x-microsoft-antispam-prvs: <DM2PR05MB3653CC568867206351AFB11B4090@DM2PR05MB365.namprd05.prod.outlook.com>
x-exchange-antispam-report-test: UriScan:;
x-exchange-antispam-report-cfa-test: BCL:0; PCL:0;
	RULEID:(601004)(5002010)(5005006); SRVR:DM2PR05MB365; BCL:0;
	PCL:0; RULEID:; SRVR:DM2PR05MB365; 
x-forefront-prvs: 0528942FD8
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-OriginatorOrg: juniper.net
X-MS-Exchange-CrossTenant-originalarrivaltime: 27 Mar 2015 16:46:09.2981 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: bea78b3c-4cdb-4130-854a-1d193232e5f4
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM2PR05MB365
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8
X-Received-From: 157.56.110.140
Cc: Prarit Bhargava <prarit@redhat.com>,
	"grub-devel@gnu.org" <grub-devel@gnu.org>,
	Raghuraman Thirumalairajan <rthirumal@juniper.net>,
	Leif Lindholm <leif.lindholm@linaro.org>,
	Sanjay Jain <sanjayj@juniper.net>, Stu Grossman <grossman@juniper.net>,
	Arthur Mesh <amesh@juniper.net>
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
X-List-Received-Date: Fri, 27 Mar 2015 16:46:26 -0000

WytBcnRodXJdDQoNCkhlbGxvIEZvbGtzLA0KDQpJJ20gdHJ5aW5nIHRvIGdldCBhIGJpbmFyeSAv
IHJhdyBjb3B5IG9mIHRoaXMgcGF0Y2ggYnV0IGNvdWxkIG5vdCBmaW5kIG9uZS4gRGF2aWQsIGlz
IGl0IHBvc3NpYmxlIHRvIHBsZWFzZSBzZW5kIHVzIGEgYmluYXJ5IC8gcmF3IGNvcHkgb2YgdGhp
cyBwYXRjaD8NCg0KVGhhbmtzLA0KDQpSYWphdA0KDQo+IC0tLS0tT3JpZ2luYWwgTWVzc2FnZS0t
LS0tDQo+IEZyb206IEFuZHJlaSBCb3J6ZW5rb3YgW21haWx0bzphcnZpZGphYXJAZ21haWwuY29t
XQ0KPiBTZW50OiBGcmlkYXksIE1hcmNoIDI3LCAyMDE1IDg6MjQgQU0NCj4gVG86IERhdmlkIE1p
Y2hhZWwNCj4gQ2M6IGdydWItZGV2ZWxAZ251Lm9yZzsgUmFqYXQgSmFpbjsgUHJhcml0IEJoYXJn
YXZhOyBMZWlmIExpbmRob2xtOyBTYW5qYXkNCj4gSmFpbjsgUmFnaHVyYW1hbiBUaGlydW1hbGFp
cmFqYW47IFN0dSBHcm9zc21hbg0KPiBTdWJqZWN0OiBSZTogW1BBVENIIHYzXSBBZGQgYSBtb2R1
bGUgZm9yIHJldHJpZXZpbmcgU01CSU9TIGluZm9ybWF0aW9uDQo+IA0KPiDQkiBTdW4sIDIyIE1h
ciAyMDE1IDIyOjAxOjQ5IC0wNDAwDQo+IERhdmlkIE1pY2hhZWwgPGZlZG9yYS5kbTBAZ21haWwu
Y29tPiDQv9C40YjQtdGCOg0KPiA+ICtzdHJ1Y3QgX19hdHRyaWJ1dGVfXyAoKHBhY2tlZCkpIGdy
dWJfc21iaW9zX2Vwcw0KPiA+ICsgIHsNCj4gPiArICAgIGdydWJfdWludDhfdCAgYW5jaG9yWzRd
OyAvKiAiX1NNXyIgKi8NCj4gDQo+IGFueSBwbGFucyB0byBpbXBsZW1lbnQgU01CSU9TIDMuMCAo
NjQgYml0IGFkZHJlc3MpIHN1cHBvcnQ/DQo+IA0KPiA+ICsgICAgZ3J1Yl91aW50OF90ICBjaGVj
a3N1bTsNCj4gPiArICAgIGdydWJfdWludDhfdCAgbGVuZ3RoOw0KPiA+ICsgICAgZ3J1Yl91aW50
OF90ICB2ZXJzaW9uX21ham9yOw0KPiA+ICsgICAgZ3J1Yl91aW50OF90ICB2ZXJzaW9uX21pbm9y
Ow0KPiA+ICsgICAgZ3J1Yl91aW50MTZfdCBtYXhpbXVtX3N0cnVjdHVyZV9zaXplOw0KPiA+ICsg
ICAgZ3J1Yl91aW50OF90ICByZXZpc2lvbjsNCj4gPiArICAgIGdydWJfdWludDhfdCAgZm9ybWF0
dGVkWzVdOw0KPiA+ICsgICAgc3RydWN0IGdydWJfc21iaW9zX2llcHMgaW50ZXJtZWRpYXRlOyAg
fTsNCj4gPiArDQo+ID4gKyNkZWZpbmUgZXBzX3RhYmxlX2JlZ2luKGVwcykNCj4gPiArKChncnVi
X2FkZHJfdCkoKGVwcyktPmludGVybWVkaWF0ZS50YWJsZV9hZGRyZXNzKSkNCj4gPiArI2RlZmlu
ZSBlcHNfdGFibGVfZW5kKGVwcykgXA0KPiA+ICsgICgoZ3J1Yl9hZGRyX3QpKChlcHMpLT5pbnRl
cm1lZGlhdGUudGFibGVfYWRkcmVzcyArIFwNCj4gPiArICAgICAgICAgICAgICAgICAoZXBzKS0+
aW50ZXJtZWRpYXRlLnRhYmxlX2xlbmd0aCkpDQo+ID4gKw0KPiANCj4gVG8gbWFrZSBhZGRpbmcg
NjQgYml0IFNNQklPUyBlYXNpZXIsIG1heSBiZSBleHRyYWN0IGVudHJ5IHBvaW50IGFuZCBzaXpl
DQo+IChhbmQgb3RoZXIgcmVsZXZhbnQgZmllbGRzKSBpbnN0ZWFkIG9mIHJlZmVycmluZyB0byB0
aGVtIGRpcmVjdGx5Lg0KPiBUaGVuIHdlJ2QganVzdCBuZWVkIHRvIGFkZCBhZGRpdGlvbmFsIHNl
YXJjaCBmb3IgMy4wIGVudHJ5IHBvaW50IGFuZCBhbGwgb3RoZXINCj4gY29kZSB3b24ndCBuZWVk
IHRvIGJlIGNoYW5nZWQgLSB0YWJsZXMgdGhlbXNlbHZlcyByZW1haW4gdGhlIHNhbWUgYXMgZmFy
DQo+IGFzIEkgY2FuIHRlbGwuDQo+IC4uLg0KPiANCj4gPiArDQo+ID4gK3N0YXRpYyBncnViX2Vy
cl90DQo+ID4gK2dydWJfY21kX3NtYmlvcyAoZ3J1Yl9leHRjbWRfY29udGV4dF90IGN0eHQsDQo+
ID4gKyAgICAgICAgICAgICAgICAgaW50IGFyZ2MgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpLA0K
PiA+ICsgICAgICAgICAgICAgICAgIGNoYXIgKiphcmd2IF9fYXR0cmlidXRlX18gKCh1bnVzZWQp
KSkgew0KPiA+ICsgIHN0cnVjdCBncnViX2FyZ19saXN0ICpzdGF0ZSA9IGN0eHQtPnN0YXRlOw0K
PiA+ICsNCj4gPiArICBncnViX2ludDE2X3QgdHlwZSA9IC0xOw0KPiA+ICsgIGdydWJfaW50MzJf
dCBoYW5kbGUgPSAtMTsNCj4gPiArICBncnViX3VpbnQxNl90IG1hdGNoID0gMDsNCj4gPiArICBn
cnViX3VpbnQ4X3Qgb2Zmc2V0ID0gMDsNCj4gPiArDQo+ID4gKyAgZ3J1Yl9pbnQzMl90IG9wdGlv
bjsNCj4gPiArICBjb25zdCBncnViX3VpbnQ4X3QgKnN0cnVjdHVyZTsNCj4gPiArICBncnViX3Vp
bnQ4X3QgYWNjZXNzb3JzOw0KPiA+ICsgIGdydWJfdWludDhfdCBpOw0KPiA+ICsgIGNoYXIgYnVm
ZmVyWzI0XTsgLyogNjQtYml0IG51bWJlciAtPiBtYXhpbXVtIDIwIGRlY2ltYWwgZGlnaXRzICov
DQo+ID4gKyBjb25zdCBjaGFyICp2YWx1ZSA9IGJ1ZmZlcjsNCj4gPiArDQo+IA0KPiBDb3VsZCB3
ZSBhdm9pZCB0aGlzIGFsaWFzaW5nPyBJdCBpcyBleHRyZW1lbHkgY29uZnVzaW5nIHRvIHNlZSBi
dWZmZXIgdXNlZA0KPiBldmVyeXdoZXJlIGFuZCB0aGVuIHN1ZGRlbmx5IHZhbHVlIGluIHRoZSBs
YXN0IGxpbmUuIFdoYXQgaXMgdGhlIHJlYXNvbj8NCj4gPiArDQo+ID4gKyAgLyogU3RvcmUgb3Ig
cHJpbnQgdGhlIHJlcXVlc3RlZCB2YWx1ZS4gKi8gIGlmIChzdGF0ZVs4XS5zZXQpDQo+ID4gKyAg
ICB7DQo+ID4gKyAgICAgIGdydWJfZW52X3NldCAoc3RhdGVbOF0uYXJnLCB2YWx1ZSk7DQo+ID4g
KyAgICAgIGdydWJfZW52X2V4cG9ydCAoc3RhdGVbOF0uYXJnKTsNCj4gDQo+IFdoeSBleHBvcnQg
dmFyaWFibGUgaGVyZT8gSXQgaXMgdXAgdG8gdXNlciB3aGF0IHRvIGRvIHdpdGggaXQgbGF0ZXIu
DQo+IA0KPiA+ICtzdGF0aWMgY29uc3Qgc3RydWN0IGdydWJfYXJnX29wdGlvbiBvcHRpb25zW10g
PQ0KPiA+ICsgIHsNCj4gPiArICAgIHsidHlwZSIsICAgICAgICd0JywgMCwgTl8oIk1hdGNoIGVu
dHJpZXMgd2l0aCB0aGUgZ2l2ZW4gdHlwZS4iKSwNCj4gPiArICAgICAgICAgICAgICAgICAgICAg
ICAgICAgTl8oInR5cGUiKSwgQVJHX1RZUEVfSU5UfSwNCj4gPiArICAgIHsiaGFuZGxlIiwgICAg
ICdoJywgMCwgTl8oIk1hdGNoIGVudHJpZXMgd2l0aCB0aGUgZ2l2ZW4gaGFuZGxlLiIpLA0KPiA+
ICsgICAgICAgICAgICAgICAgICAgICAgICAgICBOXygiaGFuZGxlIiksIEFSR19UWVBFX0lOVH0s
DQo+ID4gKyAgICB7Im1hdGNoIiwgICAgICAnbScsIDAsIE5fKCJTZWxlY3QgYSBzdHJ1Y3R1cmUg
d2hlbiBzZXZlcmFsIG1hdGNoLiIpLA0KPiA+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICBO
XygibWF0Y2giKSwgQVJHX1RZUEVfSU5UfSwNCj4gPiArICAgIHsiZ2V0LWJ5dGUiLCAgICdiJywg
MCwgTl8oIkdldCB0aGUgYnl0ZSdzIHZhbHVlIGF0IHRoZSBnaXZlbiBvZmZzZXQuIiksDQo+ID4g
KyAgICAgICAgICAgICAgICAgICAgICAgICAgIE5fKCJvZmZzZXQiKSwgQVJHX1RZUEVfSU5UfSwN
Cj4gPiArICAgIHsiZ2V0LXdvcmQiLCAgICd3JywgMCwgTl8oIkdldCB0d28gYnl0ZXMnIHZhbHVl
IGF0IHRoZSBnaXZlbiBvZmZzZXQuIiksDQo+ID4gKyAgICAgICAgICAgICAgICAgICAgICAgICAg
IE5fKCJvZmZzZXQiKSwgQVJHX1RZUEVfSU5UfSwNCj4gPiArICAgIHsiZ2V0LWR3b3JkIiwgICdk
JywgMCwgTl8oIkdldCBmb3VyIGJ5dGVzJyB2YWx1ZSBhdCB0aGUgZ2l2ZW4gb2Zmc2V0LiIpLA0K
PiA+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICBOXygib2Zmc2V0IiksIEFSR19UWVBFX0lO
VH0sDQo+ID4gKyAgICB7ImdldC1xd29yZCIsICAncScsIDAsIE5fKCJHZXQgZWlnaHQgYnl0ZXMn
IHZhbHVlIGF0IHRoZSBnaXZlbiBvZmZzZXQuIiksDQo+ID4gKyAgICAgICAgICAgICAgICAgICAg
ICAgICAgIE5fKCJvZmZzZXQiKSwgQVJHX1RZUEVfSU5UfSwNCj4gPiArICAgIHsiZ2V0LXN0cmlu
ZyIsICdzJywgMCwgTl8oIkdldCB0aGUgc3RyaW5nIHNwZWNpZmllZCBhdCB0aGUgZ2l2ZW4gb2Zm
c2V0LiIpLA0KPiA+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICBOXygib2Zmc2V0IiksIEFS
R19UWVBFX0lOVH0sDQo+ID4gKyAgICB7InNldCIsICAgICAgICdcMCcsIDAsIE5fKCJTdG9yZSB0
aGUgdmFsdWUgaW4gdGhlIGdpdmVuIHZhcmlhYmxlIG5hbWUuIiksDQo+ID4gKyAgICAgICAgICAg
ICAgICAgICAgICAgICAgIE5fKCJ2YXJpYWJsZSIpLCBBUkdfVFlQRV9TVFJJTkd9LA0KPiA+ICsg
ICAgezAsIDAsIDAsIDAsIDAsIDB9DQo+ID4gKyAgfTsNCj4gDQo+IE9uZSBub24tdHJpdmlhbCBz
dHJ1Y3R1cmUgZmllbGQgdGhhdCBpcyByYXRoZXIgYXdrd2FyZCB0byBnZXQgb3RoZXJ3aXNlIGlz
DQo+IFVVSUQuDQo=

