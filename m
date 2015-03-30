Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Ycdm7-0004Of-CM
	for mharc-grub-devel@gnu.org; Mon, 30 Mar 2015 13:46:59 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58106)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rajatjain@juniper.net>) id 1Ycdm4-0004L9-JA
	for grub-devel@gnu.org; Mon, 30 Mar 2015 13:46:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rajatjain@juniper.net>) id 1Ycdm0-0001Ez-IC
	for grub-devel@gnu.org; Mon, 30 Mar 2015 13:46:56 -0400
Received: from mail-bl2on0115.outbound.protection.outlook.com
	([65.55.169.115]:15293
	helo=na01-bl2-obe.outbound.protection.outlook.com)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rajatjain@juniper.net>) id 1Ycdm0-0001EZ-CV
	for grub-devel@gnu.org; Mon, 30 Mar 2015 13:46:52 -0400
Received: from DM2PR05MB975.namprd05.prod.outlook.com (10.141.176.28) by
	DM2PR05MB367.namprd05.prod.outlook.com (10.141.98.21) with Microsoft
	SMTP Server (TLS) id 15.1.125.19; Mon, 30 Mar 2015 17:46:48 +0000
Received: from DM2PR05MB975.namprd05.prod.outlook.com ([10.141.176.28]) by
	DM2PR05MB975.namprd05.prod.outlook.com ([10.141.176.28]) with mapi id
	15.01.0118.022; Mon, 30 Mar 2015 17:46:48 +0000
From: Rajat Jain <rajatjain@juniper.net>
To: David Michael <fedora.dm0@gmail.com>
Subject: RE: [PATCH v3] Add a module for retrieving SMBIOS information
Thread-Topic: [PATCH v3] Add a module for retrieving SMBIOS information
Thread-Index: AQHQapg3mQqGKBtXK0Ssjtwe5ZJuq501TchQ
Date: Mon, 30 Mar 2015 17:46:48 +0000
Message-ID: <DM2PR05MB975C69FA65029F8A5CC3D8AB4F50@DM2PR05MB975.namprd05.prod.outlook.com>
References: <87384w4gky.fsf@gmail.com>	<20150327182416.1aa0b625@opensuse.site>
	<DM2PR05MB9759716A6B3B92A63053A90B4090@DM2PR05MB975.namprd05.prod.outlook.com>
	<CAEvUa7mWyveF21PDLXkVD9vzFDditL=PFAofL+mYr9FwzPWL3Q@mail.gmail.com>
In-Reply-To: <CAEvUa7mWyveF21PDLXkVD9vzFDditL=PFAofL+mYr9FwzPWL3Q@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [66.129.239.13]
authentication-results: gmail.com; dkim=none (message not signed)
	header.d=none;
x-microsoft-antispam: UriScan:;BCL:0;PCL:0;RULEID:;SRVR:DM2PR05MB367;
x-microsoft-antispam-prvs: <DM2PR05MB3671852D0D7229595ACA74DB4F50@DM2PR05MB367.namprd05.prod.outlook.com>
x-forefront-antispam-report: BMV:1; SFV:NSPM;
	SFS:(10019020)(6009001)(51704005)(13464003)(41574002)(377454003)(24454002)(2950100001)(40100003)(62966003)(5890100001)(87936001)(2900100001)(19580405001)(102836002)(106116001)(19580395003)(92566002)(46102003)(77156002)(77096005)(76576001)(33656002)(93886004)(54356999)(110136001)(86362001)(50986999)(76176999)(66066001)(74316001)(2656002)(99286002);
	DIR:OUT; SFP:1102; SCL:1; SRVR:DM2PR05MB367;
	H:DM2PR05MB975.namprd05.prod.outlook.com; FPR:; SPF:None;
	MLV:sfv; LANG:en; 
x-exchange-antispam-report-test: UriScan:;
x-exchange-antispam-report-cfa-test: BCL:0; PCL:0;
	RULEID:(601004)(5005006)(5002010); SRVR:DM2PR05MB367; BCL:0;
	PCL:0; RULEID:; SRVR:DM2PR05MB367; 
x-forefront-prvs: 05315CBE52
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-OriginatorOrg: juniper.net
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Mar 2015 17:46:48.7576 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: bea78b3c-4cdb-4130-854a-1d193232e5f4
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM2PR05MB367
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8
X-Received-From: 65.55.169.115
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>,
	Stu Grossman <grossman@juniper.net>, Arthur Mesh <amesh@juniper.net>,
	Raghuraman Thirumalairajan <rthirumal@juniper.net>,
	Sanjay Jain <sanjayj@juniper.net>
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
X-List-Received-Date: Mon, 30 Mar 2015 17:46:57 -0000

VGhhbmtzIQ0KDQo+IC0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQo+IEZyb206IERhdmlkIE1p
Y2hhZWwgW21haWx0bzpmZWRvcmEuZG0wQGdtYWlsLmNvbV0NCj4gU2VudDogU3VuZGF5LCBNYXJj
aCAyOSwgMjAxNSA4OjE5IFBNDQo+IFRvOiBSYWphdCBKYWluDQo+IENjOiBncnViLWRldmVsQGdu
dS5vcmc7IFNhbmpheSBKYWluOyBSYWdodXJhbWFuIFRoaXJ1bWFsYWlyYWphbjsgU3R1DQo+IEdy
b3NzbWFuOyBBcnRodXIgTWVzaA0KPiBTdWJqZWN0OiBSZTogW1BBVENIIHYzXSBBZGQgYSBtb2R1
bGUgZm9yIHJldHJpZXZpbmcgU01CSU9TIGluZm9ybWF0aW9uDQo+IA0KPiBPbiBGcmksIE1hciAy
NywgMjAxNSBhdCAxMjo0NiBQTSwgUmFqYXQgSmFpbiA8cmFqYXRqYWluQGp1bmlwZXIubmV0PiB3
cm90ZToNCj4gPiBbK0FydGh1cl0NCj4gPg0KPiA+IEhlbGxvIEZvbGtzLA0KPiA+DQo+ID4gSSdt
IHRyeWluZyB0byBnZXQgYSBiaW5hcnkgLyByYXcgY29weSBvZiB0aGlzIHBhdGNoIGJ1dCBjb3Vs
ZCBub3QgZmluZCBvbmUuDQo+IERhdmlkLCBpcyBpdCBwb3NzaWJsZSB0byBwbGVhc2Ugc2VuZCB1
cyBhIGJpbmFyeSAvIHJhdyBjb3B5IG9mIHRoaXMgcGF0Y2g/DQo+IA0KPiBJJ3ZlIGF0dGFjaGVk
IGEgYmFyZSBwYXRjaCBmaWxlLg0KPiANCj4gRm9yIGFueSBmdXR1cmUgcmV2aXNpb25zOiBpZiB5
b3VyIGUtbWFpbCBjbGllbnQgbGV0cyB5b3Ugc2F2ZSBlLW1haWxzIGFzIHBsYWluDQo+IHRleHQs
IHlvdSBzaG91bGQgYmUgYWJsZSB0byBhcHBseSB0aGVzZSBpbmxpbmUgR2l0IHBhdGNoZXMgd2l0
aCBzb21ldGhpbmcgbGlrZQ0KPiAicGF0Y2ggLXAxIDwgZW1haWwudHh0IiAob3Igc2VlICJnaXQg
YW0iKS4NCj4gDQo+IERhdmlkDQo=

