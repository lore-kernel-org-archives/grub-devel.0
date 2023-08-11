Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F1F64C001DB
	for <grub-devel@archiver.kernel.org>; Fri, 11 Aug 2023 09:24:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qUONn-0004Hm-2D; Fri, 11 Aug 2023 05:24:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frank.scheiner@web.de>)
 id 1qUONm-0004He-Cv
 for grub-devel@gnu.org; Fri, 11 Aug 2023 05:24:34 -0400
Received: from mout.web.de ([212.227.15.4])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frank.scheiner@web.de>)
 id 1qUONk-0001DW-EW
 for grub-devel@gnu.org; Fri, 11 Aug 2023 05:24:34 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=web.de;
 s=s29768273; t=1691745845; x=1692350645; i=frank.scheiner@web.de;
 bh=SyRN+mvBaSAFU4SvEpZaLnCbrZV74z6VL739Y/YPdMQ=;
 h=X-UI-Sender-Class:Date:Subject:To:References:Cc:From:In-Reply-To;
 b=rSiZc9szBfbheyRWsW08RqCXttIsLSVF+BGaOWJI6Pcks2bk16FVtuStzDETlCOfKNAiwBZ
 hksW+GVZcX5xUfEi5ROGI617eEx3Gf8ovKBjQLZ5jsYhel1kK5a1S2bysZ8X5P1FZS3w6S3ul
 0vyf+iQ7LMCRghaMdmIBFFC4NN9dL/2vhWV1YZH8SZpHoOd4hXE2Bx6cVhfL5W9qopeFke90i
 qDpluv7609HS9Y6ZmhgCBiHAvoVqgxSCTgNbqdO0fqzfbXdx3ElaO+VoVHSTu/8uzzNuIk9dI
 zDWkqhVGjvUrhhFoGOefY6RA4ZSalnjLQoO03UabFcEUGpZ25sWg==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from [192.168.178.30] ([79.200.211.70]) by smtp.web.de (mrweb006
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1MXGOI-1qIhw21K50-00Yy70; Fri, 11
 Aug 2023 11:24:04 +0200
Message-ID: <ab145048-41cf-807a-4e04-680e07a4284e@web.de>
Date: Fri, 11 Aug 2023 11:24:02 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.13.0
Subject: Re: GRUB unexpected trap in Itanium
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
References: <EF2F8A39-3376-4E14-BBEF-08ACBD437659@texair.net>
 <CAEaD8JO83QQ5yttk9Udt9foDZ20CKi3cstAnSW270YD=4YDgmg@mail.gmail.com>
Content-Language: en-US
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Pedro Miguel Justo <pmsjt@texair.net>, Daniel Kiper <dkiper@net-space.pl>,
 daniel.kiper@oracle.com, kraxel@redhat.com, osteffen@redhat.com,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
From: Frank Scheiner <frank.scheiner@web.de>
In-Reply-To: <CAEaD8JO83QQ5yttk9Udt9foDZ20CKi3cstAnSW270YD=4YDgmg@mail.gmail.com>
X-Provags-ID: V03:K1:Whu9Ksi/1BEpGN+OxAdLONT4zh3c/w/k6Aw5eqbVGH83R6RJfja
 kUL9QvjarB0d1zgVNmUnGATonZ1/7WNJcwJrvQbWfe1M3eg/LhmUmq3k7XxdJysfvkoczAd
 h6/BcHLTGZ6ZO0Q1VYiJJ+A19YZTxPx1JxRdBTtMY90e2NSS69Z7b6JDFmCJuhVm1qA0hzC
 Pd45Q6gSX9a1D7aGIHLGQ==
UI-OutboundReport: notjunk:1;M01:P0:QmvmbrjGbTU=;Lb0xkm2thd7w6fIE48YBjN6hzHQ
 tIxVD1FWuqNV0MFBK4LjlHzFTsv9zypHOJovWI+f7Zttv5hUvoOOS/420mLlVh0pN7O8H4MhI
 0c2nMx6W0VivUb3aDfjYucAICKTyOoaalY/6z0CVSzlEijybHclwYQp0VFBuZKPwOZltvikSJ
 xsvwtFhirEHjwZoiyfum0fzit7y1Hs/Rzr88kWVeA0WGz3/J2i++lE46TNtWtvE9IHMI6BSK3
 9pe6dIzSoVZDkLc3yo3b+rmtCQaOWgSasdrxvmnFZjT7Ov8fuQD05iuVA+FKd3lkOuJI3jrXx
 +rb63vRWpL9h0OJKzkwgNDqLX9F12q0jawyywrevu59y03Je2+DzvW/jBX8XDdJfbodwTxw7M
 3MbnNQr8khuTLKGCQPTTslXCPqxAC3Olq8ZbCYrf6dGaIsNYJ2k7eUUiCCeDIHnNt6EndMXRP
 ktKhVdhD193KRuV7WDIBZ1DsnZW+UlsZC3yobkDUpGk2siu4cWwG6CeTcG/9Yfc1OSWEblDlu
 zCkf5J4pO2/cekrO6PZEj+bMTP1f2M1eEVTqQbzRbpe6399XSTgiVHfgF53L8QeWjNnmTQHwd
 rOkkc85/A3ybSqMZcVlgyUdIsGolSxOC/yVsE+tFksTlzBb04n64lBrsXRrii0k0IqK6t1Nc2
 WEwCetZpMLMtXYx/6QaeehbtvZBg+KeZdZbTjLCdrFvAjjLy45ssvkRdIDS/9b1s4hJC+XUOo
 AcF27+xXkxu7aHCwjpnPFR0t/qGuqgI46fyhuXLsFiVe0jpCQkk6OUODeQ/O3qAdipqPBVjfJ
 IAgZGs/zhC+heLVV6D2KPgU6u+1DEinFBGy2nNdbqJEtT9M4VIWpy0W+lUr/6sfdQ5LOpDddT
 KJTh4fX2g4GBr4YtsBtNAxMNYtnsFl0jPT7tzIDZYsryCUda4nV8feaymPdhXWlM0VAmyeaEB
 /3SAPwUlZEdZ4iSAbOG4BQjl0Go=
Received-SPF: pass client-ip=212.227.15.4; envelope-from=frank.scheiner@web.de;
 helo=mout.web.de
X-Spam_score_int: -49
X-Spam_score: -5.0
X-Spam_bar: -----
X-Spam_report: (-5.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 NICE_REPLY_A=-2.156, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RGVhciBWbGFkaW1pciwNCg0KT24gMTEuMDguMjMgMDM6MDEsIFZsYWRpbWlyICdwaGNvZGVyJyBT
ZXJiaW5lbmtvIHdyb3RlOg0KPiBMZSB2ZW4uIDExIGFvw7t0IDIwMjMsIDAyOjE3LCBQZWRybyBN
aWd1ZWwgSnVzdG8gPHBtc2p0QHRleGFpci5uZXQgDQo+IDxtYWlsdG86cG1zanRAdGV4YWlyLm5l
dD4+IGEgw6ljcml0wqA6DQo+IA0KPiAgICAgSSBoYXZlIGJpc2VjdGVkIHRoZSBpc3N1ZSBhbmQg
aXQgcmVzdWx0ZWQgaW50byB0aGUgZm9sbG93aW5nIGNoYW5nZToNCj4gDQo+ICAgICBgYGANCj4g
ICAgIDA2ZWRkNDBkYjc2YmI3ODQ1N2FjMjYxNTZlZDVmN2I2MjM4MWJiZTggaXMgdGhlIGZpcnN0
IGJhZCBjb21taXQNCj4gICAgIGNvbW1pdCAwNmVkZDQwZGI3NmJiNzg0NTdhYzI2MTU2ZWQ1Zjdi
NjIzODFiYmU4DQo+ICAgICBBdXRob3I6IE9saXZlciBTdGVmZmVuIDxvc3RlZmZlbkByZWRoYXQu
Y29tDQo+ICAgICA8bWFpbHRvOm9zdGVmZmVuQHJlZGhhdC5jb20+Pg0KPiAgICAgRGF0ZTrCoCDC
oEZyaSBNYXkgMjYgMTM6MzU6NDMgMjAyMyArMDIwMA0KPiANCj4gICAgICDCoCDCoCBndWlkOiBV
bmlmeSBHVUlEIHR5cGVzDQo+IA0KPiAgICAgIMKgIMKgIFRoZXJlIGFyZSAzIGltcGxlbWVudGF0
aW9ucyBvZiBhIEdVSUQgaW4gR1JVQi4gUmVwbGFjZSB0aGVtIHdpdGgNCj4gICAgICDCoCDCoCBh
IGNvbW1vbiBvbmUsIHBsYWNlZCBpbiB0eXBlcy5oLg0KPiANCj4gICAgICDCoCDCoCBJdCB1c2Vz
IHRoZSAicGFja2VkIiBmbGF2b3Igb2YgdGhlIEdVSUQgc3RydWN0cywgdGhlIGFsaWdubWVudA0K
PiAgICAgYXR0cmlidXRlDQo+ICAgICAgwqAgwqAgaXMgZHJvcHBlZCwgc2luY2UgaXQgaXMgbm90
IHJlcXVpcmVkLg0KPiANCj4gICAgICDCoCDCoCBTaWduZWQtb2ZmLWJ5OiBPbGl2ZXIgU3RlZmZl
biA8b3N0ZWZmZW5AcmVkaGF0LmNvbQ0KPiAgICAgPG1haWx0bzpvc3RlZmZlbkByZWRoYXQuY29t
Pj4NCj4gICAgICDCoCDCoCBSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJA
b3JhY2xlLmNvbQ0KPiAgICAgPG1haWx0bzpkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4+DQo+ICAg
ICBgYGANCj4gDQo+ICAgICBUaGUgaXNzdWUgaXMgbW9zdCBsaWtlbHkgcmVsYXRlZCB3aXRoIGFu
IHVuYWxpZ25lZCBtZW1vcnkgYWNjZXNzDQo+ICAgICBleGNlcHRpb24gcmVzdWx0aW5nIGZyb20g
bWF5IGdsb2JhbCBHVUlEIHZhcmlhYmxlcyBiZWluZyBjaGFuZ2VkDQo+ICAgICBmcm9tIGBncnVi
X2VmaV9ndWlkX3RgICh3aGljaCBhcmUgZGVjb3JhdGVkIHdpdGggYF9fYXR0cmlidXRlX18NCj4g
ICAgICgoYWxpZ25lZCg4KSkpYCkgdG8gdGhlIG5ldyBhbmQgdW5pZmllZCBgZ3J1Yl9ndWlkX3Rg
IHR5cGUgKG5vdw0KPiAgICAgZGVjb3JhdGVkIHdpdGggYF9fYXR0cmlidXRlX18gKChwYWNrZWQp
KWApLg0KPiANCj4gICAgIERvIHlvdSBjb25jdXI/DQo+IA0KPiBUaGF0IG1ha2VzIHBlcmZlY3Qg
c2Vuc2UuIFRoYW5rIHlvdSBmb3IgdGhlIGFuYWx5c2lzLiBXaGVuIHBhc3NpbmcgR1VJRCANCj4g
dG8gRUZJIHdlIG5lZWQgaXQgdG8gYmUgYWxpZ25lZC4gSSBwcm9wb3NlIHRvIHBhcnRpYWxseSBy
ZXZlcnQgdGhlIA0KPiBjb21taXQgYW5kIGtlZXAgZWZpX2d1aWQgZWl0aGVyIGNvbXBsZXRlbHkg
c2VwYXJhdGUgb3IgdG8gaW5jbHVkZSBjb21tb24gDQo+IGd1aWQgdHlwZSBhcyB0aGUgb25seSBz
dHJ1Y3R1cmUgaW4gaXQuDQoNCkxpbnV4IGFjdHVhbGx5IHVzZXMgYSBtaW5pbXVtIGFsaWdubWVu
dCBvZiAzMiBiaXRzLCBzZWUgZm9yIGV4YW1wbGUgWzFdLg0KDQpbMV06IA0KaHR0cHM6Ly9naXRo
dWIuY29tL3RvcnZhbGRzL2xpbnV4L2Jsb2IvbWFzdGVyL2luY2x1ZGUvbGludXgvZWZpLmgjTDYw
LUw3OA0KDQpXb3VsZCB0aGF0IG1ha2Ugc2Vuc2UgZm9yIEdSVUIsIHRvbz8NCg0KQ2hlZXJzLA0K
RnJhbmsNCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
