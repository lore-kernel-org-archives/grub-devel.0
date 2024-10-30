Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D02CAD6B6B7
	for <grub-devel@archiver.kernel.org>; Wed, 30 Oct 2024 17:13:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t6CFr-0007wJ-AN; Wed, 30 Oct 2024 13:13:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <valentin.gehrke@kernkonzept.com>)
 id 1t6CFn-0007w7-19
 for grub-devel@gnu.org; Wed, 30 Oct 2024 13:13:07 -0400
Received: from serv1.kernkonzept.com ([2a01:4f8:1c1c:b490::2]
 helo=mx.kernkonzept.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <valentin.gehrke@kernkonzept.com>)
 id 1t6CFl-0001WA-7X
 for grub-devel@gnu.org; Wed, 30 Oct 2024 13:13:06 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=kernkonzept.com; s=mx1; h=Content-Transfer-Encoding:MIME-Version:References
 :In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
 Content-ID:Content-Description;
 bh=0m+3pXe3m1Bg90KD6YYseXNytWVtOAK0Im7eQoyIQ98=; b=GeS4bIYMtq5FpPDVMyaq8NbPga
 AmLuzxliSSFsBsgaWH6e2N6abL3MSTUbWTsMoPjzqCDZIdaucfquIeK1RZSe8k/EIoadf16lmMUiX
 LW3iHDIAUhd//ki2rD00STUQdl8wNGlbJwVW7vXNYNcy5JcnLjSCEhyosc2rKTB2nDhG01TtRnevV
 eXbeFpI1Hpd7fSl5HJEYzQf+pGliIrGCUhc2aSysim3YryLNQ+phJltKbgw8DVrEkwewKtNcWyQGH
 tEn7IyMNxOR4a9BU+AZljWYP04BxOvqWFZ61/saMeONbKAI8T7FJ+jslKRnoXPTcfqSMoAWMPhqkY
 /U2uhM9A==;
Received: from ipb21ac29f.dynamic.kabel-deutschland.de ([178.26.194.159]
 helo=Devinator.dd1.int.kernkonzept.com)
 by mx.kernkonzept.com with esmtpsa
 (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim 4.96)
 id 1t6CFi-002RfE-17; Wed, 30 Oct 2024 18:13:02 +0100
From: Valentin Gehrke <valentin.gehrke@kernkonzept.com>
To: dkiper@net-space.pl
Cc: grub-devel@gnu.org, Valentin Gehrke <valentin.gehrke@kernkonzept.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH] loader/multiboot: do not add modules before successful
 download
Date: Wed, 30 Oct 2024 18:12:56 +0100
Message-ID: <20241030171259.2266486-1-valentin.gehrke@kernkonzept.com>
X-Mailer: git-send-email 2.46.1
In-Reply-To: <ZyJoC5WLe+vhuUzs@tomti.i.net-space.pl>
References: <ZyJoC5WLe+vhuUzs@tomti.i.net-space.pl>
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
aGUgY29ycnVwdGVkIG1vZHVsZSB3aWxsIGJlIGZvcndhcmRlZCBlaXRoZXIgd2F5LgoKU2lnbmVk
LW9mZi1ieTogVmFsZW50aW4gR2VocmtlIDx2YWxlbnRpbi5nZWhya2VAa2VybmtvbnplcHQuY29t
PgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KLS0t
CiBncnViLWNvcmUvbG9hZGVyL211bHRpYm9vdC5jIHwgMTAgKystLS0tLS0tLQogMSBmaWxlIGNo
YW5nZWQsIDIgaW5zZXJ0aW9ucygrKSwgOCBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnVi
LWNvcmUvbG9hZGVyL211bHRpYm9vdC5jIGIvZ3J1Yi1jb3JlL2xvYWRlci9tdWx0aWJvb3QuYwpp
bmRleCA5NGJlNTEyYzQuLjM2YjI3YTkwNiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2xvYWRlci9t
dWx0aWJvb3QuYworKysgYi9ncnViLWNvcmUvbG9hZGVyL211bHRpYm9vdC5jCkBAIC00MjAsMTMg
KzQyMCw2IEBAIGdydWJfY21kX21vZHVsZSAoZ3J1Yl9jb21tYW5kX3QgY21kIF9fYXR0cmlidXRl
X18gKCh1bnVzZWQpKSwKICAgICAgIHRhcmdldCA9IDA7CiAgICAgfQogCi0gIGVyciA9IEdSVUJf
TVVMVElCT09UIChhZGRfbW9kdWxlKSAodGFyZ2V0LCBzaXplLCBhcmdjIC0gMSwgYXJndiArIDEp
OwotICBpZiAoZXJyKQotICAgIHsKLSAgICAgIGdydWJfZmlsZV9jbG9zZSAoZmlsZSk7Ci0gICAg
ICByZXR1cm4gZXJyOwotICAgIH0KLQogICBpZiAoc2l6ZSAmJiBncnViX2ZpbGVfcmVhZCAoZmls
ZSwgbW9kdWxlLCBzaXplKSAhPSBzaXplKQogICAgIHsKICAgICAgIGdydWJfZmlsZV9jbG9zZSAo
ZmlsZSk7CkBAIC00MzcsNyArNDMwLDggQEAgZ3J1Yl9jbWRfbW9kdWxlIChncnViX2NvbW1hbmRf
dCBjbWQgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpLAogICAgIH0KIAogICBncnViX2ZpbGVfY2xv
c2UgKGZpbGUpOwotICByZXR1cm4gR1JVQl9FUlJfTk9ORTsKKworICByZXR1cm4gR1JVQl9NVUxU
SUJPT1QgKGFkZF9tb2R1bGUpICh0YXJnZXQsIHNpemUsIGFyZ2MgLSAxLCBhcmd2ICsgMSk7CiB9
CiAKIHN0YXRpYyBncnViX2NvbW1hbmRfdCBjbWRfbXVsdGlib290LCBjbWRfbW9kdWxlOwotLSAK
Mi40Ni4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
