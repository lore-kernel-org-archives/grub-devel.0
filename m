Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 971BBC4167B
	for <grub-devel@archiver.kernel.org>; Mon, 11 Dec 2023 16:20:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rCj0t-0008Ra-16; Mon, 11 Dec 2023 11:20:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rCj0q-0008RK-Bf
 for grub-devel@gnu.org; Mon, 11 Dec 2023 11:20:09 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rCj0n-0006xS-T2
 for grub-devel@gnu.org; Mon, 11 Dec 2023 11:20:08 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58484 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2211053AbjLKQUE (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 11 Dec 2023 17:20:04 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 11 Dec 2023 17:20:03 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Oliver Steffen <osteffen@redhat.com>
Cc: Mate Kukri <mate.kukri@canonical.com>, grub-devel@gnu.org
Subject: Re: [PATCH] grub-core/Makefile.am: Make path to extra_deps.lst
 relative to $(top_srcdir)/grub-core
Message-ID: <20231211162003.xhm2vj4aoc6s3j7r@tomti.i.net-space.pl>
References: <20231208172011.896440-1-mate.kukri@canonical.com>
 <CA+bRGFo1k_7SgegjPOUZTk9PcQCoeC2Wm_N04DLOBAeLwwot3g@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CA+bRGFo1k_7SgegjPOUZTk9PcQCoeC2Wm_N04DLOBAeLwwot3g@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

T24gTW9uLCBEZWMgMTEsIDIwMjMgYXQgMTI6MjM6MDVBTSAtMDgwMCwgT2xpdmVyIFN0ZWZmZW4g
d3JvdGU6Cj4gUXVvdGluZyBNYXRlIEt1a3JpICgyMDIzLTEyLTA4IDE4OjIwOjEyKQo+ID4gMTU0
ZGNiMWFlYTlmOGZjNDJiMmJjZTk4YmViZWQwMDRkNzc4M2E3ZCBicm9rZSBvdXQgb2YgdHJlZSBi
dWlsZHMgYnkKPiA+IGludHJvZHVjaW5nIHRoZSBleHRyYV9kZXBzLmxzdCBmaWxlIGludG8gdGhl
IHNvdXJjZSB0cmVlIGJ1dCByZWZlcmVuY2luZwo+ID4gaXQganVzdCBieSBuYW1lIGluIGdydWIt
Y29yZS9NYWtlZmlsZS5hbS4KPiA+Cj4gPiBTaWduZWQtb2ZmLWJ5OiBNYXRlIEt1a3JpIDxtYXRl
Lmt1a3JpQGNhbm9uaWNhbC5jb20+Cj4gPiAtLS0KPiA+ICBncnViLWNvcmUvTWFrZWZpbGUuYW0g
fCA0ICsrLS0KPiA+ICAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9u
cygtKQo+ID4KPiA+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvTWFrZWZpbGUuYW0gYi9ncnViLWNv
cmUvTWFrZWZpbGUuYW0KPiA+IGluZGV4IGE0OGNlMzdiNC4uZjE4NTUwYzFjIDEwMDY0NAo+ID4g
LS0tIGEvZ3J1Yi1jb3JlL01ha2VmaWxlLmFtCj4gPiArKysgYi9ncnViLWNvcmUvTWFrZWZpbGUu
YW0KPiA+IEBAIC00NTQsOCArNDU0LDggQEAgY3J5cHRvLmxzdDogJChzcmNkaXIpL2xpYi9saWJn
Y3J5cHQtZ3J1Yi9jaXBoZXIvY3J5cHRvLmxzdAo+ID4gIHBsYXRmb3JtX0RBVEEgKz0gY3J5cHRv
LmxzdAo+ID4gIENMRUFORklMRVMgKz0gY3J5cHRvLmxzdAo+ID4KPiA+IC1zeW1pbmZvLmxzdDog
Z2Vuc3ltaW5mby5zaCBrZXJuZWxfc3ltcy5sc3QgZXh0cmFfZGVwcy5sc3QgJChNT0RVTEVfRklM
RVMpCj4gPiAtICAgICAgIGNhdCBrZXJuZWxfc3ltcy5sc3QgZXh0cmFfZGVwcy5sc3QgPiAkQC5u
ZXcKPiA+ICtzeW1pbmZvLmxzdDogZ2Vuc3ltaW5mby5zaCBrZXJuZWxfc3ltcy5sc3QgJCh0b3Bf
c3JjZGlyKS9ncnViLWNvcmUvZXh0cmFfZGVwcy5sc3QgJChNT0RVTEVfRklMRVMpCj4gPiArICAg
ICAgIGNhdCBrZXJuZWxfc3ltcy5sc3QgJCh0b3Bfc3JjZGlyKS9ncnViLWNvcmUvZXh0cmFfZGVw
cy5sc3QgPiAkQC5uZXcKPiA+ICAgICAgICAgZm9yIG0gaW4gJChNT0RVTEVfRklMRVMpOyBkbyBc
Cj4gPiAgICAgICAgICAgc2ggJDwgJCRtID4+ICRALm5ldyB8fCBleGl0IDE7IFwKPiA+ICAgICAg
ICAgZG9uZQo+ID4gLS0KPiA+IDIuMzkuMgo+Cj4gTG9va3MgZ29vZCB0byBtZS4KClJldmlld2Vk
LWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgoKRGFuaWVsCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
