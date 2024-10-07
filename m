Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 16E2ECFB451
	for <grub-devel@archiver.kernel.org>; Mon,  7 Oct 2024 18:20:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sxsKZ-00063D-CU; Mon, 07 Oct 2024 14:19:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1sxsJT-0005VB-FP
 for grub-devel@gnu.org; Mon, 07 Oct 2024 14:18:32 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1sxsJR-0003bs-AB
 for grub-devel@gnu.org; Mon, 07 Oct 2024 14:18:31 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1728325108;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=qOqxUwAAzC2Mba9mIV4kydZo/QRUeMyiznRWdBRdQlo=;
 b=gtkRuqe0hjm/VZ9ThVxgBV2pIXXDSHaX/qTFNcI2CWvw8D1HJ30Dc1FdTz3KPitAC4qoIB
 EVajLwjBxw2tT90KQa9PQUO560Lwlf0XBsYPxszuztjsGKC5/leL/Cn9obyNUS9QDC+iyf
 d3d8QR4ORycFp3k2zJ+DcxP4X4p2E2c=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-107-bEpioxezM5uZED__CbrV8Q-1; Mon,
 07 Oct 2024 14:18:27 -0400
X-MC-Unique: bEpioxezM5uZED__CbrV8Q-1
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 194631933189
 for <grub-devel@gnu.org>; Mon,  7 Oct 2024 18:18:26 +0000 (UTC)
Received: from localhost.localdomain (unknown [10.2.16.252])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 7B7AA30001A2
 for <grub-devel@gnu.org>; Mon,  7 Oct 2024 18:18:25 +0000 (UTC)
From: Leo Sandoval <lsandova@redhat.com>
To: grub-devel@gnu.org
Subject: [PATCH v2 10/17] 10_linux.in: Add devicetree loading
Date: Mon,  7 Oct 2024 12:18:01 -0600
Message-ID: <20241007181808.1407978-11-lsandova@redhat.com>
In-Reply-To: <20241007181808.1407978-1-lsandova@redhat.com>
References: <20241007181808.1407978-1-lsandova@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.153,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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

RnJvbTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgoKU2lnbmVkLW9mZi1ieTogUGV0
ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgoKU3dpdGNoIHRvIHVzZSBBUE0gTXVzdGFuZyBk
ZXZpY2UgdHJlZSwgZm9yIGhhcmR3YXJlIHRlc3RpbmcuCgpTaWduZWQtb2ZmLWJ5OiBEYXZpZCBB
LiBNYXJsaW4gPGQubWFybGluQHJlZGhhdC5jb20+CgpVc2UgdGhlIGRlZmF1bHQgZGV2aWNlIHRy
ZWUgZnJvbSB0aGUgZ3J1YiBkZWZhdWx0IGZpbGUKCmluc3RlYWQgb2YgaGFyZGNvZGluZyBhIHZh
bHVlLgoKU2lnbmVkLW9mZi1ieTogRGF2aWQgQS4gTWFybGluIDxkbWFybGluQHJlZGhhdC5jb20+
Ci0tLQogdXRpbC9ncnViLW1rY29uZmlnLmluICAgfCAgMyArKy0KIHV0aWwvZ3J1Yi5kLzEwX2xp
bnV4LmluIHwgMTUgKysrKysrKysrKysrKysrCiAyIGZpbGVzIGNoYW5nZWQsIDE3IGluc2VydGlv
bnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS91dGlsL2dydWItbWtjb25maWcuaW4g
Yi91dGlsL2dydWItbWtjb25maWcuaW4KaW5kZXggMzJjNDgwZGFlLi5kMWJmNDk4M2IgMTAwNjQ0
Ci0tLSBhL3V0aWwvZ3J1Yi1ta2NvbmZpZy5pbgorKysgYi91dGlsL2dydWItbWtjb25maWcuaW4K
QEAgLTI1NSw3ICsyNTUsOCBAQCBleHBvcnQgR1JVQl9ERUZBVUxUIFwKICAgR1JVQl9FTkFCTEVf
Q1JZUFRPRElTSyBcCiAgIEdSVUJfQkFEUkFNIFwKICAgR1JVQl9PU19QUk9CRVJfU0tJUF9MSVNU
IFwKLSAgR1JVQl9ESVNBQkxFX1NVQk1FTlUKKyAgR1JVQl9ESVNBQkxFX1NVQk1FTlUgXAorICBH
UlVCX0RFRkFVTFRfRFRCCiAKIGlmIHRlc3QgIngke2dydWJfY2ZnfSIgIT0gIngiOyB0aGVuCiAg
IHJtIC1mICIke2dydWJfY2ZnfS5uZXciCmRpZmYgLS1naXQgYS91dGlsL2dydWIuZC8xMF9saW51
eC5pbiBiL3V0aWwvZ3J1Yi5kLzEwX2xpbnV4LmluCmluZGV4IGNjMzkzYmU3ZS4uMDBkNGIyMjBj
IDEwMDY0NAotLS0gYS91dGlsL2dydWIuZC8xMF9saW51eC5pbgorKysgYi91dGlsL2dydWIuZC8x
MF9saW51eC5pbgpAQCAtMTU1LDYgKzE1NSwxMyBAQCBFT0YKICAgICBzZWQgInMvXi8kc3VibWVu
dV9pbmRlbnRhdGlvbi8iIDw8IEVPRgogCWVjaG8JJyQoZWNobyAiJG1lc3NhZ2UiIHwgZ3J1Yl9x
dW90ZSknCiAJaW5pdHJkCSQoZWNobyAkaW5pdHJkX3BhdGgpCitFT0YKKyAgZmkKKyAgaWYgdGVz
dCAtbiAiJHtmZHR9IiA7IHRoZW4KKyAgICBtZXNzYWdlPSIkKGdldHRleHRfcHJpbnRmICJMb2Fk
aW5nIGZkdCAuLi4iKSIKKyAgICBzZWQgInMvXi8kc3VibWVudV9pbmRlbnRhdGlvbi8iIDw8IEVP
RgorCWVjaG8JJyQoZWNobyAiJG1lc3NhZ2UiIHwgZ3J1Yl9xdW90ZSknCisJZGV2aWNldHJlZQkk
e3JlbF9kaXJuYW1lfS8ke2ZkdH0KIEVPRgogICBmaQogICBzZWQgInMvXi8kc3VibWVudV9pbmRl
bnRhdGlvbi8iIDw8IEVPRgpAQCAtMjUwLDYgKzI1NywxNCBAQCBmb3IgbGludXggaW4gJHtyZXZl
cnNlX3NvcnRlZF9saXN0fTsgZG8KICAgICBnZXR0ZXh0X3ByaW50ZiAiRm91bmQgaW5pdHJkIGlt
YWdlOiAlc1xuIiAiJChlY2hvICRpbml0cmRfZGlzcGxheSkiID4mMgogICBmaQogCisgIGZkdD0K
KyAgZm9yIGkgaW4gImR0Yi0ke3ZlcnNpb259IiAiZHRiLSR7YWx0X3ZlcnNpb259IjsgZG8KKyAg
ICBpZiB0ZXN0IC1mICIke2Rpcm5hbWV9LyR7aX0vJHtHUlVCX0RFRkFVTFRfRFRCfSIgOyB0aGVu
CisgICAgICBmZHQ9IiR7aX0vJHtHUlVCX0RFRkFVTFRfRFRCfSIKKyAgICAgIGJyZWFrCisgICAg
ZmkKKyAgZG9uZQorCiAgIGNvbmZpZz0KICAgZm9yIGkgaW4gIiR7ZGlybmFtZX0vY29uZmlnLSR7
dmVyc2lvbn0iICIke2Rpcm5hbWV9L2NvbmZpZy0ke2FsdF92ZXJzaW9ufSIgIi9ldGMva2VybmVs
cy9rZXJuZWwtY29uZmlnLSR7dmVyc2lvbn0iIDsgZG8KICAgICBpZiB0ZXN0IC1lICIke2l9IiA7
IHRoZW4KLS0gCjIuNDYuMgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRw
czovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
