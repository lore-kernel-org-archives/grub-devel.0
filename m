Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4CAFACE8379
	for <grub-devel@archiver.kernel.org>; Mon, 30 Sep 2024 17:48:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1svKTO-0001F9-6x; Mon, 30 Sep 2024 13:46:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1svKTD-00012Y-Or
 for grub-devel@gnu.org; Mon, 30 Sep 2024 13:46:04 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1svKTC-0005p3-2d
 for grub-devel@gnu.org; Mon, 30 Sep 2024 13:46:03 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1727718361;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=rdSYyE6V38K4DcpyG7Rb6b3Ne2JXtVenW0UQ8PI4Zxs=;
 b=XryBCfEmN52I1hOZnGM5Uc9wKLJPt6vqblvEyrDDlN0pOHo58p0AOC8G92dHTzP++4KzgT
 A/D7f70/lYTBonpmFFaX2BbT/UHNistwOPjz+Z0Vp1vHFf8HnVd+JywGJNJyzhBW+NM3rY
 ClebE3mKXxRrp1NiLk4jH/M1I/NVX2Y=
Received: from mx-prod-mc-02.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-609-vBL8U8w-NP6SHqikJCz_IA-1; Mon,
 30 Sep 2024 13:44:02 -0400
X-MC-Unique: vBL8U8w-NP6SHqikJCz_IA-1
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (unknown
 [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-02.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id EFA6719626E9
 for <grub-devel@gnu.org>; Mon, 30 Sep 2024 17:44:01 +0000 (UTC)
Received: from localhost.localdomain (unknown [10.2.16.204])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 621FF3003E4D
 for <grub-devel@gnu.org>; Mon, 30 Sep 2024 17:44:01 +0000 (UTC)
From: Leo Sandoval <lsandova@redhat.com>
To: grub-devel@gnu.org
Subject: [PATCH 03/20] ieee1275: Disable GRUB video support for IBM power
 machines
Date: Mon, 30 Sep 2024 11:43:32 -0600
Message-ID: <20240930174349.1295414-4-lsandova@redhat.com>
In-Reply-To: <20240930174349.1295414-1-lsandova@redhat.com>
References: <20240930174349.1295414-1-lsandova@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lsandova@redhat.com;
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

RnJvbTogUGF1bG8gRmxhYmlhbm8gU21vcmlnbyA8cGZzbW9yaWdvQGJyLmlibS5jb20+CgpTaG91
bGQgZml4IHRoZSBwcm9ibGVtIGluIGJ1Z3ppbGxhOgpodHRwczovL2J1Z3ppbGxhLnJlZGhhdC5j
b20vc2hvd19idWcuY2dpP2lkPTk3MzIwNQoKU2lnbmVkLW9mZi1ieTogUGF1bG8gRmxhYmlhbm8g
U21vcmlnbyA8cGZzbW9yaWdvQGJyLmlibS5jb20+ClNpZ25lZC1vZmYtYnk6IFJvYmJpZSBIYXJ3
b29kIDxyaGFyd29vZEByZWRoYXQuY29tPgotLS0KIGdydWItY29yZS9rZXJuL2llZWUxMjc1L2Nt
YWluLmMgIHwgNSArKysrLQogZ3J1Yi1jb3JlL3ZpZGVvL2llZWUxMjc1LmMgICAgICAgfCA5ICsr
KysrKy0tLQogaW5jbHVkZS9ncnViL2llZWUxMjc1L2llZWUxMjc1LmggfCAyICsrCiAzIGZpbGVz
IGNoYW5nZWQsIDEyIGluc2VydGlvbnMoKyksIDQgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEv
Z3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvY21haW4uYyBiL2dydWItY29yZS9rZXJuL2llZWUxMjc1
L2NtYWluLmMKaW5kZXggZTc0ZGUzMjQ4Li44MTBhMDg5YTkgMTAwNjQ0Ci0tLSBhL2dydWItY29y
ZS9rZXJuL2llZWUxMjc1L2NtYWluLmMKKysrIGIvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvY21h
aW4uYwpAQCAtODksNyArODksMTAgQEAgZ3J1Yl9pZWVlMTI3NV9maW5kX29wdGlvbnMgKHZvaWQp
CiAgIH0KIAogICBpZiAocmMgPj0gMCAmJiBncnViX3N0cm5jbXAgKHRtcCwgIklCTSIsIDMpID09
IDApCi0gICAgZ3J1Yl9pZWVlMTI3NV9zZXRfZmxhZyAoR1JVQl9JRUVFMTI3NV9GTEFHX05PX1RS
RUVfU0NBTk5JTkdfRk9SX0RJU0tTKTsKKyAgICB7CisgICAgICBncnViX2llZWUxMjc1X3NldF9m
bGFnIChHUlVCX0lFRUUxMjc1X0ZMQUdfTk9fVFJFRV9TQ0FOTklOR19GT1JfRElTS1MpOworICAg
ICAgZ3J1Yl9pZWVlMTI3NV9zZXRfZmxhZyAoR1JVQl9JRUVFMTI3NV9GTEFHX0RJU0FCTEVfVklE
RU9fU1VQUE9SVCk7CisgICAgfQogCiAgIC8qIE9sZCBNYWNzIGhhdmUgbm8ga2V5IHJlcGVhdCwg
bmV3ZXIgb25lcyBoYXZlIGZ1bGx5IHdvcmtpbmcgb25lLgogICAgICBUaGUgb25lcyBpbmJldHdl
ZW4gd2hlbiByZXBlYXRlZCBrZXkgZ2VuZXJhdGVzIGFuIGVzY2FvZSBzZXF1ZW5jZQpkaWZmIC0t
Z2l0IGEvZ3J1Yi1jb3JlL3ZpZGVvL2llZWUxMjc1LmMgYi9ncnViLWNvcmUvdmlkZW8vaWVlZTEy
NzUuYwppbmRleCBjYTNkM2MzYjIuLjU1OTJlNGJiNyAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL3Zp
ZGVvL2llZWUxMjc1LmMKKysrIGIvZ3J1Yi1jb3JlL3ZpZGVvL2llZWUxMjc1LmMKQEAgLTM1MSw5
ICszNTEsMTIgQEAgc3RhdGljIHN0cnVjdCBncnViX3ZpZGVvX2FkYXB0ZXIgZ3J1Yl92aWRlb19p
ZWVlMTI3NV9hZGFwdGVyID0KIAogR1JVQl9NT0RfSU5JVChpZWVlMTI3NV9mYikKIHsKLSAgZmlu
ZF9kaXNwbGF5ICgpOwotICBpZiAoZGlzcGxheSkKLSAgICBncnViX3ZpZGVvX3JlZ2lzdGVyICgm
Z3J1Yl92aWRlb19pZWVlMTI3NV9hZGFwdGVyKTsKKyAgaWYgKCEgZ3J1Yl9pZWVlMTI3NV90ZXN0
X2ZsYWcgKEdSVUJfSUVFRTEyNzVfRkxBR19ESVNBQkxFX1ZJREVPX1NVUFBPUlQpKQorICAgIHsK
KyAgICAgIGZpbmRfZGlzcGxheSAoKTsKKyAgICAgIGlmIChkaXNwbGF5KQorICAgICAgICBncnVi
X3ZpZGVvX3JlZ2lzdGVyICgmZ3J1Yl92aWRlb19pZWVlMTI3NV9hZGFwdGVyKTsKKyAgICB9CiB9
CiAKIEdSVUJfTU9EX0ZJTkkoaWVlZTEyNzVfZmIpCmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIv
aWVlZTEyNzUvaWVlZTEyNzUuaCBiL2luY2x1ZGUvZ3J1Yi9pZWVlMTI3NS9pZWVlMTI3NS5oCmlu
ZGV4IDRmNmU2YWFhMC4uZGIwZWM1ZjRjIDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvaWVlZTEy
NzUvaWVlZTEyNzUuaAorKysgYi9pbmNsdWRlL2dydWIvaWVlZTEyNzUvaWVlZTEyNzUuaApAQCAt
MTQ1LDYgKzE0NSw4IEBAIGVudW0gZ3J1Yl9pZWVlMTI3NV9mbGFnCiAgIEdSVUJfSUVFRTEyNzVf
RkxBR19QT1dFUl9WTSwKIAogICBHUlVCX0lFRUUxMjc1X0ZMQUdfUE9XRVJfS1ZNLAorCisgIEdS
VUJfSUVFRTEyNzVfRkxBR19ESVNBQkxFX1ZJREVPX1NVUFBPUlQKIH07CiAKIGV4dGVybiBpbnQg
RVhQT1JUX0ZVTkMoZ3J1Yl9pZWVlMTI3NV90ZXN0X2ZsYWcpIChlbnVtIGdydWJfaWVlZTEyNzVf
ZmxhZyBmbGFnKTsKLS0gCjIuNDYuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
