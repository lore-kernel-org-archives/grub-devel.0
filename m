Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A7FE1CE837B
	for <grub-devel@archiver.kernel.org>; Mon, 30 Sep 2024 17:48:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1svKSn-0000lA-AO; Mon, 30 Sep 2024 13:45:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1svKSZ-0000hx-Mi
 for grub-devel@gnu.org; Mon, 30 Sep 2024 13:45:23 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1svKSY-0005lh-23
 for grub-devel@gnu.org; Mon, 30 Sep 2024 13:45:23 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1727718321;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=o2tXwEf9Us+4YZG5ShAV1bl6NOQ4dvfM85KcvC5+A5g=;
 b=OJ9DFXAtO42+sQP3DoakEcWlvHmo4TZYerReT+g4vHWFK5e929tmngBapqN4GKp8kwvikb
 VlWo/IbI0jfSA0PQ2Mt1XNRLmXHkK1eNoS+VXRelAP6cXcFNXg5CsG7UsXYEEVlhewC65m
 2XcYiX5XrYwD28ZskIu9h/O/vuEOge0=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-103-pG2g0YDfPG2WbgDgHwYYQw-1; Mon,
 30 Sep 2024 13:44:14 -0400
X-MC-Unique: pG2g0YDfPG2WbgDgHwYYQw-1
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (unknown
 [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 62C53197904A
 for <grub-devel@gnu.org>; Mon, 30 Sep 2024 17:44:12 +0000 (UTC)
Received: from localhost.localdomain (unknown [10.2.16.204])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id BC9BA3003E4D
 for <grub-devel@gnu.org>; Mon, 30 Sep 2024 17:44:11 +0000 (UTC)
From: Leo Sandoval <lsandova@redhat.com>
To: grub-devel@gnu.org
Subject: [PATCH 13/20] 00_header.in: Enable pager by default. (#985860)
Date: Mon, 30 Sep 2024 11:43:42 -0600
Message-ID: <20240930174349.1295414-14-lsandova@redhat.com>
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

RnJvbTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgoKU2lnbmVkLW9mZi1ieTogUGV0
ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgotLS0KIHV0aWwvZ3J1Yi5kLzAwX2hlYWRlci5p
biB8IDIgKysKIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS91
dGlsL2dydWIuZC8wMF9oZWFkZXIuaW4gYi91dGlsL2dydWIuZC8wMF9oZWFkZXIuaW4KaW5kZXgg
NmEzMTZhNWJhLi5jMmQ4YjA5MzcgMTAwNjQ0Ci0tLSBhL3V0aWwvZ3J1Yi5kLzAwX2hlYWRlci5p
bgorKysgYi91dGlsL2dydWIuZC8wMF9oZWFkZXIuaW4KQEAgLTQzLDYgKzQzLDggQEAgaWYgWyAi
eCR7R1JVQl9ERUZBVUxUX0JVVFRPTn0iID0gInhzYXZlZCIgXSA7IHRoZW4gR1JVQl9ERUZBVUxU
X0JVVFRPTj0nJHtzYXZlZF8KIGlmIFsgIngke0dSVUJfVElNRU9VVF9CVVRUT059IiA9ICJ4IiBd
IDsgdGhlbiBHUlVCX1RJTUVPVVRfQlVUVE9OPSIkR1JVQl9USU1FT1VUIiA7IGZpCiAKIGNhdCA8
PCBFT0YKK3NldCBwYWdlcj0xCisKIGlmIFsgLXMgXCRwcmVmaXgvZ3J1YmVudiBdOyB0aGVuCiAg
IGxvYWRfZW52CiBmaQotLSAKMi40Ni4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
