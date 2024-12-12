Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9BB2AE77180
	for <grub-devel@archiver.kernel.org>; Thu, 12 Dec 2024 13:44:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tLjSr-0001j5-Il; Thu, 12 Dec 2024 08:42:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1tLjSq-0001im-MJ
 for grub-devel@gnu.org; Thu, 12 Dec 2024 08:42:48 -0500
Received: from 7.mo576.mail-out.ovh.net ([46.105.50.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1tLjSo-0003C6-Rb
 for grub-devel@gnu.org; Thu, 12 Dec 2024 08:42:48 -0500
Received: from director8.ghost.mail-out.ovh.net (unknown [10.109.176.202])
 by mo576.mail-out.ovh.net (Postfix) with ESMTP id 4Y8DDj50HCz25lg
 for <grub-devel@gnu.org>; Thu, 12 Dec 2024 13:42:45 +0000 (UTC)
Received: from ghost-submission-5b5ff79f4f-cq4kw (unknown [10.110.164.78])
 by director8.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 50CAE1FEBD;
 Thu, 12 Dec 2024 13:42:45 +0000 (UTC)
Received: from 3mdeb.com ([37.59.142.96])
 by ghost-submission-5b5ff79f4f-cq4kw with ESMTPSA
 id 8APSOlToWmcT0QAAhNP33w
 (envelope-from <sergii.dmytruk@3mdeb.com>); Thu, 12 Dec 2024 13:42:45 +0000
Authentication-Results: garm.ovh; auth=pass
 (GARM-96R00186437585-46ad-4caf-8441-49cf94f7e767,
 B639BF7A6EC39DD0505FDBB1524E94DB3A46F08D) smtp.auth=sergii.dmytruk@3mdeb.com
X-OVh-ClientIp: 176.111.183.174
From: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>
To: grub-devel@gnu.org
Cc: trenchboot-devel@googlegroups.com
Subject: [PATCH v3 18/19] slaunch: Introduce a hook for filling SLRT policy
Date: Thu, 12 Dec 2024 15:41:46 +0200
Message-ID: <5b86bec39d0de1851ddc46d4fc4a80e5a3c52683.1734010095.git.sergii.dmytruk@3mdeb.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1734010095.git.sergii.dmytruk@3mdeb.com>
References: <cover.1734010095.git.sergii.dmytruk@3mdeb.com>
MIME-Version: 1.0
X-Ovh-Tracer-Id: 16741287192507298972
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: gggruggvucftvghtrhhoucdtuddrgeefuddrkeehgdehgecutefuodetggdotefrodftvfcurfhrohhfihhlvgemucfqggfjpdevjffgvefmvefgnecuuegrihhlohhuthemucehtddtnecunecujfgurhephffvvefufffkofgjfhgggfestdekredtredttdenucfhrhhomhepufgvrhhgihhiucffmhihthhruhhkuceoshgvrhhgihhirdgumhihthhruhhkseefmhguvggsrdgtohhmqeenucggtffrrghtthgvrhhnpefhheefheduieelieekfffgfffgfedutdevleevvdfhfffgledvgfdtuddtheefieenucfkphepuddvjedrtddrtddruddpudejiedrudduuddrudekfedrudejgedpfeejrdehledrudegvddrleeinecuvehluhhsthgvrhfuihiivgeptdenucfrrghrrghmpehinhgvthepuddvjedrtddrtddruddpmhgrihhlfhhrohhmpehsvghrghhiihdrughmhihtrhhukhesfehmuggvsgdrtghomhdpnhgspghrtghpthhtohepuddprhgtphhtthhopehgrhhusgdquggvvhgvlhesghhnuhdrohhrghdpoffvtefjohhsthepmhhoheejiegmpdhmohguvgepshhmthhpohhuth
DKIM-Signature: a=rsa-sha256; bh=WO6RaapMeaCogtQO9xC3sbDKSCqFDreyNNl1Hhu9/3U=; 
 c=relaxed/relaxed; d=3mdeb.com; h=From;
 s=ovhmo3617313-selector1; t=1734010965; v=1;
 b=XSPtCjPBdZ4iZUVqjLGnh7snvY0awNlpA9w7olHPFaO4MVVnL4x3x6KxXswDZ2zs8oT00BxQ
 Y8XomixrMMfGbM/3hzxh3uHCZIAq4+Hh4Tpg9q6h9qR8oPqSQaHpKVqefJ2GlBfQSRTs/3db9c3
 zI7MzaZKRmxXaOh2X3ropRGDpnqJvtjORk+A5RXZ8vnwneDt9Kpuw2PHwRPtqZKTaCCoNXQ7v5t
 IW0a3EABnWJZlruPgZAZELFQh6b7rvQlwkkTsS69ocGwniUwMRTBlz7MJ4WPkNygW+/iJzabjNa
 ittIQtLoo2l0qajK08ZqqnvEEBjFJ/CjKEvKG8lQSve4w==
Received-SPF: pass client-ip=46.105.50.32;
 envelope-from=sergii.dmytruk@3mdeb.com; helo=7.mo576.mail-out.ovh.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

U2lnbmVkLW9mZi1ieTogU2VyZ2lpIERteXRydWsgPHNlcmdpaS5kbXl0cnVrQDNtZGViLmNvbT4K
LS0tCiBncnViLWNvcmUvbG9hZGVyL3NsYXVuY2gvc2xydC5jIHwgMzcgKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKystCiBpbmNsdWRlL2dydWIvc2xhdW5jaC5oICAgICAgICAgIHwgMTAg
KysrKysrKysrCiAyIGZpbGVzIGNoYW5nZWQsIDQ2IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24o
LSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbG9hZGVyL3NsYXVuY2gvc2xydC5jIGIvZ3J1Yi1j
b3JlL2xvYWRlci9zbGF1bmNoL3NscnQuYwppbmRleCBiNTIxM2JjYWEuLjBmZTEwMDQxZiAxMDA2
NDQKLS0tIGEvZ3J1Yi1jb3JlL2xvYWRlci9zbGF1bmNoL3NscnQuYworKysgYi9ncnViLWNvcmUv
bG9hZGVyL3NsYXVuY2gvc2xydC5jCkBAIC0zMCw3ICszMCw3IEBACiAjaW5jbHVkZSA8Z3J1Yi9p
Mzg2L21taW8uaD4KICNpbmNsdWRlIDxncnViL2kzODYvdHh0Lmg+CiAKLSNkZWZpbmUgU0xSX01B
WF9QT0xJQ1lfRU5UUklFUwkJNworI2RlZmluZSBTTFJfTUFYX1BPTElDWV9FTlRSSUVTCQkxNgog
CiAvKiBBcmVhIHRvIGNvbGxlY3QgYW5kIGJ1aWxkIFNMUiBUYWJsZSBpbmZvcm1hdGlvbiAqLwog
c3RhdGljIGdydWJfdWludDhfdCBzbHJfcG9saWN5X2J1ZltHUlVCX1BBR0VfU0laRV0gPSB7MH07
CkBAIC02NSwxMiArNjUsMzAgQEAgZ3J1Yl9zZXR1cF9zbHJ0X3BvbGljeSAoc3RydWN0IGdydWJf
c2xhdW5jaF9wYXJhbXMgKnNscGFyYW1zLAogICBzdHJ1Y3QgZ3J1Yl9lZmlfaW5mbyAqZWZpX2lu
Zm8gPSBOVUxMOwogICBncnViX3VpbnQ2NF90IGhpX3ZhbDsKICAgaW50IGkgPSAwOworICBpbnQg
YWRkZWQ7CiAKICAgLyogQSBiaXQgb2Ygd29yayB0byBleHRyYWN0IHRoZSB2Mi4wOCBFRkkgaW5m
byBmcm9tIHRoZSBsaW51eCBwYXJhbXMgKi8KICAgaWYgKGJvb3RfcGFyYW1zICE9IE5VTEwpCiAg
ICAgZWZpX2luZm8gPSAoc3RydWN0IGdydWJfZWZpX2luZm8gKikoKGdydWJfdWludDhfdCAqKSYo
Ym9vdF9wYXJhbXMtPnYwMjA4KQogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICArIDIqc2l6ZW9mKGdydWJfdWludDMyX3QpKTsKIAorICBpZiAoc2xwYXJhbXMtPmZpbGxf
cG9saWN5X2hvb2spCisgICAgeworICAgICAgYWRkZWQgPSBzbHBhcmFtcy0+ZmlsbF9wb2xpY3lf
aG9vayAoMSwgU0xSX01BWF9QT0xJQ1lfRU5UUklFUyAtIGksCisgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAmc2xyX3BvbGljeV9zdGFnaW5nLT5wb2xpY3lfZW50cmll
c1tpXSwKKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHNscGFyYW1z
LT5maWxsX3BvbGljeV9ob29rX2RhdGEpOworICAgICAgaWYgKGFkZGVkIDwgMCkKKyAgICAgICAg
cmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX09VVF9PRl9SQU5HRSwKKyAgICAgICAgICAgICAg
ICAgICAgICAgICAgIE5fKCJmYWlsZWQgdG8gcHJlcGVuZCBwb2xpY3kgZW50cmllcyIpKTsKKwor
ICAgICAgaSArPSBhZGRlZDsKKyAgICB9CisKKyAgLyogVGhlIGNvZGUgYmVsb3cgYWx3YXlzIGFk
ZHMgNyBlbnRyaWVzLiAqLworICBpZiAoU0xSX01BWF9QT0xJQ1lfRU5UUklFUyAtIGkgPCA3KQor
ICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9PVVRfT0ZfUkFOR0UsCisgICAgICAgICAg
ICAgICAgICAgICAgIE5fKCJub3QgZW5vdWdoIHBvbGljeSBlbnRyeSBzbG90cyIpKTsKKwogICAv
KiB0aGUgU0xSIHRhYmxlIHNob3VsZCBiZSBtZWFzdXJlZCB0b28sIGF0IGxlYXN0IHBhcnRzIG9m
IGl0ICovCiAgIHNscl9wb2xpY3lfc3RhZ2luZy0+cG9saWN5X2VudHJpZXNbaV0ucGNyID0gMTg7
CiAgIHNscl9wb2xpY3lfc3RhZ2luZy0+cG9saWN5X2VudHJpZXNbaV0uZW50aXR5X3R5cGUgPSBH
UlVCX1NMUl9FVF9TTFJUOwpAQCAtMTU5LDYgKzE3NywyMyBAQCBncnViX3NldHVwX3NscnRfcG9s
aWN5IChzdHJ1Y3QgZ3J1Yl9zbGF1bmNoX3BhcmFtcyAqc2xwYXJhbXMsCiAgICAgfQogICBlbHNl
CiAgICAgc2xyX3BvbGljeV9zdGFnaW5nLT5wb2xpY3lfZW50cmllc1tpXS5lbnRpdHlfdHlwZSA9
IEdSVUJfU0xSX0VUX1VOVVNFRDsKKyAgaSsrOworCisgIGlmIChzbHBhcmFtcy0+ZmlsbF9wb2xp
Y3lfaG9vaykKKyAgICB7CisgICAgICBhZGRlZCA9IHNscGFyYW1zLT5maWxsX3BvbGljeV9ob29r
ICgwLCBTTFJfTUFYX1BPTElDWV9FTlRSSUVTIC0gaSwKKyAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICZzbHJfcG9saWN5X3N0YWdpbmctPnBvbGljeV9lbnRyaWVzW2ld
LAorICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgc2xwYXJhbXMtPmZp
bGxfcG9saWN5X2hvb2tfZGF0YSk7CisgICAgICBpZiAoYWRkZWQgPCAwKQorICAgICAgICByZXR1
cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfT1VUX09GX1JBTkdFLAorICAgICAgICAgICAgICAgICAg
ICAgICAgICAgTl8oImZhaWxlZCB0byBhcHBlbmQgcG9saWN5IGVudHJpZXMiKSk7CisKKyAgICAg
IGkgKz0gYWRkZWQ7CisgICAgfQorCisgIC8qIE1hcmsgYW55IHVudXNlZCBlbnRyaWVzIHdpdGgg
dGhlIGFwcHJvcHJpYXRlIHR5cGUgKi8KKyAgZm9yICg7IGkgPCBTTFJfTUFYX1BPTElDWV9FTlRS
SUVTOyArK2kpCisgICAgICBzbHJfcG9saWN5X3N0YWdpbmctPnBvbGljeV9lbnRyaWVzW2ldLmVu
dGl0eV90eXBlID0gR1JVQl9TTFJfRVRfVU5VU0VEOwogCiAgIHJldHVybiBHUlVCX0VSUl9OT05F
OwogfQpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL3NsYXVuY2guaCBiL2luY2x1ZGUvZ3J1Yi9z
bGF1bmNoLmgKaW5kZXggZTBiNTFmMTJjLi5mN2JlYTY0MWUgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUv
Z3J1Yi9zbGF1bmNoLmgKKysrIGIvaW5jbHVkZS9ncnViL3NsYXVuY2guaApAQCAtNjgsNiArNjgs
MTYgQEAgc3RydWN0IGdydWJfc2xhdW5jaF9wYXJhbXMKICAgZ3J1Yl91aW50MzJfdCBkY2Vfc2l6
ZTsKICAgZ3J1Yl91aW50NjRfdCB0cG1fZXZ0X2xvZ19iYXNlOwogICBncnViX3VpbnQzMl90IHRw
bV9ldnRfbG9nX3NpemU7CisKKyAgLyoKKyAgICogQ2FuIGJlIE5VTEwuICBDYWxsZWQgdHdpY2U6
IHdoZW4gc3RhcnRpbmcgdG8gYWRkIHN0YW5kYXJkIFNMUlQgZW50cmllcyBhbmQKKyAgICogYWZ0
ZXIgYWRkaW5nIHRoZW0uICBTaG91bGQgcmV0dXJuIHRoZSBudW1iZXIgb2YgZW50cmllcyBhZGRl
ZCBieSB0aGUgaG9vaworICAgKiBvciBhIG5lZ2F0aXZlIHZhbHVlIG9uIGZhaWx1cmUuCisgICAq
LworICBpbnQgKCpmaWxsX3BvbGljeV9ob29rKShpbnQgaXNfc3RhcnQsIGludCBhdmFpbGFibGVf
ZW50cmllcywKKyAgICAgICAgICAgICAgICAgICAgICAgICAgc3RydWN0IGdydWJfc2xyX3BvbGlj
eV9lbnRyeSAqbmV4dF9lbnRyeSwgdm9pZCAqZGF0YSk7CisgIC8qIERhdGEgcGFzc2VkIHRvIGZp
bGxfcG9saWN5X2hvb2suICovCisgIHZvaWQgKmZpbGxfcG9saWN5X2hvb2tfZGF0YTsKIH07CiAK
IHN0cnVjdCBncnViX2VmaV9pbmZvCi0tIAoyLjQ3LjEKCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
