Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AE677C021BB
	for <grub-devel@archiver.kernel.org>; Mon, 24 Feb 2025 17:11:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tmbyy-0005sq-RY; Mon, 24 Feb 2025 12:11:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pascal@plouf.fr.eu.org>)
 id 1tmbys-0005s9-V0
 for grub-devel@gnu.org; Mon, 24 Feb 2025 12:10:59 -0500
Received: from zenith.ipv6.plouf.fr.eu.org ([2001:7a8:6d23:1::1]
 helo=zenith.plouf.fr.eu.org)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pascal@plouf.fr.eu.org>)
 id 1tmbyo-0004uY-Ql
 for grub-devel@gnu.org; Mon, 24 Feb 2025 12:10:56 -0500
Received: from [192.168.0.252] by zenith.plouf.fr.eu.org with esmtp (Exim 4.89)
 (envelope-from <pascal@plouf.fr.eu.org>) id 1tmbyh-00055H-M9
 for grub-devel@gnu.org; Mon, 24 Feb 2025 18:10:47 +0100
Message-ID: <7eb40c04-dd45-4121-a340-f49a274d8bc1@plouf.fr.eu.org>
Date: Mon, 24 Feb 2025 18:10:45 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Pascal Hambourg <pascal@plouf.fr.eu.org>
Subject: [PATCH v2 RESEND] util/grub.d/30_os-prober.in: Conditionally show or
 hide chain and efi menu entries
To: grub-devel@gnu.org
Content-Language: en-US
Organization: Plouf !
Received-SPF: pass client-ip=2001:7a8:6d23:1::1;
 envelope-from=pascal@plouf.fr.eu.org; helo=zenith.plouf.fr.eu.org
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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

T24gc3lzdGVtcyB3aGljaCBzdXBwb3J0IG11bHRpcGxlIGJvb3QgcGxhdGZvcm1zIHN1Y2ggYXMg
QklPUyBhbmQKRUZJLCBpdCBtYWtlcyBubyBzZW5zZSB0byBzaG93IG1lbnUgZW50cmllcyB3aGlj
aCBhcmUgbm90IHN1cHBvcnRlZApieSB0aGUgY3VycmVudCBib290IHBsYXRmb3JtLiBNZW51IGVu
dHJpZXMgZ2VuZXJhdGVkIGZyb20gb3MtcHJvYmVyCidjaGFpbicgYm9vdCB0eXBlIHVzZSBib290
IHNlY3RvciBjaGFpbmxvYWRpbmcgd2hpY2ggaXMgc3VwcG9ydGVkCmJ5IFBDIEJJT1MgcGxhdGZv
cm0gb25seS4KClNob3cgJ2NoYWluJyBtZW51IGVudHJpZXMgb25seSBpZiBib290IHBsYXRmb3Jt
IGlzIFBDIEJJT1MuClNob3cgJ2VmaScgbWVudSBlbnRyaWVzIG9ubHkgaWYgYm9vdCBwbGF0Zm9y
bSBpcyBFRkkuCgpUaGlzIGlzIGFpbWVkIHRvIGFsbG93IG9zLXByb2JlciB0byByZXBvcnQgYm90
aCBFRkkgYW5kIFBDIEJJT1MKYm9vdCBsb2FkZXJzIHJlZ2FyZGxlc3Mgb2YgdGhlIGN1cnJlbnQg
Ym9vdCBtb2RlIG9uIHg4NiBzeXN0ZW1zCndoaWNoIHN1cHBvcnQgYm90aCBFRkkgYW5kIGxlZ2Fj
eSBCSU9TIGJvb3QsIGluIG9yZGVyIHRvIGdlbmVyYXRlCmEgY29uZmlnIGZpbGUgd2hpY2ggY2Fu
IGJlIHVzZWQgd2l0aCBlaXRoZXIgQklPUyBvciBFRkkgYm9vdC4KClNpZ25lZC1vZmYtYnk6IFBh
c2NhbCBIYW1ib3VyZyA8cGFzY2FsQHBsb3VmLmZyLmV1Lm9yZz4KLS0tCk5vdGU6IEkgZGlkIG5v
dCBjaGFuZ2UgaW5kZW50YXRpb24gdG8ga2VlcCB0aGUgcGF0Y2ggbWluaW1hbC4KCnYyOgotIHNo
b3cgJ2NoYWluJyBtZW51IGVudHJpZXMgaWYgcGxhdGZvcm09cGMgaW5zdGVhZCBvZiBwbGF0Zm9y
bSE9ZWZpCi0gYWRkIGV4cGxhbmF0b3J5IGNvbW1lbnRzIGluIGdlbmVyYXRlZCBjb25maWcKCiB1
dGlsL2dydWIuZC8zMF9vcy1wcm9iZXIuaW4gfCA2ICsrKysrKwogMSBmaWxlIGNoYW5nZWQsIDYg
aW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi5kLzMwX29zLXByb2Jlci5pbiBi
L3V0aWwvZ3J1Yi5kLzMwX29zLXByb2Jlci5pbgppbmRleCAwNDNlNWRmZWEuLmU5ZTIxNzIwOCAx
MDA2NDQKLS0tIGEvdXRpbC9ncnViLmQvMzBfb3MtcHJvYmVyLmluCisrKyBiL3V0aWwvZ3J1Yi5k
LzMwX29zLXByb2Jlci5pbgpAQCAtMTU1LDYgKzE1NSw4IEBAIGZvciBPUyBpbiAke09TUFJPQkVE
fSA7IGRvCiAKIAkgIG9uc3RyPSIkKGdldHRleHRfcHJpbnRmICIob24gJXMpIiAiJHtERVZJQ0V9
IikiCiAgICAgICBjYXQgPDwgRU9GCisjIHRoaXMgbWVudSBlbnRyeSBpcyBzdXBwb3J0ZWQgb25s
eSBieSBQQyBCSU9TIHBsYXRmb3JtCitpZiBbICJcJGdydWJfcGxhdGZvcm0iID0gInBjIiBdOyB0
aGVuCiBtZW51ZW50cnkgJyQoZWNobyAiJHtMT05HTkFNRX0gJG9uc3RyIiB8IGdydWJfcXVvdGUp
JyAkQ0xBU1MgLS1jbGFzcyBvcyBcJG1lbnVlbnRyeV9pZF9vcHRpb24gJ29zcHJvYmVyLWNoYWlu
LSQoZ3J1Yl9nZXRfZGV2aWNlX2lkICIke0RFVklDRX0iKScgewogRU9GCiAgICAgICBzYXZlX2Rl
ZmF1bHRfZW50cnkgfCBncnViX2FkZF90YWIKQEAgLTE3OSw2ICsxODEsNyBAQCBFT0YKICAgICAg
IGNhdCA8PEVPRgogCWNoYWlubG9hZGVyICsxCiB9CitmaQogRU9GCiAgICAgOzsKICAgICBlZmkp
CkBAIC0xODcsNiArMTkwLDggQEAgRU9GCiAJREVWSUNFPSR7REVWSUNFJUAqfQogCW9uc3RyPSIk
KGdldHRleHRfcHJpbnRmICIob24gJXMpIiAiJHtERVZJQ0V9IikiCiAgICAgICBjYXQgPDwgRU9G
CisjIHRoaXMgbWVudSBlbnRyeSBpcyBzdXBwb3J0ZWQgb25seSBieSBFRkkgcGxhdGZvcm0KK2lm
IFsgIlwkZ3J1Yl9wbGF0Zm9ybSIgPSAiZWZpIiBdOyB0aGVuCiBtZW51ZW50cnkgJyQoZWNobyAi
JHtMT05HTkFNRX0gJG9uc3RyIiB8IGdydWJfcXVvdGUpJyAkQ0xBU1MgLS1jbGFzcyBvcyBcJG1l
bnVlbnRyeV9pZF9vcHRpb24gJ29zcHJvYmVyLWVmaS0kKGdydWJfZ2V0X2RldmljZV9pZCAiJHtE
RVZJQ0V9IiknIHsKIEVPRgogICAgICAgc2F2ZV9kZWZhdWx0X2VudHJ5IHwgc2VkIC1lICJzL14v
XHQvIgpAQCAtMTk1LDYgKzIwMCw3IEBAIEVPRgogICAgICAgY2F0IDw8RU9GCiAJY2hhaW5sb2Fk
ZXIgJHtFRklQQVRIfQogfQorZmkKIEVPRgogICAgIDs7CiAgICAgbGludXgpCi0tIAoyLjMwLjIK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
