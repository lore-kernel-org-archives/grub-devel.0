Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 763B8C25B77
	for <grub-devel@archiver.kernel.org>; Fri, 17 May 2024 12:18:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s7wX9-0008Gx-Fe; Fri, 17 May 2024 08:17:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1s7wX3-0008Fk-Jy
 for grub-devel@gnu.org; Fri, 17 May 2024 08:17:53 -0400
Received: from out30-118.freemail.mail.aliyun.com ([115.124.30.118])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1s7wWu-0004VK-IV
 for grub-devel@gnu.org; Fri, 17 May 2024 08:17:52 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linux.alibaba.com; s=default;
 t=1715948255; h=From:To:Subject:Date:Message-Id:MIME-Version;
 bh=7UeJ3XM34uqv/9jIMfTulMn9+wZdxegj0iCviAarTmo=;
 b=PXuqDMvigOnRY9ILEgyu1mBfyf0I6gW8AOvTeQeW95PuIoT1wiONwsWEnFwDdY1OqYy3mIyKxGXJjNSiCaXWv9QJzbXdy2r6A58kJ55CWkHzE9UfwOR/ew8qSo95x6fYAjaZ0A6fCnA6e6ZmzjEakYmxFqil53Qnrf50bwH2Yv4=
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R201e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=maildocker-contentspam033037067113;
 MF=hsiangkao@linux.alibaba.com; NM=1; PH=DS; RN=8; SR=0;
 TI=SMTPD_---0W6efeZg_1715948249; 
Received: from
 x31i01179.sqa.na131.tbsite.net(mailfrom:hsiangkao@linux.alibaba.com
 fp:SMTPD_---0W6efeZg_1715948249) by smtp.aliyun-inc.com;
 Fri, 17 May 2024 20:17:34 +0800
From: Gao Xiang <hsiangkao@linux.alibaba.com>
To: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 grub-devel@gnu.org
Cc: Yifan Zhao <zhaoyifan@sjtu.edu.cn>, Gao Xiang <hsiangkao@linux.alibaba.com>
Subject: [PATCH v13 0/3] Introduce EROFS support
Date: Fri, 17 May 2024 20:17:25 +0800
Message-Id: <20240517121728.3308100-1-hsiangkao@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3
MIME-Version: 1.0
Received-SPF: pass client-ip=115.124.30.118;
 envelope-from=hsiangkao@linux.alibaba.com;
 helo=out30-118.freemail.mail.aliyun.com
X-Spam_score_int: -174
X-Spam_score: -17.5
X-Spam_bar: -----------------
X-Spam_report: (-17.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, ENV_AND_HDR_SPF_MATCH=-0.5,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 UNPARSEABLE_RELAY=0.001, USER_IN_DEF_DKIM_WL=-7.5,
 USER_IN_DEF_SPF_WL=-7.5 autolearn=ham autolearn_force=no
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

SGkgZm9sa3MsCgpFUk9GUyBbMV0gaXMgYSBsaWdodHdlaWdodCByZWFkLW9ubHkgZmlsZXN5c3Rl
bSBkZXNpZ25lZCBmb3IgcGVyZm9ybWFuY2UKd2hpY2ggaGFzIGFscmVhZHkgYmVlbiBzaGlwcGVk
IGluIG1vc3QgTGludXggZGlzdHJpYnV0aW9ucyBhcyB3ZWxsIGFzIHdpZGVseQp1c2VkIGluIHNl
dmVyYWwgc2NlbmFyaW9zLCBzdWNoIGFzIEFuZHJvaWQgc3lzdGVtIHBhcnRpdGlvbnMsIGNvbnRh
aW5lcgppbWFnZXMsIGFuZCByb290ZnMgZm9yIGVtYmVkZGVkIGRldmljZXMuCgpUaGlzIHBhdGNo
IGJyaW5ncyBFUk9GUyB1bmNvbXByZXNzZWQgc3VwcG9ydCB0b2dldGhlciB3aXRoIHJlbGF0ZWQg
dGVzdHMuCk5vdywgaXQncyBwb3NzaWJsZSB0byBib290IGRpcmVjdGx5IHRocm91Z2ggR1JVQiB3
aXRoIGFuIEVST0ZTIHJvb3Rmcy4KCkVST0ZTIGNvbXByZXNzZWQgZmlsZXMgd2lsbCBiZSBzdXBw
b3J0ZWQgbGF0ZXIgc2luY2UgaXQgaGFzIG1vcmUgd29yayB0bwpwb2xpc2guCgpbMV0gaHR0cHM6
Ly9lcm9mcy5kb2NzLmtlcm5lbC5vcmcKCnYxMjogaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvZ3J1
Yi1kZXZlbC8yMDI0MDUxNzA0NDA1NC4yNzUyMzc1LTEtaHNpYW5na2FvQGxpbnV4LmFsaWJhYmEu
Y29tCmNoYW5nZWxvZyBzaW5jZSB2MTI6Ci0gQWRkcmVzcyBBTElHTl9VUF9PVkYoKSBzdWdnZXN0
ZWQgYnkgRGFuaWVsOgogICBodHRwczovL2xvcmUua2VybmVsLm9yZy9ncnViLWRldmVsL1prY3Y3
RzdNSkJnOHNLaUVAdG9tdGkuaS5uZXQtc3BhY2UucGwKClRlc3RlZC1ieSBMaW5rIChDb21taXQg
MSk6IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9hcmNoaXZlL2h0bWwvZ3J1Yi1kZXZlbC8yMDI0LTA1
L21zZzAwMDAxLmh0bWwKUmV2aWV3ZWQtYnkgTGluayAoQ29tbWl0IDIpOiBodHRwczovL2xpc3Rz
LmdudS5vcmcvYXJjaGl2ZS9odG1sL2dydWItZGV2ZWwvMjAyNC0wNC9tc2cwMDEwMS5odG1sClJl
dmlld2VkLWJ5IExpbmsgKENvbW1pdCAyKTogaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvZ3J1Yi1k
ZXZlbC9aa1o4ZmRkK1pDa1QrdDduQHRvbXRpLmkubmV0LXNwYWNlLnBsLwoKR2FvIFhpYW5nICgx
KToKICBzYWZlbWF0aDogQWRkIEFMSUdOX1VQX09WRigpIHRoYXQgY2hlY2tzIGZvciB7b3Zlcix1
bmRlcn1mbG93CgpZaWZhbiBaaGFvICgyKToKICBmcy9lcm9mczogQWRkIHN1cHBvcnQgZm9yIEVS
T0ZTCiAgZnMvZXJvZnM6IEFkZCB0ZXN0cyBmb3IgRVJPRlMgaW4gZ3J1Yi1mcy10ZXN0ZXIKCiAu
Z2l0aWdub3JlICAgICAgICAgICAgICAgICAgIHwgICAgMSArCiBJTlNUQUxMICAgICAgICAgICAg
ICAgICAgICAgIHwgICAgOCArLQogTWFrZWZpbGUudXRpbC5kZWYgICAgICAgICAgICB8ICAgIDcg
KwogZG9jcy9ncnViLnRleGkgICAgICAgICAgICAgICB8ICAgIDMgKy0KIGdydWItY29yZS9NYWtl
ZmlsZS5jb3JlLmRlZiAgfCAgICA1ICsKIGdydWItY29yZS9mcy9lcm9mcy5jICAgICAgICAgfCAx
MDAwICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysKIGluY2x1ZGUvZ3J1Yi9zYWZl
bWF0aC5oICAgICAgfCAgIDE2ICsKIHRlc3RzL2Vyb2ZzX3Rlc3QuaW4gICAgICAgICAgfCAgIDIw
ICsKIHRlc3RzL3V0aWwvZ3J1Yi1mcy10ZXN0ZXIuaW4gfCAgIDMyICstCiA5IGZpbGVzIGNoYW5n
ZWQsIDEwODAgaW5zZXJ0aW9ucygrKSwgMTIgZGVsZXRpb25zKC0pCiBjcmVhdGUgbW9kZSAxMDA2
NDQgZ3J1Yi1jb3JlL2ZzL2Vyb2ZzLmMKIGNyZWF0ZSBtb2RlIDEwMDY0NCB0ZXN0cy9lcm9mc190
ZXN0LmluCgpJbnRlcmRpZmYgYWdhaW5zdCB2MTI6CmRpZmYgLS1naXQgYS9ncnViLWNvcmUvZnMv
ZXJvZnMuYyBiL2dydWItY29yZS9mcy9lcm9mcy5jCmluZGV4IDYzMGY5NWU3NS4uMDA1ZDk3NWRl
IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvZnMvZXJvZnMuYworKysgYi9ncnViLWNvcmUvZnMvZXJv
ZnMuYwpAQCAtNDA1LDEwICs0MDUsOCBAQCBlcm9mc19tYXBfYmxvY2tzX2NodW5rbW9kZSAoZ3J1
Yl9mc2hlbHBfbm9kZV90IG5vZGUsCiAgIGlmIChncnViX2FkZCAocG9zLCBlcm9mc19pbm9kZV94
YXR0cl9pYm9keV9zaXplIChub2RlKSwgJnBvcykpCiAgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdS
VUJfRVJSX09VVF9PRl9SQU5HRSwgImNodW5rbWFwIHBvc2l0aW9uIG92ZXJmbG93IHdoZW4gYWRk
aW5nIHhhdHRyIHNpemUiKTsKIAotICAvKiBwb3MgPSBBTElHTl9VUChwb3MsIHVuaXQpICovCi0g
IGlmIChncnViX2FkZCAocG9zLCB1bml0IC0gMSwgJnBvcykpCisgIGlmIChBTElHTl9VUF9PVkYg
KHBvcywgdW5pdCAtIDEsICZwb3MpKQogICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9P
VVRfT0ZfUkFOR0UsICJwb3NpdGlvbiBvdmVyZmxvdyB3aGVuIHNlZWtpbmcgYXQgdGhlIHN0YXJ0
IG9mIGNodW5rbWFwIik7Ci0gIHBvcyAmPSB+KHVuaXQgLSAxKTsKIAogICAvKiBObyBvdmVyZmxv
dyBmb3IgbXVsdGlwbGljYXRpb24gYXMgY2h1bmtiaXRzID49IDkgYW5kIHNpemVvZih1bml0KSA8
PSA4LiAqLwogICBpZiAoZ3J1Yl9hZGQgKHBvcywgY2h1bmtuciAqIHVuaXQsICZwb3MpKQpkaWZm
IC0tZ2l0IGEvaW5jbHVkZS9ncnViL3NhZmVtYXRoLmggYi9pbmNsdWRlL2dydWIvc2FmZW1hdGgu
aAppbmRleCBmYmQ5YjU5MjUuLmJhYWVhMGVmNCAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL3Nh
ZmVtYXRoLmgKKysrIGIvaW5jbHVkZS9ncnViL3NhZmVtYXRoLmgKQEAgLTMyLDYgKzMyLDIyIEBA
CiAKICNkZWZpbmUgZ3J1Yl9jYXN0KGEsIHJlcykJZ3J1Yl9hZGQgKChhKSwgMCwgKHJlcykpCiAK
KyNkZWZpbmUgQUxJR05fVVBfT1ZGKHYsIGFsaWduLCByZXMpIAkJCVwKKyh7CQkJCQkJCVwKKyAg
Ym9vbCBfX2ZhaWxlZDsJCQkJCVwKKyAgdHlwZW9mKHYpIGE7CQkJCQkJXAorCQkJCQkJCVwKKyAg
X19mYWlsZWQgPSBncnViX3N1YiAoKHR5cGVvZih2KSkoYWxpZ24pLCAxLCAmYSk7CVwKKyAgaWYg
KF9fZmFpbGVkID09IGZhbHNlKQkJCQlcCisgICAgewkJCQkJCQlcCisgICAgX19mYWlsZWQgPSBn
cnViX2FkZCAodiwgYSwgcmVzKTsJCQlcCisgICAgaWYgKF9fZmFpbGVkID09IGZhbHNlKQkJCQlc
CisgICAgICB7CQkJCQkJCVwKKyAgICAgICAgKihyZXMpICY9IH5hOwkJCQkJXAorICAgICAgfQkJ
CQkJCQlcCisgICAgfQkJCQkJCQlcCitfX2ZhaWxlZDt9KQorCiAjZWxzZQogI2Vycm9yIGdjYyA1
LjEgb3IgbmV3ZXIgb3IgY2xhbmcgOC4wIG9yIG5ld2VyIGlzIHJlcXVpcmVkCiAjZW5kaWYKLS0g
CjIuMzkuMwoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
