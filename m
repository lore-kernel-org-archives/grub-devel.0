Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5A547CF34B0
	for <grub-devel@archiver.kernel.org>; Thu,  3 Oct 2024 17:18:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1swPSf-0002Ae-Dj; Thu, 03 Oct 2024 13:17:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <safinaskar@zohomail.com>)
 id 1swPSd-0002AV-W3
 for grub-devel@gnu.org; Thu, 03 Oct 2024 13:17:56 -0400
Received: from sender4-pp-o92.zoho.com ([136.143.188.92])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <safinaskar@zohomail.com>)
 id 1swPSb-0000XT-PA
 for grub-devel@gnu.org; Thu, 03 Oct 2024 13:17:55 -0400
ARC-Seal: i=1; a=rsa-sha256; t=1727975867; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=S5ws5WH/hKZPp1UJfjMDkoLlUefHIIMVMARfXGgcE8pp5Tw5dPmMpALDaOCz2VkXFfx6fLI/0Rt98rIIY25v4lFN6DzQn87KSrnComO7X0EmW0OYV0gmcbOH175kKTvJH5W9qMDeqjsHRrL4eA6ANt/LKPaVq5eAn7QOTFJF0MQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1727975867;
 h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:References:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=QPZTJ/xYJniZRzk4vaHoMgTe98p2WSAa9bn9+gqD8YU=; 
 b=EFvT1qngn5aC4q8tnBkiivPn2VXQXyqf0VmCJznfXTQbq2RUD0/v+ze62xm8hv/p4Fy2U8fry/k0O/knj93J/v+JwdhUeBgQuZ5awNlcP6g8vL6snKJLNuJ/P1+Z7XwNKgzDlkNqQrYB1TjHUewfIVK792xEgI7FZ9+o/wA1D2U=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=zohomail.com;
 spf=pass  smtp.mailfrom=safinaskar@zohomail.com;
 dmarc=pass header.from=<safinaskar@zohomail.com>
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1727975867; 
 s=zm2022; d=zohomail.com; i=safinaskar@zohomail.com;
 h=Date:Date:From:From:To:To:Cc:Cc:Message-ID:In-Reply-To:References:Subject:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Feedback-ID:Message-Id:Reply-To;
 bh=QPZTJ/xYJniZRzk4vaHoMgTe98p2WSAa9bn9+gqD8YU=;
 b=UVzzejywIY6SUzhrERZ8PY5HmPG5miLxYtRxlr+PxH2nJ2KG7UJlyKhLOla1o5Ib
 6IGiQEESOcyuNd9SFIn3eJD4IptvUjy38oP2B1T+BSruomGSNGsNGoJD6Y+TaHtKaJE
 ldIc1PN9VaKY4HPS6sm/tZ7P5Ajk31vD0lDhk8Vo=
Received: from mail.zoho.com by mx.zohomail.com
 with SMTP id 1727975866069903.9292586449438;
 Thu, 3 Oct 2024 10:17:46 -0700 (PDT)
Received: from  [212.73.77.104] by mail.zoho.com
 with HTTP;Thu, 3 Oct 2024 10:17:46 -0700 (PDT)
Date: Thu, 03 Oct 2024 21:17:46 +0400
To: "The development of GNU GRUB" <grub-devel@gnu.org>
Message-ID: <19253633ec4.10900330a3614.1386701406998243430@zohomail.com>
In-Reply-To: <20241003072308.21934-1-mchang@suse.com>
References: <20241003072308.21934-1-mchang@suse.com>
Subject: Re: [PATCH] Fix screen coud be filled with leftover artifacts
MIME-Version: 1.0
Importance: Medium
User-Agent: Zoho Mail
X-Mailer: Zoho Mail
Feedback-ID: rr0801122799cf4651cc558733b092dae800003b8e7429ece1ed1e6d7c756ba8255b04cabed8f907a00bafcb:zu08011227ad551942973dfb2206ec857300007e84e31ef258745164bb66b70c5128aba2eea73f3bdc196cc8:rf0801122b17e5bf4361b62c0737084b1d0000e37156fe3c4a725e38fe1a593e55c75d49a45b2089761387028a5865ff:ZohoMail
Received-SPF: pass client-ip=136.143.188.92;
 envelope-from=safinaskar@zohomail.com; helo=sender4-pp-o92.zoho.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
From: Askar Safin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Askar Safin <safinaskar@zohomail.com>, Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

IC0tLS0gT24gVGh1LCAwMyBPY3QgMjAyNCAxMToyMzowOCArMDQwMCAgTWljaGFlbCBDaGFuZyB2
aWEgR3J1Yi1kZXZlbCAgd3JvdGUgLS0tIAogPiBBIHJlZ3Jlc3Npb24gaW4gZ3J1YiAyLjEyIGNh
dXNlcyB0aGUgZ3J1YiBzY3JlZW4gdG8gYmVjb21lIGNsdXR0ZXJlZAoKSSBqdXN0IHRlc3RlZC4g
WW91ciBwYXRjaCBkb2Vzbid0IGZpeCBhbnl0aGluZyBmb3IgbWUhCgooTm90ZTogSSdtIG5vdCBH
UlVCIGRldmVsb3BlciwgSSdtIGp1c3QgYSB1c2VyLikKCkhpLiBJJ20gYW5ub3llZCBieSBzY3Jl
ZW4gY2x1dHRlcmluZywgdG9vLiBTbyBJIGFwcGxpZWQgdGhpcyBwYXRjaCB0byBzZWUgd2hldGhl
ciB0aGlzIHdpbGwgaGVscC4KVW5mb3J0dW5hdGVseSwgaXQgZGlkIG5vdC4KCkhlcmUgaXMgbXkg
dGVzdCBzZXR1cDogSSBib290IEdSVUIgeDg2XzY0LWVmaSBpbiBRZW11LiBNeSBncnViLmNmZyBp
cyBzbzoKKioqKgplY2hvICJUaGlzIGlzIC9FRkkvZGViaWFuL2dydWIuY2ZnIGZyb20gbWFpbiBm
aWxlIHN5c3RlbSAoaXNvOTY2MCkiCmVjaG8gIlRlc3Rpbmcgc2hvd3MgdGhhdCB0aGlzIGZpbGUg
aXMgbG9hZGVkIGR1cmluZyBVRUZJLUNEIgpzbGVlcCAxMAoqKioqCgpBcyB5b3UgY2FuIHNlZSwg
bXkgZ3J1Yi5jZmcgZG9lcyAic2xlZXAgMTAiIGJlZm9yZSBHUlVCIGNvbW1hbmQgbGluZS4gQWxz
bywgbm90ZSB0aGF0IHRoZXJlIGlzIG5vIGFueSAibWVudWVudHJ5Ii4gU28sIG1lbnUgaXMgbm90
IHNob3duLgoKT2theSwgc28gd2hhdCBoYXBwZW5zPwoKQm90aCB3aXRoIHlvdXIgcGF0Y2ggYW5k
IHdpdGhvdXQgeW91ciBwYXRjaCB0aGUgZm9sbG93aW5nIGhhcHBlbnM6IEkgc2VlIG1lc3NhZ2Ug
IlRoaXMgaXMgL0VGSS9kZWJpYW4vZ3J1Yi5jZmcgZnJvbS4uLiIgb24gc2NyZWVuIHdpdGggYXJ0
aWZhY3RzLCB0aGVuLCBhZnRlciAxMCBzZWNvbmRzIEkgc3dpdGNoIHRvIEdSVUIgY29tbWFuZCBs
aW5lIHdpdGhvdXQgYXJ0aWZhY3RzLgoKU28sIHllcywgYXJ0aWZhY3RzIGFyZSBub3QgcHJlc2Vu
dCBhdCBHUlVCIGNvbW1hbmQgbGluZSBzY3JlZW4sIGJ1dCB0aGV5IEFSRSBwcmVzZW50IChib3Ro
IHdpdGggYW5kIHdpdGhvdXQgeW91ciBwYXRjaCkgYmVmb3JlIHdlIHN3aXRjaCB0byBHUlVCIGNv
bW1hbmQgbGluZS4KCk5vdyBsZXQgbWUgZGVzY3JpYmUgbXkgZXhhY3Qgc2V0dXAgZm9yIHRlc3Rp
bmcgdGhpcy4KCkkgY2hlY2tlZCBvdXQgR1JVQidzIG1hc3RlciBicmFuY2guIFRoZW4gSSBjb21w
aWxlZCBpdCBzbyAoYm90aCB3aXRoIGFuZCB3aXRob3V0IHlvdXIgYnJhbmNoKSAoaW4gZGViaWFu
IHNpZCB4ODZfNjQgZG9ja2VyKToKCioqKgouL2Jvb3RzdHJhcAouL2NvbmZpZ3VyZSAtLXByZWZp
eD0vb3B0L2dydWIgLS13aXRoLXBsYXRmb3JtPWVmaQptYWtlCm1ha2UgaW5zdGFsbAoqKioKCk5v
dGUgdGhhdCBmcmVzaGx5IGJ1aWx0IEdSVUIgZ290IHRvIC9vcHQvZ3J1Yi4KClRoZW4gSSBidWls
dCAiLmVmaSIgZmlsZSBzbyAoaW5zaWRlIGRlYmlhbiBzaWQgeDg2XzY0IGRvY2tlcik6CgoqKioK
L29wdC9ncnViL2Jpbi9ncnViLW1raW1hZ2UgLU8geDg2XzY0LWVmaSAtbyAvdG1wL2dydWIuZWZp
IC1kIC9vcHQvZ3J1Yi9saWIvZ3J1Yi94ODZfNjQtZWZpIC1wIC9FRkkvZGViaWFuICAgYWxsX3Zp
ZGVvIGJvb3QgY2F0IGNvbmZpZ2ZpbGUgZWNobyBmYXQgZm9udCBnZnhtZW51IGdmeHRlcm0gZ2Z4
dGVybV9iYWNrZ3JvdW5kIGhlbHAgaXNvOTY2MCBsb2FkZW52IGxzIG1lbWRpc2sgbWluaWNtZCBu
b3JtYWwgcGFydF9tc2RvcyBwYXJ0X2dwdCByZWdleHAgc2VhcmNoIHNsZWVwIHRlc3QgdHJ1ZSB2
aWRlbwoqKioKClRoZW4gSSBidWlsdCAiLmlzbyIgZmlsZSBieSB0aGlzIHNjcmlwdCAoaW5zaWRl
IGRlYmlhbiBzaWQgeDg2XzY0IGRvY2tlcik6CioqKgojIS9iaW4vYmFzaAojIFRoaXMgc2NyaXB0
IGNyZWF0ZXMgaXNvaHlicmlkIGRpc2ssIHdoaWNoIHN1cHBvcnRzIFVFRkkgYm9vdGluZwojIFRo
ZSBkaXNrIGNhbiBiZSB1c2VkIGJvdGggYXMgQ0QgaW1hZ2UgYW5kIGFzIFVTQiBkaXNrIGltYWdl
CiMgU28sIGluIHRvdGFsIDIgYm9vdCBtb2RlcyBhcmUgc3VwcG9ydGVkOiBVRUZJLUNEIGFuZCBV
RUZJLVVTQgp7CiAgIyBUaGlzIGlzIGp1c3QgYm9pbGVycGxhdGUgSSBpbnNlcnQgdG8gYWxsIG15
IGJhc2ggc2NyaXB0cwogIHNldCAtZQogIHNldCAtdQogIHNldCAtbyBwaXBlZmFpbAogIHNob3B0
IC1zIGluaGVyaXRfZXJyZXhpdAogIHNob3B0IC1zIG51bGxnbG9iCiAgZXhwb3J0IExDX0FMTD1D
LlVURi04CgogIGlmIFsgJCMgIT0gMSBdOyB0aGVuCiAgICBlY2hvICJVc2FnZTogJHswIyMqL30g
T1VUIiA+JjIKICAgIGV4aXQgMQogIGZpCgogIE9VVD0iJDEiCgogIERJUj0iJChta3RlbXAgLWQg
L3RtcC9ncnViLVhYWFhYWCkiCgogIG1rZGlyIC1wICIkRElSL2VzcC9FRkkvYm9vdCIgIiRESVIv
ZXNwL0VGSS9kZWJpYW4iICIkRElSL21haW4tcm9vdC9FRkkvZGViaWFuIiAiJERJUi9tYWluLXJv
b3QvYm9vdC9ncnViIgogIHdnZXQgLU8gIiRESVIvZXNwL0VGSS9ib290L2Jvb3R4NjQuZWZpIiAn
aHR0cHM6Ly9zb3VyY2VzLmRlYmlhbi5vcmcvc3JjL3NoaW0tc2lnbmVkL2xhdGVzdC9zaGlteDY0
LmVmaS5zaWduZWQvJwogIG12IC90bXAvZ3J1Yi5lZmkgIiRESVIvZXNwL0VGSS9ib290L2dydWJ4
NjQuZWZpIgogIGNhdCA8PCAiRU9GIiA+ICIkRElSL2VzcC9FRkkvZGViaWFuL2dydWIuY2ZnIgpl
Y2hvICJUaGlzIGlzIC9FRkkvZGViaWFuL2dydWIuY2ZnIGZyb20gRVNQIgplY2hvICJUZXN0aW5n
IHNob3dzIHRoYXQgdGhpcyBmaWxlIGlzIGxvYWRlZCBkdXJpbmcgVUVGSS1VU0IiCnNsZWVwIDEw
CkVPRgogIG1rZnMudmZhdCAtQyAiJERJUi9tYWluLXJvb3QvYm9vdC9ncnViL2VmaS5pbWciIDEw
MDAwCiAgbWNvcHkgLXMgLWkgIiRESVIvbWFpbi1yb290L2Jvb3QvZ3J1Yi9lZmkuaW1nIiAiJERJ
Ui9lc3AvRUZJIiA6Oi8KICBjYXQgPDwgIkVPRiIgPiAiJERJUi9tYWluLXJvb3QvRUZJL2RlYmlh
bi9ncnViLmNmZyIKZWNobyAiVGhpcyBpcyAvRUZJL2RlYmlhbi9ncnViLmNmZyBmcm9tIG1haW4g
ZmlsZSBzeXN0ZW0gKGlzbzk2NjApIgplY2hvICJUZXN0aW5nIHNob3dzIHRoYXQgdGhpcyBmaWxl
IGlzIGxvYWRlZCBkdXJpbmcgVUVGSS1DRCIKc2xlZXAgMTAKRU9GCiAgIyBJIGRvbid0IGtub3cg
d2h5IHRoaXMgIiRESVIvbWFpbi1yb290L3plcm8iIGlzIG5lZWRlZC4gQW55d2F5IHRoaXMgaXMg
anVzdCBhIGRlbW8KICBkZCBpZj0vZGV2L3plcm8gb2Y9IiRESVIvbWFpbi1yb290L3plcm8iIGJz
PTFNIGNvdW50PTEKICB4b3JyaXNvIC1hcyBta2lzb2ZzIC1iIC96ZXJvIC1uby1lbXVsLWJvb3Qg
LS1lZmktYm9vdCAvYm9vdC9ncnViL2VmaS5pbWcgLWVmaS1ib290LXBhcnQgLS1lZmktYm9vdC1p
bWFnZSAtbyAiJE9VVCIgLXIgIiRESVIvbWFpbi1yb290IgogIHJtIC1yICIkRElSIgogIGV4aXQg
MAp9CioqKgoKVGhlbiBJIGJvb3RlZCByZXN1bHRpbmcgLmlzbyBmaWxlIGluIFFlbXUgcnVubmlu
ZyBvbiBteSBob3N0IChkZWJpYW4gYm9va3dvcm0geDg2XzY0KSBieSB0aGlzIGNvbW1hbmQ6Cioq
KgpxZW11LXN5c3RlbS14ODZfNjQgLWVuYWJsZS1rdm0gLW0gNDA5NiAtYmlvcyBPVk1GLmZkIC1j
ZHJvbSAvdG1wL2R4L28uaXNvCioqKgoKVGhlbiBpbiBRZW11IEkgc2F3IHRleHQgIlRoaXMgaXMg
L0VGSS9kZWJpYW4vZ3J1Yi5jZmcgZnJvbS4uLiIgQU5EIGFydGlmYWN0cy4gVGhlbiwgYWZ0ZXIg
MTAgc2Vjb25kcyBJIHNhdyBHUlVCIGNvbW1hbmQgbGluZSB3aXRob3V0IGFydGlmYWN0cy4gQWxs
IHRoZXNlIGhhcHBlbmVkIGJvdGggd2l0aCBhbmQgd2l0aG91dCB5b3VyIHBhdGNoLCBpLiBlLiB5
b3VyIHBhdGNoIGRvZXNuJ3QgZml4IGFueXRoaW5nIGZvciBtZS4KCi0tCkFza2FyIFNhZmluCmh0
dHBzOi8vdHlwZXMucGwvQHNhZmluYXNrYXIKCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
