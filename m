Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2555CD18131
	for <grub-devel@archiver.kernel.org>; Mon, 14 Oct 2024 17:10:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t0OYh-0003nQ-RR; Mon, 14 Oct 2024 13:08:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1t0OYf-0003n3-SO
 for grub-devel@gnu.org; Mon, 14 Oct 2024 13:08:37 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1t0OYe-0005Eg-DV
 for grub-devel@gnu.org; Mon, 14 Oct 2024 13:08:37 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1728925715;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=RyZxdhl39BHVTbE40A/MvVRrBsAsBRXa+FgFpx+To34=;
 b=Zu4IdJzO793QOS8toMikyjnalE/dIVY71Nk6g1wzdo7a0vgSzcr7BRzMQkQBmrOV/FAjHP
 s61z+mZQvZGETCGgpOIzK2zqWd2RppDTj4sk1nTZxH85HsBfZVntnSrRMBP8qoFPsGxtEw
 MZ6LFPXBWQcl9sjSMK1VxWpDQcFDCP4=
Received: from mx-prod-mc-04.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-387-gA3d8OvLPBGgP46rCzYDTA-1; Mon,
 14 Oct 2024 13:08:34 -0400
X-MC-Unique: gA3d8OvLPBGgP46rCzYDTA-1
Received: from mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.40])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-04.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 34DAB1955F69
 for <grub-devel@gnu.org>; Mon, 14 Oct 2024 17:08:34 +0000 (UTC)
Received: from localhost.localdomain (unknown [10.2.16.200])
 by mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 318AE19560AA
 for <grub-devel@gnu.org>; Mon, 14 Oct 2024 17:08:32 +0000 (UTC)
From: Leo Sandoval <lsandova@redhat.com>
To: grub-devel@gnu.org
Subject: [PATCH v3 23/29] btrfs: fix a bad null check
Date: Mon, 14 Oct 2024 11:08:08 -0600
Message-ID: <20241014170815.419662-8-lsandova@redhat.com>
In-Reply-To: <20241014170815.419662-1-lsandova@redhat.com>
References: <20241014170815.419662-1-lsandova@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.40
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lsandova@redhat.com;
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

RnJvbTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgoKY3VycmVudCBnY2MgY29tcGxh
aW5zOgoKICBncnViLWNvcmUvZnMvYnRyZnMuYzogSW4gZnVuY3Rpb24g4oCYZ3J1Yl9jbWRfYnRy
ZnNfaW5mb+KAmToKICBncnViLWNvcmUvZnMvYnRyZnMuYzoyNzQ1Ojc6IGVycm9yOiB0aGUgY29t
cGFyaXNvbiB3aWxsIGFsd2F5cyBldmFsdWF0ZSBhcyDigJh0cnVl4oCZIGZvciB0aGUgYWRkcmVz
cyBvZiDigJhsYWJlbOKAmSB3aWxsIG5ldmVyIGJlIE5VTEwgWy1XZXJyb3I9YWRkcmVzc10KICAg
Mjc0NSB8ICAgaWYgKGRhdGEtPnNibG9jay5sYWJlbCkKICAgICAgICB8ICAgICAgIF5+fn4KICBn
cnViLWNvcmUvZnMvYnRyZnMuYzo5Mjo4OiBub3RlOiDigJhsYWJlbOKAmSBkZWNsYXJlZCBoZXJl
CiAgICAgOTIgfCAgIGNoYXIgbGFiZWxbMHgxMDBdOwogICAgICAgIHwgICAgICAgIF5+fn5+CiAg
Y2MxOiBhbGwgd2FybmluZ3MgYmVpbmcgdHJlYXRlZCBhcyBlcnJvcnMKCk9idmlvdXNseSB0aGlz
IGNoZWNrIHNob3VsZCBiZSBvbiB0aGUgZmlyc3QgZGF0YSBieXRlIGluc3RlYWQgb2YgdGhlCnN5
bWJvbCBpdHNlbGYuCgpTaWduZWQtb2ZmLWJ5OiBQZXRlciBKb25lcyA8cGpvbmVzQHJlZGhhdC5j
b20+Ci0tLQogZ3J1Yi1jb3JlL2ZzL2J0cmZzLmMgfCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBp
bnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvZnMvYnRy
ZnMuYyBiL2dydWItY29yZS9mcy9idHJmcy5jCmluZGV4IGYxNGZlOWMxYi4uOGUyYjFlOWY3IDEw
MDY0NAotLS0gYS9ncnViLWNvcmUvZnMvYnRyZnMuYworKysgYi9ncnViLWNvcmUvZnMvYnRyZnMu
YwpAQCAtMjYyNSw3ICsyNjI1LDcgQEAgZ3J1Yl9jbWRfYnRyZnNfaW5mbyAoZ3J1Yl9jb21tYW5k
X3QgY21kIF9fYXR0cmlidXRlX18gKCh1bnVzZWQpKSwgaW50IGFyZ2MsCiAgICAgICByZXR1cm4g
Z3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0FSR1VNRU5ULCAiZmFpbGVkIHRvIG9wZW4gZnMiKTsK
ICAgICB9CiAKLSAgaWYgKGRhdGEtPnNibG9jay5sYWJlbCkKKyAgaWYgKGRhdGEtPnNibG9jay5s
YWJlbFswXSkKICAgICBncnViX3ByaW50ZigiTGFiZWw6ICclcycgIiwgZGF0YS0+c2Jsb2NrLmxh
YmVsKTsKICAgZWxzZQogICAgIGdydWJfcHJpbnRmKCJMYWJlbDogbm9uZSAiKTsKLS0gCjIuNDYu
MgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
