Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 835BCCFB452
	for <grub-devel@archiver.kernel.org>; Mon,  7 Oct 2024 18:22:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sxsMn-0002r2-Uq; Mon, 07 Oct 2024 14:22:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1sxsMZ-0002q6-Q8
 for grub-devel@gnu.org; Mon, 07 Oct 2024 14:21:43 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1sxsMY-0004MG-6M
 for grub-devel@gnu.org; Mon, 07 Oct 2024 14:21:43 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1728325301;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Nq19LCntfj/ah3dtx+lkdyRI4Sc+Ul/pOVgNqXC28L0=;
 b=C0MbpxevyKhA6vS9OXuVujLMA5hbA4U0WLLRIZjUj/3vtiO7BP8afsn2DR4TG6QtARCfHM
 zPcwE0AIPmerSKsxuTcE2N03ea5/JgFkXlbhFlp0Jx8mhjHMNB1Yd9WrsQl6y0HN7LiTAS
 aVmoBmhb7xrvv4HpzgjzPPZ5V5quA94=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-653-j3X8WExoOH2FgWV2NhKb5g-1; Mon,
 07 Oct 2024 14:21:40 -0400
X-MC-Unique: j3X8WExoOH2FgWV2NhKb5g-1
Received: from mx-prod-int-02.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-02.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.15])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 99F70192DE21
 for <grub-devel@gnu.org>; Mon,  7 Oct 2024 18:21:39 +0000 (UTC)
Received: from localhost.localdomain (unknown [10.2.16.252])
 by mx-prod-int-02.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id F36481956089
 for <grub-devel@gnu.org>; Mon,  7 Oct 2024 18:21:38 +0000 (UTC)
From: Leo Sandoval <lsandova@redhat.com>
To: grub-devel@gnu.org
Subject: [PATCH v1 37/37] chainloader: Use grub_efi_...() memory helpers where
 reasonable.
Date: Mon,  7 Oct 2024 12:21:10 -0600
Message-ID: <20241007182110.1408064-21-lsandova@redhat.com>
In-Reply-To: <20241007182110.1408064-1-lsandova@redhat.com>
References: <20241007182110.1408064-1-lsandova@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.15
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

RnJvbTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgoKVGhpcyB1c2VzIGdydWJfZWZp
X2FsbG9jYXRlX3Bvb2woKSwgZ3J1Yl9lZmlfZnJlZV9wb29sKCksIGFuZApncnViX2VmaV9mcmVl
X3BhZ2VzKCkgaW5zdGVhZCBvZiBvcGVuLWNvZGVkIGVmaV9jYWxsX04oKSBjYWxscywgc28gd2UK
Z2V0IG1vcmUgcmVhc29uYWJsZSB0eXBlIGNoZWNraW5nLgoKU2lnbmVkLW9mZi1ieTogUGV0ZXIg
Sm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgotLS0KIGdydWItY29yZS9sb2FkZXIvZWZpL2NoYWlu
bG9hZGVyLmMgfCA0ICsrLS0KIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKyksIDIgZGVs
ZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvY2hhaW5sb2FkZXIu
YyBiL2dydWItY29yZS9sb2FkZXIvZWZpL2NoYWlubG9hZGVyLmMKaW5kZXggMWRlOThmNzgzLi4y
MDM2OTI0NTAgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9sb2FkZXIvZWZpL2NoYWlubG9hZGVyLmMK
KysrIGIvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvY2hhaW5sb2FkZXIuYwpAQCAtOTUsNyArOTUsNyBA
QCBncnViX2NoYWlubG9hZGVyX2Jvb3QgKHZvaWQgKmNvbnRleHQpCiAgICAgfQogCiAgIGlmIChl
eGl0X2RhdGEpCi0gICAgYi0+ZnJlZV9wb29sIChleGl0X2RhdGEpOworICAgIGdydWJfZWZpX2Zy
ZWVfcG9vbCAoZXhpdF9kYXRhKTsKIAogICBncnViX2xvYWRlcl91bnNldCAoKTsKIApAQCAtNDE5
LDcgKzQxOSw3IEBAIGdydWJfY21kX2NoYWlubG9hZGVyIChncnViX2NvbW1hbmRfdCBjbWQgX19h
dHRyaWJ1dGVfXyAoKHVudXNlZCkpLAogICBncnViX2ZyZWUgKGZpbGVfcGF0aCk7CiAKICAgaWYg
KGFkZHJlc3MpCi0gICAgYi0+ZnJlZV9wYWdlcyAoYWRkcmVzcywgcGFnZXMpOworICAgIGdydWJf
ZWZpX2ZyZWVfcGFnZXMgKGFkZHJlc3MsIHBhZ2VzKTsKIAogICBpZiAoaW1hZ2VfaGFuZGxlICE9
IE5VTEwpCiAgICAgYi0+dW5sb2FkX2ltYWdlIChpbWFnZV9oYW5kbGUpOwotLSAKMi40Ni4yCgoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
