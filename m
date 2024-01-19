Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0111AC4725D
	for <grub-devel@archiver.kernel.org>; Fri, 19 Jan 2024 15:27:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rQqlw-0006M7-8T; Fri, 19 Jan 2024 10:27:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pascal@plouf.fr.eu.org>)
 id 1rQqls-00061I-Mc
 for grub-devel@gnu.org; Fri, 19 Jan 2024 10:27:04 -0500
Received: from bamako.nerim.net ([178.132.17.28])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <pascal@plouf.fr.eu.org>) id 1rQqlp-0001O6-BR
 for grub-devel@gnu.org; Fri, 19 Jan 2024 10:27:04 -0500
Received: from localhost (localhost [127.0.0.1])
 by bamako.nerim.net (Postfix) with ESMTP id 88EF139DC17
 for <grub-devel@gnu.org>; Fri, 19 Jan 2024 16:27:18 +0100 (CET)
X-Virus-Scanned: amavisd-new at nerim.net
Received: from bamako.nerim.net ([127.0.0.1])
 by localhost (bamako.nerim.net [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id bQGkjCQnr6mE for <grub-devel@gnu.org>;
 Fri, 19 Jan 2024 16:26:02 +0100 (CET)
Received: from [192.168.0.252] (plouf.fr.eu.org [213.41.155.166])
 by bamako.nerim.net (Postfix) with ESMTPS id 739C839DD93
 for <grub-devel@gnu.org>; Fri, 19 Jan 2024 16:26:02 +0100 (CET)
Message-ID: <4afbf7da-3c13-4476-8c11-d762b477651c@plouf.fr.eu.org>
Date: Fri, 19 Jan 2024 16:25:40 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: grub-devel@gnu.org
From: Pascal Hambourg <pascal@plouf.fr.eu.org>
Subject: [PATCH v2] util/grub.d/30_os-prober.in: Conditionally show or hide
 chain and efi menu entries
Organization: Plouf !
Received-SPF: pass client-ip=178.132.17.28;
 envelope-from=pascal@plouf.fr.eu.org; helo=bamako.nerim.net
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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

T24gc3lzdGVtcyB3aGljaCBzdXBwb3J0IG11bHRpcGxlIGJvb3QgcGxhdGZvcm1zIHN1Y2ggYXMg
QklPUyBvciBFRkksCml0IG1ha2VzIG5vIHNlbnNlIHRvIHNob3cgbWVudSBlbnRyaWVzIHdoaWNo
IGFyZSBub3Qgc3VwcG9ydGVkIGJ5CnRoZSBjdXJyZW50IGJvb3QgcGxhdGZvcm0uIE1lbnUgZW50
cmllcyBnZW5lcmF0ZWQgZnJvbSBvcy1wcm9iZXIKJ2NoYWluJyBib290IHR5cGUgdXNlIGJvb3Qg
c2VjdG9yIGNoYWlubG9hZGluZyB3aGljaCBpcyBzdXBwb3J0ZWQKYnkgUEMgQklPUyBwbGF0Zm9y
bSBvbmx5LgoKU2hvdyAnY2hhaW4nIG1lbnUgZW50cmllcyBvbmx5IGlmIGJvb3QgcGxhdGZvcm0g
aXMgUEMgQklPUy4KU2hvdyAnZWZpJyBtZW51IGVudHJpZXMgb25seSBpZiBib290IHBsYXRmb3Jt
IGlzIEVGSS4KClRoaXMgaXMgYWltZWQgdG8gYWxsb3cgb3MtcHJvYmVyIHRvIHJlcG9ydCBib3Ro
IEVGSSBhbmQgUEMgQklPUwpib290IGxvYWRlcnMgcmVnYXJkbGVzcyBvZiB0aGUgY3VycmVudCBi
b290IG1vZGUgb24geDg2IHN5c3RlbXMKd2hpY2ggc3VwcG9ydCBib3RoIEVGSSBhbmQgbGVnYWN5
IEJJT1MgYm9vdC4KClNpZ25lZC1vZmYtYnk6IFBhc2NhbCBIYW1ib3VyZyA8cGFzY2FsQHBsb3Vm
LmZyLmV1Lm9yZz4KLS0tCk5vdGU6IEkgZGlkIG5vdCBjaGFuZ2UgaW5kZW50YXRpb24gdG8ga2Vl
cCB0aGUgcGF0Y2ggbWluaW1hbC4KCnYyOgotIHNob3cgJ2NoYWluJyBtZW51IGVudHJpZXMgaWYg
cGxhdGZvcm09cGMgaW5zdGVhZCBvZiBwbGF0Zm9ybSE9ZWZpCi0gYWRkIGV4cGxhbmF0b3J5IGNv
bW1lbnRzIGluIGdlbmVyYXRlZCBjb25maWcKCiB1dGlsL2dydWIuZC8zMF9vcy1wcm9iZXIuaW4g
fCA2ICsrKysrKwogMSBmaWxlIGNoYW5nZWQsIDYgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBh
L3V0aWwvZ3J1Yi5kLzMwX29zLXByb2Jlci5pbiBiL3V0aWwvZ3J1Yi5kLzMwX29zLXByb2Jlci5p
bgppbmRleCAwNDNlNWRmZWEuLmU5ZTIxNzIwOCAxMDA2NDQKLS0tIGEvdXRpbC9ncnViLmQvMzBf
b3MtcHJvYmVyLmluCisrKyBiL3V0aWwvZ3J1Yi5kLzMwX29zLXByb2Jlci5pbgpAQCAtMTU1LDYg
KzE1NSw4IEBAIGZvciBPUyBpbiAke09TUFJPQkVEfSA7IGRvCiAKIAkgIG9uc3RyPSIkKGdldHRl
eHRfcHJpbnRmICIob24gJXMpIiAiJHtERVZJQ0V9IikiCiAgICAgICBjYXQgPDwgRU9GCisjIHRo
aXMgbWVudSBlbnRyeSBpcyBzdXBwb3J0ZWQgb25seSBieSBQQyBCSU9TIHBsYXRmb3JtCitpZiBb
ICJcJGdydWJfcGxhdGZvcm0iID0gInBjIiBdOyB0aGVuCiBtZW51ZW50cnkgJyQoZWNobyAiJHtM
T05HTkFNRX0gJG9uc3RyIiB8IGdydWJfcXVvdGUpJyAkQ0xBU1MgLS1jbGFzcyBvcyBcJG1lbnVl
bnRyeV9pZF9vcHRpb24gJ29zcHJvYmVyLWNoYWluLSQoZ3J1Yl9nZXRfZGV2aWNlX2lkICIke0RF
VklDRX0iKScgewogRU9GCiAgICAgICBzYXZlX2RlZmF1bHRfZW50cnkgfCBncnViX2FkZF90YWIK
QEAgLTE3OSw2ICsxODEsNyBAQCBFT0YKICAgICAgIGNhdCA8PEVPRgogCWNoYWlubG9hZGVyICsx
CiB9CitmaQogRU9GCiAgICAgOzsKICAgICBlZmkpCkBAIC0xODcsNiArMTkwLDggQEAgRU9GCiAJ
REVWSUNFPSR7REVWSUNFJUAqfQogCW9uc3RyPSIkKGdldHRleHRfcHJpbnRmICIob24gJXMpIiAi
JHtERVZJQ0V9IikiCiAgICAgICBjYXQgPDwgRU9GCisjIHRoaXMgbWVudSBlbnRyeSBpcyBzdXBw
b3J0ZWQgb25seSBieSBFRkkgcGxhdGZvcm0KK2lmIFsgIlwkZ3J1Yl9wbGF0Zm9ybSIgPSAiZWZp
IiBdOyB0aGVuCiBtZW51ZW50cnkgJyQoZWNobyAiJHtMT05HTkFNRX0gJG9uc3RyIiB8IGdydWJf
cXVvdGUpJyAkQ0xBU1MgLS1jbGFzcyBvcyBcJG1lbnVlbnRyeV9pZF9vcHRpb24gJ29zcHJvYmVy
LWVmaS0kKGdydWJfZ2V0X2RldmljZV9pZCAiJHtERVZJQ0V9IiknIHsKIEVPRgogICAgICAgc2F2
ZV9kZWZhdWx0X2VudHJ5IHwgc2VkIC1lICJzL14vXHQvIgpAQCAtMTk1LDYgKzIwMCw3IEBAIEVP
RgogICAgICAgY2F0IDw8RU9GCiAJY2hhaW5sb2FkZXIgJHtFRklQQVRIfQogfQorZmkKIEVPRgog
ICAgIDs7CiAgICAgbGludXgpCi0tIAoyLjMwLjIKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
