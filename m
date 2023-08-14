Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EBC1EC001DB
	for <grub-devel@archiver.kernel.org>; Mon, 14 Aug 2023 14:36:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qVYgJ-0001LV-PS; Mon, 14 Aug 2023 10:36:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1qVYgG-0001LE-9y
 for grub-devel@gnu.org; Mon, 14 Aug 2023 10:36:28 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1qVYgE-0000DB-Hy
 for grub-devel@gnu.org; Mon, 14 Aug 2023 10:36:28 -0400
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.95) with esmtps (TLS1.3)
 tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1qVYfq-002TOf-BG; Mon, 14 Aug 2023 16:36:02 +0200
Received: from p5b13a135.dip0.t-ipconnect.de ([91.19.161.53]
 helo=[192.168.178.81]) by inpost2.zedat.fu-berlin.de (Exim 4.95)
 with esmtpsa (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1qVYfq-002Q61-2G; Mon, 14 Aug 2023 16:36:02 +0200
Message-ID: <24a889e47d1141067a3ff86b031a1d0b405ad0be.camel@physik.fu-berlin.de>
Subject: Re: [PATCH v9 02/11] Unify GUID types
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
To: Pedro Miguel Justo <pmsjt@texair.net>, Oliver Steffen <osteffen@redhat.com>
Cc: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>, The development of
 GNU GRUB <grub-devel@gnu.org>, Gerd Hoffmann <kraxel@redhat.com>, Frank
 Scheiner <frank.scheiner@web.de>
Date: Mon, 14 Aug 2023 16:36:01 +0200
In-Reply-To: <109546D8-3ED4-4B23-87F8-39B1B473F4AF@texair.net>
References: <20230526113552.555635-1-osteffen@redhat.com>
 <CA+bRGFoULdFycPnkWOJ_Ye=dJ8stHEfgy0wtiBzZ0GMohKccLA@mail.gmail.com>
 <20230811153125.zaqel24evn2n7uez@tomti.i.net-space.pl>
 <289a65b30aa855ab3131d186149063391248ed0a.camel@physik.fu-berlin.de>
 <19827704-4CB4-4A5C-A84E-5EB035112AE2@texair.net>
 <CAEaD8JNEv-osZt4hig31KLy6aU7iuF_cv6LnGLtjDrUW-Kz4JA@mail.gmail.com>
 <CAEaD8JOWL9gyWt6qs36pDFioi3uE86YQhp=etjiR47qgJk6X1g@mail.gmail.com>
 <83564757-F050-4FEE-A994-7021DD40FF36@texair.net>
 <E0BA4DC3-CE2B-402F-80EF-BA0722ACC5B0@texair.net>
 <CAEaD8JOeQeAP7vB7gPTxnyJRhO4TJXWoxSXsO4Qh0Mp4xxKuCw@mail.gmail.com>
 <CA+bRGFoujQmqHRmGiRoooQVux3Nd8W-kNgo6SedyeOopTdLuZA@mail.gmail.com>
 <109546D8-3ED4-4B23-87F8-39B1B473F4AF@texair.net>
User-Agent: Evolution 3.48.4 
MIME-Version: 1.0
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 91.19.161.53
X-ZEDAT-Hint: PO
Received-SPF: pass client-ip=130.133.4.66;
 envelope-from=glaubitz@zedat.fu-berlin.de; helo=outpost1.zedat.fu-berlin.de
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGkgUGVkcm8hCgpPbiBNb24sIDIwMjMtMDgtMTQgYXQgMTQ6MzMgKzAwMDAsIFBlZHJvIE1pZ3Vl
bCBKdXN0byB3cm90ZToKPiBlbiBJIHRyeSB0byBidWlsZCBmcm9tIHlvdXIgYnJhbmNoLCBJIGV2
ZW50dWFsbHkgZ2V0IHRoaXMgZXJyb3I6Cj4gCj4gYGBgCj4gZG9uZQo+IG12IHN5bWluZm8ubHN0
Lm5ldyBzeW1pbmZvLmxzdAo+IGNhdCBzeW1pbmZvLmxzdCB8IHNvcnQgfCBtYXdrIC1mIC4vZ2Vu
bW9kZGVwLmF3ayA+IG1vZGRlcC5sc3QgfHwgKHJtIC1mIG1vZGRlcC5sc3Q7IGV4aXQgMSkKPiBt
YXdrOiAuL2dlbm1vZGRlcC5hd2s6IGxpbmUgMTA2OiBmdW5jdGlvbiBhc29ydGkgbmV2ZXIgZGVm
aW5lZAo+IG1ha2VbM106ICoqKiBbTWFrZWZpbGU6NTEyNzI6IG1vZGRlcC5sc3RdIEVycm9yIDEK
PiBtYWtlWzNdOiBMZWF2aW5nIGRpcmVjdG9yeSAnL2hvbWUvcG1zanQvZ3J1Yl9naXRodWIvZ3J1
Yi1jb3JlJwo+IG1ha2VbMl06ICoqKiBbTWFrZWZpbGU6Mjg4NTI6IGFsbF0gRXJyb3IgMgo+IG1h
a2VbMl06IExlYXZpbmcgZGlyZWN0b3J5ICcvaG9tZS9wbXNqdC9ncnViX2dpdGh1Yi9ncnViLWNv
cmUnCj4gbWFrZVsxXTogKioqIFtNYWtlZmlsZToxMjEyNjogYWxsLXJlY3Vyc2l2ZV0gRXJyb3Ig
MQo+IG1ha2VbMV06IExlYXZpbmcgZGlyZWN0b3J5ICcvaG9tZS9wbXNqdC9ncnViX2dpdGh1YicK
PiBtYWtlOiAqKiogW01ha2VmaWxlOjM5NTM6IGFsbF0gRXJyb3IgMgo+IGBgYAo+IAo+IElzIHRo
aXMgc29tZXRoaW5nIHlvdSBrbm93IGFib3V0PwoKVGhpcyBpcyBhIGtub3duIGdlbmVyaWMgcHJv
YmxlbSB3aXRoIEdSVUIuIFlvdSBtdXN0IGluc3RhbGwgZ2F3ayBpbnN0ZWFkIG9mIG1hd2suCgpB
ZHJpYW4KCi0tIAogLicnYC4gIEpvaG4gUGF1bCBBZHJpYW4gR2xhdWJpdHoKOiA6JyA6ICBEZWJp
YW4gRGV2ZWxvcGVyCmAuIGAnICAgUGh5c2ljaXN0CiAgYC0gICAgR1BHOiA2MkZGIDhBNzUgODRF
MCAyOTU2IDk1NDYgIDAwMDYgNzQyNiAzQjM3IEY1QjUgRjkxMwoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1
Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dy
dWItZGV2ZWwK
