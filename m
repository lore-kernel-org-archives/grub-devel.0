Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D7E86CE835D
	for <grub-devel@archiver.kernel.org>; Mon, 30 Sep 2024 17:48:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1svKSl-0000kQ-OH; Mon, 30 Sep 2024 13:45:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1svKSa-0000iQ-3E
 for grub-devel@gnu.org; Mon, 30 Sep 2024 13:45:24 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1svKSY-0005lj-4E
 for grub-devel@gnu.org; Mon, 30 Sep 2024 13:45:23 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1727718321;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=AR0ubzcZ0tRmoBIcif4McdH4tMubnvZ+x0GuIJFAtoA=;
 b=PcgsXvQ2K4ukRdR23A1wMtHEWgAHCZmbeX6LX1j/qA6s02PuuuPFY3jJ2iYNosCr8jAYFZ
 Vpkhsr4kxZ+jsQDUoYHsNgjX4MIMBgQhQD9QvoBQ/pKt4xuDbc0jKEbIg7CjpNm4LiHXIB
 MUPTVwNRHyvsKuMeutb4XxOnyljjfV4=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-517-nmW8iq3vP0asGaFPxNbazQ-1; Mon,
 30 Sep 2024 13:44:17 -0400
X-MC-Unique: nmW8iq3vP0asGaFPxNbazQ-1
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (unknown
 [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id C429A196A13B
 for <grub-devel@gnu.org>; Mon, 30 Sep 2024 17:44:16 +0000 (UTC)
Received: from localhost.localdomain (unknown [10.2.16.204])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 2B5CB3003E4D
 for <grub-devel@gnu.org>; Mon, 30 Sep 2024 17:44:15 +0000 (UTC)
From: Leo Sandoval <lsandova@redhat.com>
To: grub-devel@gnu.org
Subject: [PATCH 17/20] normal/main: fw_path prefix when fallback searching for
 grub config
Date: Mon, 30 Sep 2024 11:43:46 -0600
Message-ID: <20240930174349.1295414-18-lsandova@redhat.com>
In-Reply-To: <20240930174349.1295414-1-lsandova@redhat.com>
References: <20240930174349.1295414-1-lsandova@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.144,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogRmVkb3JhIE5pbmphcyA8Z3J1YjItb3duZXJAZmVkb3JhcHJvamVjdC5vcmc+CgpXaGVu
IFBYRSBib290aW5nIHZpYSBVRUZJIGZpcm13YXJlLCBncnViIHdhcyBzZWFyY2hpbmcgZm9yIGdy
dWIuY2ZnCmluIHRoZSBmd19wYXRoIGRpcmVjdG9yeSB3aGVyZSB0aGUgZ3J1YiBhcHBsaWNhdGlv
biB3YXMgZm91bmQuIElmCnRoYXQgZGlkbid0IGV4aXN0LCBhIGZhbGxiYWNrIHNlYXJjaCB3b3Vs
ZCBsb29rIGZvciBjb25maWcgZmlsZSBuYW1lcwpiYXNlZCBvbiBNQUMgYW5kIElQIGFkZHJlc3Mu
IEhvd2V2ZXIsIHRoZSBzZWFyY2ggd291bGQgbG9vayBpbiB0aGUKcHJlZml4IGRpcmVjdG9yeSB3
aGljaCBtYXkgbm90IGJlIHRoZSBzYW1lIGZ3X3BhdGguIFRoaXMgcGF0Y2gKY2hhbmdlcyB0aGF0
IGJlaGF2aW9yIHRvIHVzZSB0aGUgZndfcGF0aCBkaXJlY3RvcnkgZm9yIHRoZSBmYWxsYmFjawpz
ZWFyY2guIE9ubHkgaWYgZndfcGF0aCBpcyBOVUxMIHdpbGwgdGhlIHByZWZpeCBkaXJlY3Rvcnkg
YmUgc2VhcmNoZWQuCgpTaWduZWQtb2ZmLWJ5OiBNYXJrIFNhbHRlciA8bXNhbHRlckByZWRoYXQu
Y29tPgotLS0KIGdydWItY29yZS9ub3JtYWwvbWFpbi5jIHwgNSArKystLQogMSBmaWxlIGNoYW5n
ZWQsIDMgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnViLWNv
cmUvbm9ybWFsL21haW4uYyBiL2dydWItY29yZS9ub3JtYWwvbWFpbi5jCmluZGV4IDU2OGMyYWRm
YS4uMGIyYmJlZTE5IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbm9ybWFsL21haW4uYworKysgYi9n
cnViLWNvcmUvbm9ybWFsL21haW4uYwpAQCAtMzQ3LDcgKzM0Nyw3IEBAIGdydWJfY21kX25vcm1h
bCAoc3RydWN0IGdydWJfY29tbWFuZCAqY21kIF9fYXR0cmlidXRlX18gKCh1bnVzZWQpKSwKICAg
ICAgIGNoYXIgKmNvbmZpZzsKICAgICAgIGNvbnN0IGNoYXIgKnByZWZpeCwgKmZ3X3BhdGg7CiAK
LSAgICAgIGZ3X3BhdGggPSBncnViX2Vudl9nZXQgKCJmd19wYXRoIik7CisgICAgICBwcmVmaXgg
PSBmd19wYXRoID0gZ3J1Yl9lbnZfZ2V0ICgiZndfcGF0aCIpOwogICAgICAgaWYgKGZ3X3BhdGgp
CiAJewogCSAgY29uZmlnID0gZ3J1Yl94YXNwcmludGYgKCIlcy9ncnViLmNmZyIsIGZ3X3BhdGgp
OwpAQCAtMzcwLDcgKzM3MCw4IEBAIGdydWJfY21kX25vcm1hbCAoc3RydWN0IGdydWJfY29tbWFu
ZCAqY21kIF9fYXR0cmlidXRlX18gKCh1bnVzZWQpKSwKIAkgICAgfQogCX0KIAotICAgICAgcHJl
Zml4ID0gZ3J1Yl9lbnZfZ2V0ICgicHJlZml4Iik7CisgICAgICBpZiAoISBwcmVmaXgpCisJICAg
ICAgcHJlZml4ID0gZ3J1Yl9lbnZfZ2V0ICgicHJlZml4Iik7CiAgICAgICBpZiAocHJlZml4KQog
ICAgICAgICB7CiAgICAgICAgICAgZ3J1Yl9zaXplX3QgY29uZmlnX2xlbjsKLS0gCjIuNDYuMQoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
