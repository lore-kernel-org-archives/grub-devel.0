Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 27DB6CE7AA5
	for <grub-devel@archiver.kernel.org>; Fri,  6 Sep 2024 01:38:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1smNv2-0007V1-Rv; Thu, 05 Sep 2024 21:37:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1smNv1-0007Uq-H1
 for grub-devel@gnu.org; Thu, 05 Sep 2024 21:37:47 -0400
Received: from mail-yb1-xb31.google.com ([2607:f8b0:4864:20::b31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1smNuz-00031p-Jd
 for grub-devel@gnu.org; Thu, 05 Sep 2024 21:37:47 -0400
Received: by mail-yb1-xb31.google.com with SMTP id
 3f1490d57ef6-e1d06c728b8so1604434276.0
 for <grub-devel@gnu.org>; Thu, 05 Sep 2024 18:37:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1725586663;
 x=1726191463; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=+/y2eK0afLB7ncjwThX8UujtYjyom+VhCUlOkivuyUU=;
 b=y02II7NigxY2LlLztB/0MaDb3CxC4+7w0EHFUUeSwV+3u3Vvt9G5vj+YmON0SIGu7Q
 pygnye1P5XJcm4ngtl1JP4zbRUJUQdW1EhzcaeW4il8Dy/UOOQ+C645srDPnCLXnuJGH
 QJpdoOHT/ADM4xZ7l0UFMIcCJcnJYEmOLuFWTr0QwDOIZMzQnKgusfF3OQQPvk3EcY/t
 KOOoXZCuf07kozchHyUoD+tZ2mZKPj5mkM654xO7O9cWOkMscVLwjxUpnztdlb0qPYWp
 kgIzeJ5pqglEv+u4VV+wwvtFHojUs96J/IBYjNh29BOlwSXpz4ALUJklqFI878Tuy3Qn
 86dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725586663; x=1726191463;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=+/y2eK0afLB7ncjwThX8UujtYjyom+VhCUlOkivuyUU=;
 b=TVOy4p8SjGbtEz92ZhBKmpYNIKUuKI5Zb6E1Qn1iXpzigPoBEid/IrzsMnsuGSdvM2
 L8Y3kwCSi7BC7QNeDmpYg5viu6tuWxsj3nKY7ZAHqvtrcw/UHPD8U2FICLPtSXwHJR+f
 4QLVChxjXJIQRYZBYYAstkqJE48W6x/70Q6dEJ6TKP09pF8DUt+QsFS0aUQGbTzxIHEH
 v4KDnm/stJ6t87SsG8qC1GzzQExTL9Gm0Y27P1C+DMOWFXjFCHLxb0KZauU7M3FGcsye
 XEW1PbAegMBF3qT+MdMe1PPN0/PW2ddL5ou97I0l05na4AxAvdE5hixK883/Qe0vymTO
 +Fig==
X-Gm-Message-State: AOJu0YzTssRsyHzEjdHvvo4TbFxWOpBi+5IKQjcn6S1uZb18cRFRu9pf
 PPNmSn5Tw8KtNgyFM/NufwUc7n1JM2nxTSE+BC3FPFxKTa7qAGzSjpC+2poaBLZW4MHvsz/tIas
 =
X-Google-Smtp-Source: AGHT+IHb2bL1xNONNoGOUuBPHsPWf53O2cwpvLr4WYtPsjEe71khcMOEmBywyC1ZNmqYrzfSeiHDZg==
X-Received: by 2002:a05:690c:f94:b0:6b7:a7b3:8da3 with SMTP id
 00721157ae682-6db44dff75dmr13732977b3.19.1725586663205; 
 Thu, 05 Sep 2024 18:37:43 -0700 (PDT)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-6d2d39c72c1sm30502627b3.24.2024.09.05.18.37.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 05 Sep 2024 18:37:42 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>
Cc: Andrew Hamilton <adhamilt@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH] docs: Fix incorrect and potentially confusing language and
 minor formatting
Date: Thu,  5 Sep 2024 20:37:11 -0500
Message-Id: <20240906013711.375113-1-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::b31;
 envelope-from=development@efficientek.com; helo=mail-yb1-xb31.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

U2lnbmVkLW9mZi1ieTogR2xlbm4gV2FzaGJ1cm4gPGRldmVsb3BtZW50QGVmZmljaWVudGVrLmNv
bT4KLS0tCiBkb2NzL2dydWIudGV4aSB8IDE1ICsrKysrKystLS0tLS0tLQogMSBmaWxlIGNoYW5n
ZWQsIDcgaW5zZXJ0aW9ucygrKSwgOCBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9kb2NzL2dy
dWIudGV4aSBiL2RvY3MvZ3J1Yi50ZXhpCmluZGV4IDYzZTc5NmEzYTczOC4uZTZlNWVmYTA1ZTZj
IDEwMDY0NAotLS0gYS9kb2NzL2dydWIudGV4aQorKysgYi9kb2NzL2dydWIudGV4aQpAQCAtNDUz
OCwxMSArNDUzOCwxMiBAQCBmaWxlcy4KIAogQG5vZGUgZW11bmV0X21vZHVsZQogQHNlY3Rpb24g
ZW11bmV0Ci1UaGlzIG1vZHVsZSBwcm92aWRlcyBzdXBwb3J0IGZvciBhbiBlbXVsYXRlZCBuZXR3
b3JrIGNhcmQgaW4gR1JVQi4KK1RoaXMgbW9kdWxlIHByb3ZpZGVzIHN1cHBvcnQgZm9yIG5ldHdv
cmtpbmcgaW4gR1JVQiBvbiB0aGUgZW11IHBsYXRmb3JtLgogCiBAbm9kZSBlbXVwY2lfbW9kdWxl
CiBAc2VjdGlvbiBlbXVwY2kKLVRoaXMgbW9kdWxlIHByb3ZpZGVzIHN1cHBvcnQgZm9yIGFuIGVt
dWxhdGVkIFBDSSBidXMgaW4gR1JVQi4KK1RoaXMgbW9kdWxlIHByb3ZpZGVzIHN1cHBvcnQgZm9y
IGFjY2Vzc2luZyB0aGUgUENJIGJ1cyBpbiBHUlVCIG9uIHRoZSBlbXUKK3BsYXRmb3JtLgogCiBA
bm9kZSBlcm9mc19tb2R1bGUKIEBzZWN0aW9uIGVyb2ZzCkBAIC00Nzg0LDggKzQ3ODUsOCBAQCBp
bWFnZSBzdXBwb3J0LCBhbmQgaWNvbiBzdXBwb3J0LgogCiBAbm9kZSBnZnh0ZXJtX21vZHVsZQog
QHNlY3Rpb24gZ2Z4dGVybQotVGhpcyBtb2R1bGUgcHJvdmlkZXMgc3VwcG9ydCBmb3IgZGlzcGxh
eWluZyBhIGdyYXBoaWNhbCB0ZXJtaW5hbCBpbnRlcmZhY2UgZnJvbQotR1JVQi4KK1RoaXMgbW9k
dWxlIHByb3ZpZGVzIHN1cHBvcnQgZm9yIGRpc3BsYXlpbmcgYSB0ZXJtaW5hbCBhbmQgbWVudSBp
bnRlcmZhY2UgZnJvbQorR1JVQiB1c2luZyBncmFwaGljcyBtb2RlLgogCiBAbm9kZSBnZnh0ZXJt
X2JhY2tncm91bmRfbW9kdWxlCiBAc2VjdGlvbiBnZnh0ZXJtX2JhY2tncm91bmQKQEAgLTUxMDUs
OCArNTEwNiw3IEBAIGF0IHRoZSB0aW1lIG9mIHdyaXRpbmcuCiBAbm9kZSBtZW1kaXNrX21vZHVs
ZQogQHNlY3Rpb24gbWVtZGlzawogVGhpcyBtb2R1bGUgcHJvdmlkZXMgc3VwcG9ydCBmb3IgYSBt
ZW1kaXNrIGRldmljZS4gQSBtZW1kaXNrIGlzIGEgbWVtb3J5IG1hcHBlZAotZW11bGF0ZWQgZGlz
ayBsaWtlbHkgb25seSBwb3NzaWJsZSBpbiBsZWdhY3kgZW52aXJvbm1lbnQgc3VjaCBhcyB3aXRo
IGEgbGVnYWN5Ci1CSU9TIG9wZXJhdGluZyBpbiAxNi1iaXQgbW9kZS4KK2VtdWxhdGVkIGRpc2su
CiAKIEBub2RlIG1lbXJ3X21vZHVsZQogQHNlY3Rpb24gbWVtcncKQEAgLTU0NzUsOCArNTQ3NSw3
IEBAIGxpa2UgaW50ZXJmYWNlIHRvIHNvbWUgR1JVQiBpbnRlcm5hbCBkYXRhLgogCiBAbm9kZSBw
cm9ncmVzc19tb2R1bGUKIEBzZWN0aW9uIHByb2dyZXNzCi1UaGlzIG1vZHVsZSBwcm92aWRlcyBz
dXBwb3J0IGZvciBzaG93aW5nIGZpbGUgbG9hZGluZyBwcm9ncmVzcyB0byB0aGUKLXRlcm1pbmFs
LgorVGhpcyBtb2R1bGUgcHJvdmlkZXMgc3VwcG9ydCBmb3Igc2hvd2luZyBmaWxlIGxvYWRpbmcg
cHJvZ3Jlc3MgdG8gdGhlIHRlcm1pbmFsLgogCiBAbm9kZSBweGVfbW9kdWxlCiBAc2VjdGlvbiBw
eGUKLS0gCjIuMzQuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
