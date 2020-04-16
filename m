Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jP40U-0004OD-PF
	for mharc-grub-devel@gnu.org; Thu, 16 Apr 2020 08:52:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56786)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <wvervoorn@eltan.com>) id 1jP40R-0004Na-T3
 for grub-devel@gnu.org; Thu, 16 Apr 2020 08:52:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <wvervoorn@eltan.com>) id 1jP40Q-0004Xh-IO
 for grub-devel@gnu.org; Thu, 16 Apr 2020 08:52:35 -0400
Received: from cpsmtpb-ews05.kpnxchange.com ([213.75.39.8]:56651)
 by eggs.gnu.org with esmtp (Exim 4.71)
 (envelope-from <wvervoorn@eltan.com>) id 1jP40Q-0004Tp-3D
 for grub-devel@gnu.org; Thu, 16 Apr 2020 08:52:34 -0400
Received: from cpsps-ews07.kpnxchange.com ([10.94.84.174]) by
 cpsmtpb-ews05.kpnxchange.com with Microsoft SMTPSVC(8.5.9600.16384); 
 Thu, 16 Apr 2020 14:52:31 +0200
X-Brand: /q/rzKX13g==
X-KPN-SpamVerdict: e1=0;e2=0;e3=0;e4=(e1=10;e3=10;e2=11;e4=10);EVW:Whi
 te;BM:NotScanned;FinalVerdict:Clean
X-CMAE-Analysis: v=2.3 cv=Xq1hxWN9 c=1 sm=1 tr=0 cx=a_idp_e
 a=LO2mTXPAMClkaqVt2RTykg==:117 a=+94oq0dzjs5YbdIDA+8OCg==:17
 a=jpOVt7BSZ2e4Z31A5e1TngXxSK0=:19 a=xqWC_Br6kY4A:10 a=HsDtDo0tafEA:10
 a=IkcTkHD0fZMA:10 a=cl8xLZFz6L8A:10 a=mDV3o1hIAAAA:8
 a=UT1WZR1-XtfVVKyRgtAA:9 a=MGT4gzCqdIbelimy:21 a=l4gafJlOL7N2oIQO:21
 a=QEXdDO2ut3YA:10 a=39KHMdG-MuEA:10 a=_FVE-zBwftR9WsbkzFJk:22
X-CM-AcctID: kpn@feedback.cloudmark.com
Received: from smtp.kpnmail.nl ([195.121.84.12]) by cpsps-ews07.kpnxchange.com
 over TLS secured channel with Microsoft SMTPSVC(8.5.9600.16384); 
 Thu, 16 Apr 2020 14:52:31 +0200
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=kpnmail.nl; s=kpnmail01;
 h=mime-version:content-type:message-id:date:subject:to:from;
 bh=6Vv5yNA8WAvUi2vToqHyo20zYfsf7Gf6khpUPb6bmqQ=;
 b=ryWe6xLCxLbHNwugTvrexZMcHhrW9vbWI+6iJF+6KReRBoaZkWcvROBVVdcC1t7+j1to8GQx403D5
 0vMb4x1+qUXy97RZjXd8y1tHlX9FhDTJHh9t9vg2qW2ED54xm2rKxAJpwxWuqUfFecvm83vDrllmH+
 +S5z8Zq4dEr8Xryg=
X-KPN-VerifiedSender: No
X-CMASSUN: 33|c5+VMShGiOYgbXW/x+zs503qGK5P/7w0hlwlzVukgx9PkVS1PsvxUd7El62VbNu
 V0EfIEZw6cueFBO3WchhJRS9DSvVzOYAZaMpWpy25U3I=
X-Originating-IP: 84.85.114.86
Received: from Eltsrv03.Eltan.local (ip54557256.adsl-surfen.hetnet.nl
 [84.85.114.86]) by smtp.kpnmail.nl (Halon) with ESMTPSA
 id 224af3d3-7fe1-11ea-aa6d-00505699772e;
 Thu, 16 Apr 2020 14:52:31 +0200 (CEST)
Received: from Eltsrv03.Eltan.local (192.168.100.3) by Eltsrv03.Eltan.local
 (192.168.100.3) with Microsoft SMTP Server (TLS) id 15.0.847.32; Thu, 16 Apr
 2020 14:52:30 +0200
Received: from Eltsrv03.Eltan.local ([fe80::24e7:1cc6:a76a:a3a8]) by
 Eltsrv03.Eltan.local ([fe80::24e7:1cc6:a76a:a3a8%12]) with mapi id
 15.00.0847.040; Thu, 16 Apr 2020 14:52:30 +0200
From: Wim Vervoorn <wvervoorn@eltan.com>
To: The development of GNU GRUB <grub-devel@gnu.org>,
 =?utf-8?B?QWxlxaEgTmVzcnN0YQ==?= <starous@volny.cz>
Subject: RE: XHCI support for grub2
Thread-Topic: XHCI support for grub2
Thread-Index: AdYNpPeEjHO8PhQ2TZKO4OuWB8UOZQE1DyuAAC5MYoAAKoRBAAAEURgg
Date: Thu, 16 Apr 2020 12:52:29 +0000
Message-ID: <0abac868c56440f3b29c57db9bc23430@Eltsrv03.Eltan.local>
References: <816158c967854e65afca7b10b3cf45ad@Eltsrv03.Eltan.local>
 <20200416124746.3epm43louuagiw7t@tomti.i.net-space.pl>
In-Reply-To: <20200416124746.3epm43louuagiw7t@tomti.i.net-space.pl>
Accept-Language: nl-NL, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-OriginalArrivalTime: 16 Apr 2020 12:52:31.0359 (UTC)
 FILETIME=[E45E98F0:01D613ED]
X-RcptDomain: gnu.org
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8 [fuzzy]
X-Received-From: 213.75.39.8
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
X-List-Received-Date: Thu, 16 Apr 2020 12:52:37 -0000

SGkgRGFuaWVsLA0KDQpJIHRoaW5rIHRoZSBiaWcgaXNzdWUgaGVyZSBpcyB0byBmaW5kIHRoZSBm
dW5kcyByZXF1aXJlZCB0byBzcGVuZCBhIGxvdCBvZiB0aW1lIG1ha2luZyB0aGUgY2hhbmdlcyBy
ZXF1aXJlZC4NCg0KVW5sZXNzIHNvbWVvbmUgaGFzIGEgbG90IG9mIHNwYXJlIHRpbWUgdG8gZG8g
dGhpcy4NCg0KQmVzdCBSZWdhcmRzLA0KV2ltIFZlcnZvb3JuDQoNCg0KLS0tLS1PcmlnaW5hbCBN
ZXNzYWdlLS0tLS0NCkZyb206IEdydWItZGV2ZWwgW21haWx0bzpncnViLWRldmVsLWJvdW5jZXMr
d3ZlcnZvb3JuPWVsdGFuLmNvbUBnbnUub3JnXSBPbiBCZWhhbGYgT2YgRGFuaWVsIEtpcGVyDQpT
ZW50OiBUaHVyc2RheSwgQXByaWwgMTYsIDIwMjAgMjo0OCBQTQ0KVG86IEFsZcWhIE5lc3JzdGEg
PHN0YXJvdXNAdm9sbnkuY3o+DQpDYzogZ3J1Yi1kZXZlbEBnbnUub3JnDQpTdWJqZWN0OiBSZTog
WEhDSSBzdXBwb3J0IGZvciBncnViMg0KDQpIaSwNCg0KT24gV2VkLCBBcHIgMTUsIDIwMjAgYXQg
MDY6MzA6MjNQTSArMDIwMCwgQWxlxaEgTmVzcnN0YSB3cm90ZToNCj4gSGksDQo+DQo+IGp1c3Qg
bm90ZToNCj4NCj4gVGhlcmUgd2FzIGRvbmUgc29tZSB3b3JrIG1haW5seSBieSBCasO4cm4gRm9y
c21hbiAtIGJ1dCwgQUZBSUssIGl0IGlzIA0KPiBwcm9iYWJseSB1bmZpbmlzaGVkLCBzZWUgZS5n
LiBoZXJlOg0KPiBodHRwczovL2xpc3RzLmdudS5vcmcvYXJjaGl2ZS9odG1sL2dydWItZGV2ZWwv
MjAxNy0wMy9tc2cwMDAwOS5odG1sDQo+DQo+IEZyb20gbXkgcG9pbnQgb2YgdmlldywgdGhlIG1h
aW4gcHJvYmxlbSBpcyBob3cgdG8gYWRhcHQgYWR2YW5jZWQgDQo+IHByb3BlcnRpZXMvZnVuY3Rp
b25zIG9mIFhIQ0kgY29udHJvbGxlciB0byB2ZXJ5IHNwZWNpZmljIEdSVUIgVVNCIA0KPiBpbnRl
cmZhY2Ugc3Vic3lzdGVtLCB3aGljaCB3YXMgY3JlYXRlZCBsb25nLCBsb25nIHRpbWUgYWdvIGFu
ZCANCj4gb3JpZ2luYWxseSB3YXMgcmVsYXRlZCBqdXN0IHRvIFVIQ0kgY29udHJvbGxlci4uLg0K
DQpJZiB5b3UgdGhpbmsgaXQgaXMgYSBiaWcgb2JzdGFjbGUgdG8gaGF2ZSB4SENJIGRyaXZlciBp
biB0aGUgR1JVQiB0aGVuIEkgdGhpbmsgaXQgaXMgYWxzbyBnb29kIHRpbWUgdG8gcmV3b3JrIFVT
QiBzdWJzeXN0ZW0gaW4gdGhlIEdSVUIgaWYgaXQgaXMgcmVxdWlyZWQuIFRoaXMgaXMgbm90IGEg
cHJvYmxlbSBmb3IgbWUuLi4gSSBtZWFuIEkgd291bGQgcmV2aWV3IGFuZCBhY2NlcHQgdGhlIHBh
dGNoZXMgaWYgc29tZWJvZHkgd291bGQgcG9zdCB0aGVtIGhlcmUuLi4NCg0KRGFuaWVsDQoNCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fDQpHcnViLWRldmVs
IG1haWxpbmcgbGlzdA0KR3J1Yi1kZXZlbEBnbnUub3JnDQpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsDQo=

