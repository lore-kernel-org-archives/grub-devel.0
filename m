Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A42B5D6B6B3
	for <grub-devel@archiver.kernel.org>; Wed, 30 Oct 2024 17:09:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t6CBr-00072W-RY; Wed, 30 Oct 2024 13:09:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <valentin.gehrke@kernkonzept.com>)
 id 1t6CBn-000720-Hn
 for grub-devel@gnu.org; Wed, 30 Oct 2024 13:08:59 -0400
Received: from serv1.kernkonzept.com ([2a01:4f8:1c1c:b490::2]
 helo=mx.kernkonzept.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <valentin.gehrke@kernkonzept.com>)
 id 1t6CBl-00013a-19
 for grub-devel@gnu.org; Wed, 30 Oct 2024 13:08:59 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=kernkonzept.com; s=mx1; h=Content-Transfer-Encoding:MIME-Version:References
 :In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
 Content-ID:Content-Description;
 bh=XTKATWmQq7/HTrrfgHoz6hQcBEnAPD+RPteY6+gSclw=; b=d0KCE592Y0TSFRnuj3hEZ5GoR/
 e1q/DegbaXG+jM/Y9PIjOLeWa8iKPngJ+QMhO92fHowAkQvFaCGcrm+LoAZQi2THwKL/KGhTUjBhX
 DLSP+nmFwHfa8MOpuZaV9ZHyzKcDMfr0WLQTMTvsifno//ETClhttpp4h4nZIgltLl/qDWn9McuKa
 znSD/9OucS5G3RTNMNY9FLmMEiOdS0B7IBRwQ7Mj0RzcnBNZ6nSCEQ5DlDWLyg2PABRneHIU+z17R
 ArUp5go/pW6hf5Ud/IH+S16Nvay1v+JWKhZOiy0/tWorUwYBb38wVcaTVIFar86oIuXBWkzUI+2+p
 OSiksEzw==;
Received: from ipb21ac29f.dynamic.kabel-deutschland.de ([178.26.194.159]
 helo=Devinator.dd1.int.kernkonzept.com)
 by mx.kernkonzept.com with esmtpsa
 (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim 4.96)
 id 1t6CBg-002RcJ-2c; Wed, 30 Oct 2024 18:08:52 +0100
From: Valentin Gehrke <valentin.gehrke@kernkonzept.com>
To: dkiper@net-space.pl
Cc: grub-devel@gnu.org, Valentin Gehrke <valentin.gehrke@kernkonzept.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH] loader/multiboot: do not add modules before successful
 download
Date: Wed, 30 Oct 2024 18:08:44 +0100
Message-ID: <20241030170848.2265867-1-valentin.gehrke@kernkonzept.com>
X-Mailer: git-send-email 2.46.1
In-Reply-To: <20241030151525.kdrjsvphwlayolr3@tomti.i.net-space.pl>
References: <20241030151525.kdrjsvphwlayolr3@tomti.i.net-space.pl>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a01:4f8:1c1c:b490::2;
 envelope-from=valentin.gehrke@kernkonzept.com; helo=mx.kernkonzept.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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

TXVsdGlib290IG1vZHVsZXMgdGhhdCBjb3VsZCBub3QgYmUgcmVhZCBzdWNjZXNzZnVsbHkgKGUu
Zy4gdmlhIG5ldHdvcmspCnNob3VsZCBub3QgYmUgYWRkZWQgdG8gdGhlIGxpc3Qgb2YgbW9kdWxl
cyB0byBmb3J3YXJkIHRvIHRoZSBvcGVyYXRpbmcKc3lzdGVtIHRoYXQgaXMgdG8gYmUgYm9vdGVk
IHN1YnNlcXVlbnRseS4KClRoaXMgcGF0Y2ggaXMgbmVjZXNzYXJ5IGJlY2F1c2UgZXZlbiBpZiBh
IGdydWIuY2ZnIGNoZWNrcyB3aGV0aGVyIG9yIG5vdAphIG1vZHVsZSB3YXMgc3VjY2Vzc2Z1bGx5
IGRvd25sb2FkZWQsIGl0IGlzIGZ1dGlsZSB0byByZXRyeSBhIGZhaWxlZApkb3dubG9hZCBhcyB0
aGUgY29ycnVwdGVkIG1vZHVsZSB3aWxsIGJlIGZvcndhcmRlZCBlaXRoZXIgd2F5LgoKUmV2aWV3
ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Ci0tLQogZ3J1Yi1j
b3JlL2xvYWRlci9tdWx0aWJvb3QuYyB8IDEwICsrLS0tLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCAy
IGluc2VydGlvbnMoKyksIDggZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xv
YWRlci9tdWx0aWJvb3QuYyBiL2dydWItY29yZS9sb2FkZXIvbXVsdGlib290LmMKaW5kZXggOTRi
ZTUxMmM0Li4zNmIyN2E5MDYgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9sb2FkZXIvbXVsdGlib290
LmMKKysrIGIvZ3J1Yi1jb3JlL2xvYWRlci9tdWx0aWJvb3QuYwpAQCAtNDIwLDEzICs0MjAsNiBA
QCBncnViX2NtZF9tb2R1bGUgKGdydWJfY29tbWFuZF90IGNtZCBfX2F0dHJpYnV0ZV9fICgodW51
c2VkKSksCiAgICAgICB0YXJnZXQgPSAwOwogICAgIH0KIAotICBlcnIgPSBHUlVCX01VTFRJQk9P
VCAoYWRkX21vZHVsZSkgKHRhcmdldCwgc2l6ZSwgYXJnYyAtIDEsIGFyZ3YgKyAxKTsKLSAgaWYg
KGVycikKLSAgICB7Ci0gICAgICBncnViX2ZpbGVfY2xvc2UgKGZpbGUpOwotICAgICAgcmV0dXJu
IGVycjsKLSAgICB9Ci0KICAgaWYgKHNpemUgJiYgZ3J1Yl9maWxlX3JlYWQgKGZpbGUsIG1vZHVs
ZSwgc2l6ZSkgIT0gc2l6ZSkKICAgICB7CiAgICAgICBncnViX2ZpbGVfY2xvc2UgKGZpbGUpOwpA
QCAtNDM3LDcgKzQzMCw4IEBAIGdydWJfY21kX21vZHVsZSAoZ3J1Yl9jb21tYW5kX3QgY21kIF9f
YXR0cmlidXRlX18gKCh1bnVzZWQpKSwKICAgICB9CiAKICAgZ3J1Yl9maWxlX2Nsb3NlIChmaWxl
KTsKLSAgcmV0dXJuIEdSVUJfRVJSX05PTkU7CisKKyAgcmV0dXJuIEdSVUJfTVVMVElCT09UIChh
ZGRfbW9kdWxlKSAodGFyZ2V0LCBzaXplLCBhcmdjIC0gMSwgYXJndiArIDEpOwogfQogCiBzdGF0
aWMgZ3J1Yl9jb21tYW5kX3QgY21kX211bHRpYm9vdCwgY21kX21vZHVsZTsKLS0gCjIuNDYuMQoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
