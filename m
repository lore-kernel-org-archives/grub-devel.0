Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E6315EF99EA
	for <grub-devel@archiver.kernel.org>; Sat, 14 Feb 2026 00:19:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vr3Mu-0000Gc-HZ; Fri, 13 Feb 2026 19:18:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vr3Ms-0000GM-3a
 for grub-devel@gnu.org; Fri, 13 Feb 2026 19:18:38 -0500
Received: from mail-qt1-x831.google.com ([2607:f8b0:4864:20::831])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vr3Mq-00014Y-GG
 for grub-devel@gnu.org; Fri, 13 Feb 2026 19:18:37 -0500
Received: by mail-qt1-x831.google.com with SMTP id
 d75a77b69052e-506a019a7f3so16662661cf.3
 for <grub-devel@gnu.org>; Fri, 13 Feb 2026 16:18:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1771028315; x=1771633115; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=hRxKxetLBJOmI4CJA/Br9h7o6zr6PCBKjVQFK753vZ0=;
 b=JwOIErVHIfjZKWaAnOkxg+Qz1+5P3yRCPncSidopsXqaHjkX7YQG4xkNNZay+lNdxn
 /u52uDFcUQ/JiA4klE3cc9G/D4Vg+qFiluZrfpnHlpVosD6Hycmi23XeLKZhv9YX6IgT
 BFmVrWfVNLhzNQtCr426sjis/eBTteTf5HBw7N+Irj6RcgyvJoSrnx0SnVoC8FcZ2Tx2
 5GaKfhMCopNNgJ2wgQ5moARBSohVNjLrRAQ02YATBAUUfJPQaYcwfK3gDtYwQoQXWe/U
 CvVgwX3SYud1a2dpUaQOdP4PBf9rVOq8MRUVFd9KeTzEzrQb9bY0NTSTWTkOx471oaQO
 m14Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1771028315; x=1771633115;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=hRxKxetLBJOmI4CJA/Br9h7o6zr6PCBKjVQFK753vZ0=;
 b=lwx7qhXNYp8zom+v4Yl0dbP7OasOG/ZXkpUr3LQ7IUGssTdzZ7HFlmka7azpzTqPBS
 fMNhCZ9HIJXnF1XxknEx/A54ZF+y4TYetCow5U+F+K/LJdWHsLwksrEpXSii2S4OQJlh
 0OvIoM8AV/Oa9Mcud62hJ4ara0p9do1DKUKL3VKVkFqPSRWpV1DMa1dFS8kXTvJsy9n4
 lRX3Dz/we70VksHrZ5CGV+W3BLO/8YRNhJ0XqB6WWLjCtnvlMWBlz5KRiDnVpRZPAJb6
 l97LPzlVXxK4/MMY6Mx6tK9gGR2YE/s0VMSMaocZ2RBrZgwMgaHN/DkT5Sb5rFCgOtIL
 HXXw==
X-Gm-Message-State: AOJu0Yy1XfBfBRvwuSUmtFMqE/cDqLHcT0ZdCfqGs5trcHqaEIbH5zzW
 RaadcM0+YkynmO3EcT8jRhjmO1aDCCfgGtUs1Vq19PHitl+hYG8ewiAxmOhfmg==
X-Gm-Gg: AZuq6aK7Jk5FKCqGOZRsOyuBNCon8Z3OWt3pGmSqgh5Bv8zvtcW1K5lDbu/aHoHKS8g
 siGFrKIGKBm3O6kszkbGXCwlwaFtQuHLM4aCNtIPXCHsg0eygPqd80VShkDCNuWXQxarIxqWiKa
 w9yxmdHuvEBcqRSaCIYCyi3rqYXeRIlDLzRv6HVINcw3WtomQkJ7HzuYdO1I4vAclCjp0928c16
 KkmyWnPbDQ/RtroG1PH+10pwYIZniLX/HNMz0RhiYGjROylFk9au/uy18d/c4vfDuMy0FqjlOE+
 ZxTbNYK/UllXIHlezu2fszdSO9SH2/zrTWYCIGZaeQZLjBOSTyCe0HxpwsDE4kZ1Okb+2cmAvCn
 xqsd5vNCUjN0UXM9Zyy5R06sv1b9OADjVK14kwm0RwIcTiaPTRhae7nVHqNZzoAhEJgQY7bV+6h
 pLso1KX7o33C98N6oOr7wZjgopGXZiYXJ1sBQ=
X-Received: by 2002:ac8:58d1:0:b0:4d2:4df8:4cb5 with SMTP id
 d75a77b69052e-506b3f830f9mr18685111cf.4.1771028314923; 
 Fri, 13 Feb 2026 16:18:34 -0800 (PST)
Received: from localhost.localdomain ([2602:47:d950:ab00:9e6b:ff:fe52:2d0a])
 by smtp.googlemail.com with ESMTPSA id
 6a1803df08f44-8971cc7bd20sm76795006d6.2.2026.02.13.16.18.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 13 Feb 2026 16:18:34 -0800 (PST)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org,
	dkiper@net-space.pl
Cc: Nicholas Vinson <nvinson234@gmail.com>
Subject: [PATCH 0/3] C23 string func() handling updates
Date: Fri, 13 Feb 2026 19:18:02 -0500
Message-ID: <cover.1771026876.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.53.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::831;
 envelope-from=nvinson234@gmail.com; helo=mail-qt1-x831.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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

V2l0aCBDMjMsIHRoZSBmb2xsb3dpbmcgMTIgZnVuY3Rpb25zIHdlcmUgdXBkYXRlZCB0byBoYXZl
ICdjb25zdC1hd2FyZScKcmV0dXJuIHR5cGVzOgoKYnNlYXJjaCgpLCBic2VhcmNoX3MoKSwgbWVt
Y2hyKCksIHN0cmNocigpLCBzdHJwYnJrKCksIHN0cnJjaHIoKSwKc3Ryc3RyKCksIHdjc2Nocigp
LCB3Y3NwYnJrKCksIHdjc3JjaHIoKSwgd2Nzc3RyKCksIGFuZCB3bWVtY2hyKCkuCgpPZiB0aGVz
ZSBmdW5jdGlvbnMsIHN0cmNocigpLCBzdHJwYnJrKCksIHN0cnJjaHIoKSwgYW5kIHN0cnN0cigp
LCBhcmUKdXNlZCB3aXRoaW4gR1JVQiwgYW5kIGZvciAzIG9mIHRoZXNlIGZ1bmN0aW9ucywgc3Ry
Y2hyKCksIHN0cnJjaHIoKSwgYW5kCnN0cnN0cigpLCBzb21lIG9mIHRoZWlyIGNhbGxzIHdpdGhp
biBHUlVCIGFyZSBub3cgcmVzdWx0aW5nIGluCmNvbXBpbGUtdGltZSBlcnJvcnMgZHVlIHRvIHRo
ZSBDMjMgY2hhbmdlcyBhbmQgJ2Rpc2NhcmRpbmcgcXVhbGlmaWVyJwplcnJvcnMuIFRoZSBlcnJv
cnMgYXJlIGdlbmVyYXRlZCBieSBlbGV2YXRpbmcgJ2Rpc2NhcmRpbmcgcXVhbGlmaWVyJwp3YXJu
aW5ncyB0byBlcnJvci1sZXZlbC4gQSBwcm9tb3Rpb24gR1JVQidzIGJ1aWxkIHN5c3RlbSBkZWZh
dWx0cyB0bwpkb2luZy4KCk1vc3Qgb2YgdGhlIGNoYW5nZXMgdGhpcyBwYXRjaCBzZXJpZXMgbWFr
ZXMgdG8gZml4IHRoZXNlIGVycm9ycyBhcmUKc2ltcGxlIGFuZCBvbmx5IHJlcXVpcmluZyBjaGFu
Z2luZyBhIHZhcmlhYmxlJ3MgdHlwZSBmcm9tICdjaGFyIConIHRvCidjb25zdCBjaGFyIConLiAg
SG93ZXZlciwgdGhlIGNoYW5nZXMgaW4gb2ZwYXRoLmMgYXJlIG1vcmUgaW52b2x2ZWQgYXMKdGhl
eSBhbHNvIHVwZGF0ZSB0aGUgd2F5IGxlbmd0aHMgYXJlIGNhbGN1bGF0ZWQgYW5kICpwcmludGYo
KSBmdW5jdGlvbnMKYXJlIGNhbGxlZCBhcyBhIHJlc3VsdCBvZiB0aGVzZSBDMjMgY2hhbmdlcy4K
CkZ1cnRoZXJtb3JlLCB0aGUgY2hhbmdlcyBhcmUgbmVlZGVkIGFzIEMgcnVudGltZSBsaWJyYXJp
ZXMsIG5vdGFibHkKZ2xiYyBzdGFydGluZyB3aXRoIHZlcnNpb24gMi40MywgYXJlIGltcGxlbWVu
dGluZyB0aGUgY2hhbmdlcyB0aGUgQzIzCnN0YW5kYXJkIHJlcXVpcmVzLgoKU2lnbmVkLW9mZi1i
eTogTmljaG9sYXMgVmluc29uIDxudmluc29uMjM0QGdtYWlsLmNvbT4KCk5pY2hvbGFzIFZpbnNv
biAoMyk6CiAgZ3J1Yi1jb3JlL29zZGVwL2xpbnV4L29mcGF0aC5jOiBVcGRhdGUgc3Ryc3RyKCkg
Y2FsbHMKICB1dGlsL3Byb2JlLmM6IHNhdmUgc3RycmNocigpIHJldCB2YWwgdG8gY29uc3QgZGF0
YSBwdHIuCiAgdXRpbC9yZXNvbHZlLmM6IFNhdmUgc3RyW3JdY2hyKCkgcmV0IHZhbCB0byBjb25z
dCBkYXRhIHB0cgoKIGdydWItY29yZS9vc2RlcC9saW51eC9vZnBhdGguYyB8IDI1ICsrKysrKysr
KysrKy0tLS0tLS0tLS0tLS0KIHV0aWwvcHJvYmUuYyAgICAgICAgICAgICAgICAgICB8ICA2ICsr
Ky0tLQogdXRpbC9yZXNvbHZlLmMgICAgICAgICAgICAgICAgIHwgMTAgKysrKystLS0tLQogMyBm
aWxlcyBjaGFuZ2VkLCAyMCBpbnNlcnRpb25zKCspLCAyMSBkZWxldGlvbnMoLSkKCi0tIAoyLjUz
LjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnVi
LWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUu
b3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
