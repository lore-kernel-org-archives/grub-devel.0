Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0943CD18130
	for <grub-devel@archiver.kernel.org>; Mon, 14 Oct 2024 17:11:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t0OYs-0003pj-KU; Mon, 14 Oct 2024 13:08:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1t0OYp-0003oz-HU
 for grub-devel@gnu.org; Mon, 14 Oct 2024 13:08:48 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1t0OYm-0005G3-Gg
 for grub-devel@gnu.org; Mon, 14 Oct 2024 13:08:47 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1728925723;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Nq19LCntfj/ah3dtx+lkdyRI4Sc+Ul/pOVgNqXC28L0=;
 b=FyWe69JydGRFwcGedObejv/6dKiajdTdJSFxVLutsElv40b6VMzBfNlQ+Ua6k/dXaMvNzG
 W2BIFdWJ/8pqRrsCEugpIuEs5TbsiX7h4Ia/hhBtXGzXp/lETywtkZlbKqenDv7b87yil6
 cs87bTsBeQAsi9nPqEZQ1EbLX+FJowk=
Received: from mx-prod-mc-02.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-318-SzOFAuPwPJ2PCmeNi2NSEQ-1; Mon,
 14 Oct 2024 13:08:41 -0400
X-MC-Unique: SzOFAuPwPJ2PCmeNi2NSEQ-1
Received: from mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.40])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-02.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id C39971955EAC
 for <grub-devel@gnu.org>; Mon, 14 Oct 2024 17:08:40 +0000 (UTC)
Received: from localhost.localdomain (unknown [10.2.16.200])
 by mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 287CF19560AA
 for <grub-devel@gnu.org>; Mon, 14 Oct 2024 17:08:39 +0000 (UTC)
From: Leo Sandoval <lsandova@redhat.com>
To: grub-devel@gnu.org
Subject: [PATCH v3 29/29] chainloader: Use grub_efi_...() memory helpers where
 reasonable.
Date: Mon, 14 Oct 2024 11:08:14 -0600
Message-ID: <20241014170815.419662-14-lsandova@redhat.com>
In-Reply-To: <20241014170815.419662-1-lsandova@redhat.com>
References: <20241014170815.419662-1-lsandova@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.40
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: 12
X-Spam_score: 1.2
X-Spam_bar: +
X-Spam_report: (1.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.076,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
