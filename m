Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 43843D2A538
	for <grub-devel@archiver.kernel.org>; Wed, 16 Oct 2024 17:55:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t18Ed-0003mO-56; Wed, 16 Oct 2024 13:54:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1t18Ea-0003m2-Pb
 for grub-devel@gnu.org; Wed, 16 Oct 2024 13:54:56 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1t18EZ-0008FK-4M
 for grub-devel@gnu.org; Wed, 16 Oct 2024 13:54:56 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1729101291;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=6ZjFWznWzR5QYXdE1Cw7v/N4wS5ObbQB8LLK+ZgdS+I=;
 b=bbz19vvLCIjGEO/K9d0PU8zjUEbIglKPFc5JY/tU/75Ddsg8zjng3Xx4Edjxy4nMmmwdFJ
 A9rsspdyAwrphi6JrEHLTHRZEGew/KgKVZtht/qFssPCvM9BsIO4ZWeQWg4Ne/iYQhKmEd
 GyvJAhOy4+zPtV75+6z2dpY85V/jDbU=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-589-CULHto_RPbWELmTMsLphZQ-1; Wed,
 16 Oct 2024 13:54:49 -0400
X-MC-Unique: CULHto_RPbWELmTMsLphZQ-1
Received: from mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.40])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 325961956095
 for <grub-devel@gnu.org>; Wed, 16 Oct 2024 17:54:49 +0000 (UTC)
Received: from localhost.localdomain (unknown [10.2.144.145])
 by mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 725E919560AD
 for <grub-devel@gnu.org>; Wed, 16 Oct 2024 17:54:47 +0000 (UTC)
From: Leo Sandoval <lsandova@redhat.com>
To: grub-devel@gnu.org
Subject: [PATCH] legacycfg.c: avoid closing file twice
Date: Wed, 16 Oct 2024 11:54:38 -0600
Message-ID: <20241016175438.615704-1-lsandova@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.40
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: 12
X-Spam_score: 1.2
X-Spam_bar: +
X-Spam_report: (1.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.038,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

QW4gSW50ZXJuYWwgKGF0IFJlZCBIYXQpIHN0YXRpYyBzb3VyZSBjb2RlIHNjYW4gZGV0ZWN0ZWQg
dGhlIGlzc3VlIGJlbG93LApwb2ludGluZyB0byBhbiB1c2UtYWZ0ZXItZnJlZSBzY2VuYXJpbyBz
byByZW1vdmUgdGhlIGV4dHJhIGZpbGUgY2xvc2UKY2FsbC4KCiAgICBFcnJvcjogVVNFX0FGVEVS
X0ZSRUUgKENXRS00MTYpOgogICAgZ3J1Yi0yLjA2L2dydWItY29yZS9jb21tYW5kcy9sZWdhY3lj
ZmcuYzoxOTQ6IGZyZWVkX2FyZzogImdydWJfZmlsZV9jbG9zZSIgZnJlZXMgImZpbGUiLgogICAg
Z3J1Yi0yLjA2L2dydWItY29yZS9jb21tYW5kcy9sZWdhY3ljZmcuYzoyMDE6IGRlcmVmX2FyZzog
Q2FsbGluZyAiZ3J1Yl9maWxlX2Nsb3NlIiBkZXJlZmVyZW5jZXMgZnJlZWQgcG9pbnRlciAiZmls
ZSIuCiAgICAjICAxOTl8ICAgICAgICAgaWYgKCFhcmdzKQogICAgIyAgMjAwfCAgIAl7CiAgICAj
ICAyMDF8LT4gCSAgZ3J1Yl9maWxlX2Nsb3NlIChmaWxlKTsKICAgICMgIDIwMnwgICAJICBncnVi
X2ZyZWUgKHN1ZmZpeCk7CiAgICAjICAyMDN8ICAgCSAgZ3J1Yl9mcmVlIChlbnRyeXNyYyk7CgpT
aWduZWQtb2ZmLWJ5OiBMZW8gU2FuZG92YWwgPGxzYW5kb3ZhQHJlZGhhdC5jb20+Ci0tLQogZ3J1
Yi1jb3JlL2NvbW1hbmRzL2xlZ2FjeWNmZy5jIHwgMSAtCiAxIGZpbGUgY2hhbmdlZCwgMSBkZWxl
dGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9sZWdhY3ljZmcuYyBiL2dy
dWItY29yZS9jb21tYW5kcy9sZWdhY3ljZmcuYwppbmRleCBlOWU5ZDk0ZWYuLjNiZjlmZTJlNCAx
MDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2xlZ2FjeWNmZy5jCisrKyBiL2dydWItY29y
ZS9jb21tYW5kcy9sZWdhY3ljZmcuYwpAQCAtMTk4LDcgKzE5OCw2IEBAIGxlZ2FjeV9maWxlIChj
b25zdCBjaGFyICpmaWxlbmFtZSkKICAgICAgIGNvbnN0IGNoYXIgKiphcmdzID0gZ3J1Yl9tYWxs
b2MgKHNpemVvZiAoYXJnc1swXSkpOwogICAgICAgaWYgKCFhcmdzKQogCXsKLQkgIGdydWJfZmls
ZV9jbG9zZSAoZmlsZSk7CiAJICBncnViX2ZyZWUgKHN1ZmZpeCk7CiAJICBncnViX2ZyZWUgKGVu
dHJ5c3JjKTsKIAkgIHJldHVybiBncnViX2Vycm5vOwotLSAKMi40Ni4yCgoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
