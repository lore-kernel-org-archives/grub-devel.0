Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DB4621039895
	for <grub-devel@archiver.kernel.org>; Fri, 27 Feb 2026 21:29:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vw5Oj-0005bw-M0; Fri, 27 Feb 2026 16:29:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1vw5Of-0005bb-TX
 for grub-devel@gnu.org; Fri, 27 Feb 2026 16:29:17 -0500
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1vw5Od-0007d5-Ny
 for grub-devel@gnu.org; Fri, 27 Feb 2026 16:29:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=fu-berlin.de; s=fub01; h=MIME-Version:Content-Transfer-Encoding:
 Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:From:
 Reply-To:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:In-Reply-To:
 References; bh=f8FF+okwxpmqDf5LFwCzLa/Ab86IOokVUEL2XEn8r9U=; t=1772227755;
 x=1772832555; b=dGGYb6b9k+Mh2/Kp315d4zxtSyto6xQ8gyU2yFUa64EYQT8S2Ap+sPzNB2C1U
 Xz68q1FUzEhFqjcpWuuiboECfMzU1QoT3I5VgyBAFQ+G8zxXVrfayV5dTr/m7BIvhKs5Qx7NL/zM0
 QzWIHOlwzED6km1GEapBdpXHLLdja2rCeifVVnF9wjjlp002MzjP8RBCkHc/Y55ycxEwH7/ZHSHEQ
 SCKitB2FNzo0LynOHPa1eQjDgHJKKLZhep1jWyaKbnBuQq6Y8Z/eEaJ/qj/+g98xoJgX82jGitnKc
 JEp7veCrA8bJUEYW8Pi8xhuO2Sw536dazeZncNY0rDspaUDs3A==;
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.99) with esmtps (TLS1.3)
 tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1vw5OX-00000002UAb-41FJ; Fri, 27 Feb 2026 22:29:09 +0100
Received: from dynamic-092-224-175-197.92.224.pool.telefonica.de
 ([92.224.175.197] helo=suse-laptop.fritz.box)
 by inpost2.zedat.fu-berlin.de (Exim 4.99) with esmtpsa (TLS1.3)
 tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1vw5OX-00000000ZP5-368p; Fri, 27 Feb 2026 22:29:09 +0100
Message-ID: <65d0850d95d712e9b144f325f5d520db52e49c85.camel@physik.fu-berlin.de>
Subject: Re: [PATCH] powerpc_ieee1275: Excluding the PKS for grub-emu on
 32-bit PowerPC
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, sridharm@linux.ibm.com, ssrish@linux.ibm.com, 
 mlewando@redhat.com, phcoder@gmail.com, stefanb@linux.ibm.com
Date: Fri, 27 Feb 2026 22:29:09 +0100
In-Reply-To: <20260227134143.72746-1-sudhakar@linux.ibm.com>
References: <20260227134143.72746-1-sudhakar@linux.ibm.com>
User-Agent: Evolution 3.58.3 
MIME-Version: 1.0
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 92.224.175.197
X-ZEDAT-Hint: PO
Received-SPF: pass client-ip=130.133.4.66;
 envelope-from=glaubitz@zedat.fu-berlin.de; helo=outpost1.zedat.fu-berlin.de
X-Spam_score_int: -31
X-Spam_score: -3.2
X-Spam_bar: ---
X-Spam_report: (-3.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_MED=-2.3,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.706, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.401,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

SGkgU3VkaGFrYXIsCgpPbiBGcmksIDIwMjYtMDItMjcgYXQgMTk6MTEgKzA1MzAsIFN1ZGhha2Fy
IEt1cHB1c2FteSB3cm90ZToKPiBDb25maWd1cmluZyB0aGUgYnVpbGQgd2l0aCAtLXdpdGgtcGxh
dGZvcm09ZW11IGZhaWxzIG9uIDMyLWJpdCBQb3dlclBDIHdpdGg6Cj4gCj4gL3Vzci9iaW4vbGQ6
IGFwcGVuZGVkc2lnLm1vZHVsZTogaW4gZnVuY3Rpb24gYGdydWJfbW9kX2luaXQnOgo+IC9ob21l
L2dsYXViaXR6L2dydWIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVkc2lnL2FwcGVuZGVkc2ln
LmM6MTYxNTooLnRleHQrMHgyYWI0KTogdW5kZWZpbmVkIHJlZmVyZW5jZSB0byBgZ3J1Yl9wa3Nf
Z2V0X2tleXN0b3JlJwo+IC91c3IvYmluL2xkOiBhcHBlbmRlZHNpZy5tb2R1bGU6IGluIGZ1bmN0
aW9uIGBjcmVhdGVfZGJzX2Zyb21fcGtzJzoKPiAvaG9tZS9nbGF1Yml0ei9ncnViL2dydWItY29y
ZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hcHBlbmRlZHNpZy5jOjE0MDA6KC50ZXh0KzB4MmMzYyk6
IHVuZGVmaW5lZCByZWZlcmVuY2UgdG8gYGdydWJfcGtzX2ZyZWVfZGF0YScKPiBjb2xsZWN0Mjog
ZXJyb3I6IGxkIHJldHVybmVkIDEgZXhpdCBzdGF0dXMKPiAKPiBGaXhpbmcgdGhpcyBieSBleGNs
dWRpbmcgdGhlIFBsYXRmb3JtIEtleXN0b3JlIChQS1MpIGZvciBncnViLWVtdSBvbiAzMi1iaXQg
UG93ZXJQQy4KPiAKPiBSZXBvcnRlZC1ieTogSm9obiBQYXVsIEFkcmlhbiBHbGF1Yml0eiA8Z2xh
dWJpdHpAcGh5c2lrLmZ1LWJlcmxpbi5kZT4KPiBTaWduZWQtb2ZmLWJ5OiBTdWRoYWthciBLdXBw
dXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+Cj4gLS0tCj4gIGluY2x1ZGUvZ3J1Yi9wb3dl
cnBjL2llZWUxMjc1L3BsYXRmb3JtX2tleXN0b3JlLmggfCAyICstCj4gIDEgZmlsZSBjaGFuZ2Vk
LCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQo+IAo+IGRpZmYgLS1naXQgYS9pbmNsdWRl
L2dydWIvcG93ZXJwYy9pZWVlMTI3NS9wbGF0Zm9ybV9rZXlzdG9yZS5oIGIvaW5jbHVkZS9ncnVi
L3Bvd2VycGMvaWVlZTEyNzUvcGxhdGZvcm1fa2V5c3RvcmUuaAo+IGluZGV4IDkzMWFkYTIyNC4u
M2JmYjU5NGEzIDEwMDY0NAo+IC0tLSBhL2luY2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUxMjc1L3Bs
YXRmb3JtX2tleXN0b3JlLmgKPiArKysgYi9pbmNsdWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3NS9w
bGF0Zm9ybV9rZXlzdG9yZS5oCj4gQEAgLTk2LDcgKzk2LDcgQEAgc3RydWN0IGdydWJfcGtzCj4g
IH07Cj4gIHR5cGVkZWYgc3RydWN0IGdydWJfcGtzIGdydWJfcGtzX3Q7Cj4gIAo+IC0jaWYgZGVm
aW5lZChfX3Bvd2VycGNfXykKPiArI2lmIGRlZmluZWQoX19wb3dlcnBjX18pICYmICEoR1JVQl9N
QUNISU5FX0VNVSkKPiAgLyogSW5pdGlhbGl6YXRpb24gb2YgdGhlIFBsYXRmb3JtIEtleXN0b3Jl
LiAqLwo+ICBleHRlcm4gdm9pZAo+ICBncnViX3Brc19rZXlzdG9yZV9pbml0ICh2b2lkKTsKCkkg
Y2FuIGNvbmZpcm0gdGhhdCB0aGlzIHBhdGNoIGZpeGVzIHRoZSBwcm9ibGVtLCBzbzoKClRlc3Rl
ZC1ieTogSm9obiBQYXVsIEFkcmlhbiBHbGF1Yml0eiA8Z2xhdWJpdHpAcGh5c2lrLmZ1LWJlcmxp
bi5kZT4KCkhvd2V2ZXIsIEknbSB3b25kZXJpbmcgd2hldGhlciB0aGUgY29tbWl0IG1lc3NhZ2Ug
aXMgY29ycmVjdCBhcyBfX3Bvd2VycGNfXwppcyBhbHNvIGRlZmluZWQgb24gNjQtYml0IFBvd2Vy
UEM6CgpnbGF1Yml0ekBwZXJvdHRvOn4kIGVjaG8gfCBnY2MgLUUgLWRNIC0gfGdyZXAgLWkgcG93
ZXJwYwojZGVmaW5lIF9fcG93ZXJwY19fIDEKI2RlZmluZSBfX3Bvd2VycGM2NF9fIDEKZ2xhdWJp
dHpAcGVyb3R0bzp+JAoKU2hvdWxkbid0IHRoZSBjb3JyZWN0IGNvbW1pdCBtZXNzYWdlIGJlOgoK
CXBvd2VycGNfaWVlZTEyNzU6IEV4Y2x1ZGUgUEtTIHN1cHBvcnQgZm9yIGdydWItZW11IG9uIFBv
d2VyUEMKCj8KCk9yIGFtIEkgbWlzc2luZyBzb21ldGhpbmcgaGVyZT8KCkFkcmlhbgoKLS0gCiAu
JydgLiAgSm9obiBQYXVsIEFkcmlhbiBHbGF1Yml0ego6IDonIDogIERlYmlhbiBEZXZlbG9wZXIK
YC4gYCcgICBQaHlzaWNpc3QKICBgLSAgICBHUEc6IDYyRkYgOEE3NSA4NEUwIDI5NTYgOTU0NiAg
MDAwNiA3NDI2IDNCMzcgRjVCNSBGOTEzCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5v
cmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
