Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1774AC04FFE
	for <grub-devel@archiver.kernel.org>; Mon, 20 May 2024 17:21:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s96hP-0002u8-9c; Mon, 20 May 2024 13:21:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1s96hI-0002td-Qs
 for grub-devel@gnu.org; Mon, 20 May 2024 13:21:19 -0400
Received: from out30-112.freemail.mail.aliyun.com ([115.124.30.112])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1s96hF-000712-Do
 for grub-devel@gnu.org; Mon, 20 May 2024 13:21:16 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linux.alibaba.com; s=default;
 t=1716225667; h=From:To:Subject:Date:Message-Id:MIME-Version;
 bh=k0giTOlsPUGpx8H32mY43MAL6PkrOH29tp1R839lf8A=;
 b=QG5WQFwKGvisJs+cSN7+lOsJOnAxH/c1Jwi3Y6+WEB+UWLIWHbujlXXUnWu1ZoxvGdO8UnevAeWgWguOFizU4e/FHUy5eIbYW79xvNT5vBZwiMFK7PL+9NBOfhmDayhezp5PR6+cDSTVEd4MiUjGriWq3NXgqZV8UA0JigAVQu4=
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R191e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=maildocker-contentspam033037067110;
 MF=hsiangkao@linux.alibaba.com; NM=1; PH=DS; RN=9; SR=0;
 TI=SMTPD_---0W6v4zxR_1716225660; 
Received: from
 x31i01179.sqa.na131.tbsite.net(mailfrom:hsiangkao@linux.alibaba.com
 fp:SMTPD_---0W6v4zxR_1716225660) by smtp.aliyun-inc.com;
 Tue, 21 May 2024 01:21:06 +0800
From: Gao Xiang <hsiangkao@linux.alibaba.com>
To: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Daniel Axtens <dja@axtens.net>, Zhang Boyang <zhangboyang.id@gmail.com>,
 Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Cc: Yifan Zhao <zhaoyifan@sjtu.edu.cn>, Gao Xiang <hsiangkao@linux.alibaba.com>
Subject: [PATCH v15 0/3] Introduce EROFS support
Date: Tue, 21 May 2024 01:20:56 +0800
Message-Id: <20240520172059.3388710-1-hsiangkao@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3
MIME-Version: 1.0
Received-SPF: pass client-ip=115.124.30.112;
 envelope-from=hsiangkao@linux.alibaba.com;
 helo=out30-112.freemail.mail.aliyun.com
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
Ly9lcm9mcy5kb2NzLmtlcm5lbC5vcmcKCnYxNDogaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvZ3J1
Yi1kZXZlbC8yMDI0MDUxNzEyNTY0MS4zMzQ2MTcxLTEtaHNpYW5na2FvQGxpbnV4LmFsaWJhYmEu
Y29tCmNoYW5nZWxvZyBzaW5jZSB2MTI6Ci0gZHJvcCB1bm5lY2Vzc2FyeSBjaGVjayBvZiBgYWxp
Z25gIGluIEFMSUdOX1VQX09WRigpIHNpY25lIGl0IGlzIG1vc3RseQogIGEgbm9uIHplcm8gY29u
c3QgdGhhdCB3ZSBjYW4gdHJ1c3Qgc3VnZ2VzdGVkIGJ5IFZsYWRpbWlyIGFuZCBCb3lhbmc6CiAg
aHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvZ3J1Yi1kZXZlbC9DQUVhRDhKTndhOFc9M0x2YVZlREcw
aEJ5ejEwK1hIRUR3Q3NWOFRRZTVtZF8xM3MyamdAbWFpbC5nbWFpbC5jb20KClJldmlld2VkLWJ5
IExpbmsgKENvbW1pdCAxKTogaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvZ3J1Yi1kZXZlbC9aa3VB
RGk1eitlJTJGTWtBOEpAdG9tdGkuaS5uZXQtc3BhY2UucGwKVGVzdGVkLWJ5IExpbmsgKENvbW1p
dCAyKTogaHR0cHM6Ly9saXN0cy5nbnUub3JnL2FyY2hpdmUvaHRtbC9ncnViLWRldmVsLzIwMjQt
MDUvbXNnMDAwMDEuaHRtbApSZXZpZXdlZC1ieSBMaW5rIChDb21taXQgMyk6IGh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9hcmNoaXZlL2h0bWwvZ3J1Yi1kZXZlbC8yMDI0LTA0L21zZzAwMTAxLmh0bWwK
UmV2aWV3ZWQtYnkgTGluayAoQ29tbWl0IDMpOiBodHRwczovL2xvcmUua2VybmVsLm9yZy9ncnVi
LWRldmVsL1prWjhmZGQrWkNrVCt0N25AdG9tdGkuaS5uZXQtc3BhY2UucGwvCgpHYW8gWGlhbmcg
KDEpOgogIHNhZmVtYXRoOiBBZGQgQUxJR05fVVBfT1ZGKCkgdGhhdCBjaGVja3MgZm9yIHtvdmVy
LHVuZGVyfWZsb3cKCllpZmFuIFpoYW8gKDIpOgogIGZzL2Vyb2ZzOiBBZGQgc3VwcG9ydCBmb3Ig
RVJPRlMKICBmcy9lcm9mczogQWRkIHRlc3RzIGZvciBFUk9GUyBpbiBncnViLWZzLXRlc3RlcgoK
IC5naXRpZ25vcmUgICAgICAgICAgICAgICAgICAgfCAgICAxICsKIElOU1RBTEwgICAgICAgICAg
ICAgICAgICAgICAgfCAgICA4ICstCiBNYWtlZmlsZS51dGlsLmRlZiAgICAgICAgICAgIHwgICAg
NyArCiBkb2NzL2dydWIudGV4aSAgICAgICAgICAgICAgIHwgICAgMyArLQogZ3J1Yi1jb3JlL01h
a2VmaWxlLmNvcmUuZGVmICB8ICAgIDUgKwogZ3J1Yi1jb3JlL2ZzL2Vyb2ZzLmMgICAgICAgICB8
IDEwMDAgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKwogaW5jbHVkZS9ncnViL3Nh
ZmVtYXRoLmggICAgICB8ICAgMTYgKwogdGVzdHMvZXJvZnNfdGVzdC5pbiAgICAgICAgICB8ICAg
MjAgKwogdGVzdHMvdXRpbC9ncnViLWZzLXRlc3Rlci5pbiB8ICAgMzIgKy0KIDkgZmlsZXMgY2hh
bmdlZCwgMTA4MCBpbnNlcnRpb25zKCspLCAxMiBkZWxldGlvbnMoLSkKIGNyZWF0ZSBtb2RlIDEw
MDY0NCBncnViLWNvcmUvZnMvZXJvZnMuYwogY3JlYXRlIG1vZGUgMTAwNjQ0IHRlc3RzL2Vyb2Zz
X3Rlc3QuaW4KCkludGVyZGlmZiBhZ2FpbnN0IHYxNDoKCmRpZmYgLS1naXQgYS9pbmNsdWRlL2dy
dWIvc2FmZW1hdGguaCBiL2luY2x1ZGUvZ3J1Yi9zYWZlbWF0aC5oCmluZGV4IGJhYWVhMGVmNC4u
YmI4YTViMzljIDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvc2FmZW1hdGguaAorKysgYi9pbmNs
dWRlL2dydWIvc2FmZW1hdGguaApAQCAtMzIsMTkgKzMyLDE5IEBACiAKICNkZWZpbmUgZ3J1Yl9j
YXN0KGEsIHJlcykJZ3J1Yl9hZGQgKChhKSwgMCwgKHJlcykpCiAKKy8qCisgKiBJdCdzIGNhbGxl
cidzIHJlc3BvbnNpYmlsaXR5IHRoYXQgYGFsaWduYCBzaG91bGQgbm90IGVxdWFsIHRvIDAgYW5k
CisgKiBpdCBtdXN0IGJlIGEgcG93ZXIgb2YgMi4KKyAqLwogI2RlZmluZSBBTElHTl9VUF9PVkYo
diwgYWxpZ24sIHJlcykgCQkJXAogKHsJCQkJCQkJXAogICBib29sIF9fZmFpbGVkOwkJCQkJXAot
ICB0eXBlb2YodikgYTsJCQkJCQlcCisgIHR5cGVvZih2KSBfX2EgPSAoKHR5cGVvZih2KSkoYWxp
Z24pIC0gMSk7CQlcCiAJCQkJCQkJXAotICBfX2ZhaWxlZCA9IGdydWJfc3ViICgodHlwZW9mKHYp
KShhbGlnbiksIDEsICZhKTsJXAorICBfX2ZhaWxlZCA9IGdydWJfYWRkICh2LCBfX2EsIHJlcyk7
CQkJXAogICBpZiAoX19mYWlsZWQgPT0gZmFsc2UpCQkJCVwKICAgICB7CQkJCQkJCVwKLSAgICBf
X2ZhaWxlZCA9IGdydWJfYWRkICh2LCBhLCByZXMpOwkJCVwKLSAgICBpZiAoX19mYWlsZWQgPT0g
ZmFsc2UpCQkJCVwKLSAgICAgIHsJCQkJCQkJXAotICAgICAgICAqKHJlcykgJj0gfmE7CQkJCQlc
Ci0gICAgICB9CQkJCQkJCVwKKyAgICAgICoocmVzKSAmPSB+X19hOwkJCQkJXAogICAgIH0JCQkJ
CQkJXAogX19mYWlsZWQ7fSkKIAotLSAKMi4zOS4zCgoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
