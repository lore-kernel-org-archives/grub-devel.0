Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C152FD767FA
	for <grub-devel@archiver.kernel.org>; Thu, 31 Oct 2024 19:44:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t6b4s-0006zJ-12; Thu, 31 Oct 2024 15:43:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1t6b4h-0006eW-67
 for grub-devel@gnu.org; Thu, 31 Oct 2024 15:43:21 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1t6b4Z-00037k-Ve
 for grub-devel@gnu.org; Thu, 31 Oct 2024 15:43:13 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1730403790;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=dHFKMFRUdU8GSMWz6Q+T5vkTBZ8TpvfgjPVPVBIujHY=;
 b=Hh8PM/iRbKCYO+kIy80bquzm7BpR226dNwxU+EwdURpjUL9R+OTsE2QzNn8AZXzOzneOmP
 hwuibY1/Vz0hE/w5+KfTChxZMDG/NyuxUQLCdaxJCKKOyydJJD8gdkdn3+lll48s0sw2QE
 ZZgYtUwVy+ZLNBnbmCMSYF92pJwi7hQ=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-59-dGApZgk7MTu8T3YsKmIiMg-1; Thu,
 31 Oct 2024 15:43:09 -0400
X-MC-Unique: dGApZgk7MTu8T3YsKmIiMg-1
Received: from mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.40])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 7A49E1955D4F
 for <grub-devel@gnu.org>; Thu, 31 Oct 2024 19:43:08 +0000 (UTC)
Received: from lsandova-thinkpadp1gen5.rmtmx.csb (unknown [10.2.16.52])
 by mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 6A0801956054
 for <grub-devel@gnu.org>; Thu, 31 Oct 2024 19:43:07 +0000 (UTC)
From: Leo Sandoval <lsandova@redhat.com>
To: grub-devel@gnu.org
Subject: [PATCH v1 05/15] efi/api: Add PRIxGRUB_EFI_STATUS and use it.
Date: Thu, 31 Oct 2024 13:42:48 -0600
Message-ID: <20241031194258.246417-6-lsandova@redhat.com>
In-Reply-To: <20241031194258.246417-1-lsandova@redhat.com>
References: <20241031194258.246417-1-lsandova@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.40
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -24
X-Spam_score: -2.5
X-Spam_bar: --
X-Spam_report: (-2.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.366,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001,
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

RnJvbTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgoKVGhpcyBhdm9pZHMgc3ludGF4
IGNoZWNrZXJzIGdldHRpbmcgY29uZnVzZWQgYWJvdXQgaWYgaXQncyBsbHggb3IgbHguCgpTaWdu
ZWQtb2ZmLWJ5OiBQZXRlciBKb25lcyA8cGpvbmVzQHJlZGhhdC5jb20+Ci0tLQogaW5jbHVkZS9n
cnViL2VmaS9hcGkuaCB8IDkgKysrKysrKysrCiAxIGZpbGUgY2hhbmdlZCwgOSBpbnNlcnRpb25z
KCspCgpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL2VmaS9hcGkuaCBiL2luY2x1ZGUvZ3J1Yi9l
ZmkvYXBpLmgKaW5kZXggZDQ0ZDAwYWQ3Li41ZjNjZDRjYzAgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUv
Z3J1Yi9lZmkvYXBpLmgKKysrIGIvaW5jbHVkZS9ncnViL2VmaS9hcGkuaApAQCAtNTc3LDcgKzU3
NywxNiBAQCB0eXBlZGVmIGdydWJfdWludDY0X3QgZ3J1Yl9lZmlfdWludDY0X3Q7CiB0eXBlZGVm
IGdydWJfdWludDhfdCBncnViX2VmaV9jaGFyOF90OwogdHlwZWRlZiBncnViX3VpbnQxNl90IGdy
dWJfZWZpX2NoYXIxNl90OwogCisKIHR5cGVkZWYgZ3J1Yl9lZmlfdWludG5fdCBncnViX2VmaV9z
dGF0dXNfdDsKKy8qIE1ha2UgZ3J1Yl9lZmlfc3RhdHVzX3QgcmVhc29uYWJseSBwcmludGFibGUu
ICovCisjaWYgR1JVQl9DUFVfU0laRU9GX1ZPSURfUCA9PSA4CisjZGVmaW5lIFBSSXhHUlVCX0VG
SV9TVEFUVVMgImx4IgorI2RlZmluZSBQUklkR1JVQl9FRklfU1RBVFVTICJsZCIKKyNlbHNlCisj
ZGVmaW5lIFBSSXhHUlVCX0VGSV9TVEFUVVMgImxseCIKKyNkZWZpbmUgUFJJZEdSVUJfRUZJX1NU
QVRVUyAibGxkIgorI2VuZGlmCiAKIC8qCiAgKiBPbiB4ODYsIHRoZSBFRkkgY2FsbGluZyBjb252
ZW50aW9uIG1heSBkZXZpYXRlIGZyb20gdGhlIGxvY2FsIG9uZSwgc28KLS0gCjIuNDYuMgoKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
