Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8AB26CFB451
	for <grub-devel@archiver.kernel.org>; Mon,  7 Oct 2024 18:19:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sxsJo-0005ZB-Gc; Mon, 07 Oct 2024 14:18:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1sxsJS-0005V9-UG
 for grub-devel@gnu.org; Mon, 07 Oct 2024 14:18:31 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1sxsJR-0003bp-2E
 for grub-devel@gnu.org; Mon, 07 Oct 2024 14:18:30 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1728325108;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=fe9medF9Xr8Hw+BBIdAcTRo0ffnQhgGPIQLTmztxZQc=;
 b=fodqINjYu2FHZ0YhiO2oZZk9YOLlXBh3KKs3qkWoBt23o5nOf1Ot2KJNyxLaZbBdVatXD/
 9+3aiwvnWQD0EMIuzWsbIRr7J0r+3R+8KQB+m0HfjUGN3dpO1WABo4wBR/4/O5avXi8pFH
 QULUg9cCqQ6w34glLqK5WsGRruMCVP0=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-551-rHTBIuUbM8qtD16APe4yJQ-1; Mon,
 07 Oct 2024 14:18:25 -0400
X-MC-Unique: rHTBIuUbM8qtD16APe4yJQ-1
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 272631933188
 for <grub-devel@gnu.org>; Mon,  7 Oct 2024 18:18:24 +0000 (UTC)
Received: from localhost.localdomain (unknown [10.2.16.252])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 6BC24300018D
 for <grub-devel@gnu.org>; Mon,  7 Oct 2024 18:18:23 +0000 (UTC)
From: Leo Sandoval <lsandova@redhat.com>
To: grub-devel@gnu.org
Subject: [PATCH v2 08/17] normal: Add fw_path variable (revised)
Date: Mon,  7 Oct 2024 12:17:59 -0600
Message-ID: <20241007181808.1407978-9-lsandova@redhat.com>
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

RnJvbTogUGF1bG8gRmxhYmlhbm8gU21vcmlnbyA8cGZzbW9yaWdvQGJyLmlibS5jb20+CgpUaGlz
IHBhdGNoIG1ha2VzIGdydWIgbG9vayBmb3IgaXRzIGNvbmZpZyBmaWxlIG9uIGVmaSB3aGVyZSB0
aGUgYXBwIHdhcwpmb3VuZC4gSXQgd2FzIG9yaWdpbmFsbHkgd3JpdHRlbiBieSBNYXR0aGV3IEdh
cnJldHQsIGFuZCBhZGFwdGVkIHRvIGZpeCB0aGUKIk5vIG1vZHVsZXMgYXJlIGxvYWRlZCBvbiBn
cnViMiBuZXR3b3JrIGJvb3QiIGlzc3VlOgoKaHR0cHM6Ly9idWd6aWxsYS5yZWRoYXQuY29tL3No
b3dfYnVnLmNnaT9pZD04NTc5MzYKClNpZ25lZC1vZmYtYnk6IFBhdWxvIEZsYWJpYW5vIFNtb3Jp
Z28gPHBmc21vcmlnb0Bici5pYm0uY29tPgpTaWduZWQtb2ZmLWJ5OiBSb2JiaWUgSGFyd29vZCA8
cmhhcndvb2RAcmVkaGF0LmNvbT4KLS0tCiBncnViLWNvcmUva2Vybi9tYWluLmMgICB8IDEzICsr
KysrKy0tLS0tLS0KIGdydWItY29yZS9ub3JtYWwvbWFpbi5jIHwgMjUgKysrKysrKysrKysrKysr
KysrKysrKysrLQogMiBmaWxlcyBjaGFuZ2VkLCAzMCBpbnNlcnRpb25zKCspLCA4IGRlbGV0aW9u
cygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL21haW4uYyBiL2dydWItY29yZS9rZXJu
L21haW4uYwppbmRleCA3MzFjMDdjMjkuLjQ2M2RhZmRiYSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3Jl
L2tlcm4vbWFpbi5jCisrKyBiL2dydWItY29yZS9rZXJuL21haW4uYwpAQCAtMTI4LDE2ICsxMjgs
MTUgQEAgZ3J1Yl9zZXRfcHJlZml4X2FuZF9yb290ICh2b2lkKQogCiAgIGdydWJfbWFjaGluZV9n
ZXRfYm9vdGxvY2F0aW9uICgmZndkZXZpY2UsICZmd3BhdGgpOwogCi0gIGlmIChmd2RldmljZSkK
KyAgaWYgKGZ3ZGV2aWNlICYmIGZ3cGF0aCkKICAgICB7Ci0gICAgICBjaGFyICpjbWRwYXRoOwor
ICAgICAgY2hhciAqZndfcGF0aDsKIAotICAgICAgY21kcGF0aCA9IGdydWJfeGFzcHJpbnRmICgi
KCVzKSVzIiwgZndkZXZpY2UsIGZ3cGF0aCA/IDogIiIpOwotICAgICAgaWYgKGNtZHBhdGgpCisg
ICAgICBmd19wYXRoID0gZ3J1Yl94YXNwcmludGYgKCIoJXMpLyVzIiwgZndkZXZpY2UsIGZ3cGF0
aCk7CisgICAgICBpZiAoZndfcGF0aCkKIAl7Ci0JICBncnViX2Vudl9zZXQgKCJjbWRwYXRoIiwg
Y21kcGF0aCk7Ci0JICBncnViX2Vudl9leHBvcnQgKCJjbWRwYXRoIik7Ci0JICBncnViX2ZyZWUg
KGNtZHBhdGgpOworCSAgZ3J1Yl9lbnZfc2V0ICgiZndfcGF0aCIsIGZ3X3BhdGgpOworCSAgZ3J1
Yl9mcmVlIChmd19wYXRoKTsKIAl9CiAgICAgfQogCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbm9y
bWFsL21haW4uYyBiL2dydWItY29yZS9ub3JtYWwvbWFpbi5jCmluZGV4IGQzZjUzZDkzZC4uMDhm
NDhjNzFkIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbm9ybWFsL21haW4uYworKysgYi9ncnViLWNv
cmUvbm9ybWFsL21haW4uYwpAQCAtMzM5LDcgKzMzOSwzMCBAQCBncnViX2NtZF9ub3JtYWwgKHN0
cnVjdCBncnViX2NvbW1hbmQgKmNtZCBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSksCiAgICAgICAv
KiBHdWVzcyB0aGUgY29uZmlnIGZpbGVuYW1lLiBJdCBpcyBuZWNlc3NhcnkgdG8gbWFrZSBDT05G
SUcgc3RhdGljLAogCSBzbyB0aGF0IGl0IHdvbid0IGdldCBicm9rZW4gYnkgbG9uZ2ptcC4gICov
CiAgICAgICBjaGFyICpjb25maWc7Ci0gICAgICBjb25zdCBjaGFyICpwcmVmaXg7CisgICAgICBj
b25zdCBjaGFyICpwcmVmaXgsICpmd19wYXRoOworCisgICAgICBmd19wYXRoID0gZ3J1Yl9lbnZf
Z2V0ICgiZndfcGF0aCIpOworICAgICAgaWYgKGZ3X3BhdGgpCisJeworCSAgY29uZmlnID0gZ3J1
Yl94YXNwcmludGYgKCIlcy9ncnViLmNmZyIsIGZ3X3BhdGgpOworCSAgaWYgKGNvbmZpZykKKwkg
ICAgeworCSAgICAgIGdydWJfZmlsZV90IGZpbGU7CisKKwkgICAgICBmaWxlID0gZ3J1Yl9maWxl
X29wZW4gKGNvbmZpZywgR1JVQl9GSUxFX1RZUEVfQ09ORklHKTsKKwkgICAgICBpZiAoZmlsZSkK
KwkJeworCQkgIGdydWJfZmlsZV9jbG9zZSAoZmlsZSk7CisJCSAgZ3J1Yl9lbnRlcl9ub3JtYWxf
bW9kZSAoY29uZmlnKTsKKwkJfQorICAgICAgICAgICAgICBlbHNlCisgICAgICAgICAgICAgICAg
eworICAgICAgICAgICAgICAgICAgLyogIElnbm9yZSBhbGwgZXJyb3JzLiAgKi8KKyAgICAgICAg
ICAgICAgICAgIGdydWJfZXJybm8gPSAwOworICAgICAgICAgICAgICAgIH0KKwkgICAgICBncnVi
X2ZyZWUgKGNvbmZpZyk7CisJICAgIH0KKwl9CiAKICAgICAgIHByZWZpeCA9IGdydWJfZW52X2dl
dCAoInByZWZpeCIpOwogICAgICAgaWYgKHByZWZpeCkKLS0gCjIuNDYuMgoKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
