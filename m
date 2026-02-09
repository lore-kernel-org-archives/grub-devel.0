Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DE733E94605
	for <grub-devel@archiver.kernel.org>; Mon,  9 Feb 2026 21:12:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vpYXg-0002r3-QH; Mon, 09 Feb 2026 16:11:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <1fa1f02b0e0cfb4c3b04b59936c77c07c20a0a89@kylie.crudebyte.com>)
 id 1vpX1U-0000nC-RR
 for grub-devel@gnu.org; Mon, 09 Feb 2026 14:34:16 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <1fa1f02b0e0cfb4c3b04b59936c77c07c20a0a89@kylie.crudebyte.com>)
 id 1vpX1R-0004KL-Tk
 for grub-devel@gnu.org; Mon, 09 Feb 2026 14:34:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Message-Id:To:Subject:Date:From:Content-Type:
 Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Cc:Content-ID:
 Content-Description; bh=5PrSi3Vr1gTOuImkXNX/zbyjF7bX58HsjK8244g16o0=; b=foY85
 EWhydVc7HdjyUCNMCdUqzdACl9eoPpdq2loaKdx4Rp1ktOJLyKlGajukoWcrgxmypDz1nJBps6LMF
 j602zWcbIumwbN1ffEMkbynaEv3pRGhPRrrlcHM0hg9ERzsrlwssMYcsfvhFewXfJl5I7DJdkt8iC
 j1lMDh3o3BHCNwEWzF/oXZIf1YYbdiJJfqUKtrquEqZHB24VBW6XtHa1qwtMvmEeqBMgVik6R7fJ/
 qaW+YqZ76ISypHzHW9XkGTDe+BBzBKsLK3fc9LtzZVOKNgVADFtBThje7wmImW+dbI5UlnVd7q1w+
 AFasftSBIoZSAisr0B2IpDrBUfRLHkzzWKB63HAWn/mIR+6AxqJeGEq1wyRK5fActzauz7Aeb29+B
 QwtaJ91F35KsRe0OxYS9hZkiitduJhGptF9LjRyQNp6Ee8sH+SAEK//2BK1ftdTLiAKAFjHkd8JjR
 eSr6QWd83msMViEhEumNlaWAouZy8vHzTJTSS1MJ/lvkS8fkTJE+CHf6sAZg7zHaQrSCucunO5VHn
 7DCIKC9emKF9V2Ots0eWfVNHrxJgQ+b2rzXkrN4CmPn12M2dYR4Cgsh5373ETPhl7LhF0CyG+UNdL
 YX4AKXe/Z8clS5ouRoO2J15C0zLZsfkAfKRPABYl4A24qof/gDTosVk+hmFfCY=;
Date: Mon, 9 Feb 2026 19:56:00 +0100
Subject: [PATCH] zfs: fix root dataset detection on encrypted pools
To: grub-devel@gnu.org
Message-Id: <E1vpWhC-001CMr-4m@kylie.crudebyte.com>
Received-SPF: pass client-ip=5.189.157.229;
 envelope-from=1fa1f02b0e0cfb4c3b04b59936c77c07c20a0a89@kylie.crudebyte.com;
 helo=kylie.crudebyte.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 09 Feb 2026 16:11:35 -0500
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
From: Christian Schoenebeck via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Christian Schoenebeck <linux_oss@crudebyte.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Z3J1Yi1wcm9iZSBmYWlscyBvbiBlbmNyeXB0ZWQgemZzIHBvb2xzLCBjYXVzaW5nICRycG9vbCB2
YXJpYWJsZQp0byBiZSBlbXB0eS4gVGhlcmVmb3JlIGNoZWNrIHZhcmlhYmxlcyAkcnBvb2wgYW5k
ICRib290ZnMgdG8KYmUgYm90aCBub24tZW1wdHkgc3RyaW5ncyBiZWZvcmUgYXNzZW1ibGluZyBM
SU5VWF9ST09UX0RFVklDRS4KCklmIG9uZSBvZiB0aGUgdHdvIHZhcmlhYmxlcyBpcyBlbXB0eSwg
dXNlICJ6ZnMgbGlzdCIgYXMgZmFsbGJhY2sKZm9yIGRldGVjdGluZyB0aGUgemZzIHJvb3QgZGF0
YXNldCBpbnN0ZWFkLgoKU2lnbmVkLW9mZi1ieTogQ2hyaXN0aWFuIFNjaG9lbmViZWNrIDxsaW51
eF9vc3NAY3J1ZGVieXRlLmNvbT4KLS0tCiB1dGlsL2dydWIuZC8xMF9saW51eC5pbiB8IDggKysr
KysrKy0KIDEgZmlsZSBjaGFuZ2VkLCA3IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRp
ZmYgLS1naXQgYS91dGlsL2dydWIuZC8xMF9saW51eC5pbiBiL3V0aWwvZ3J1Yi5kLzEwX2xpbnV4
LmluCmluZGV4IDA3NjQ5Y2QzYi4uYWNiZDJhYjY0IDEwMDY0NAotLS0gYS91dGlsL2dydWIuZC8x
MF9saW51eC5pbgorKysgYi91dGlsL2dydWIuZC8xMF9saW51eC5pbgpAQCAtNzUsNyArNzUsMTMg
QEAgY2FzZSB4IiRHUlVCX0ZTIiBpbgogICAgIHh6ZnMpCiAJcnBvb2w9YCR7Z3J1Yl9wcm9iZX0g
LS1kZXZpY2UgJHtHUlVCX0RFVklDRX0gLS10YXJnZXQ9ZnNfbGFiZWwgMj4vZGV2L251bGwgfHwg
emRiIC1sICR7R1JVQl9ERVZJQ0V9IHwgYXdrIC1GIFwnICcvIG5hbWUvIHsgcHJpbnQgJDIgfSdg
CiAJYm9vdGZzPSJgbWFrZV9zeXN0ZW1fcGF0aF9yZWxhdGl2ZV90b19pdHNfcm9vdCAvIHwgc2Vk
IC1lICJzLEAkLCwiYCIKLQlMSU5VWF9ST09UX0RFVklDRT0iWkZTPSR7cnBvb2x9JHtib290ZnMl
L30iCisJIyBncnViLXByb2JlIGZhaWxzIG9uIGVuY3J5cHRlZCB6ZnMgcG9vbHMsIHVzZSB6ZnMg
bGlzdCBhcyBmYWxsYmFjaworCWlmIFsgLW4gIiRycG9vbCIgXSAmJiBbIC1uICIkYm9vdGZzIiBd
OyB0aGVuCisJICAgIExJTlVYX1JPT1RfREVWSUNFPSJaRlM9JHtycG9vbH0ke2Jvb3RmcyUvfSIK
KwllbHNlCisJICAgIHJvb3RfZGF0YXNldD1gemZzIGxpc3QgLUhvIG1vdW50cG9pbnQsbmFtZSB8
IGdyZXAgJ14vW1s6c3BhY2U6XV0nIHwgdGFpbCAtbjEgfCBjdXQgLWYgMiAyPi9kZXYvbnVsbCB8
fCB0cnVlYAorCSAgICBMSU5VWF9ST09UX0RFVklDRT0iWkZTPSR7cm9vdF9kYXRhc2V0fSIKKwlm
aQogCTs7CiBlc2FjCiAKLS0gCjIuNDcuMwoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
