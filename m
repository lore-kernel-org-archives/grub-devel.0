Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YINoQ-0008A6-D8
	for mharc-grub-devel@gnu.org; Mon, 02 Feb 2015 15:41:38 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39269)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rajatjain@juniper.net>) id 1YILoj-00057P-7Z
	for grub-devel@gnu.org; Mon, 02 Feb 2015 13:33:50 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rajatjain@juniper.net>) id 1YILof-0001hq-4d
	for grub-devel@gnu.org; Mon, 02 Feb 2015 13:33:49 -0500
Received: from mail-bn1on0114.outbound.protection.outlook.com
	([157.56.110.114]:28959
	helo=na01-bn1-obe.outbound.protection.outlook.com)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rajatjain@juniper.net>) id 1YILoe-0001hZ-UR
	for grub-devel@gnu.org; Mon, 02 Feb 2015 13:33:45 -0500
Received: from DM2PR05MB975.namprd05.prod.outlook.com (10.141.176.28) by
	DM2PR05MB368.namprd05.prod.outlook.com (10.141.98.24) with Microsoft
	SMTP Server (TLS) id 15.1.75.20; Mon, 2 Feb 2015 18:01:11 +0000
Received: from DM2PR05MB975.namprd05.prod.outlook.com ([10.141.176.28]) by
	DM2PR05MB975.namprd05.prod.outlook.com ([10.141.176.28]) with mapi id
	15.01.0065.013; Mon, 2 Feb 2015 18:01:11 +0000
From: Rajat Jain <rajatjain@juniper.net>
To: David Michael <fedora.dm0@gmail.com>, Prarit Bhargava <prarit@redhat.com>
Subject: RE: [PATCH] Add a module for retrieving SMBIOS information
Thread-Topic: [PATCH] Add a module for retrieving SMBIOS information
Thread-Index: AQHQPozCBU9MeBBx+0qm6t6X9Ns4JJzdN1YAgABhsgCAAA1SIA==
Date: Mon, 2 Feb 2015 18:01:11 +0000
Message-ID: <DM2PR05MB975597C8B3FE3A23766CCC3B43C0@DM2PR05MB975.namprd05.prod.outlook.com>
References: <87r3u92hln.fsf@gmail.com>	<54CF5D70.4020904@redhat.com>
	<CAEvUa7k6nBgSfXwo9LaWE=OF7dbEGD1FMA_JT4Bi_2nv+vnQBQ@mail.gmail.com>
In-Reply-To: <CAEvUa7k6nBgSfXwo9LaWE=OF7dbEGD1FMA_JT4Bi_2nv+vnQBQ@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [66.129.239.10]
authentication-results: gmail.com; dkim=none (message not signed)
	header.d=none;
x-microsoft-antispam: BCL:0;PCL:0;RULEID:;SRVR:DM2PR05MB368;
x-exchange-antispam-report-test: UriScan:;
x-exchange-antispam-report-cfa-test: BCL:0;PCL:0;RULEID:;SRVR:DM2PR05MB368;
x-forefront-prvs: 0475418F50
x-forefront-antispam-report: SFV:NSPM;
	SFS:(10019020)(6009001)(479174004)(51704005)(164054003)(24454002)(13464003)(377454003)(66066001)(40100003)(122556002)(92566002)(86362001)(33656002)(54356999)(50986999)(76176999)(76576001)(74316001)(77096005)(102836002)(62966003)(2950100001)(77156002)(2656002)(19580405001)(46102003)(19580395003)(2900100001)(99286002)(87936001)(106116001);
	DIR:OUT; SFP:1102; SCL:1; SRVR:DM2PR05MB368;
	H:DM2PR05MB975.namprd05.prod.outlook.com; FPR:; SPF:None;
	MLV:sfv; LANG:en; 
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-OriginatorOrg: juniper.net
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Feb 2015 18:01:11.2706 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: bea78b3c-4cdb-4130-854a-1d193232e5f4
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM2PR05MB368
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8
X-Received-From: 157.56.110.114
X-Mailman-Approved-At: Mon, 02 Feb 2015 15:41:35 -0500
Cc: Andrei Borzenkov <arvidjaar@gmail.com>,
	The development of GNU GRUB <grub-devel@gnu.org>,
	Stu Grossman <grossman@juniper.net>,
	Sanjay Jain <sanjayj@juniper.net>, Raghuraman
	Thirumalairajan <rthirumal@juniper.net>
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
X-List-Received-Date: Mon, 02 Feb 2015 18:33:50 -0000

SGVsbG8sDQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogRGF2aWQgTWlj
aGFlbCBbbWFpbHRvOmZlZG9yYS5kbTBAZ21haWwuY29tXQ0KPiBTZW50OiBNb25kYXksIEZlYnJ1
YXJ5IDAyLCAyMDE1IDk6MTAgQU0NCj4gVG86IFByYXJpdCBCaGFyZ2F2YQ0KPiBDYzogVGhlIGRl
dmVsb3BtZW50IG9mIEdOVSBHUlVCOyBBbmRyZWkgQm9yemVua292OyBSYWphdCBKYWluOyBTdHUN
Cj4gR3Jvc3NtYW47IFJhZ2h1cmFtYW4gVGhpcnVtYWxhaXJhamFuOyBTYW5qYXkgSmFpbg0KPiBT
dWJqZWN0OiBSZTogW1BBVENIXSBBZGQgYSBtb2R1bGUgZm9yIHJldHJpZXZpbmcgU01CSU9TIGlu
Zm9ybWF0aW9uDQo+IA0KPiBPbiBNb24sIEZlYiAyLCAyMDE1IGF0IDY6MjAgQU0sIFByYXJpdCBC
aGFyZ2F2YSA8cHJhcml0QHJlZGhhdC5jb20+DQo+IHdyb3RlOg0KPiA+IE9uIDAyLzAxLzIwMTUg
MDk6MDUgUE0sIERhdmlkIE1pY2hhZWwgd3JvdGU6DQo+ID4+ICogZ3J1Yi1jb3JlL2NvbW1hbmRz
L2kzODYvc21iaW9zLmM6IE5ldyBmaWxlLg0KPiA+PiAqIGdydWItY29yZS9NYWtlZmlsZS5jb3Jl
LmRlZiAoc21iaW9zKTogTmV3IG1vZHVsZS4NCj4gPj4gKiBkb2NzL2dydWIudGV4aSAoc21iaW9z
KTogTmV3IG5vZGUuDQo+ID4+IChDb21tYW5kLWxpbmUgYW5kIG1lbnUgZW50cnkgY29tbWFuZHMp
OiBBZGQgYSBtZW51IGVudHJ5IGZvcg0KPiBzbWJpb3MuDQo+ID4+IC0tLQ0KPiA+Pg0KPiA+PiBI
aSwNCj4gPj4NCj4gPj4gVGhlcmUgd2FzIHNvbWUgaW50ZXJlc3Qgb24gaGVscC1ncnViIGFib3V0
IHN1cHBvcnRpbmcgU01CSU9TIGFjY2Vzcw0KPiA+PiB1cHN0cmVhbS4NCg0KDQpJIHRoaW5rIGhh
dmluZyB0aGUgY2FwYWJpbGl0eSB0byBwYXJzZSB0aGUgU01CSU9TIGRhdGEgaXMgY2VydGFpbmx5
IHZlcnkgaW50ZXJlc3RpbmcgdG8gdXMsIGFuZCBjdXJyZW50bHkgd2UgaGF2ZSB0aGUgZm9sbG93
aW5nIHVzZSBjYXNlcyB0byBtYWtlIHVzZSBvZiBpdDoNCg0KMSkgV2UgaGF2ZSBhIGJvYXJkIHRo
YXQgYm9vdHMgTGludXggYW5kIHRoaXMgYm9hcmQgaXRzZWxmIGNhbiBiZSBwbHVnZ2VkIGludG8g
b25lIG9mIGRpZmZlcmVudCBjaGFzc2lzIHR5cGVzLiBXZSBuZWVkIHRvIHBhc3MgZGlmZmVyZW50
IHBhcmFtZXRlcnMgdG8gdGhlIGtlcm5lbCBiYXNlZCBvbiB0aGUgIkNIQVNTSVNfVFlQRSIgaW5m
b3JtYXRpb24gdGhhdCBpcyBwYXNzZWQgYnkgdGhlIGJpb3MgaW4gdGhlIERNSSAvIFNNQklPUyB0
YWJsZXMuDQoNCjIpIFdlIG1heSBoYXZlIGEgVVNCIHN0aWNrIHRoYXQgY2FuIGdvIGludG8gbXVs
dGlwbGUgYm9hcmRzLCBhbmQgdGhlIGV4YWN0IGtlcm5lbCB0byBiZSBsb2FkZWQgZGVwZW5kcyBv
biB0aGUgbWFjaGluZSBpbmZvcm1hdGlvbiAoUFJPRFVDVF9OQU1FIGV0YykgcGFzc2VkIHZpYSB0
aGUgRE1JLiANCg0KSSBob3BlIHRoYXQgY2xhcmlmaWVzIG91ciB1c2VjYXNlIGFuZCBuZWVkcyB3
aGVyZSB0aGlzIGZ1bmN0aW9uYWxpdHkgd2lsbCBiZSBpbW1lbnNlbHkgaGVscGZ1bC4NCg0KVGhh
bmtzLA0KDQpSYWphdA0KDQoNCg0KDQo+ID4NCj4gPiBPT0MsIHdoeT8gIFdoeSB3b3VsZCB5b3Ug
bmVlZCB0byBkbyB0aGlzPyAgSSdtIGNlcnRhaW5seSBub3QgYWdhaW5zdA0KPiA+IGRvaW5nIHRo
aXMgYnV0IGp1c3Qgd29uZGVyaW5nIGV4YWN0bHkgd2h5IHlvdSB3YW50IHRvIGRvIHRoaXMuDQo+
IA0KPiBUaGUgdGhyZWFkIG9uIGdydWItaGVscCBhc2tlZCBhYm91dCBib290aW5nIHBhcnRpY3Vs
YXIga2VybmVsIHZlcnNpb25zIG9mZiBhDQo+IGhvdC1wbHVnZ2FibGUgZHJpdmUgYmFzZWQgb24g
dGhlIGRldGVjdGVkIGhhcmR3YXJlLCB3aGljaCB0aGlzIHdvdWxkDQo+IGFsbG93Lg0KPiANCj4g
SSBvcmlnaW5hbGx5IHdyb3RlIGl0IHRvIGNoYW5nZSB3aGF0IG9wdGlvbnMgYXJlIGF2YWlsYWJs
ZSBiYXNlZCBvbiB3aGV0aGVyIGENCj4gZGlzayBpcyBiZWluZyBib290ZWQgcGh5c2ljYWxseSBv
ciB2aXJ0dWFsbHkuICBTaW5jZSBRRU1VIG1ha2VzIGl0IGVhc3kgdG8gYWRkDQo+IFNNQklPUyBl
bnRyaWVzIG9uIHRoZSBjb21tYW5kIGxpbmUsIEkndmUgYWxzbyBiZWVuIHVzaW5nIGl0IGZvciBy
YW5kb20NCj4gdHdlYWtzIGxpa2Ugc2hvd2luZyBhIHZnYV90ZXh0IGJvb3QgbWVudSBpbnN0ZWFk
IG9mIGdmeHRlcm0gd2hlbiBydW5uaW5nDQo+IFFFTVUgd2l0aCAiLWRpc3BsYXkgY3Vyc2VzIi4N
Cj4gDQo+IFRoYW5rcy4NCj4gDQo+IERhdmlkDQo=

