Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YXZiq-0003qj-TD
	for mharc-grub-devel@gnu.org; Mon, 16 Mar 2015 14:26:40 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48977)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rajatjain@juniper.net>) id 1YXZin-0003kY-Pj
	for grub-devel@gnu.org; Mon, 16 Mar 2015 14:26:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rajatjain@juniper.net>) id 1YXZii-0007e5-Or
	for grub-devel@gnu.org; Mon, 16 Mar 2015 14:26:37 -0400
Received: from mail-bn1on0148.outbound.protection.outlook.com
	([157.56.110.148]:56189
	helo=na01-bn1-obe.outbound.protection.outlook.com)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rajatjain@juniper.net>) id 1YXZii-0007dY-IV
	for grub-devel@gnu.org; Mon, 16 Mar 2015 14:26:32 -0400
Received: from DM2PR05MB975.namprd05.prod.outlook.com (10.141.176.28) by
	DM2PR05MB366.namprd05.prod.outlook.com (10.141.98.25) with Microsoft
	SMTP Server (TLS) id 15.1.106.15; Mon, 16 Mar 2015 18:26:29 +0000
Received: from DM2PR05MB975.namprd05.prod.outlook.com ([10.141.176.28]) by
	DM2PR05MB975.namprd05.prod.outlook.com ([10.141.176.28]) with mapi id
	15.01.0106.007; Mon, 16 Mar 2015 18:26:29 +0000
From: Rajat Jain <rajatjain@juniper.net>
To: David Michael <fedora.dm0@gmail.com>, Andrei Borzenkov
	<arvidjaar@gmail.com>
Subject: RE: [PATCH v2] Add a module for retrieving SMBIOS information
Thread-Topic: [PATCH v2] Add a module for retrieving SMBIOS information
Thread-Index: AQHQSZYs6Ka0xJhQYUyWPleOCcfDyJ0fmhEw
Date: Mon, 16 Mar 2015 18:26:29 +0000
Message-ID: <DM2PR05MB975ECB7051E086B3A1A86C5B4020@DM2PR05MB975.namprd05.prod.outlook.com>
References: <87wq3s5j49.fsf@gmail.com>	<20150211143400.7e52be2a@opensuse.site>
	<CAEvUa7mt4jc9Xj7WW2kUje2QWTD0XgJcLXGM_+-gQTAqpur8Mg@mail.gmail.com>
In-Reply-To: <CAEvUa7mt4jc9Xj7WW2kUje2QWTD0XgJcLXGM_+-gQTAqpur8Mg@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [66.129.239.14]
authentication-results: gmail.com; dkim=none (message not signed)
	header.d=none;
x-microsoft-antispam: UriScan:;BCL:0;PCL:0;RULEID:;SRVR:DM2PR05MB366;
x-microsoft-antispam-prvs: <DM2PR05MB366A826D3571A346E829283B4020@DM2PR05MB366.namprd05.prod.outlook.com>
x-forefront-antispam-report: BMV:1; SFV:NSPM;
	SFS:(10019020)(6009001)(24454002)(13464003)(51704005)(51694002)(377454003)(164054003)(106116001)(2900100001)(2950100001)(66066001)(33656002)(46102003)(99286002)(40100003)(86362001)(50986999)(122556002)(102836002)(54356999)(2656002)(19580395003)(19580405001)(62966003)(77156002)(74316001)(87936001)(77096005)(92566002);
	DIR:OUT; SFP:1102; SCL:1; SRVR:DM2PR05MB366;
	H:DM2PR05MB975.namprd05.prod.outlook.com; FPR:; SPF:None;
	MLV:sfv; LANG:en; 
x-exchange-antispam-report-test: UriScan:;
x-exchange-antispam-report-cfa-test: BCL:0; PCL:0;
	RULEID:(601004)(5005006)(5002010); SRVR:DM2PR05MB366; BCL:0;
	PCL:0; RULEID:; SRVR:DM2PR05MB366; 
x-forefront-prvs: 05177D47DC
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-OriginatorOrg: juniper.net
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Mar 2015 18:26:29.3534 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: bea78b3c-4cdb-4130-854a-1d193232e5f4
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM2PR05MB366
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8
X-Received-From: 157.56.110.148
Cc: Prarit Bhargava <prarit@redhat.com>,
	The development of GNU GRUB <grub-devel@gnu.org>,
	Raghuraman Thirumalairajan <rthirumal@juniper.net>,
	Leif Lindholm <leif.lindholm@linaro.org>,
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
X-List-Received-Date: Mon, 16 Mar 2015 18:26:39 -0000

SGVsbG8sDQoNCkp1c3Qgd2FudGVkIHRvIGNoZWNrIG9uIHRoZSBzdGF0dXMgb2YgdGhpcyBwYXRj
aC4gSGFzIGl0IGJlZW4gYWNjZXB0ZWQgLyBtZXJnZWQ/DQoNClRoYW5rcywNCg0KUmFqYXQNCg0K
DQo+IC0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQo+IEZyb206IERhdmlkIE1pY2hhZWwgW21h
aWx0bzpmZWRvcmEuZG0wQGdtYWlsLmNvbV0NCj4gU2VudDogU3VuZGF5LCBGZWJydWFyeSAxNSwg
MjAxNSA3OjExIFBNDQo+IFRvOiBBbmRyZWkgQm9yemVua292DQo+IENjOiBUaGUgZGV2ZWxvcG1l
bnQgb2YgR05VIEdSVUI7IFByYXJpdCBCaGFyZ2F2YTsgTGVpZiBMaW5kaG9sbTsgUmFqYXQNCj4g
SmFpbjsgU2FuamF5IEphaW47IFJhZ2h1cmFtYW4gVGhpcnVtYWxhaXJhamFuOyBTdHUgR3Jvc3Nt
YW4NCj4gU3ViamVjdDogUmU6IFtQQVRDSCB2Ml0gQWRkIGEgbW9kdWxlIGZvciByZXRyaWV2aW5n
IFNNQklPUyBpbmZvcm1hdGlvbg0KPiANCj4gT24gV2VkLCBGZWIgMTEsIDIwMTUgYXQgNjozNCBB
TSwgQW5kcmVpIEJvcnplbmtvdiA8YXJ2aWRqYWFyQGdtYWlsLmNvbT4NCj4gd3JvdGU6DQo+ID4g
0JIgU3VuLCAwOCBGZWIgMjAxNSAxMzo1NDo0NiAtMDUwMA0KPiA+IERhdmlkIE1pY2hhZWwgPGZl
ZG9yYS5kbTBAZ21haWwuY29tPiDQv9C40YjQtdGCOg0KPiA+PiArQGl0ZW0NCj4gPj4gK1NwZWNp
ZnlpbmcgQG9wdGlvbnstdH0gd2lsbCBvbmx5IHByaW50IGVudHJpZXMgd2l0aCBhIG1hdGNoaW5n
DQo+ID4+ICtAdmFye3R5cGV9LiAgVGhlIHR5cGUgY2FuIGJlIGFueSB2YWx1ZSBmcm9tIDAgdG8g
MjU1LiAgU3BlY2lmeSBhDQo+ID4+ICt2YWx1ZSBvdXRzaWRlIHRoaXMgcmFuZ2UgdG8gbWF0Y2gg
ZW50cmllcyB3aXRoIGFueSB0eXBlLiAgVGhlIGRlZmF1bHQgaXMgLQ0KPiAxLg0KPiA+DQo+ID4g
SSB0aGluayBvdXQgb2YgcmFuZ2UgdmFsdWUgc2hvdWxkIHJlc3VsdCBpbiBlcnJvci4NCj4gDQo+
IE9rYXksIGJ1dCBJIHRoaW5rIHRoZSB1c2VyIHNob3VsZCBzdGlsbCBiZSBhYmxlIHRvIHNwZWNp
ZnkgYSB2YWx1ZSB0aGF0IGNhbg0KPiByZW1vdmUgYSBwcmV2aW91c2x5IHNwZWNpZmllZCB0eXBl
LiAgTWF5YmUgYSBzZXBhcmF0ZSBsb25nIG9wdGlvbiAiLS1uby0NCj4gdHlwZSIgb3IgYSBtYWdp
YyB2YWx1ZSBsaWtlICItdCBhbnkiPw0KPiANCj4gPj4gKyAgLyogV3JpdGUgdGhlIGVudHJ5J3Mg
bWFuZGF0b3J5IGZvdXIgaGVhZGVyIGJ5dGVzLiAqLyAgbGVuZ3RoID0NCj4gPj4gKyBwdHJbMV07
ICBncnViX3ByaW50ZiAoIkVudHJ5OiBUeXBlPTB4JTAyeCBMZW5ndGg9MHglMDJ4DQo+ID4+ICsg
SGFuZGxlPTB4JTA0eFxuIiwNCj4gPj4gKyAgICAgICAgICAgICAgIHB0clswXSwgbGVuZ3RoLCAq
KDEgKyAoZ3J1Yl91aW50MTZfdCAqKXB0cikpOw0KPiA+DQo+ID4gQ291bGQgeW91IHJldmVyc2Ug
dGhlIG9yZGVyIGluIDEgKyAoZ3J1Yl91aW50MTZfdCAqKXB0ciBhbmQgaW4gb3RoZXINCj4gPiBw
bGFjZXMgdG9vPw0KPiANCj4gSSdsbCByZXBsYWNlIGFsbCB0aGVzZSBwb2ludGVyIGNhc3RzK2Rl
cmVmZXJlbmNlcyB3aXRoIGZ1bmN0aW9ucyB0aGF0IGF2b2lkDQo+IGFsaWdubWVudCBpc3N1ZXMu
DQo+IA0KPiA+PiArICAvKiBEdW1wIG9mIHRoZSBmb3JtYXR0ZWQgYXJlYSAoaW5jbHVkaW5nIHRo
ZSBoZWFkZXIpIGluIGhleC4gKi8NCj4gPj4gKyBncnViX3ByaW50ZiAoIiBIZXggRHVtcDogIik7
ICB3aGlsZSAobGVuZ3RoLS0gPiAwKQ0KPiA+PiArICAgIGdydWJfcHJpbnRmICgiJTAyeCIsICpw
dHIrKyk7DQo+ID4+ICsgIGdydWJfcHJpbnRmICgiXG4iKTsNCj4gPj4gKw0KPiA+PiArICAvKiBQ
cmludCBlYWNoIHN0cmluZyBmb3VuZCBpbiB0aGUgYXBwZW5kZWQgc3RyaW5nIGxpc3QuICovICB3
aGlsZQ0KPiA+PiArIChwdHJbMF0gIT0gMCB8fCBwdHJbMV0gIT0gMCkNCj4gPg0KPiA+IEkgd29u
ZGVyIGRvIHdlIGhhdmUgYW55IGFkIGhvYyB3YXkgdG8gbGltaXQgaXQ/IEl0IGxvb2tzIGxpa2Ug
TGludXgNCj4gPiBrZXJuZWwgZG9lcyBtb3JlIHNhbml0eSBjaGVja3MgYW5kIGRvZXMgbm90IGJs
aW5kbHkgdHJ1c3QgZGF0YS4NCj4gDQo+IFRoZSBlbnRyeSBwb2ludCBzdHJ1Y3R1cmUgaGFzIGEg
dHdvLWJ5dGUgZmllbGQgZm9yIHRvdGFsIFNNQklPUyB0YWJsZSBsZW5ndGgsDQo+IHNvIHRoYXQg
Y2FuIHB1dCBhbiB1cHBlciBsaW1pdCBvbiB0aGUgc3RyaW5nIHNldHMuDQo+IA0KPiA+DQo+IA0K
PiBUaGFua3MgZm9yIHRoZSBkZXRhaWxlZCByZXZpZXcuICBJIGhvcGUgdG8gYmUgYWJsZSB0byBi
ZSBhYmxlIHRvIHNlbmQgYSBuZXcNCj4gcmV2aXNpb24gbGF0ZXIgaW4gdGhlIHdlZWsuDQo+IA0K
PiBTaWRlIG5vdGU6IEEgbmV3IG1ham9yIHZlcnNpb24gb2YgdGhlIFNNQklPUyBzcGVjaWZpY2F0
aW9uIHdhcyBwb3N0ZWQgbGFzdA0KPiB3ZWVrIHdoaWNoIGluY2x1ZGVzIDY0LWJpdCBhZGRyZXNz
ZXMgYW5kIHN1Y2guICBJJ20gbm90IHBsYW5uaW5nIHRvIHRyeSB0bw0KPiBhZGQgdGhpcyBhdCB0
aGUgbW9tZW50LCB1bmxlc3MgYW55b25lIGhhcyBhIG5lZWQgZm9yIGl0Lg0KPiANCj4gVGhhbmtz
Lg0KPiANCj4gRGF2aWQNCg==

