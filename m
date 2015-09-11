Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZaPhc-0006IT-1Y
	for mharc-grub-devel@gnu.org; Fri, 11 Sep 2015 10:53:24 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34524)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <amesh@juniper.net>) id 1ZaPhZ-0006ES-8e
	for grub-devel@gnu.org; Fri, 11 Sep 2015 10:53:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <amesh@juniper.net>) id 1ZaPhW-0003CQ-2d
	for grub-devel@gnu.org; Fri, 11 Sep 2015 10:53:21 -0400
Received: from mail-bn1on0147.outbound.protection.outlook.com
	([157.56.110.147]:58081
	helo=na01-bn1-obe.outbound.protection.outlook.com)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <amesh@juniper.net>) id 1ZaPhV-0003C6-Uz
	for grub-devel@gnu.org; Fri, 11 Sep 2015 10:53:18 -0400
Received: from BLUPR05MB183.namprd05.prod.outlook.com (10.255.190.149) by
	BLUPR05MB435.namprd05.prod.outlook.com (10.141.27.150) with Microsoft
	SMTP Server (TLS) id 15.1.262.15; Fri, 11 Sep 2015 14:53:16 +0000
Received: from BLUPR05MB181.namprd05.prod.outlook.com (10.255.190.140) by
	BLUPR05MB183.namprd05.prod.outlook.com (10.255.190.149) with Microsoft
	SMTP Server (TLS) id 15.1.256.15; Fri, 11 Sep 2015 14:53:15 +0000
Received: from BLUPR05MB181.namprd05.prod.outlook.com ([169.254.3.102]) by
	BLUPR05MB181.namprd05.prod.outlook.com ([169.254.3.102]) with mapi id
	15.01.0256.025; Fri, 11 Sep 2015 14:53:15 +0000
From: Arthur Mesh <amesh@juniper.net>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Make EFI watchdog behaviour configurable
Thread-Topic: [PATCH] Make EFI watchdog behaviour configurable
Thread-Index: AQHQ611Q6isdUec+QEey+TjAdo2/4543ZrQA//+QZAA=
Date: Fri, 11 Sep 2015 14:53:14 +0000
Message-ID: <0A811914-E6BD-4AB7-B096-D9C1C8F405CE@juniper.net>
References: <20150910001133.GA35797@juniper.net> <55F2E60A.2040800@gmail.com>
In-Reply-To: <55F2E60A.2040800@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Microsoft-MacOutlook/0.0.0.150807
authentication-results: spf=none (sender IP is )
	smtp.mailfrom=amesh@juniper.net; 
x-ms-exchange-messagesentrepresentingtype: 1
x-originating-ip: [66.129.239.14]
x-microsoft-exchange-diagnostics: 1; BLUPR05MB183;
	5:3EaUIAHZr9NkTe9hrnrtXwlO0sXKUT2XEA+UBVnnnDOsK2z0zcm95WfbGwmmj78y7/1Oz8zGdEuVliLRHS0fdIC05RDErZvRFlt9PWlikKl3e3ySRN+5587LAzArmq9xonlZpzOWCymkKPjMcGiUWw==;
	24:NfVa5saoDbVavZKP98mr2L30Swtul8hQe8nXNDwC7z7n3STlullFiB5/ep4ZC6Oh5y4tVizDmw7Y70oUPUUc4XKECw6GR/MJWdQOAoo3eQQ=;
	20:PvihJbSlrpYXIBNy/y4HazeUeWkC5F/6nHQIlexpR/o3h88tQf77ncMeC/JfxYGiiU0BVhTPSDt8Ca4VIvD5nQ==
x-microsoft-antispam: UriScan:;BCL:0;PCL:0;RULEID:;SRVR:BLUPR05MB183;
x-microsoft-antispam-prvs: <BLUPR05MB183F88FF40B6F2184432ED8A6500@BLUPR05MB183.namprd05.prod.outlook.com>
x-exchange-antispam-report-test: UriScan:;
x-exchange-antispam-report-cfa-test: BCL:0; PCL:0;
	RULEID:(601004)(5005006)(8121501046)(3002001); SRVR:BLUPR05MB183;
	BCL:0; PCL:0; RULEID:; SRVR:BLUPR05MB183; 
x-forefront-prvs: 06968FD8C4
x-forefront-antispam-report: SFV:NSPM;
	SFS:(10019020)(6009001)(189002)(479174004)(24454002)(377454003)(199003)(11100500001)(82746002)(62966003)(5002640100001)(83716003)(83506001)(450100001)(54356999)(76176999)(40100003)(106356001)(10400500002)(99286002)(110136002)(106116001)(122556002)(105586002)(5001960100002)(189998001)(50986999)(46102003)(107886002)(101416001)(5001860100001)(5001830100001)(66066001)(77156002)(19580395003)(92566002)(36756003)(5007970100001)(64706001)(5004730100002)(4001350100001)(5001920100001)(86362001)(2900100001)(87936001)(102836002)(97736004)(19580405001)(68736005)(33656002)(4001540100001)(2950100001)(81156007)(104396002);
	DIR:OUT; SFP:1102; SCL:1; SRVR:BLUPR05MB183;
	H:BLUPR05MB181.namprd05.prod.outlook.com; FPR:; SPF:None;
	PTR:InfoNoRecords; MX:1; A:1; LANG:en; 
received-spf: None (protection.outlook.com: juniper.net does not designate
	permitted sender hosts)
spamdiagnosticoutput: 1:23
spamdiagnosticmetadata: NSPM
Content-Type: text/plain; charset="utf-8"
Content-ID: <E16B2261D404B94CB6925BDD6A015EF4@namprd05.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Sep 2015 14:53:14.9490 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: bea78b3c-4cdb-4130-854a-1d193232e5f4
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BLUPR05MB183
X-Microsoft-Exchange-Diagnostics: 1; BLUPR05MB435;
	2:TdbJVeNV4hEJJK1y58aUOhLDCTrEEQZHnloMQicZgURir9RUa3ehws4a+BbL/MEip+k8kdFhaDCB9KNnzar0SZm+0IfCNkozF4DvIXAa0WAjYKn0Kfle1GUW3rAKJiXohVMarNSyDF/oifrr2daO64ad5kDHoAbXGCT/nj4ilwY=;
	23:XWNg8CtS8BUbV9NZJfOQ+uAl3GSA+9udBlZ+QMbhTi2uUX3OUDZ3AR1XfH3upnVLyJHyi/OgTe54Z1G5v3KG13kWQnZ/62mshRL/aH13Zvs/e8cPWJuWz++IQAhq5jxeXW9ZkjmGgRAH/LWFfW2tfPz5KH3JPRIxWW1f8DNJlXkb3+synV+s18RinFOt5zzw
X-OriginatorOrg: juniper.net
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8
X-Received-From: 157.56.110.147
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
X-List-Received-Date: Fri, 11 Sep 2015 14:53:22 -0000

DQoNCg0KDQoNCk9uIDkvMTEvMTUsIDc6MzIgQU0sICJncnViLWRldmVsLWJvdW5jZXMrYW1lc2g9
anVuaXBlci5uZXRAZ251Lm9yZyBvbiBiZWhhbGYgb2YgQW5kcmVpIEJvcnplbmtvdiIgPGdydWIt
ZGV2ZWwtYm91bmNlcythbWVzaD1qdW5pcGVyLm5ldEBnbnUub3JnIG9uIGJlaGFsZiBvZiBhcnZp
ZGphYXJAZ21haWwuY29tPiB3cm90ZToNCg0KPjEwLjA5LjIwMTUgMDM6MTEsIEFydGh1ciBNZXNo
INC/0LjRiNC10YI6DQo+PiBBZGQgYC0tZW5hYmxlLWVmaS13YXRjaGRvZycgY29uZmlndXJlIGFy
Z3VtZW50LCB3aGljaCBkZWZhdWx0cyB0byBPZmYuDQo+PiBXaGVuIGVuYWJsZWQsIGVmaSB3YXRj
aGRvZyB3aWxsIG5vdCBiZSBkaXNhYmxlZC4NCj4+IE90aGVyd2lzZSwgZWZpIHdhdGNoZG9nIHdp
bGwgYmUgZGlzYWJsZWQuDQo+Pg0KPg0KPlBsZWFzZSwgbm8uIFRoaXMgd2lsbCByZXN1bHQgaW4g
aW5jb21wYXRpYmxlIGJpbmFyaWVzIHdpdGhvdXQgYW55IA0KPmluZGljYXRpb24gYXQgcnVuLXRp
bWUgdGhhdCBhbGxvd3MgdG8gZGlzdGluZ3Vpc2ggYmV0d2VlbiB0aGVtLg0KDQpUaGF0J3MgdHJ1
ZSwgYnV0IEkgc2VlIG5vIHdheSBhcm91bmQgdGhhdCB3L28gYXZvaWRpbmcgdGhlIGluaXRpYWwg
Y2FsbCB0byANCmRpc2FibGUgdGhlIHdhdGNoZG9nIGluIHRoZSBlZmkgaW5pdCByb3V0aW5lIChh
bmQgVmxhZGltaXIgaXMgYWdhaW5zdCB0aGF0IGlkZWEpLg0KDQo+DQo+PiBDcmVhdGUgYSBjb21t
YW5kIGxpbmUgaW50ZXJmYWNlIHRvIGVuYWJsZS9kaXNhYmxlIHdhdGNoZG9nOg0KPj4gICBlZmkt
d2F0Y2hkb2cgKGVuYWJsZXxkaXNhYmxlKSA8dGltZW91dD4NCj4NCj5XaHkgaXMgaXQgbm90IGVu
b3VnaD8gWW91IGNhbiBhbHdheXMgYWRkIGl0IHRvIHlvdXIgZ3J1Yi5jZmcuDQoNCldlbGwsIGl0
IHN0aWxsIGxlYXZlcyBhIHdpbmRvdyBvZiB0aW1lIHdoZXJlIHRoZSBzeXN0ZW0gb3BlcmF0ZXMg
dy9vIGEgd2F0Y2hkb2cuDQpJdCBjb3VsZCBiZSBhIHByb2JsZW0gaWYgZ3J1Yi5jZmcgcmVzaWRl
cyBvbiBhIG5ldHdvcmsgZmlsZSBzeXN0ZW0sIGFuZCBpcyBub3QNCmFjY2Vzc2libGUsIGluIHdo
aWNoIGNhc2UgdGhlIHN5c3RlbSB3b3VsZCBoYW5nLg0KDQpTcGFzaWJvDQo=

