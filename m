Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 779A8D767FB
	for <grub-devel@archiver.kernel.org>; Thu, 31 Oct 2024 19:43:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t6b4o-0006m9-RZ; Thu, 31 Oct 2024 15:43:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1t6b4W-0006PJ-PR
 for grub-devel@gnu.org; Thu, 31 Oct 2024 15:43:09 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1t6b4V-00036e-38
 for grub-devel@gnu.org; Thu, 31 Oct 2024 15:43:08 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1730403786;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=4OqzsAlRwxzpeA77Lgf2u/mh5pSJf2bxcg26VcPhCgw=;
 b=Q396V/a91zJSy449oybWzk8FbTwevEAJMKH6JN/Oyg6P6qi1y4EY22YVmcRN/esSrklD2D
 eEX2h9awvGaFVWdYOyOrZMZ1dBKX7JN2cZwWg/zz0hvSDm7W4Ij4rSRSzavs5UfCFoS/m1
 xgiZ3eYpK2lFiqIhVAAwKjTrAUAEMmU=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-274-9dpUuAtLOL-gZfqVaUk74A-1; Thu,
 31 Oct 2024 15:43:05 -0400
X-MC-Unique: 9dpUuAtLOL-gZfqVaUk74A-1
Received: from mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.40])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 45E6E1955EA6
 for <grub-devel@gnu.org>; Thu, 31 Oct 2024 19:43:04 +0000 (UTC)
Received: from lsandova-thinkpadp1gen5.rmtmx.csb (unknown [10.2.16.52])
 by mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 5270F1956054
 for <grub-devel@gnu.org>; Thu, 31 Oct 2024 19:43:03 +0000 (UTC)
From: Leo Sandoval <lsandova@redhat.com>
To: grub-devel@gnu.org
Subject: [PATCH v1 02/15] efi/init: Make efi machines load an env block from a
 variable
Date: Thu, 31 Oct 2024 13:42:45 -0600
Message-ID: <20241031194258.246417-3-lsandova@redhat.com>
In-Reply-To: <20241031194258.246417-1-lsandova@redhat.com>
References: <20241031194258.246417-1-lsandova@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.40
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -24
X-Spam_score: -2.5
X-Spam_bar: --
X-Spam_report: (-2.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.366,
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
ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgotLS0KIGdydWItY29yZS9NYWtlZmlsZS5jb3Jl
LmRlZiB8ICAxICsKIGdydWItY29yZS9rZXJuL2VmaS9pbml0LmMgICB8IDM0ICsrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysKIDIgZmlsZXMgY2hhbmdlZCwgMzUgaW5zZXJ0aW9ucygr
KQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZiBiL2dydWItY29yZS9N
YWtlZmlsZS5jb3JlLmRlZgppbmRleCAxNTcxNDIxZDcuLjBiZmZiZmVhOSAxMDA2NDQKLS0tIGEv
Z3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCisrKyBiL2dydWItY29yZS9NYWtlZmlsZS5jb3Jl
LmRlZgpAQCAtMjE5LDYgKzIxOSw3IEBAIGtlcm5lbCA9IHsKICAgZWZpID0ga2Vybi9lZmkvYWNw
aS5jOwogICBlZmkgPSBrZXJuL2VmaS9zYi5jOwogICBlZmkgPSBrZXJuL2xvY2tkb3duLmM7Cisg
IGVmaSA9IGxpYi9lbnZibGsuYzsKICAgaTM4Nl9jb3JlYm9vdCA9IGtlcm4vaTM4Ni9wYy9hY3Bp
LmM7CiAgIGkzODZfbXVsdGlib290ID0ga2Vybi9pMzg2L3BjL2FjcGkuYzsKICAgaTM4Nl9jb3Jl
Ym9vdCA9IGtlcm4vYWNwaS5jOwpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vZWZpL2luaXQu
YyBiL2dydWItY29yZS9rZXJuL2VmaS9pbml0LmMKaW5kZXggNmM1NGFmNmU3Li5iNTIwMTk3NGEg
MTAwNjQ0Ci0tLSBhL2dydWItY29yZS9rZXJuL2VmaS9pbml0LmMKKysrIGIvZ3J1Yi1jb3JlL2tl
cm4vZWZpL2luaXQuYwpAQCAtMjgsOCArMjgsMTEgQEAKICNpbmNsdWRlIDxncnViL2Vudi5oPgog
I2luY2x1ZGUgPGdydWIvbW0uaD4KICNpbmNsdWRlIDxncnViL2tlcm5lbC5oPgorCiAjaW5jbHVk
ZSA8Z3J1Yi9zdGFja19wcm90ZWN0b3IuaD4KIAorI2luY2x1ZGUgPGdydWIvbGliL2VudmJsay5o
PgorCiAjaWZkZWYgR1JVQl9TVEFDS19QUk9URUNUT1IKIAogc3RhdGljIGdydWJfZWZpX2NoYXIx
Nl90IHN0YWNrX2Noa19mYWlsX21zZ1tdID0KQEAgLTEwMyw2ICsxMDYsMzYgQEAgc3RhY2tfcHJv
dGVjdG9yX2luaXQgKHZvaWQpCiAKIGdydWJfYWRkcl90IGdydWJfbW9kYmFzZTsKIAorI2RlZmlu
ZSBHUlVCX0VGSV9HUlVCX1ZBUklBQkxFX0dVSUQgXAorICB7IDB4OTEzNzZhZmYsIDB4Y2JhNiwg
MHg0MmJlLCBcCisgICAgeyAweDk0LCAweDlkLCAweDA2LCAweGZkLCAweGU4LCAweDExLCAweDI4
LCAweGU4IH0gXAorICB9CisKKy8qIEhlbHBlciBmb3IgZ3J1Yl9lZmlfZW52X2luaXQgKi8KK3N0
YXRpYyBpbnQKK3NldF92YXIgKGNvbnN0IGNoYXIgKm5hbWUsIGNvbnN0IGNoYXIgKnZhbHVlLAor
CSB2b2lkICp3aGl0ZWxpc3QgX19hdHRyaWJ1dGVfXygoX191bnVzZWRfXykpKQoreworICBncnVi
X2Vudl9zZXQgKG5hbWUsIHZhbHVlKTsKKyAgcmV0dXJuIDA7Cit9CisKK3N0YXRpYyB2b2lkCitn
cnViX2VmaV9lbnZfaW5pdCAodm9pZCkKK3sKKyAgZ3J1Yl9ndWlkX3QgZWZpX2dydWJfZ3VpZCA9
IEdSVUJfRUZJX0dSVUJfVkFSSUFCTEVfR1VJRDsKKyAgc3RydWN0IGdydWJfZW52YmxrIGVudmJs
a19zID0geyBOVUxMLCAwIH07CisgIGdydWJfZW52YmxrX3QgZW52YmxrID0gJmVudmJsa19zOwor
CisgIGdydWJfZWZpX2dldF92YXJpYWJsZSAoIkdSVUJfRU5WIiwgJmVmaV9ncnViX2d1aWQsICZl
bnZibGtfcy5zaXplLAorICAgICAgICAgICAgICAgICAgICAgICAgICh2b2lkICoqKSAmZW52Ymxr
X3MuYnVmKTsKKyAgaWYgKCFlbnZibGtfcy5idWYgfHwgZW52YmxrX3Muc2l6ZSA8IDEpCisgICAg
cmV0dXJuOworCisgIGdydWJfZW52YmxrX2l0ZXJhdGUgKGVudmJsaywgTlVMTCwgc2V0X3Zhcik7
CisgIGdydWJfZnJlZSAoZW52YmxrX3MuYnVmKTsKK30KKwogX19hdHRyaWJ1dGVfXyAoKF9fb3B0
aW1pemVfXyAoIi1mbm8tc3RhY2stcHJvdGVjdG9yIikpKSB2b2lkCiBncnViX2VmaV9pbml0ICh2
b2lkKQogewpAQCAtMTI4LDYgKzE2MSw3IEBAIGdydWJfZWZpX2luaXQgKHZvaWQpCiAKICAgZ3J1
Yl9lZmlfc3lzdGVtX3RhYmxlLT5ib290X3NlcnZpY2VzLT5zZXRfd2F0Y2hkb2dfdGltZXIgKDAs
IDAsIDAsIE5VTEwpOwogCisgIGdydWJfZWZpX2Vudl9pbml0ICgpOwogICBncnViX2VmaWRpc2tf
aW5pdCAoKTsKIAogICBncnViX2VmaV9yZWdpc3Rlcl9kZWJ1Z19jb21tYW5kcyAoKTsKLS0gCjIu
NDYuMgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
