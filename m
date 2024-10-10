Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 71F6DD2444F
	for <grub-devel@archiver.kernel.org>; Thu, 10 Oct 2024 21:45:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sz0wu-0001hs-1h; Thu, 10 Oct 2024 17:43:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1sz0wr-0001gJ-WB
 for grub-devel@gnu.org; Thu, 10 Oct 2024 17:43:54 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1sz0wq-0003tZ-Ih
 for grub-devel@gnu.org; Thu, 10 Oct 2024 17:43:53 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1728596631;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=U+UOkhAKw68jhBsOdrcGDTcSVWs9FQ0QFn8EBrInSVU=;
 b=SKfZyNUAtyoY29V1m40y2jod4+eVqGfZ47WOEpmIzh8kLfZsDgCZK9QS0JaP8+rCRgifdW
 QTCtqNvGrToaf+xGsM8Bf3Q+LYTkKwZmWEHsKhO6TubHoZQe5BQ4IyuEI0ZVMXfWh94mvI
 nvO6hzl0S3BfgS8z3//4UIaVnjoAUwY=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-651-IoDLxZ6UMA6U2Psci_nb3g-1; Thu,
 10 Oct 2024 17:43:49 -0400
X-MC-Unique: IoDLxZ6UMA6U2Psci_nb3g-1
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 4D4DD19560A3
 for <grub-devel@gnu.org>; Thu, 10 Oct 2024 21:43:48 +0000 (UTC)
Received: from localhost.localdomain (unknown [10.2.16.8])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 8F38019560A3
 for <grub-devel@gnu.org>; Thu, 10 Oct 2024 21:43:47 +0000 (UTC)
From: Leo Sandoval <lsandova@redhat.com>
To: grub-devel@gnu.org
Subject: [PATCH v3 02/16] term/terminfo: for ppc,
 reset console display attr when clear screen
Date: Thu, 10 Oct 2024 15:43:20 -0600
Message-ID: <20241010214334.1749167-3-lsandova@redhat.com>
In-Reply-To: <20241010214334.1749167-1-lsandova@redhat.com>
References: <20241010214334.1749167-1-lsandova@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001,
 RCVD_IN_MSPIKE_WL=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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

RnJvbTogUGF1bG8gRmxhYmlhbm8gU21vcmlnbyA8cGZzbW9yaWdvQGJyLmlibS5jb20+Cgp2Mjog
QWxzbyB1c2UgXHgwYyBpbnN0ZWFkIG9mIGEgbGl0ZXJhbCBeTCB0byBtYWtlIGZ1dHVyZSBwYXRj
aGVzIGxlc3MKYXdrd2FyZC4KClRoaXMgc2hvdWxkIGZpeCB0aGlzIGJ1Z3ppbGxhOgpodHRwczov
L2J1Z3ppbGxhLnJlZGhhdC5jb20vc2hvd19idWcuY2dpP2lkPTkwODUxOQoKU2lnbmVkLW9mZi1i
eTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgpTaWduZWQtb2ZmLWJ5OiBQYXVsbyBG
bGFiaWFubyBTbW9yaWdvIDxwZnNtb3JpZ29AYnIuaWJtLmNvbT4KU2lnbmVkLW9mZi1ieTogUm9i
YmllIEhhcndvb2QgPHJoYXJ3b29kQHJlZGhhdC5jb20+Ci0tLQogZ3J1Yi1jb3JlL3Rlcm0vdGVy
bWluZm8uYyB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlv
bigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS90ZXJtL3Rlcm1pbmZvLmMgYi9ncnViLWNvcmUv
dGVybS90ZXJtaW5mby5jCmluZGV4IDRlNTM0YzY4My4uM2RiZTg4ZTg5IDEwMDY0NAotLS0gYS9n
cnViLWNvcmUvdGVybS90ZXJtaW5mby5jCisrKyBiL2dydWItY29yZS90ZXJtL3Rlcm1pbmZvLmMK
QEAgLTE1MSw3ICsxNTEsNyBAQCBncnViX3Rlcm1pbmZvX3NldF9jdXJyZW50IChzdHJ1Y3QgZ3J1
Yl90ZXJtX291dHB1dCAqdGVybSwKICAgICAgIC8qIENsZWFyIHRoZSBzY3JlZW4uICBVc2luZyBz
ZXJpYWwgY29uc29sZSwgc2NyZWVuKDEpIG9ubHkgcmVjb2duaXplcyB0aGUKICAgICAgICAqIEFO
U0kgZXNjYXBlIHNlcXVlbmNlLiAgVXNpbmcgdmlkZW8gY29uc29sZSwgQXBwbGUgT3BlbiBGaXJt
d2FyZQogICAgICAgICogKHZlcnNpb24gMy4xLjEpIG9ubHkgcmVjb2duaXplcyB0aGUgbGl0ZXJh
bCBeTC4gIFNvIHVzZSBib3RoLiAgKi8KLSAgICAgIGRhdGEtPmNscyAgICAgICAgICAgICAgID0g
Z3J1Yl9zdHJkdXAgKCIMXGVbMkoiKTsKKyAgICAgIGRhdGEtPmNscyAgICAgICAgICAgICAgID0g
Z3J1Yl9zdHJkdXAgKCJceDBjXGVbMkpcZVttIik7CiAgICAgICBkYXRhLT5yZXZlcnNlX3ZpZGVv
X29uICA9IGdydWJfc3RyZHVwICgiXGVbN20iKTsKICAgICAgIGRhdGEtPnJldmVyc2VfdmlkZW9f
b2ZmID0gZ3J1Yl9zdHJkdXAgKCJcZVttIik7CiAgICAgICBpZiAoZ3J1Yl9zdHJjbXAgKCJpZWVl
MTI3NSIsIHN0cikgPT0gMCkKLS0gCjIuNDYuMgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
