Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2BFE0C4345F
	for <grub-devel@archiver.kernel.org>; Fri, 12 Apr 2024 06:54:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rvAnx-0001VQ-5D; Fri, 12 Apr 2024 02:54:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pascal@plouf.fr.eu.org>)
 id 1rvAnv-0001Uq-0F
 for grub-devel@gnu.org; Fri, 12 Apr 2024 02:54:31 -0400
Received: from poutre.nerim.net ([178.132.16.124])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <pascal@plouf.fr.eu.org>) id 1rvAnt-0000hs-10
 for grub-devel@gnu.org; Fri, 12 Apr 2024 02:54:30 -0400
Received: from localhost (localhost [127.0.0.1])
 by poutre.nerim.net (Postfix) with ESMTP id 5247335EA39
 for <grub-devel@gnu.org>; Fri, 12 Apr 2024 08:54:24 +0200 (CEST)
X-Virus-Scanned: amavisd-new at nerim.net
Received: from poutre.nerim.net ([127.0.0.1])
 by localhost (poutre.nerim.net [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id t1R-PBTm6O9L for <grub-devel@gnu.org>;
 Fri, 12 Apr 2024 08:53:08 +0200 (CEST)
Received: from [192.168.0.252] (plouf.fr.eu.org [213.41.155.166])
 by poutre.nerim.net (Postfix) with ESMTPSA id 327C035E97C
 for <grub-devel@gnu.org>; Fri, 12 Apr 2024 08:53:08 +0200 (CEST)
Message-ID: <604f5f9a-8dc1-400b-a1aa-857bd5ae3a6b@plouf.fr.eu.org>
Date: Fri, 12 Apr 2024 08:53:06 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] util/grub.d/30_os-prober.in: Fix GRUB_OS_PROBER_SKIP_LIST
 for non-EFI
To: grub-devel@gnu.org
References: <71538fee-34e5-4d4a-81b5-91bcf5d1b08b@plouf.fr.eu.org>
Content-Language: en-US
From: Pascal Hambourg <pascal@plouf.fr.eu.org>
Organization: Plouf !
In-Reply-To: <71538fee-34e5-4d4a-81b5-91bcf5d1b08b@plouf.fr.eu.org>
Received-SPF: pass client-ip=178.132.16.124;
 envelope-from=pascal@plouf.fr.eu.org; helo=poutre.nerim.net
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_NONE=-0.0001,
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJpZW5kbHkgcGluZy4gQW55IGNvbW1lbnRzIGFib3V0IHRoaXMgPwoKT24gMTkvMDEvMjAyNCBh
dCAxMToyOCwgUGFzY2FsIEhhbWJvdXJnIHdyb3RlOgo+IEdSVUIgZG9jdW1lbnRhdGlvbiBzdGF0
ZXM6Cj4gCj4gJ0dSVUJfT1NfUFJPQkVSX1NLSVBfTElTVCcKPiAgICBMaXN0IG9mIHNwYWNlLXNl
cGFyYXRlZCBGUyBVVUlEcyBvZiBmaWxlc3lzdGVtcyB0byBiZSBpZ25vcmVkIGZyb20KPiAgICBv
cy1wcm9iZXIgb3V0cHV0LiBGb3IgZWZpIGNoYWlubG9hZGVycyBpdCdzIDxVVUlEPkA8RUZJIEZJ
TEU+Cj4gCj4gQnV0IHRoZSBhY3R1YWwgYmVoYXZpb3VyIGRvZXMgbm90IG1hdGNoIHRoaXMgZGVz
Y3JpcHRpb24uIFNldHRpbmcKPiAKPiAgICBHUlVCX09TX1BST0JFUl9TS0lQX0xJU1Q9IjxVVUlE
PiIKPiAKPiBkb2VzIG5vdCBpZ25vcmUgbm9uLUVGSSBib290IGxvYWRlcnMgZGV0ZWN0ZWQgb24g
ZmlsZXN5c3RlbSA8VVVJRD4uCj4gSW4gb3JkZXIgdG8gc2tpcCBub24tRUZJIGJvb3QgbG9hZGVy
cywgeW91IG11c3Qgc2V0Cj4gCj4gICAgR1JVQl9PU19QUk9CRVJfU0tJUF9MSVNUPSI8VVVJRD5A
PERFVklDRT4iCj4gCj4gd2hpY2ggaXMgYm90aCBhYnN1cmQgKFVVSUQgYW5kIGRldmljZSBhcmUg
cmVkdW5kYW50KSBhbmQgd3JvbmcKPiAoZGV2aWNlIG5hbWVzIHN1Y2ggYXMgL2Rldi9zZCogbWF5
IG5vdCBiZSBwZXJzaXN0ZW50IGFjcm9zcyBib290cykuCj4gCj4gVGhpcyBwYXRjaCBmaXhlcyB0
aGUgZGV0ZWN0aW9uIG9mICJAPEVGSSBGSUxFPiIgaW4gdGhlIGRldmljZSBzdHJpbmcKPiByZXBv
cnRlZCBieSBvcy1wcm9iZXIuCj4gCj4gRml4ZXM6IDU1ZTcwNmM5IChBZGQgR1JVQl9PU19QUk9C
RVJfU0tJUF9MSVNUIHRvIHNlbGVjdGl2ZWx5IHNraXBwaW5nIHN5c3RlbXMpCj4gCj4gTm90ZTog
dGhlIFVVSUQgbWF0Y2hpbmcgcmVnZXggdXNlcyB3b3JkIGJvdW5kYXJpZXMgJ1xiJyBidXQgJ0An
IGlzCj4gbm90IGEgd29yZCBjaGFyYWN0ZXIuIEFzIGEgY29uc2VxdWVuY2UsIHNldHRpbmcKPiAK
PiAgICBHUlVCX09TX1BST0JFUl9TS0lQX0xJU1Q9IjxVVUlEPkA8QU5ZVEhJTkc+Igo+IAo+IHdp
bGwgaWdub3JlIG5vbi1FRkkgYm9vdCBsb2FkZXJzIGRldGVjdGVkIG9uIGZpbGVzeXN0ZW0gPFVV
SUQ+IGV2ZW4KPiB0aG91Z2ggdGhlIGdvYWwgaXMgdG8gaWdub3JlIGEgZ2l2ZW4gRUZJIGJvb3Qg
bG9hZGVyIG9ubHkuCj4gSG93ZXZlciBJIHRoaW5rIHRoaXMgaXMgZGVzaXJhYmxlIHRvIHByZXNl
cnZlIHRoZSBiZWhhdmlvdXIgb2YKPiBleGlzdGluZyBzZXR1cHMgd2hpY2ggdXNlIEdSVUJfT1Nf
UFJPQkVSX1NLSVBfTElTVD0iPFVVSUQ+QDxERVZJQ0U+Ii4KPiAKPiBTaWduZWQtb2ZmLWJ5OiBQ
YXNjYWwgSGFtYm91cmcgPHBhc2NhbEBwbG91Zi5mci5ldS5vcmc+Cj4gLS0tCj4gICB1dGlsL2dy
dWIuZC8zMF9vcy1wcm9iZXIuaW4gfCAyICstCj4gICAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRp
b24oKyksIDEgZGVsZXRpb24oLSkKPiAKPiBkaWZmIC0tZ2l0IGEvdXRpbC9ncnViLmQvMzBfb3Mt
cHJvYmVyLmluIGIvdXRpbC9ncnViLmQvMzBfb3MtcHJvYmVyLmluCj4gaW5kZXggZTllMjE3MjA4
Li5hMjRjMDEzMzQgMTAwNjQ0Cj4gLS0tIGEvdXRpbC9ncnViLmQvMzBfb3MtcHJvYmVyLmluCj4g
KysrIGIvdXRpbC9ncnViLmQvMzBfb3MtcHJvYmVyLmluCj4gQEAgLTEyNSw3ICsxMjUsNyBAQCBm
b3IgT1MgaW4gJHtPU1BST0JFRH0gOyBkbwo+ICAgICBpZiBVVUlEPSJgJHtncnViX3Byb2JlfSAt
LXRhcmdldD1mc191dWlkIC0tZGV2aWNlICR7REVWSUNFJUAqfWAiOyB0aGVuCj4gICAgICAgRVhQ
VVVJRD0iJFVVSUQiCj4gICAKPiAtICAgIGlmIFsgeCIke0RFVklDRSMqQH0iICE9IHggXSA7IHRo
ZW4KPiArICAgIGlmIFsgeCIke0RFVklDRSVAKn0iICE9IHgiJHtERVZJQ0V9IiBdIDsgdGhlbgo+
ICAgICAgICAgRVhQVVVJRD0iJHtFWFBVVUlEfUAke0RFVklDRSMqQH0iCj4gICAgICAgZmkKPiAg
IAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
