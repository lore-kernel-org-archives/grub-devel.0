Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jKFyt-0005Rx-2G
	for mharc-grub-devel@gnu.org; Fri, 03 Apr 2020 02:39:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33026)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <zide.chen@intel.com>) id 1jKFyq-0005Rm-H1
 for grub-devel@gnu.org; Fri, 03 Apr 2020 02:39:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <zide.chen@intel.com>) id 1jKFyo-0003iA-Nf
 for grub-devel@gnu.org; Fri, 03 Apr 2020 02:39:03 -0400
Received: from mga18.intel.com ([134.134.136.126]:38485)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <zide.chen@intel.com>) id 1jKFyo-0003No-G3
 for grub-devel@gnu.org; Fri, 03 Apr 2020 02:39:02 -0400
IronPort-SDR: CIXWqFrl8QdrbC0pnNc87szgxG4WDEwdie3JYkDKwbrwGa0k1m/d0KQznr8aydWeA8CjcIjuJ5
 1ZCY5DKb7Ebw==
X-Amp-Result: SKIPPED(no attachment in message)
X-Amp-File-Uploaded: False
Received: from orsmga005.jf.intel.com ([10.7.209.41])
 by orsmga106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Apr 2020 23:38:53 -0700
IronPort-SDR: cXvtyhqYCX7mh7TjGfVCsOko0YLfORviwUDdNMsj2eU+1ulUDrblCOAslKELX8jE3EIFo+KPgC
 waTsDx+Cru0Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="5.72,338,1580803200"; d="scan'208";a="423425982"
Received: from orsmsx106.amr.corp.intel.com ([10.22.225.133])
 by orsmga005.jf.intel.com with ESMTP; 02 Apr 2020 23:38:53 -0700
Received: from orsmsx115.amr.corp.intel.com (10.22.240.11) by
 ORSMSX106.amr.corp.intel.com (10.22.225.133) with Microsoft SMTP Server (TLS)
 id 14.3.439.0; Thu, 2 Apr 2020 23:38:52 -0700
Received: from orsmsx102.amr.corp.intel.com ([169.254.3.165]) by
 ORSMSX115.amr.corp.intel.com ([169.254.4.102]) with mapi id 14.03.0439.000;
 Thu, 2 Apr 2020 23:38:52 -0700
From: "Chen, Zide" <zide.chen@intel.com>
To: Paul Menzel <pmenzel@molgen.mpg.de>
CC: The development of GNU GRUB <grub-devel@gnu.org>
Subject: RE: [PATCH] multiboot2: enable quirk-modules-after-kernel
Thread-Topic: [PATCH] multiboot2: enable quirk-modules-after-kernel
Thread-Index: AQHWA8BdcuKF6GTq70enh6M4X5YQ3KhmNNCAgABo0mA=
Date: Fri, 3 Apr 2020 06:38:51 +0000
Message-ID: <636297D5EBADD745BF4BDD83AA58243931FC7CB2@ORSMSX102.amr.corp.intel.com>
References: <1585262776-191-1-git-send-email-zide.chen@intel.com>
 <2ca789bd-63d4-a231-6bd4-c95c3d790cf0@molgen.mpg.de>
In-Reply-To: <2ca789bd-63d4-a231-6bd4-c95c3d790cf0@molgen.mpg.de>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
dlp-product: dlpe-windows
dlp-version: 11.2.0.6
dlp-reaction: no-action
x-originating-ip: [10.22.254.138]
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: FreeBSD 9.x [fuzzy]
X-Received-From: 134.134.136.126
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 03 Apr 2020 06:39:05 -0000

SGkgUGF1bCwNCg0KVGhhbmsgeW91IHZlcnkgbXVjaCBmb3IgeW91ciByZXBseSENCg0KV2UgYXJl
IHVzaW5nIEdydWIgdG8gYm9vdCBBQ1JOIGh5cGVydmlzb3IuIEl0IGNvdWxkIHJ1biBpbnRvIHBy
b2JsZW0gdG8gbGF1bmNoIGxhcmdlIGd1ZXN0IExpbnV4IGtlcm5lbC4NCg0KRm9yIGV4YW1wbGU6
IA0KICAgICAgICBtdWx0aWJvb3QyIC9ib290L2Fjcm4uYmluDQogICAgICAgIG1vZHVsZTIgL2Jv
b3QvYnpJbWFnZSANCg0KSW4gdGhpcyBjYXNlLCBBQ1JOIGltYWdlIGlzIGxvYWRlZCB0byBhZGRy
ZXNzIDI1Nk0gYWNjb3JkaW5nIHRvIEFDUk4ncyBtdWx0aWJvb3QyIGFkZHJlc3MgdGFnLCBhbmQg
dGhlIGd1ZXN0IFZNJ3MgYnpJbWFnZSBpcyBsb2FkZWQgdG8gYWRkcmVzcyAxTSBiZWNhdXNlIEdy
dWIgYWxsb2NhdGVzIG1lbW9yeSBmb3IgbXVsdGlib290MiBtb2R1bGUgZnJvbSB0aGUgbG93ZXN0
IGFkZHJlc3MgMC4gV2hlbiBBQ1JOIGlzIGxhdW5jaGluZyB0aGUgZ3Vlc3QgTGludXgsIGl0IHBy
ZWZlcnMgdG8gcmVsb2NhdGUgZ3Vlc3QgYnpJbWFnZSB0byBhZGRyZXNzIDE2TSBhbmQgaXQgY291
bGQgaGF2ZSBwcm9ibGVtIGlmIHRoZSBvcmlnaW5hbCBiekltYWdlIGlzIGxhcmdlciB0aGFuIDE1
TUIgd2hpY2ggb3ZlcmxhcHMgd2l0aCBhZGRyZXNzIDE2TS4gDQoNCkFDUk4gaGFzIHZhcmlvdXMg
Y2hvaWNlcyB0byByZXNvbHZlIHRoaXMgcHJvYmxlbS4gT3VyIGZpcnN0IGNob2ljZSBpcyB0byBh
c2sgYm9vdCBsb2FkZXIgdG8gbG9hZCB0aGUgbW9kdWxlcyBhZnRlciB0aGUgQUNSTiBpbWFnZSBz
aW5jZSBBQ1JOIGlzIGEgbGlnaHR3ZWlnaHQgaHlwZXJ2aXNvciBhbmQgaXQncyBhbHdheXMgYmV0
dGVyIHRvIGhhdmUgc2ltcGxlciBsb2dpYyBhbmQgc21hbGxlciBmb290cHJpbnQuDQoNCkJUVywg
SSB3aWxsIHVwZGF0ZSB0aGUgcGF0Y2ggd2l0aCBtb3JlIGRlc2NyaXB0aW9ucyBhcyB3ZWxsLg0K
DQpCZXN0IFJlZ2FyZHMsDQpaaWRlDQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4g
RnJvbTogUGF1bCBNZW56ZWwgPHBtZW56ZWxAbW9sZ2VuLm1wZy5kZT4NCj4gU2VudDogVGh1cnNk
YXksIEFwcmlsIDIsIDIwMjAgNDo0MCBBTQ0KPiBUbzogQ2hlbiwgWmlkZSA8emlkZS5jaGVuQGlu
dGVsLmNvbT4NCj4gQ2M6IFRoZSBkZXZlbG9wbWVudCBvZiBHTlUgR1JVQiA8Z3J1Yi1kZXZlbEBn
bnUub3JnPg0KPiBTdWJqZWN0OiBSZTogW1BBVENIXSBtdWx0aWJvb3QyOiBlbmFibGUgcXVpcmst
bW9kdWxlcy1hZnRlci1rZXJuZWwNCj4gDQo+IERlYXIgWmlkZSwNCj4gDQo+IA0KPiBUaGFuayB5
b3UgdmVyeSBtdWNoIGZvciB5b3VyIHBhdGNoLg0KPiANCj4gQW0gMjYuMDMuMjAgdW0gMjM6NDYg
c2NocmllYiBaaWRlIENoZW46DQo+ID4gSW4gbXVsdGlib290MiwgY3VycmVudGx5IHRoZXJlIGlz
IG5vIHdheSB0byBjb250cm9sIHdoZXJlIHRvIGxvYWQgdGhlDQo+ID4gbW9kdWxlcy4gSW4gY2Fz
ZSBvZiB1c2VyIHdhbnRzIHRvIHJlc2VydmUgbG93IGFkZHJlc3MgZm9yIHNwZWNpZmljDQo+ID4g
dXNhZ2UsIHRoaXMgcXVpcmsgaXMgdXNlZnVsLg0KPiANCj4gSXTigJlkIGJlIGdyZWF0IGlmIHlv
dSBlbGFib3JhdGVkLCB3aGVyZSB0aGUgcXVpcmsgY29tZXMgZnJvbSwgYW5kIGhvdyB0aGUNCj4g
dGhlIGNoYW5nZSBjYW4gYmUgdGVzdGVkIHRvIHJlcHJvZHVjZSB5b3VyIGlzc3VlLg0KPiANCj4g
TGFzdGx5LCBpdOKAmWQgYmUgZ3JlYXQgdG8gYWxzbyBkZXNjcmliZSB5b3VyIGltcGxlbWVudGF0
aW9uIGluIHRoZSBjb21taXQNCj4gbWVzc2FnZSwgc28gcmV2aWV3ZXJzIGNhbiB2ZXJpZnkgdGhh
dCB0b28uDQo+IA0KPiBb4oCmXQ0KPiANCj4gDQo+IEtpbmQgcmVnYXJkcywNCj4gDQo+IFBhdWwN
Cg==

