Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9BEEFD6DDED
	for <grub-devel@archiver.kernel.org>; Fri, 15 Nov 2024 10:15:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tBtMa-0006lv-0x; Fri, 15 Nov 2024 05:15:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <cyan@cyano.uk>) id 1tBtMY-0006in-Ff
 for grub-devel@gnu.org; Fri, 15 Nov 2024 05:15:38 -0500
Received: from jupiter.guys.cyano.uk ([45.63.120.176])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <cyan@cyano.uk>) id 1tBtMV-0003Rq-Pl
 for grub-devel@gnu.org; Fri, 15 Nov 2024 05:15:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cyano.uk; s=dkim;
 t=1731665729;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=/znitBmyDFusr15wIKuh+aZnrOj0G3HLNAMcMXEwP1Y=;
 b=idf1gDdwuG2L6xYamTtBvF+KgHxTouA6X1TFPbQ+JH2PXd9BogsP8fAnThO/OkJnTRZw5y
 UoiduvZkKGnCFIlflHPqOqWOw6jfgGCpIa31LCz3VheXenlOyjd3n2EfeXi9BmIa5fjTNK
 7O1jLnfRHANVHTc7mG+bdCUR43GQTvvRaNVpczOjjTdymQmrrsRC7gmT6rZba+yq/k/NEl
 IY2onAotkAPXe+U/b1zJwco5SGDfqWGIERaMcmLlGtTgttYmbn1mrcb95/uGve4xLFEfB6
 T4znPfB9rLLcGUWvD+EK4vPEuawsZ267qQLIPOzU7ZhUIE5ACWUJcaEwVX8Wgg==
Authentication-Results: jupiter.guys.cyano.uk;
 auth=pass smtp.mailfrom=cyan@cyano.uk
To: grub-devel@gnu.org
Subject: [PATCH] templates: make UEFI fwsetup menu entry label translatable
Date: Fri, 15 Nov 2024 18:14:29 +0800
Message-ID: <20241115101429.3288883-1-cyan@cyano.uk>
MIME-Version: 1.0
X-Spamd-Bar: +
Received-SPF: pass client-ip=45.63.120.176; envelope-from=cyan@cyano.uk;
 helo=jupiter.guys.cyano.uk
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Xinhui Yang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Xinhui Yang <cyan@cyano.uk>, Mingcong Bai <jeffbai@aosc.io>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

V2hlbiB0aGUgIlVFRkkgRmlybXdhcmUgU2V0dGluZ3MiIGVudHJpZXMgd2FzIGFkZGVkIGluIGNv
bW1pdCA0NmQ3NmY4ZmUKInRlbXBsYXRlczogT3V0cHV0IGEgbWVudSBlbnRyeSBmb3IgZmlybXdh
cmUgc2V0dXAgb24gVUVGSSBGYXN0Qm9vdApzeXN0ZW1zLCIgaXQgd2FzIG5vdCBtYXJrZWQgd2l0
aCBHZXR0ZXh0IGlkZW50aWZpZXJzLiBNYXJrIHRoaXMKc3RyaW5nIGZvciBsb2NhbGl6YXRpb24u
CgpTaWduZWQtb2ZmLWJ5OiBYaW5odWkgWWFuZyA8Y3lhbkBjeWFuby51az4KU2lnbmVkLW9mZi1i
eTogTWluZ2NvbmcgQmFpIDxqZWZmYmFpQGFvc2MuaW8+Ci0tLQogdXRpbC9ncnViLmQvMzBfdWVm
aS1maXJtd2FyZS5pbiB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBk
ZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi5kLzMwX3VlZmktZmlybXdhcmUuaW4g
Yi91dGlsL2dydWIuZC8zMF91ZWZpLWZpcm13YXJlLmluCmluZGV4IDFjMjM2NWRkYi4uOWNiZWFj
NmNjIDEwMDY0NAotLS0gYS91dGlsL2dydWIuZC8zMF91ZWZpLWZpcm13YXJlLmluCisrKyBiL3V0
aWwvZ3J1Yi5kLzMwX3VlZmktZmlybXdhcmUuaW4KQEAgLTI2LDcgKzI2LDcgQEAgZXhwb3J0IFRF
WFRET01BSU5ESVI9IkBsb2NhbGVkaXJAIgogCiAuICIkcGtnZGF0YWRpci9ncnViLW1rY29uZmln
X2xpYiIKIAotTEFCRUw9IlVFRkkgRmlybXdhcmUgU2V0dGluZ3MiCitMQUJFTD0kKGdldHRleHRf
cHJpbnRmICJVRUZJIEZpcm13YXJlIFNldHRpbmdzIikKIAogZ2V0dGV4dF9wcmludGYgIkFkZGlu
ZyBib290IG1lbnUgZW50cnkgZm9yIFVFRkkgRmlybXdhcmUgU2V0dGluZ3MgLi4uXG4iID4mMgog
Ci0tIAoyLjQ3LjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
