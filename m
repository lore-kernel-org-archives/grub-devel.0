Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1is6HI-0000OJ-7c
	for mharc-grub-devel@gnu.org; Thu, 16 Jan 2020 09:37:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:40547)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <prvs=277fa1d99=Atish.Patra@wdc.com>)
 id 1is4z2-0006Ny-DM
 for grub-devel@gnu.org; Thu, 16 Jan 2020 08:14:49 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <prvs=277fa1d99=Atish.Patra@wdc.com>)
 id 1is4z0-0002Yx-MX
 for grub-devel@gnu.org; Thu, 16 Jan 2020 08:14:47 -0500
Received: from esa4.hgst.iphmx.com ([216.71.154.42]:24030)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <prvs=277fa1d99=Atish.Patra@wdc.com>)
 id 1is4yz-0002Wk-PL
 for grub-devel@gnu.org; Thu, 16 Jan 2020 08:14:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
 d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
 t=1579180485; x=1610716485;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=PJnDRK9NOt2xLP+tieBmxUNq7dCWmHoqzkZ082WSpXo=;
 b=LyWjLclnqxTm/1AZAQ6MnPoSB/ogTOHXdF42Mw7lFU2WvLdtPRGm1qgC
 QRb24Jz6gM+16kGTmBSRDnmN45S/qTSmARn+ib6+IbbWG/IzMWaODENBU
 y3HHxyoOTx7M6x21tH9GJFa8j55w5k/nJOW+rHENBahQc3jhvnm7zNUSH
 iJHRRKvfmN9CBTl3Lhy1q6vQMG28302w0NmYnGGzo85qSMkxEEzxv7qRQ
 SJmslHUcD1ZXsWbyqcoRgVyT16U9NTnXlAvcLv2cNcTzOVJp16jbOXfZS
 r95mfZdUERnONbRaMYISfeEL2mQfSLSgh34YYC4xYvb62Pfb76w9Gg5Ia w==;
IronPort-SDR: IU6kW9dJYRS6xJx2OljBXgfvsquzZyPeszfdn08YGH9+pnaWt1OpvIynqKVqjM+aH+9sKSxSrL
 NG+2TJf79DAgxAvCYiaiDKKxVYKi6uH/1fokdmxndK9BzE3nm3TD2TBe9D/VYL5xwbiIh/WOis
 Onv19OcAH+K/xlcjBmHJePgpLU0NY4+8V65Z4I/qZax7Pofm71CqjN+c0tl7myCoh5gINZ1/Q3
 tFzH1jvsZizg+RJCbEUudcwogjtROCIK7QJiOGI0MbZ2FfUJDHSS3A9WN+B7gOz6O+u+tXQfg0
 9ok=
X-IronPort-AV: E=Sophos;i="5.70,326,1574092800"; d="scan'208";a="127621403"
Received: from mail-sn1nam02lp2058.outbound.protection.outlook.com (HELO
 NAM02-SN1-obe.outbound.protection.outlook.com) ([104.47.36.58])
 by ob1.hgst.iphmx.com with ESMTP; 16 Jan 2020 21:14:41 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=cMdJtGwEezsMmYRnZLNgMFbVtfZuA+9CdyjmYbYYXOozTFNXZMARzAmENSKLYvD6XDD1wOAFqThnU3C0ZF/tfVb3Bbjvz+/7qSrqZTHNY67DK3lU38xcdWZbel6m9LGS+gODucBGHWuo1/KvJ+Uc2hVfSOSOS6AUWMB2UZSN81epN1hzg7Ckqh8NbhoXlQiom243+E9n3X4jUqHRV+MCrBNve+pmilZwFbBmzywMQQPi1bk6BZjxAuBEcFJzI/yb5kIykFxrEj/9YY/HQKNhDYBxduuGI9kw/SKO12i1qEvUthPqAs3t/vbV+SeLxpm7xdoYvHDMaI9+ydBJm5ODQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PJnDRK9NOt2xLP+tieBmxUNq7dCWmHoqzkZ082WSpXo=;
 b=Fl9WDc5lbLJJM/C68eWG3ZKJNaKTSyyXnqgi/2oqrWzZcqo6Qlm8sl2H4ICBMXlUaQxRtmoZqJfHjH9j6YLESkFAytxl/uDXYdmfkAObnE8k7gquZQAQeSPvbUHirCe2+rrDeag/HxHMCZDbj8g4ql0upvHyqIK7d1Y5aNECRg8syTKEOdL/y0icpqOpTQOmWX0URAZo5gSdn4B0zeiKJGoGXnacZv6+v/Px6VYlTp062pAXqmCJY4Ueo74BKe0AbtrcWd8JarlrZ2Jz6yWtaxDgclKzGgZ84thtbqUudJJqSRv0cE6qWsykSQKAvzKvF8UMqMCnq9DVfbnBVauG3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PJnDRK9NOt2xLP+tieBmxUNq7dCWmHoqzkZ082WSpXo=;
 b=vVhn6NDABe0BY4KqgkZ0X4WUag8EGXk57dcMn4piSKZsNbS08K1R4PtIxFkPNa6BFvbuTvYbZJG+sufHwqnQWGcOHVA0AbmzzL20OfnEuvg74vroWH8Ib1hsh9OiiTwWh/ycI9EKLEidHQ1/EWI0ePjIYiQ/Vrv/zH45BD4yFSg=
Received: from BYAPR04MB3990.namprd04.prod.outlook.com (52.135.215.29) by
 BYAPR04MB6263.namprd04.prod.outlook.com (20.178.233.225) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.2644.20; Thu, 16 Jan 2020 13:14:40 +0000
Received: from BYAPR04MB3990.namprd04.prod.outlook.com
 ([fe80::fd01:e357:2522:2221]) by BYAPR04MB3990.namprd04.prod.outlook.com
 ([fe80::fd01:e357:2522:2221%6]) with mapi id 15.20.2644.015; Thu, 16 Jan 2020
 13:14:40 +0000
From: Atish Patra <Atish.Patra@wdc.com>
To: Alexander Graf <agraf@csgraf.de>
CC: Chester Lin <clin@suse.com>, "grub-devel@gnu.org" <grub-devel@gnu.org>,
 "daniel.kiper@oracle.com" <daniel.kiper@oracle.com>, Alistair Francis
 <Alistair.Francis@wdc.com>, Anup Patel <Anup.Patel@wdc.com>,
 "leif@nuviainc.com" <leif@nuviainc.com>
Subject: Re: [PATCH 0/2] Implement a grub loader for RISC-V LINUX
Thread-Topic: [PATCH 0/2] Implement a grub loader for RISC-V LINUX
Thread-Index: AQHVzGVrMLM2uGG1pk+4hzprvgHXB6ftRQYJ
Date: Thu, 16 Jan 2020 13:14:39 +0000
Message-ID: <58767C06-7D5E-4A7B-A5C0-B6D7C88FC572@wdc.com>
References: <20200116102106.25136-1-clin@suse.com>,
 <7c83c37a-dcf7-a45f-0d9a-bc0afa2d0841@csgraf.de>
In-Reply-To: <7c83c37a-dcf7-a45f-0d9a-bc0afa2d0841@csgraf.de>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: spf=none (sender IP is )
 smtp.mailfrom=Atish.Patra@wdc.com; 
x-originating-ip: [172.58.139.26]
x-ms-publictraffictype: Email
x-ms-office365-filtering-ht: Tenant
x-ms-office365-filtering-correlation-id: d7bf3f23-893b-4c81-2c1d-08d79a860b42
x-ms-traffictypediagnostic: BYAPR04MB6263:
x-ms-exchange-transport-forked: True
x-microsoft-antispam-prvs: <BYAPR04MB626363794122399623708919FA360@BYAPR04MB6263.namprd04.prod.outlook.com>
wdcipoutbound: EOP-TRUE
x-ms-oob-tlc-oobclassifiers: OLM:10000;
x-forefront-prvs: 02843AA9E0
x-forefront-antispam-report: SFV:NSPM;
 SFS:(10019020)(4636009)(39860400002)(376002)(136003)(366004)(346002)(396003)(189003)(199004)(64756008)(6512007)(186003)(6486002)(76116006)(478600001)(86362001)(4326008)(66946007)(6506007)(53546011)(66476007)(2906002)(66446008)(91956017)(66556008)(6916009)(2616005)(36756003)(81156014)(5660300002)(8676002)(316002)(54906003)(33656002)(81166006)(71200400001)(26005)(8936002);
 DIR:OUT; SFP:1102; SCL:1; SRVR:BYAPR04MB6263;
 H:BYAPR04MB3990.namprd04.prod.outlook.com; FPR:; SPF:None; LANG:en;
 PTR:InfoNoRecords; MX:1; A:1; 
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: oA+lMvvj7oGDaC8NymcIgiYw4xfg5Mpzc0D/qLktSYHVX2YVYWjb0p0w8Vcqxurs6LymFQMr2OfN8ualrgRVv/r9tt1gAUHrLWWbRuflVlxnJkaxRToHSVqhYBLWZutWGSW3enzBX2KEBQqlPM0QH2LgUL4sPm9CCFuYFOlU3GCRY9TrC5d8vIoMjIxlG4A9aaVrZBlz7uE08nGbz0T+5njPAbPVFk92RwYbFZDnYOBEXVZQv+MQwNw1/gimnA5lIewNo4Rvvc2ffV6pr/LHD0xKmO5LjxkYgoMN2t4LzzfysWNwHo4hgwxi5L5Sp+IuteGNEZk0vgoD0ocuDy4lndA9Lg4RjzIFMLU9nm9IrT2hR7X79bDtubi2grihGip+cWVxL552abugjKqF5uf3cg7dGydzY5JooxXeRF4QCcMk890khtX8V0EdvygzpHU6
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d7bf3f23-893b-4c81-2c1d-08d79a860b42
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Jan 2020 13:14:39.7707 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Iq64aiJe8haqJisVMQ96pH9KAlKbgGLnvamhc3IWZ3FYMcJWlsyYUBr1SGAEAX3JjTUwTusL/l9hR9AqRyN+pQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BYAPR04MB6263
X-detected-operating-system: by eggs.gnu.org: FreeBSD 9.x [fuzzy]
X-Received-From: 216.71.154.42
X-Mailman-Approved-At: Thu, 16 Jan 2020 09:37:42 -0500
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
X-List-Received-Date: Thu, 16 Jan 2020 13:14:50 -0000

DQoNClNlbnQgZnJvbSBteSBpUGhvbmUNCg0KPiBPbiBKYW4gMTYsIDIwMjAsIGF0IDEwOjA2IFBN
LCBBbGV4YW5kZXIgR3JhZiA8YWdyYWZAY3NncmFmLmRlPiB3cm90ZToNCj4gDQo+IO+7v0hpIENo
ZXN0ZXIsDQo+IA0KPj4gT24gMTYuMDEuMjAgMTE6MjEsIENoZXN0ZXIgTGluIHdyb3RlOg0KPj4g
SW1wbGVtZW50IGFuIGluaXRpYWwgdmVyc2lvbiBvZiByaXNjdiBsb2FkZXIgYW5kIHJlbGF0ZWQg
Y29tbWFuZHMgdG8gbG9hZA0KPj4gYW5kIHJ1biBsaW51eCBrZXJuZWwgYW5kIGluaXRyZCBvbiBS
SVNDLVYuIEkgdGVzdGVkIHRoaXMgc2VyaWVzIGJhc2VkIG9uDQo+PiB0aGUgZm9sbG93aW5nIGNv
bmZpZ3VyYXRpb246DQo+PiANCj4+ICAgLSBRRU1VIDQuMi41MCAobWFjaGluZTogdmlydCkNCj4+
ICAgLSBPcGVuU0JJIHYwLjUtNTENCj4+ICAgLSBVLUJvb3QgMjAyMC4wMS1yYzUNCj4+ICAgLSBn
cnViIDIuMDQNCj4+ICAgLSBsaW51eC1rZXJuZWwgdjUuNA0KPj4gICAtIG9wZW5TVVNFLVR1bWJs
ZXdlZWQtMjAxOTExMDMNCj4gDQo+IA0KPiBUaGFua3MgYSBsb3QgZm9yIHRhY2tsaW5nIHRoaXMg
cHJvYmxlbSAtIGl0J3MgYmVlbiBvbiB0aGUgYmFjayBidXJuZXIgZm9yIHdheSB0b28gbG9uZyA6
KS4gVW5mb3J0dW5hdGVseSB0aGlzIHBhdGNoIHNldCBsb2FkcyBncnViIHZpYSBVRUZJLCBidXQg
dGhlbiBkb2VzIG5vdCBleGVjdXRlIExpbnV4IHVzaW5nIHRoZSBVRUZJIHByb3RvY29sLiBXaGls
ZSB0aGF0J3MgYSBuaWNlIGhhY2sgZm9yIHN0YXJ0ZXJzLCBpdCBzZXZlcmVseSBsaW1pdHMgdGhl
IGV4dGVuc2liaWxpdHkgb2YgdGhlIGJvb3QgZmxvdyBnb2luZyBmb3J3YXJkLg0KPiANCj4gSUlS
QyBlaXRoZXIgQW51cCBvciBBdGlzaCB3YW50ZWQgdG8gd29yayBvbiBhIFVFRkkgYm9vdCBzdHVi
IGZvciBMaW51eC4gV2UgY291bGQgdGhlbiBqdXN0IHVuaWZ5IHRoZSBBUk0gYW5kIFJJU0MtViBV
RUZJIGJvb3QgcGF0aHMgaW4gZ3J1YiBhbmQgdXNlIHRoYXQgY29tbW9uIGNvZGUgdG8gcnVuIExp
bnV4IHZpYSB0aGUgVUVGSSBzdHViLg0KPiANCj4gDQoNClllcy4gSSBhbSB3b3JraW5nIG9uIGl0
LiBJbiBmYWN0LCBJIGdvdCBMaW51eCBrZXJuZWwgYm9vdGluZyB2aWEgYm9vdGVmaSBjb21tYW5k
IGxhc3Qgd2Vlay4gSSBoYXZlIHRyaWVkIHRvIHVzZSBhcyBtdWNoIGFzIEFSTSBzdHViIGNvZGUg
cG9zc2libGUgd2hpY2ggd2lsbCBoZWxwIGluIHVuaWZ5aW5nIHRoZW0gaW4gZnV0dXJlLg0KDQpJ
IGFtIHlldCB0byBhZGQgVUVGSSBydW4gdGltZSBzZXJ2aWNlcy4gQnV0IEkgd2FzIHRoaW5raW5n
IHRvIHBvc3QgYSBSRkMgc2VyaWVzIHdpdGggRUZJIHN0dWIgY29kZSBmaXJzdCBhbmQgd29yayBv
biBydW4gdGltZSBzZXJ2aWNlcyBhZnRlciB0aGF0LiBMZXQgbWUga25vdyBpZiB5b3UgdGhpbmsg
dGhhdOKAmXMgbm90IGEgZ29vZCBpZGVhLg0KDQoNCj4gVGhhbmtzLA0KPiANCj4gQWxleA0KPiAN
Cj4gDQo=

