Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C167AD767FB
	for <grub-devel@archiver.kernel.org>; Thu, 31 Oct 2024 19:44:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t6b4z-0007iV-VB; Thu, 31 Oct 2024 15:43:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1t6b4q-0006sh-7j
 for grub-devel@gnu.org; Thu, 31 Oct 2024 15:43:28 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1t6b4m-00038M-Lz
 for grub-devel@gnu.org; Thu, 31 Oct 2024 15:43:27 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1730403794;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=zrFosGhhrE6VP61BEmV6jhjH+3Lz0+4s3zHftO3QO8Q=;
 b=d+inDq+8yI0Edh+CHtUjeJA35wtnWjEFJRa7zdSx3OTCeF5/jbIMFeXa/GORyZkg+0bkk4
 IrXuBSzgXuB4B/QoKxOH2G5tSN4FhlhZkiFIpCmP5L7V6C4B1Z5WsOeP/RduOsCrlOavWq
 7Mvg455X8Z9rwLYhs7+3qmzIS0cxSCw=
Received: from mx-prod-mc-04.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-649-J_9gAT9iPqKFy0vxeGuACw-1; Thu,
 31 Oct 2024 15:43:13 -0400
X-MC-Unique: J_9gAT9iPqKFy0vxeGuACw-1
Received: from mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.40])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-04.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 41FF91955DD6
 for <grub-devel@gnu.org>; Thu, 31 Oct 2024 19:43:12 +0000 (UTC)
Received: from lsandova-thinkpadp1gen5.rmtmx.csb (unknown [10.2.16.52])
 by mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 683F21956054
 for <grub-devel@gnu.org>; Thu, 31 Oct 2024 19:43:11 +0000 (UTC)
From: Leo Sandoval <lsandova@redhat.com>
To: grub-devel@gnu.org
Subject: [PATCH v1 08/15] misc: align struct efi_variable better...
Date: Thu, 31 Oct 2024 13:42:51 -0600
Message-ID: <20241031194258.246417-9-lsandova@redhat.com>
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

RnJvbTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgoKLS0tCiBpbmNsdWRlL2dydWIv
ZWZpZW11L3J1bnRpbWUuaCB8IDIgKy0KIGluY2x1ZGUvZ3J1Yi90eXBlcy5oICAgICAgICAgIHwg
MSArCiAyIGZpbGVzIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlm
ZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9lZmllbXUvcnVudGltZS5oIGIvaW5jbHVkZS9ncnViL2Vm
aWVtdS9ydW50aW1lLmgKaW5kZXggMmZmNDI5ODQ1Li42MzYzZmQ1MjIgMTAwNjQ0Ci0tLSBhL2lu
Y2x1ZGUvZ3J1Yi9lZmllbXUvcnVudGltZS5oCisrKyBiL2luY2x1ZGUvZ3J1Yi9lZmllbXUvcnVu
dGltZS5oCkBAIC0zMyw1ICszMyw1IEBAIHN0cnVjdCBlZmlfdmFyaWFibGUKICAgZ3J1Yl91aW50
MzJfdCBuYW1lbGVuOwogICBncnViX3VpbnQzMl90IHNpemU7CiAgIGdydWJfZWZpX3VpbnQzMl90
IGF0dHJpYnV0ZXM7Ci19IEdSVUJfUEFDS0VEOworfSBHUlVCX1BBQ0tFRCBHUlVCX0FMSUdORUQo
OCk7CiAjZW5kaWYgLyogISBHUlVCX0VGSV9FTVVfUlVOVElNRV9IRUFERVIgKi8KZGlmZiAtLWdp
dCBhL2luY2x1ZGUvZ3J1Yi90eXBlcy5oIGIvaW5jbHVkZS9ncnViL3R5cGVzLmgKaW5kZXggMDY0
MDY2ZTJlLi41OWUwMzAyNjggMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi90eXBlcy5oCisrKyBi
L2luY2x1ZGUvZ3J1Yi90eXBlcy5oCkBAIC0zMCw2ICszMCw3IEBACiAjZWxzZQogI2RlZmluZSBH
UlVCX1BBQ0tFRCBfX2F0dHJpYnV0ZV9fICgocGFja2VkKSkKICNlbmRpZgorI2RlZmluZSBHUlVC
X0FMSUdORUQoeCkgX19hdHRyaWJ1dGVfXygoYWxpZ25lZCAoeCkpKQogCiAjaWZkZWYgR1JVQl9C
VUlMRAogIyBkZWZpbmUgR1JVQl9DUFVfU0laRU9GX1ZPSURfUAlCVUlMRF9TSVpFT0ZfVk9JRF9Q
Ci0tIAoyLjQ2LjIKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
