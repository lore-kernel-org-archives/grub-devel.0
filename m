Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cUivp-0008DI-HQ
	for mharc-grub-devel@gnu.org; Fri, 20 Jan 2017 18:49:21 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53545)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <clayc@hpe.com>) id 1cUgqV-0004A9-8X
	for grub-devel@gnu.org; Fri, 20 Jan 2017 16:35:46 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <clayc@hpe.com>) id 1cUgqR-0002as-MX
	for grub-devel@gnu.org; Fri, 20 Jan 2017 16:35:43 -0500
Received: from mail-co1nam03on0108.outbound.protection.outlook.com
	([104.47.40.108]:45677
	helo=NAM03-CO1-obe.outbound.protection.outlook.com)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <clayc@hpe.com>) id 1cUgqR-0002ZU-AU
	for grub-devel@gnu.org; Fri, 20 Jan 2017 16:35:39 -0500
Received: from TU4PR84MB0238.NAMPRD84.PROD.OUTLOOK.COM (10.162.187.28) by
	TU4PR84MB0255.NAMPRD84.PROD.OUTLOOK.COM (10.162.186.13) with Microsoft
	SMTP Server (version=TLS1_2,
	cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384_P384) id
	15.1.845.12; Fri, 20 Jan 2017 18:01:36 +0000
Received: from TU4PR84MB0238.NAMPRD84.PROD.OUTLOOK.COM ([10.162.187.28]) by
	TU4PR84MB0238.NAMPRD84.PROD.OUTLOOK.COM ([10.162.187.28]) with mapi id
	15.01.0845.021; Fri, 20 Jan 2017 18:01:35 +0000
From: "Chang, Clay (HPS OE-Linux TDC)" <clayc@hpe.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>, The development of GNU GRUB
	<grub-devel@gnu.org>
CC: "Lin, Ken (HPS OE-Linux TDC)" <ken.lin@hpe.com>, "Lin, Keng-Yu"
	<keng-yu.lin@hpe.com>, "Knippers, Linda" <linda.knippers@hpe.com>, "Ruan,
	Michael (HPS OE-Linux/VMware TDC)" <michael.ruan@hpe.com>
Subject: Re: [RFC 0/2] UEFI-based HTTP Boot
Thread-Topic: [RFC 0/2] UEFI-based HTTP Boot
Thread-Index: AQHScvR5x9Lag0iFkku2iAEGsgN2ZKFBc0wAgAC7YAA=
Date: Fri, 20 Jan 2017 18:01:35 +0000
Message-ID: <B31D2E73-FD88-4A02-81BE-3F671BFE28B5@hpe.com>
References: <1484874801-15420-1-git-send-email-ken.lin@hpe.com>
	<CAA91j0VtpjBk2GzXUR8U_k4sOYpfu2KuNp0gRqwhvApDZCX+RQ@mail.gmail.com>
In-Reply-To: <CAA91j0VtpjBk2GzXUR8U_k4sOYpfu2KuNp0gRqwhvApDZCX+RQ@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Microsoft-MacOutlook/f.1e.0.170107
authentication-results: spf=none (sender IP is ) smtp.mailfrom=clayc@hpe.com; 
x-ms-exchange-messagesentrepresentingtype: 1
x-originating-ip: [1.164.53.95]
x-microsoft-exchange-diagnostics: 1; TU4PR84MB0255;
	7:YcIQNVIpOizzE7FThZLWNjFPznDCfpSnzlvuZjih1YagHKAGdNWiU7jtLx0hhhuVMAcOKuZqggagLXhhy+k5eptcPrqXcwR0Hr9zZLMBc1ZU7O3PBm+1PPQ818jh2noVHMD/vuvrqBRpMgLvGkqBJ1bguttoFcIErsYVNbtujSUhoNFYe1imdKptwFSfbV0iJRRAMKaMmQoNf/+vI+9KgpLNhPDMgWN1cxtEFyUVf9wjw6sMOe8ntyMVS8kkYnCx0UXYuWMniqOQ849DaXvwciRl9oM0iADvvvfpItLzGjZp+b8lDgXZKHuAh3caOZzZu6n8LwiBIlOCLPxibyel6OYmNg2nWEj0H171p/5kM0FObpMQ9fVpzILfr2gDd1NSSMDFcncCOxPwdvcHpLBSRYqbPZpwgY9CW3ExIBnXjeKbtg0TqiZErQZJ5wNBgHHw/6oCdklB2IgY18YwMQEexg==
x-forefront-antispam-report: SFV:SKI; SCL:-1SFV:NSPM;
	SFS:(10019020)(6009001)(7916002)(39850400002)(39410400002)(39860400002)(39840400002)(39450400003)(199003)(24454002)(189002)(377454003)(5660300001)(86362001)(6506006)(3660700001)(66066001)(2950100002)(83716003)(2906002)(83506001)(53936002)(92566002)(82746002)(4326007)(3280700002)(33656002)(189998001)(4001350100001)(5001770100001)(8936002)(6116002)(102836003)(106116001)(81156014)(76176999)(50986999)(97736004)(81166006)(8676002)(54356999)(68736007)(105586002)(3846002)(106356001)(36756003)(122556002)(305945005)(6436002)(101416001)(54906002)(2900100001)(6306002)(39060400001)(77096006)(7736002)(38730400001)(229853002)(6486002)(6512007)(104396002);
	DIR:OUT; SFP:1102; SCL:1; SRVR:TU4PR84MB0255;
	H:TU4PR84MB0238.NAMPRD84.PROD.OUTLOOK.COM; FPR:; SPF:None;
	PTR:InfoNoRecords; A:1; MX:1; LANG:en; 
x-ms-office365-filtering-correlation-id: 5f389b3b-9f86-4771-54fd-08d4415e5fe8
x-microsoft-antispam: UriScan:;BCL:0;PCL:0;RULEID:(22001);SRVR:TU4PR84MB0255;
x-microsoft-antispam-prvs: <TU4PR84MB0255CBC3E1D2078014E1269CBC710@TU4PR84MB0255.NAMPRD84.PROD.OUTLOOK.COM>
x-exchange-antispam-report-test: UriScan:(227479698468861)(226959686518644)(22074186197030); 
x-exchange-antispam-report-cfa-test: BCL:0; PCL:0;
	RULEID:(6040375)(601004)(2401047)(5005006)(8121501046)(10201501046)(3002001)(6055026)(6041248)(20161123555025)(20161123560025)(20161123564025)(20161123562025)(6072148);
	SRVR:TU4PR84MB0255; BCL:0; PCL:0; RULEID:; SRVR:TU4PR84MB0255; 
x-forefront-prvs: 01930B2BA8
received-spf: None (protection.outlook.com: hpe.com does not designate
	permitted sender hosts)
spamdiagnosticoutput: 1:99
spamdiagnosticmetadata: NSPM
Content-Type: text/plain; charset="utf-8"
Content-ID: <175251DCFB27B443B70DFCF59FB4DE58@NAMPRD84.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-OriginatorOrg: hpe.com
X-MS-Exchange-CrossTenant-originalarrivaltime: 20 Jan 2017 18:01:35.5863 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 105b2061-b669-4b31-92ac-24d304d195dc
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TU4PR84MB0255
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8 [fuzzy]
X-Received-From: 104.47.40.108
X-Mailman-Approved-At: Fri, 20 Jan 2017 18:49:20 -0500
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
X-List-Received-Date: Fri, 20 Jan 2017 21:35:46 -0000

SGkgQW5kcmVpLA0KDQpXZSBkaWRu4oCZdCDigJxyZS1pbXBsZW1lbnTigJ0gdGhlIGV4aXN0aW5n
IGh0dHAgZmVhdHVyZSBpbiBncnViMi4gV2hhdCB3ZSBkbyBpcyBwdXR0aW5nIGEgcGllY2Ugb2Yg
Y29kZSB0byBjaGVjayB0aGUgYXZhaWxhYmlsaXR5IG9mIHRoZSBodHRwIHByb3RvY29sIGluIHRo
ZSBmaXJtd2FyZS4gSWYgYXZhaWxhYmxlLCB3ZSB1c2UgdGhlIGh0dHAgcHJvdG9jb2wgb2ZmZXJl
ZCBieSB0aGUgZmlybXdhcmUuIElmIG5vdCwgd2UgZm9sbG93IHRoZSBvcmlnaW5hbCBodHRwIHBh
dGguDQoNCkRvZXMgdGhpcyBtYWtlIHNlbnNlIHRvIHlvdT8NCg0KUmVnYXJkcywNCkNsYXkNCg0K
T24gMS8yMC8xNywgMTA6NTAgUE0sICJBbmRyZWkgQm9yemVua292IiA8YXJ2aWRqYWFyQGdtYWls
LmNvbT4gd3JvdGU6DQoNCiAgICBPbiBGcmksIEphbiAyMCwgMjAxNyBhdCA0OjEzIEFNLCBLZW4g
TGluIDxrZW4ubGluQGhwZS5jb20+IHdyb3RlOg0KICAgID4gVGhpcyBSRkMgcGF0Y2hzZXQgaXMg
c3RhY2tlZCBvbiB0aGUgcHJldmlvdXMgSFRUUCBib290IHBhdGNoc2V0Og0KICAgID4gaHR0cHM6
Ly9saXN0cy5nbnUub3JnL2FyY2hpdmUvaHRtbC9ncnViLWRldmVsLzIwMTYtMTIvbXNnMDAwODgu
aHRtbA0KICAgID4gSXQgcmUtdXNlcyBzb21lIGNvZGUgZnJvbSBpdCwgZS5nLiB0aGUgRENIUEFD
Sw0KICAgID4gd2l0aCB2ZW5kb3JfY2xhc3NfaWRlbnRpZmllcj1IVFRQQ2xpZW50Lg0KICAgID4N
CiAgICA+IEluc3RlYWQgb2YgaW1wbGVtZW50aW5nIEhUVFAgYW5kIEhUVFBTIGJvb3QgdG90YWxs
eSBmcm9tIHNvZnR3YXJlLA0KICAgID4gVUVGSSBmaXJtd2FyZSBhbHJlYWR5IGRlZmluZXMgQVBJ
cyBmb3IgSFRUUChzKS4NCiAgICA+IFBsZWFzZSBjaGVjayBVRUZJIHNwZWMuIDIuNSBhbmQgcGx1
cyBmb3IgdGhlIGRldGFpbDoNCiAgICA+DQogICAgPiAyOC42IEVGSSBIVFRQIFByb3RvY29scw0K
ICAgID4NCiAgICANCiAgICBXaXRob3V0IHJldmlld2luZyBwYXRjaGVzIHRoZW1zZWx2ZXMgLSB3
ZSB1c3VhbGx5IHByZWZlciB0byByZWx5IG9uDQogICAgZmlybXdhcmUgYXMgbGl0dGxlIGFzIHBv
c3NpYmxlLiBXZSBhbHJlYWR5IGhhdmUgSFRUUCBzdXBwb3J0LCBzbyB3aGF0DQogICAgaXMgbWlz
c2luZyBpbiBncnViIHRoYXQgcmVxdWlyZXMgd2hhdCBhbW91bnRzIHRvIGZ1bGwNCiAgICByZS1p
bXBsZW1lbnRhdGlvbj8gQ2Fubm90IHdlIHJhdGhlciBmaXggb3VyIEhUVFAgc3VwcG9ydCBpbnN0
ZWFkPyBUaGlzDQogICAgd2lsbCBhdXRvbWF0aWNhbGx5IGJlbmVmaXQgYWxsIHN1cHBvcnRlZCBw
bGF0Zm9ybXMsIG9mIHdoaWNoIEVGSSBpcw0KICAgIGp1c3Qgb25lLg0KICAgIA0KICAgID4gVGhl
biB3aHkgdHdvIGltcGxlbWVudGF0aW9ucz8gRm9yIG9sZGVyIFVFRkkgZmlybXdhcmVzIChVRUZJ
IDIuNCBhbmQgb2xkZXIpLA0KICAgID4gdGhlIEhUVFAocykgQVBJcyBhcmUgbm90IGF2YWlsYWJs
ZS4gSW4gdGhlIGNhc2UsDQogICAgPiBHcnViIGNhbiBmYWxsIGJhY2sgdG8gdGhlIHNvZnR3YXJl
LWJhc2VkIGltcGxlbWVudGF0aW9uLg0KICAgID4gSW4gdGhlIGZpcnN0IHBhdGNoIG9mIHRoaXMg
cGF0Y2hzZXQsIGdydWItY29yZS9uZXQvZHJpdmVycy9lZmkvZWZpaHR0cC5jOjc2IHRvIDgxDQog
ICAgPiBpcyB0aGUgY29kZSB0byBxdWVyeSBpZiB0aGUgSFRUUCBQcm90b2NvbCBpcyBzdXBwb3J0
ZWQgYnkgdGhlIFVFRkkgZmlybXdhcmUuDQogICAgPg0KICAgID4gVGhpcyBwYXRjaHNldCB3YXMg
dGVzdGVkIG9uIFFFTVUrT1ZNRiBhbmQgaXQgd29ya3MgZmxhd2xlc3NseS4NCiAgICA+DQogICAg
PiBUaGUgbWFpbiBnb2FscyBvZiB0aGlzIFJGQyBpcyB0byBhc2sgZm9yIG9waW5pb25zIGFuZCBz
dWdnZXN0aW9uIHRvIG1ha2UNCiAgICA+IHRoZSBmaXJzdCBwYXRjaCBtb2R1bGFyaXplZCBhcyBt
dWNoIGFzIHBvc3NpYmxlLg0KICAgID4gSW4gdGhlIHNlY29uZCBwYXRjaCwgdGhlcmUgaXMgc29t
ZSBjb2RlcyByZWxhdGVkIFRDUCByZS10cmFuc21pc3Npb24NCiAgICA+IHRoYXQgbmVlZCB0byBw
YXNzIGJ5IGZvciB0aGUgSFRUUCBCb290IHRvIHdvcmsuDQogICAgPg0KICAgID4gTW9yZSBkZXRh
aWxzIGFyZSBkZXNjcmliZWQgaW4gdGhlIGxvZ3Mgb2YgZWFjaCBwYXRjaC4NCiAgICA+DQogICAg
Pg0KICAgID4gS2VuIExpbiAoMik6DQogICAgPiAgIG5ldDogYWRkIGVmaWh0dHAgdG8gZG8gSFRU
UChTKSBCb290IGJ5IFVFRkkgSFRUUCBQcm90b2NvbA0KICAgID4gICBuZXQ6IHdvcmthcm91bmQg
dG8gYnlwYXNzIGNvcnJ1cHRpb24gb2YgdGhlIGVmaWh0dHAgZnVuY3Rpb24gcG9pbnRlcg0KICAg
ID4NCiAgICA+ICBncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYgICAgICAgICB8ICAgMSArDQog
ICAgPiAgZ3J1Yi1jb3JlL25ldC9ib290cC5jICAgICAgICAgICAgICAgfCAgIDYgKw0KICAgID4g
IGdydWItY29yZS9uZXQvZHJpdmVycy9lZmkvZWZpaHR0cC5jIHwgMzg2ICsrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKw0KICAgID4gIGdydWItY29yZS9uZXQvZHJpdmVycy9lZmkv
ZWZpbmV0LmMgIHwgICAxICsNCiAgICA+ICBncnViLWNvcmUvbmV0L25ldC5jICAgICAgICAgICAg
ICAgICB8ICAzOSArKystDQogICAgPiAgaW5jbHVkZS9ncnViL2VmaS9hcGkuaCAgICAgICAgICAg
ICAgfCAgMTcgKysNCiAgICA+ICBpbmNsdWRlL2dydWIvZWZpL2h0dHAuaCAgICAgICAgICAgICB8
IDIyMSArKysrKysrKysrKysrKysrKysrKysNCiAgICA+ICBpbmNsdWRlL2dydWIvZXJyLmggICAg
ICAgICAgICAgICAgICB8ICAgMyArLQ0KICAgID4gIGluY2x1ZGUvZ3J1Yi9uZXQuaCAgICAgICAg
ICAgICAgICAgIHwgICAxICsNCiAgICA+ICA5IGZpbGVzIGNoYW5nZWQsIDY3MiBpbnNlcnRpb25z
KCspLCAzIGRlbGV0aW9ucygtKQ0KICAgID4gIGNyZWF0ZSBtb2RlIDEwMDc1NSBncnViLWNvcmUv
bmV0L2RyaXZlcnMvZWZpL2VmaWh0dHAuYw0KICAgID4gIGNyZWF0ZSBtb2RlIDEwMDc1NSBpbmNs
dWRlL2dydWIvZWZpL2h0dHAuaA0KICAgID4NCiAgICA+IC0tDQogICAgPiAyLjcuNA0KICAgID4N
CiAgICA+DQogICAgPiBfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXw0KICAgID4gR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QNCiAgICA+IEdydWItZGV2ZWxAZ251
Lm9yZw0KICAgID4gaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbA0KICAgIA0KDQo=

