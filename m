Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D4F99C369DC
	for <grub-devel@archiver.kernel.org>; Wed, 30 Apr 2025 22:48:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uAGDg-0006s3-Af; Wed, 30 Apr 2025 18:48:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1uAGCi-0005Yz-7e
 for grub-devel@gnu.org; Wed, 30 Apr 2025 18:47:00 -0400
Received: from 12.mo581.mail-out.ovh.net ([178.33.107.167])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1uAGCf-0004rF-QM
 for grub-devel@gnu.org; Wed, 30 Apr 2025 18:46:59 -0400
Received: from director1.ghost.mail-out.ovh.net (unknown [10.109.140.229])
 by mo581.mail-out.ovh.net (Postfix) with ESMTP id 4ZnskR1d4dz1Fcw
 for <grub-devel@gnu.org>; Wed, 30 Apr 2025 22:46:55 +0000 (UTC)
Received: from ghost-submission-5b5ff79f4f-bg9ms (unknown [10.110.168.219])
 by director1.ghost.mail-out.ovh.net (Postfix) with ESMTPS id DB3BA1FE48;
 Wed, 30 Apr 2025 22:46:54 +0000 (UTC)
Received: from 3mdeb.com ([37.59.142.104])
 by ghost-submission-5b5ff79f4f-bg9ms with ESMTPSA
 id buY/LF6oEmj1cgAA1Hqh7w
 (envelope-from <sergii.dmytruk@3mdeb.com>); Wed, 30 Apr 2025 22:46:54 +0000
Authentication-Results: garm.ovh; auth=pass
 (GARM-104R005024272bd-82c7-47f0-9aee-1f38bd931654,
 7FFE21389DDF989CCD6FB7268846A7FDE11993D7) smtp.auth=sergii.dmytruk@3mdeb.com
X-OVh-ClientIp: 176.111.181.178
From: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>
To: grub-devel@gnu.org
Cc: trenchboot-devel@googlegroups.com
Subject: [PATCH v4 18/20] slaunch: Introduce a hook for filling SLRT policy
Date: Thu,  1 May 2025 01:46:00 +0300
Message-ID: <c39193ae1c7654dda7662d51203239db4480f088.1746051502.git.sergii.dmytruk@3mdeb.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <cover.1746051502.git.sergii.dmytruk@3mdeb.com>
References: <cover.1746051502.git.sergii.dmytruk@3mdeb.com>
MIME-Version: 1.0
X-Ovh-Tracer-Id: 12132415924547007644
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: gggruggvucftvghtrhhoucdtuddrgeefvddrtddtgddvieejleegucetufdoteggodetrfdotffvucfrrhhofhhilhgvmecuqfggjfdpvefjgfevmfevgfenuceurghilhhouhhtmecuhedttdenucenucfjughrpefhvfevufffkffojghfggfgsedtkeertdertddtnecuhfhrohhmpefuvghrghhiihcuffhmhihtrhhukhcuoehsvghrghhiihdrughmhihtrhhukhesfehmuggvsgdrtghomheqnecuggftrfgrthhtvghrnhephfehfeehudeileeikeffgfffgfefuddtveelvedvhfffgfelvdfgtddutdehfeeinecukfhppeduvdejrddtrddtrddupddujeeirdduuddurddukedurddujeekpdefjedrheelrddugedvrddutdegnecuvehluhhsthgvrhfuihiivgeptdenucfrrghrrghmpehinhgvthepuddvjedrtddrtddruddpmhgrihhlfhhrohhmpehsvghrghhiihdrughmhihtrhhukhesfehmuggvsgdrtghomhdpnhgspghrtghpthhtohepuddprhgtphhtthhopehgrhhusgdquggvvhgvlhesghhnuhdrohhrghdpoffvtefjohhsthepmhhoheekudgmpdhmohguvgepshhmthhpohhuth
DKIM-Signature: a=rsa-sha256; bh=wj9oQHZc+Eqe4hdKFI0q7W7y0PguSI4dFv37j1SbsCo=; 
 c=relaxed/relaxed; d=3mdeb.com; h=From;
 s=ovhmo3617313-selector1; t=1746053215; v=1;
 b=V0XW01zo9WahoC5PkLoM+gy6IiMgSDdacWpeUNQ7pjQbzQgAro2dHSq11lMbBXy9vghJHV80
 pWaWA9cL40aBFUNzSINkvrNDmcLNQgFJcvYvUKvydRt0qgY8GmgYlc4itka6XnOg1VBayIUBtEY
 ji3EdUkcPLPxmwr5V+tB9RTGTKl++R/fpjZCBERq17R+8+wBpMjigyZY3Ri+cpUUzFSK8W7+IS4
 sB2h9R7I7vM9Xe+D49ul3PDua4f6CD6gg7tdRZc1vDviGDpCPiYc2BXijm0RIkAmxO/PF0na4fm
 bqLBlMSVTQuiJ9kb7AKi9uyf8jaQuGIVYZ41qHIvBgkrA==
Received-SPF: pass client-ip=178.33.107.167;
 envelope-from=sergii.dmytruk@3mdeb.com; helo=12.mo581.mail-out.ovh.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

U2lnbmVkLW9mZi1ieTogU2VyZ2lpIERteXRydWsgPHNlcmdpaS5kbXl0cnVrQDNtZGViLmNvbT4K
LS0tCiBncnViLWNvcmUvbG9hZGVyL3NsYXVuY2gvc2xydC5jIHwgMzcgKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKystCiBpbmNsdWRlL2dydWIvc2xhdW5jaC5oICAgICAgICAgIHwgMTAg
KysrKysrKysrCiAyIGZpbGVzIGNoYW5nZWQsIDQ2IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24o
LSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbG9hZGVyL3NsYXVuY2gvc2xydC5jIGIvZ3J1Yi1j
b3JlL2xvYWRlci9zbGF1bmNoL3NscnQuYwppbmRleCBlNWM2MDE0YTkuLjVlZThjNTg5NyAxMDA2
NDQKLS0tIGEvZ3J1Yi1jb3JlL2xvYWRlci9zbGF1bmNoL3NscnQuYworKysgYi9ncnViLWNvcmUv
bG9hZGVyL3NsYXVuY2gvc2xydC5jCkBAIC0zMCw3ICszMCw3IEBACiAjaW5jbHVkZSA8Z3J1Yi9p
Mzg2L21taW8uaD4KICNpbmNsdWRlIDxncnViL2kzODYvdHh0Lmg+CiAKLSNkZWZpbmUgU0xSX01B
WF9QT0xJQ1lfRU5UUklFUwkJNworI2RlZmluZSBTTFJfTUFYX1BPTElDWV9FTlRSSUVTCQkxNgog
CiAvKiBBcmVhIHRvIGNvbGxlY3QgYW5kIGJ1aWxkIFNMUiBUYWJsZSBpbmZvcm1hdGlvbiAqLwog
c3RhdGljIGdydWJfdWludDhfdCBzbHJfcG9saWN5X2J1ZltHUlVCX1BBR0VfU0laRV0gPSB7MH07
CkBAIC02NSw2ICs2NSw3IEBAIGdydWJfc2V0dXBfc2xydF9wb2xpY3kgKHN0cnVjdCBncnViX3Ns
YXVuY2hfcGFyYW1zICpzbHBhcmFtcywKICAgc3RydWN0IGdydWJfZWZpX2luZm8gKmVmaV9pbmZv
ID0gTlVMTDsKICAgZ3J1Yl91aW50NjRfdCBoaV92YWw7CiAgIGludCBpID0gMDsKKyAgaW50IGFk
ZGVkOwogCiAgIC8qIEEgYml0IG9mIHdvcmsgdG8gZXh0cmFjdCB0aGUgdjIuMDggRUZJIGluZm8g
ZnJvbSB0aGUgbGludXggcGFyYW1zICovCiAgIGlmIChib290X3BhcmFtcyAhPSBOVUxMKQpAQCAt
NzQsNiArNzUsMjMgQEAgZ3J1Yl9zZXR1cF9zbHJ0X3BvbGljeSAoc3RydWN0IGdydWJfc2xhdW5j
aF9wYXJhbXMgKnNscGFyYW1zLAogICAgICAgICAgICAgICAgMipzaXplb2YoZ3J1Yl91aW50MzJf
dCkpOwogICAgIH0KIAorICBpZiAoc2xwYXJhbXMtPmZpbGxfcG9saWN5X2hvb2spCisgICAgewor
ICAgICAgYWRkZWQgPSBzbHBhcmFtcy0+ZmlsbF9wb2xpY3lfaG9vayAoMSwgU0xSX01BWF9QT0xJ
Q1lfRU5UUklFUyAtIGksCisgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAmc2xyX3BvbGljeV9zdGFnaW5nLT5wb2xpY3lfZW50cmllc1tpXSwKKyAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgIHNscGFyYW1zLT5maWxsX3BvbGljeV9ob29rX2Rh
dGEpOworICAgICAgaWYgKGFkZGVkIDwgMCkKKyAgICAgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdS
VUJfRVJSX09VVF9PRl9SQU5HRSwKKyAgICAgICAgICAgICAgICAgICAgICAgICAgIE5fKCJmYWls
ZWQgdG8gcHJlcGVuZCBwb2xpY3kgZW50cmllcyIpKTsKKworICAgICAgaSArPSBhZGRlZDsKKyAg
ICB9CisKKyAgLyogVGhlIGNvZGUgYmVsb3cgYWx3YXlzIGFkZHMgNyBlbnRyaWVzLiAqLworICBp
ZiAoU0xSX01BWF9QT0xJQ1lfRU5UUklFUyAtIGkgPCA3KQorICAgIHJldHVybiBncnViX2Vycm9y
IChHUlVCX0VSUl9PVVRfT0ZfUkFOR0UsCisgICAgICAgICAgICAgICAgICAgICAgIE5fKCJub3Qg
ZW5vdWdoIHBvbGljeSBlbnRyeSBzbG90cyIpKTsKKwogICAvKiB0aGUgU0xSIHRhYmxlIHNob3Vs
ZCBiZSBtZWFzdXJlZCB0b28sIGF0IGxlYXN0IHBhcnRzIG9mIGl0ICovCiAgIHNscl9wb2xpY3lf
c3RhZ2luZy0+cG9saWN5X2VudHJpZXNbaV0ucGNyID0gMTg7CiAgIHNscl9wb2xpY3lfc3RhZ2lu
Zy0+cG9saWN5X2VudHJpZXNbaV0uZW50aXR5X3R5cGUgPSBHUlVCX1NMUl9FVF9TTFJUOwpAQCAt
MTYyLDYgKzE4MCwyMyBAQCBncnViX3NldHVwX3NscnRfcG9saWN5IChzdHJ1Y3QgZ3J1Yl9zbGF1
bmNoX3BhcmFtcyAqc2xwYXJhbXMsCiAgICAgfQogICBlbHNlCiAgICAgc2xyX3BvbGljeV9zdGFn
aW5nLT5wb2xpY3lfZW50cmllc1tpXS5lbnRpdHlfdHlwZSA9IEdSVUJfU0xSX0VUX1VOVVNFRDsK
KyAgaSsrOworCisgIGlmIChzbHBhcmFtcy0+ZmlsbF9wb2xpY3lfaG9vaykKKyAgICB7CisgICAg
ICBhZGRlZCA9IHNscGFyYW1zLT5maWxsX3BvbGljeV9ob29rICgwLCBTTFJfTUFYX1BPTElDWV9F
TlRSSUVTIC0gaSwKKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICZz
bHJfcG9saWN5X3N0YWdpbmctPnBvbGljeV9lbnRyaWVzW2ldLAorICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgc2xwYXJhbXMtPmZpbGxfcG9saWN5X2hvb2tfZGF0YSk7
CisgICAgICBpZiAoYWRkZWQgPCAwKQorICAgICAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9F
UlJfT1VUX09GX1JBTkdFLAorICAgICAgICAgICAgICAgICAgICAgICAgICAgTl8oImZhaWxlZCB0
byBhcHBlbmQgcG9saWN5IGVudHJpZXMiKSk7CisKKyAgICAgIGkgKz0gYWRkZWQ7CisgICAgfQor
CisgIC8qIE1hcmsgYW55IHVudXNlZCBlbnRyaWVzIHdpdGggdGhlIGFwcHJvcHJpYXRlIHR5cGUg
Ki8KKyAgZm9yICg7IGkgPCBTTFJfTUFYX1BPTElDWV9FTlRSSUVTOyArK2kpCisgICAgICBzbHJf
cG9saWN5X3N0YWdpbmctPnBvbGljeV9lbnRyaWVzW2ldLmVudGl0eV90eXBlID0gR1JVQl9TTFJf
RVRfVU5VU0VEOwogCiAgIHJldHVybiBHUlVCX0VSUl9OT05FOwogfQpkaWZmIC0tZ2l0IGEvaW5j
bHVkZS9ncnViL3NsYXVuY2guaCBiL2luY2x1ZGUvZ3J1Yi9zbGF1bmNoLmgKaW5kZXggNmUyNDZj
NzkzLi40NmFkOTZjOTkgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9zbGF1bmNoLmgKKysrIGIv
aW5jbHVkZS9ncnViL3NsYXVuY2guaApAQCAtODksNiArODksMTYgQEAgc3RydWN0IGdydWJfc2xh
dW5jaF9wYXJhbXMKICAgZ3J1Yl91aW50MzJfdCBkY2Vfc2l6ZTsKICAgZ3J1Yl91aW50NjRfdCB0
cG1fZXZ0X2xvZ19iYXNlOwogICBncnViX3VpbnQzMl90IHRwbV9ldnRfbG9nX3NpemU7CisKKyAg
LyoKKyAgICogQ2FuIGJlIE5VTEwuICBDYWxsZWQgdHdpY2U6IHdoZW4gc3RhcnRpbmcgdG8gYWRk
IHN0YW5kYXJkIFNMUlQgZW50cmllcyBhbmQKKyAgICogYWZ0ZXIgYWRkaW5nIHRoZW0uICBTaG91
bGQgcmV0dXJuIHRoZSBudW1iZXIgb2YgZW50cmllcyBhZGRlZCBieSB0aGUgaG9vaworICAgKiBv
ciBhIG5lZ2F0aXZlIHZhbHVlIG9uIGZhaWx1cmUuCisgICAqLworICBpbnQgKCpmaWxsX3BvbGlj
eV9ob29rKShpbnQgaXNfc3RhcnQsIGludCBhdmFpbGFibGVfZW50cmllcywKKyAgICAgICAgICAg
ICAgICAgICAgICAgICAgc3RydWN0IGdydWJfc2xyX3BvbGljeV9lbnRyeSAqbmV4dF9lbnRyeSwg
dm9pZCAqZGF0YSk7CisgIC8qIERhdGEgcGFzc2VkIHRvIGZpbGxfcG9saWN5X2hvb2suICovCisg
IHZvaWQgKmZpbGxfcG9saWN5X2hvb2tfZGF0YTsKIH07CiAKIHN0cnVjdCBncnViX2VmaV9pbmZv
Ci0tIAoyLjQ5LjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
