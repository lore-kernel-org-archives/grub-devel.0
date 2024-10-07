Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CBCACCFB451
	for <grub-devel@archiver.kernel.org>; Mon,  7 Oct 2024 18:22:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sxsN2-0003NQ-GB; Mon, 07 Oct 2024 14:22:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1sxsMW-0002mQ-Oy
 for grub-devel@gnu.org; Mon, 07 Oct 2024 14:21:40 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1sxsMV-0004KY-6Q
 for grub-devel@gnu.org; Mon, 07 Oct 2024 14:21:40 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1728325298;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=TwhNpCoX7iVg23PA5gu0ZgvdySAC0MoChmmJglO+Xpc=;
 b=fEBjSsMokZz+Ulx8ay+B+pMZ/QzXk3a7QVOXdNPpAcIobkN9Xsv5eeV/5LSv6VyZOZH0rk
 ergCcooyrQD4uqSw5dQ7AgGh9+el/LOds5cp9mAHfAjvo+hpuZsyBn89Hm2kPyQat7NvMN
 pGGtDuIBrkFrGp0l+iPiyv6YAhRGZDM=
Received: from mx-prod-mc-02.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-80-MmLAxr6YPS-3NZFfoNkNaA-1; Mon,
 07 Oct 2024 14:21:37 -0400
X-MC-Unique: MmLAxr6YPS-3NZFfoNkNaA-1
Received: from mx-prod-int-02.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-02.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.15])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-02.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 964861955EAC
 for <grub-devel@gnu.org>; Mon,  7 Oct 2024 18:21:36 +0000 (UTC)
Received: from localhost.localdomain (unknown [10.2.16.252])
 by mx-prod-int-02.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id D5F7B1956089
 for <grub-devel@gnu.org>; Mon,  7 Oct 2024 18:21:35 +0000 (UTC)
From: Leo Sandoval <lsandova@redhat.com>
To: grub-devel@gnu.org
Subject: [PATCH v1 34/37] btrfs: Fallback to old subvol name scheme to support
 old snapshot config
Date: Mon,  7 Oct 2024 12:21:07 -0600
Message-ID: <20241007182110.1408064-18-lsandova@redhat.com>
In-Reply-To: <20241007182110.1408064-1-lsandova@redhat.com>
References: <20241007182110.1408064-1-lsandova@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.15
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=lsandova@redhat.com;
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

RnJvbTogQW5kcmVpIEJvcnplbmtvdiA8YXJ2aWRqYWFyQGdtYWlsLmNvbT4KClJlZjogYnNjIzk1
MzUzOAotLS0KIGdydWItY29yZS9mcy9idHJmcy5jIHwgMzIgKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKy0KIDEgZmlsZSBjaGFuZ2VkLCAzMSBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9u
KC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2ZzL2J0cmZzLmMgYi9ncnViLWNvcmUvZnMvYnRy
ZnMuYwppbmRleCBkNDRhMWM3M2IuLmRiYTg2ZDE5YiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2Zz
L2J0cmZzLmMKKysrIGIvZ3J1Yi1jb3JlL2ZzL2J0cmZzLmMKQEAgLTEzMzksMTEgKzEzMzksNDEg
QEAgbG9va3VwX3Jvb3RfYnlfbmFtZShzdHJ1Y3QgZ3J1Yl9idHJmc19kYXRhICpkYXRhLCBjb25z
dCBjaGFyICpwYXRoKQogICByZXR1cm4gR1JVQl9FUlJfTk9ORTsKIH0KIAorc3RhdGljIGdydWJf
ZXJyX3QKK2xvb2t1cF9yb290X2J5X25hbWVfZmFsbGJhY2soc3RydWN0IGdydWJfYnRyZnNfZGF0
YSAqZGF0YSwgY29uc3QgY2hhciAqcGF0aCkKK3sKKyAgZ3J1Yl9lcnJfdCBlcnI7CisgIGdydWJf
dWludDY0X3QgdHJlZSA9IDA7CisgIGdydWJfdWludDhfdCB0eXBlOworICBzdHJ1Y3QgZ3J1Yl9i
dHJmc19rZXkga2V5OworCisgIGVyciA9IGZpbmRfcGF0aCAoZGF0YSwgcGF0aCwgJmtleSwgJnRy
ZWUsICZ0eXBlKTsKKyAgaWYgKGVycikKKyAgICAgIHJldHVybiBncnViX2Vycm9yKEdSVUJfRVJS
X0ZJTEVfTk9UX0ZPVU5ELCAiY291bGRuJ3QgbG9jYXRlICVzXG4iLCBwYXRoKTsKKworICBpZiAo
a2V5Lm9iamVjdF9pZCAhPSBncnViX2NwdV90b19sZTY0X2NvbXBpbGVfdGltZSAoR1JVQl9CVFJG
U19PQkpFQ1RfSURfQ0hVTkspIHx8IHRyZWUgPT0gMCkKKyAgICByZXR1cm4gZ3J1Yl9lcnJvcihH
UlVCX0VSUl9CQURfRklMRV9UWVBFLCAiJXM6IG5vdCBhIHN1YnZvbHVtZVxuIiwgcGF0aCk7CisK
KyAgZGF0YS0+ZnNfdHJlZSA9IHRyZWU7CisgIHJldHVybiBHUlVCX0VSUl9OT05FOworfQorCiBz
dGF0aWMgZ3J1Yl9lcnJfdAogYnRyZnNfaGFuZGxlX3N1YnZvbChzdHJ1Y3QgZ3J1Yl9idHJmc19k
YXRhICpkYXRhIF9fYXR0cmlidXRlX18gKCh1bnVzZWQpKSkKIHsKICAgaWYgKGJ0cmZzX2RlZmF1
bHRfc3Vidm9sKQotICAgIHJldHVybiBsb29rdXBfcm9vdF9ieV9uYW1lKGRhdGEsIGJ0cmZzX2Rl
ZmF1bHRfc3Vidm9sKTsKKyAgICB7CisgICAgICBncnViX2Vycl90IGVycjsKKyAgICAgIGVyciA9
IGxvb2t1cF9yb290X2J5X25hbWUoZGF0YSwgYnRyZnNfZGVmYXVsdF9zdWJ2b2wpOworCisgICAg
ICAvKiBGYWxsYmFjayB0byBvbGQgc2NoZW1lcyAqLworICAgICAgaWYgKGVyciA9PSBHUlVCX0VS
Ul9GSUxFX05PVF9GT1VORCkKKwl7CisJICBlcnIgPSBHUlVCX0VSUl9OT05FOworCSAgcmV0dXJu
IGxvb2t1cF9yb290X2J5X25hbWVfZmFsbGJhY2soZGF0YSwgYnRyZnNfZGVmYXVsdF9zdWJ2b2wp
OworCX0KKyAgICAgIHJldHVybiBlcnI7CisgICAgfQogCiAgIGlmIChidHJmc19kZWZhdWx0X3N1
YnZvbGlkKQogICAgIHJldHVybiBsb29rdXBfcm9vdF9ieV9pZChkYXRhLCBidHJmc19kZWZhdWx0
X3N1YnZvbGlkKTsKLS0gCjIuNDYuMgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
