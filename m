Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jHoRj-0004DM-RG
	for mharc-grub-devel@gnu.org; Fri, 27 Mar 2020 08:50:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40226)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <f.suligoi@asem.it>) id 1jHoRg-00046j-Oc
 for grub-devel@gnu.org; Fri, 27 Mar 2020 08:50:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <f.suligoi@asem.it>) id 1jHoRf-0002Iv-3s
 for grub-devel@gnu.org; Fri, 27 Mar 2020 08:50:44 -0400
Received: from smtp.asem.it ([151.1.184.197]:57144)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <f.suligoi@asem.it>) id 1jHoRa-0001gf-Ri
 for grub-devel@gnu.org; Fri, 27 Mar 2020 08:50:43 -0400
Received: from webmail.asem.it by asem.it (smtp.asem.it)
 (SecurityGateway 6.5.1) with ESMTP id SG000171212.MSG 
 for <grub-devel@gnu.org>; Fri, 27 Mar 2020 13:50:33 +0100S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; s=s1024; d=asem.it;
 h=from:to:cc:subject:date:message-id:in-reply-to:content-type:
 mime-version; bh=vg5T0VH5p6ddAnsU2PqKm0nofpO/Au/kE7Miq6gDEIY=;
 b=LQ2pH3oAf2VbUCH4KJ0SZEnXLqKajCBSD/Ei3tx5+P8AaJGvDa8R3FpmQNIFfG
 U/z2/ADNkJynCjqg0jAZu3I2w/z9AMyK/NXaF4dPFTEWfyUAHlHhkCrmr2O3wo
 QS5ld087IcjYFgNwaumMCoEi+6jUfRTXZiojVyv69EkQwzA=
Received: from ASAS044.asem.intra (172.16.16.44) by ASAS044.asem.intra
 (172.16.16.44) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256_P256) id 15.1.1261.35; Fri, 27
 Mar 2020 13:50:31 +0100
Received: from ASAS044.asem.intra ([::1]) by ASAS044.asem.intra ([::1]) with
 mapi id 15.01.1261.035; Fri, 27 Mar 2020 13:50:31 +0100
From: Flavio Suligoi <f.suligoi@asem.it>
To: The development of GNU GRUB <grub-devel@gnu.org>
CC: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>, "glaubitz@debian.org"
 <glaubitz@debian.org>
Subject: RE: [PATCH] efi: add missed space in GRUB_EFI_GLOBAL_VARIABLE_GUID
Thread-Topic: [PATCH] efi: add missed space in GRUB_EFI_GLOBAL_VARIABLE_GUID
Thread-Index: AQHWBCYvU36e1v2qfkaoS9NJCTpEAqhcSKsAgAABQ4CAABkf4A==
Date: Fri, 27 Mar 2020 12:50:31 +0000
Message-ID: <335b655f481d4e489a962aad377f8be7@asem.it>
References: <1585306489-1220-1-git-send-email-f.suligoi@asem.it>
 <CAEaD8JN3OL4TEDD8mP+t1E=hmCm=5bGoXs4D5XEG0qSWmxHcPg@mail.gmail.com>
 <00a3c0d0-9634-0b9b-bcf2-32424734eafd@physik.fu-berlin.de>
In-Reply-To: <00a3c0d0-9634-0b9b-bcf2-32424734eafd@physik.fu-berlin.de>
Accept-Language: it-IT, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [172.16.17.208]
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-SGHeloLookup-Result: pass smtp.helo=webmail.asem.it (ip=172.16.16.44)
X-SGSPF-Result: none (smtp.asem.it)
X-SGOP-RefID: str=0001.0A090202.5E7DF697.0067, ss=1, re=0.000, recu=0.000,
 reip=0.000, cl=1, cld=1, fgs=0 (_st=1 _vt=0 _iwf=0)
X-detected-operating-system: by eggs.gnu.org: Windows NT kernel [generic]
 [fuzzy]
X-Received-From: 151.1.184.197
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
X-List-Received-Date: Fri, 27 Mar 2020 12:50:46 -0000

SGkgVmxhZGltaXIgYW5kIEFkcmlhbiwNCg0KPiANCj4gT24gMy8yNy8yMCAxOjExIFBNLCBWbGFk
aW1pciAncGhjb2RlcicgU2VyYmluZW5rbyB3cm90ZToNCj4gPiBDb3VsZCB5b3UgZXhwbGFpbiB3
aHkgd2Ugd291bGQgbmVlZCB0aGlzIHBhdGNoPyBJdCBjaGFuZ2VzIG5vdGhpbmcNCj4gQUZBSUNU
DQo+IA0KPiBJdCdzIGEgY29zbWV0aWMgY2hhbmdlLCB0aGVyZSBpcyBvbmUgc3BhY2UgY2hhcmFj
dGVyIG1pc3NpbmcgYmVmb3JlIHRoZQ0KPiBsYXN0DQo+IHZhbHVlIGluIHRoZSBjdXJseSBicmFj
ZXM6DQoNCkV4YWN0bHksIHRoaXMgaXMgYSBjb3NtZXRpYyBwYXRjaCBvbmx5Lg0KSSdtIHdvcmtp
bmcgb24gYSBuZXcgRUZJIGZlYXR1cmUgZm9yIG91ciBjdXN0b20gYm9hcmRzIGFuZCBJIG5vdGlj
ZWQgdGhpcw0KbWlzc2VkIHNwYWNlLg0KDQo+IA0KPiA+PiAgI2RlZmluZSBHUlVCX0VGSV9HTE9C
QUxfVkFSSUFCTEVfR1VJRCBcDQo+ID4+IC0gIHsgMHg4QkU0REY2MSwgMHg5M0NBLCAweDExZDIs
IHsgMHhBQSwgMHgwRCwgMHgwMCwgMHhFMCwgMHg5OCwgMHgwMywNCj4gPj4gMHgyQiwweDhDIH19
DQo+ID4+ICsgIHsgMHg4QkU0REY2MSwgMHg5M0NBLCAweDExZDIsIHsgMHhBQSwgMHgwRCwgMHgw
MCwgMHhFMCwgMHg5OCwgMHgwMywNCj4gPj4gMHgyQiwgMHg4QyB9fQ0KPiBBZHJpYW4NCj4gDQo+
IC0tDQo+ICAuJydgLiAgSm9obiBQYXVsIEFkcmlhbiBHbGF1Yml0eg0KPiA6IDonIDogIERlYmlh
biBEZXZlbG9wZXIgLSBnbGF1Yml0ekBkZWJpYW4ub3JnDQo+IGAuIGAnICAgRnJlaWUgVW5pdmVy
c2l0YWV0IEJlcmxpbiAtIGdsYXViaXR6QHBoeXNpay5mdS1iZXJsaW4uZGUNCj4gICBgLSAgICBH
UEc6IDYyRkYgOEE3NSA4NEUwIDI5NTYgOTU0NiAgMDAwNiA3NDI2IDNCMzcgRjVCNSBGOTEzDQo+
IA0KPiBfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXw0KPiBH
cnViLWRldmVsIG1haWxpbmcgbGlzdA0KPiBHcnViLWRldmVsQGdudS5vcmcNCj4gaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbA0K

