Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3BC47EE4987
	for <grub-devel@archiver.kernel.org>; Wed, 11 Sep 2024 09:42:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1soJr5-0002rV-Tk; Wed, 11 Sep 2024 05:41:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1soJr2-0002Vr-Gd
 for grub-devel@gnu.org; Wed, 11 Sep 2024 05:41:40 -0400
Received: from mail-lf1-x129.google.com ([2a00:1450:4864:20::129])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1soJr0-0006Rn-To
 for grub-devel@gnu.org; Wed, 11 Sep 2024 05:41:40 -0400
Received: by mail-lf1-x129.google.com with SMTP id
 2adb3069b0e04-53658f30749so6014213e87.3
 for <grub-devel@gnu.org>; Wed, 11 Sep 2024 02:41:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1726047695; x=1726652495; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=wg/fldWOZjEW+yzfo1YtSwnlB+EGfL+MAaoIWMGgDQs=;
 b=GoN6pZxmsswcPj0fu2UT7GbFgatzVIyUtffe4FGRYlFHobKq2kq3Z8uuT3GzvCWtAd
 I3UYg+PY/0y9zQnOwO0yhNflIIy187Egt7VIQpvCQl34/0sTQ681Zs/8aFSzT7TfEgnB
 JJf93oPM9dM0JmcGFUmXaz8eBOuyh5BpeY1of5+B85VdlhIl3lK8y3eIFs4HD+ILIlTd
 AzmfrsfHJUjYyk+LZvGHbE64jWOonfRMwxlCr/HVpJZwT622Igsr/Wy0f4fjnl9r8l6o
 XAf43kz01jkYvRtWFCzKN1zzod31uuuQv4PdK6Ilbly5ZxKatvE+S9IbdjVLNTyviMny
 Z60g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1726047695; x=1726652495;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=wg/fldWOZjEW+yzfo1YtSwnlB+EGfL+MAaoIWMGgDQs=;
 b=MoxsrwV790leiDIFuu5I9bqmYnubwBKubR+0tdPEFCQyTGjstvqlvw5TQICxtLUGy0
 5grU4LFWJ+xqtCpAjAED/ooSQckJBSAEp7vJovyEe9+/d/HsIMeq4Q0XyQKScoiqTyE0
 A3n4bFzwQirDjqQz2qYbSEoRiYPTU0O2d4wVHiSHL3bQwOmrH/1BwGGxehay9gOwy7WS
 MwsTC4oAr93vGJiWF+B1+Omr2irkYVQtK4jAPJHtlBPtPdVPWutQ2WJDrCRDzZWwXbA/
 zgm62mdyLsa9JsBw9AC6iI1Pe3e+wmAcd+pQoNc8DwBvGvQy9y9/Fy2elZUB54777sep
 HUJw==
X-Gm-Message-State: AOJu0YzhaW/NFfnhzF3ZqqYVKiUG/O1l+Rn2tdbhQANH4LHe8EVXf7wk
 02xGpCDrGaZkh4TJrBsIfP3HbKC849cKIk59ZoE6Mfan86ZHvQ+7LtXZvQ==
X-Google-Smtp-Source: AGHT+IG7ymevGJNqlnW2MRehQDe/5iTPbNO50Z815woPMenFYkp2JvGJcrpzWyoGX0nJXAUj80fMzA==
X-Received: by 2002:a05:6512:3e10:b0:530:aa3f:7889 with SMTP id
 2adb3069b0e04-5365880ff70mr11733512e87.56.1726047695123; 
 Wed, 11 Sep 2024 02:41:35 -0700 (PDT)
Received: from localhost ([5.166.20.5]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5365f868dadsm1493930e87.42.2024.09.11.02.41.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 11 Sep 2024 02:41:34 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH 7/8] Enable __clzsi2/__clzdi2 on arm
Date: Wed, 11 Sep 2024 12:41:24 +0300
Message-Id: <20240911094125.1813-7-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240911094125.1813-1-phcoder@gmail.com>
References: <20240911094125.1813-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::129;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x129.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

SXQncyBlbWl0dGVkIGJ5IGNsYW5nCi0tLQogZ3J1Yi1jb3JlL2tlcm4vY29tcGlsZXItcnQuYyB8
IDQgKy0tLQogaW5jbHVkZS9ncnViL2NvbXBpbGVyLXJ0LmggICB8IDUgKy0tLS0KIDIgZmlsZXMg
Y2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCA3IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dy
dWItY29yZS9rZXJuL2NvbXBpbGVyLXJ0LmMgYi9ncnViLWNvcmUva2Vybi9jb21waWxlci1ydC5j
CmluZGV4IDI5MDJlZDAzZC4uMTdhZTQzNWMxIDEwMDY0NAotLS0gYS9ncnViLWNvcmUva2Vybi9j
b21waWxlci1ydC5jCisrKyBiL2dydWItY29yZS9rZXJuL2NvbXBpbGVyLXJ0LmMKQEAgLTQxMCw3
ICs0MTAsNyBAQCBfX2FlYWJpX2xsc2wgKGdydWJfdWludDY0X3QgdSwgaW50IGIpCiAKICNlbmRp
ZgogCi0jaWYgZGVmaW5lZChfX21pcHNfXykgfHwgZGVmaW5lZChfX3Jpc2N2KSB8fCBkZWZpbmVk
KF9fc3BhcmNfXykKKyNpZiBkZWZpbmVkKF9fbWlwc19fKSB8fCBkZWZpbmVkKF9fcmlzY3YpIHx8
IGRlZmluZWQoX19zcGFyY19fKSB8fCBkZWZpbmVkKF9fYXJtX18pCiAvKiBCYXNlZCBvbiBsaWJn
Y2MgZnJvbSBnY2Mgc3VpdGUuICovCiBpbnQKIF9fY2x6c2kyIChncnViX3VpbnQzMl90IHZhbCkK
QEAgLTQzNiw5ICs0MzYsNyBAQCBfX2NsenNpMiAoZ3J1Yl91aW50MzJfdCB2YWwpCiAgICAgfQog
ICByZXR1cm4gKGkgLSB2YWwpOwogfQotI2VuZGlmCiAKLSNpZiBkZWZpbmVkKF9fbWlwc19fKSB8
fCBkZWZpbmVkKF9fcmlzY3YpIHx8IGRlZmluZWQoX19zcGFyY19fKQogaW50CiBfX2NsemRpMiAo
Z3J1Yl91aW50NjRfdCB2YWwpCiB7CmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvY29tcGlsZXIt
cnQuaCBiL2luY2x1ZGUvZ3J1Yi9jb21waWxlci1ydC5oCmluZGV4IDM2MzdkYjQ3ZS4uMjYwMTYw
ODhlIDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvY29tcGlsZXItcnQuaAorKysgYi9pbmNsdWRl
L2dydWIvY29tcGlsZXItcnQuaApAQCAtMTEwLDEyICsxMTAsOSBAQCBFWFBPUlRfRlVOQyAoX19h
ZWFiaV9sbHNyKSAoZ3J1Yl91aW50NjRfdCB1LCBpbnQgYik7CiAKICNlbmRpZgogCi0jaWYgZGVm
aW5lZChfX21pcHNfXykgfHwgZGVmaW5lZChfX3Jpc2N2KSB8fCBkZWZpbmVkKF9fc3BhcmNfXykK
KyNpZiBkZWZpbmVkKF9fbWlwc19fKSB8fCBkZWZpbmVkKF9fcmlzY3YpIHx8IGRlZmluZWQoX19z
cGFyY19fKSB8fCBkZWZpbmVkKF9fYXJtX18pCiBpbnQKIEVYUE9SVF9GVU5DIChfX2NsenNpMikg
KGdydWJfdWludDMyX3QgdmFsKTsKLSNlbmRpZgotCi0jaWYgZGVmaW5lZChfX21pcHNfXykgfHwg
ZGVmaW5lZChfX3Jpc2N2KSB8fCBkZWZpbmVkKF9fc3BhcmNfXykKIGludAogRVhQT1JUX0ZVTkMg
KF9fY2x6ZGkyKSAoZ3J1Yl91aW50NjRfdCB2YWwpOwogI2VuZGlmCi0tIAoyLjM5LjIKCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
