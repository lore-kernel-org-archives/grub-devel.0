Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W5gWh-0005Vf-H3
	for mharc-grub-devel@gnu.org; Tue, 21 Jan 2014 13:58:19 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34266)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <matthew.garrett@nebula.com>) id 1W5ei2-0002Vn-Mj
	for grub-devel@gnu.org; Tue, 21 Jan 2014 12:01:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <matthew.garrett@nebula.com>) id 1W5ehx-00053G-Ry
	for grub-devel@gnu.org; Tue, 21 Jan 2014 12:01:54 -0500
Received: from mail-bl2lp0208.outbound.protection.outlook.com
	([207.46.163.208]:4121
	helo=na01-bl2-obe.outbound.protection.outlook.com)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <matthew.garrett@nebula.com>) id 1W5ehx-00052t-Mw
	for grub-devel@gnu.org; Tue, 21 Jan 2014 12:01:49 -0500
Received: from BN1PR05MB423.namprd05.prod.outlook.com (10.141.58.146) by
	BN1PR05MB424.namprd05.prod.outlook.com (10.141.58.148) with Microsoft
	SMTP Server (TLS) id 15.0.851.15; Tue, 21 Jan 2014 16:30:14 +0000
Received: from BN1PR05MB423.namprd05.prod.outlook.com ([169.254.9.214]) by
	BN1PR05MB423.namprd05.prod.outlook.com ([169.254.9.214]) with mapi id
	15.00.0851.011; Tue, 21 Jan 2014 16:30:14 +0000
From: Matthew Garrett <matthew.garrett@nebula.com>
To: "arvidjaar@gmail.com" <arvidjaar@gmail.com>
Subject: Re: [PATCH] Add linuxefi module
Thread-Topic: [PATCH] Add linuxefi module
Thread-Index: AQHPFjdR6ObpmKCRwkm4NKRFkixJGJqPXiqAgAABhAA=
Date: Tue, 21 Jan 2014 16:30:13 +0000
Message-ID: <1390321812.12332.2.camel@x230.lan>
References: <1390260488-18091-1-git-send-email-lkundrak@v3.sk>
	<20140121202447.66091674@opensuse.site>
In-Reply-To: <20140121202447.66091674@opensuse.site>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [2001:470:1f07:1371:6267:20ff:fec3:2318]
x-forefront-prvs: 0098BA6C6C
x-forefront-antispam-report: SFV:NSPM;
	SFS:(10009001)(6009001)(377424004)(51704005)(24454002)(189002)(199002)(74502001)(74662001)(80022001)(87266001)(56816005)(85306002)(87936001)(81816001)(90146001)(81542001)(85852003)(93516002)(31966008)(74706001)(83072002)(81342001)(86362001)(69226001)(2656002)(19580405001)(74366001)(54356001)(81686001)(47976001)(79102001)(51856001)(77096001)(80976001)(1411001)(19580395003)(83322001)(49866001)(46102001)(50986001)(4396001)(93136001)(47736001)(92566001)(54316002)(47446002)(33646001)(53806001)(65816001)(76786001)(56776001)(92726001)(77982001)(59766001)(76482001)(74876001)(63696002)(36756003)(76796001)(3826001);
	DIR:OUT; SFP:1101; SCL:1; SRVR:BN1PR05MB424;
	H:BN1PR05MB423.namprd05.prod.outlook.com;
	CLIP:2001:470:1f07:1371:6267:20ff:fec3:2318; FPR:;
	RD:InfoNoRecords; MX:1; A:1; LANG:en; 
Content-Type: text/plain; charset="utf-8"
Content-ID: <98F351A550B4DE4DB5413B3D5DEDC9ED@namprd05.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-OriginatorOrg: nebula.com
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8
X-Received-From: 207.46.163.208
X-Mailman-Approved-At: Tue, 21 Jan 2014 13:58:16 -0500
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>,
	"lkundrak@v3.sk" <lkundrak@v3.sk>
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
X-List-Received-Date: Tue, 21 Jan 2014 17:02:00 -0000

T24gVHVlLCAyMDE0LTAxLTIxIGF0IDIwOjI0ICswNDAwLCBBbmRyZXkgQm9yemVua292IHdyb3Rl
Og0KPiDQkiBUdWUsIDIxIEphbiAyMDE0IDAwOjI4OjA4ICswMTAwDQo+IEx1Ym9taXIgUmludGVs
IDxsa3VuZHJha0B2My5zaz4g0L/QuNGI0LXRgjoNCj4gDQo+ID4gIA0KPiA+ICBtb2R1bGUgPSB7
DQo+ID4gKyAgbmFtZSA9IGxpbnV4ZWZpOw0KPiA+ICsgIGVmaSA9IGxvYWRlci9pMzg2L2VmaS9s
aW51eC5jOw0KPiA+ICsgIGVmaSA9IGxpYi9jbWRsaW5lLmM7DQo+ID4gKyAgZW5hYmxlID0gaTM4
Nl9lZmk7DQo+ID4gKyAgZW5hYmxlID0geDg2XzY0X2VmaTsNCj4gPiArfTsNCj4gPiArDQo+IA0K
PiBJcyBpdCByZWxldmFudCBmb3IgYXJtNjQtZWZpPyANCg0KTm90IGF0IHRoZSBtb21lbnQgLSBp
dCBzdGlsbCByZXF1aXJlcyBhcmNoaXRlY3R1cmUtc3BlY2lmaWMga25vd2xlZGdlIG9mDQp0aGUg
Ym9vdCBwcm90b2NvbCwgYW5kIEkgZG9uJ3QgdGhpbmsgdGhhdCdzIHdlbGwtZGVmaW5lZCBmb3Ig
YXJtNjQtZWZpDQp5ZXQuDQoNCi0tIA0KTWF0dGhldyBHYXJyZXR0IDxtYXR0aGV3LmdhcnJldHRA
bmVidWxhLmNvbT4NCg==

