Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 886A0E77188
	for <grub-devel@archiver.kernel.org>; Sat,  4 Jan 2025 20:14:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tUAXG-0000Rc-2d; Sat, 04 Jan 2025 15:14:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1tUAXE-0000QT-FX
 for grub-devel@gnu.org; Sat, 04 Jan 2025 15:14:12 -0500
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1tUAXC-0005DF-VG
 for grub-devel@gnu.org; Sat, 04 Jan 2025 15:14:12 -0500
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-43621d27adeso91433565e9.2
 for <grub-devel@gnu.org>; Sat, 04 Jan 2025 12:14:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1736021649; x=1736626449; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=5wvELGH/2hbBJ2VRLyv3XoJgxhuoW96/sgYESakC3pA=;
 b=bzZrnhtSHEBzdF2AaiZFa4XP17+7UgMh3adzcKk1AaCu4ydJXDY5fwvhyYijcYV7IU
 6afzDXyuLiN+0ybOfmA2nt6SIlG8LjQZLCeZ+1viRQIJP7VVACdqI2iWyj0+n4OZfrYL
 6ASvq+gNES4oAEJ9Lbf/DG1CnyH7/6LA3fQJkbCZcWhq7PzTeJ0i4Gl8ouxeBUyIHBhZ
 dv+9/M7CcC9aQ97w3wLd8AQNdS4OoUzQW3etUjBDE4SrF2ZxMJd0+1B2DfwZxhhn10Tr
 DuDA7Ve0k7/pnPeYK54HY7khuBQKkk6JMmTQ4GF83vRK5cM2S2J5KU91LqMlpvlX1u1G
 33hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1736021649; x=1736626449;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=5wvELGH/2hbBJ2VRLyv3XoJgxhuoW96/sgYESakC3pA=;
 b=kTpCf3a236RAy5iubOK8OymczP6ULRfncuVPEI7hqfXgC4PWLgDkHDyvI5UGptdL64
 ZQaNZKqXRjUu2XlD0kktMmBQGl37AdxxGWiXkWj5HCd3PKIer2ZnM2QnXdLc3iaFBC8Q
 EAkc8vXhKKkLs3ZxUK8OwMTZkQ2kwOZ5xu0clXMiG6TxMq8J6YZQ8mKNSkPXJg1XNxk1
 iLSDQFXX9Z/siwVArpHybQ2kHKfuGmf4EjfQSB1T3TQVJI+xyDm9zKP6fMawC2PC5NVJ
 DJIAAwVDqaZ+AkWJG+WKvX9Oei597GnMOBN666nsf9TW6+ohpSzwBxFZ0yhaumbuOAqe
 QK+g==
X-Forwarded-Encrypted: i=1;
 AJvYcCXnD8FjMha8RQN6IK3TZgZqJBQB+h18BLGjwakJfnqnVtLDlIbNZ01KjO5DXM4bKFV8jjgfwifZZmhC@gnu.org
X-Gm-Message-State: AOJu0YyWYq3GdUcVZDj6R3EXU9A+Gi+o60jUoLTVgRGHVPAWBKNR8tho
 +ydSsXm+3FWRx9cT1RfhTMV4gvy+CtExDqDu4nE6vAfMZBHp6GyPkY9XbGOw2YiKNNRZdp3t5Xo
 waMVHHfPnOfyPuwJG20HXq972uOIIw9sHxl0=
X-Gm-Gg: ASbGncuXHLUGumcvnpds0eFVJi5e1EyBU5Vwe8llvjjotyq1LcB8p4x5F6ItVVg2faI
 npt7jH+zGUX3ILJxMqupXWmk1A78tOjGHgiiV/dKWEdP5n6/PGGuF2AxKaR1PmmL1Gm5Y
X-Google-Smtp-Source: AGHT+IEf8sd91RCjyUy6o9vyGnLN62Q43zKq/dEb5+EX86/YErH1PwbnCr0F7IsAj9qLw8R8+9eG7yQogS/iRgNik8o=
X-Received: by 2002:a05:600c:468f:b0:434:f335:855 with SMTP id
 5b1f17b1804b1-43668b78324mr357294115e9.28.1736021648840; Sat, 04 Jan 2025
 12:14:08 -0800 (PST)
MIME-Version: 1.0
From: Patrick Plenefisch <simonpatp@gmail.com>
Date: Sat, 4 Jan 2025 15:13:57 -0500
Message-ID: <CAOCpoWftzmQZMx9vKeK_VPL1JsnX=nL+UyTK_-s72+z1YYg-rQ@mail.gmail.com>
Subject: [PATCH 3/6 v13] lvm: Match all lvm segments before validation
To: Scottie Shore <scottie.shore@gmail.com>, Daniel Kiper <dkiper@net-space.pl>,
 The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::336;
 envelope-from=simonpatp@gmail.com; helo=mail-wm1-x336.google.com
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

cHYgbWF0Y2hpbmcgbXVzdCBiZSBjb21wbGV0ZWx5IGZpbmlzaGVkIGJlZm9yZSB2YWxpZGF0aW5n
IGEKdm9sdW1lLCBvdGhlcndpc2UgcmVmZXJlbmNlZCByYWlkIHN0cmlwZXMgbWF5IG5vdCBoYXZl
IHB2CmRhdGEgYXBwbGllZCB5ZXQKClRoaXMgY2hhbmdlIGlzIHJlcXVpcmVkIGZvciBpbnRlZ3Jp
dHkgJiBjYWNoZXZvbCBzdXBwb3J0CgpTaWduZWQtb2ZmLWJ5OiBQYXRyaWNrIFBsZW5lZmlzY2gg
PHNpbW9ucGF0cEBnbWFpbC5jb20+ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5r
aXBlckBvcmFjbGUuY29tPgotLS0KIGdydWItY29yZS9kaXNrL2Rpc2tmaWx0ZXIuYyB8IDYgKysr
Ky0tCiAxIGZpbGUgY2hhbmdlZCwgNCBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQoKZGlm
ZiAtLWdpdCBhL2dydWItY29yZS9kaXNrL2Rpc2tmaWx0ZXIuYyBiL2dydWItY29yZS9kaXNrL2Rp
c2tmaWx0ZXIuYwppbmRleCA2MDYxOTVjMjYuLjgwMWIyNDk4NSAxMDA2NDQKLS0tIGEvZ3J1Yi1j
b3JlL2Rpc2svZGlza2ZpbHRlci5jCisrKyBiL2dydWItY29yZS9kaXNrL2Rpc2tmaWx0ZXIuYwpA
QCAtOTc5LDggKzk3OSw2IEBAIGdydWJfZGlza2ZpbHRlcl92Z19yZWdpc3RlciAoc3RydWN0IGdy
dWJfZGlza2ZpbHRlcl92ZyAqdmcpCgogICBmb3IgKGx2ID0gdmctPmx2czsgbHY7IGx2ID0gbHYt
Pm5leHQpCiAgICAgewotICAgICAgZ3J1Yl9lcnJfdCBlcnI7Ci0KICAgICAgIC8qIFJBSUQgMSBh
bmQgc2luZ2xlLWRpc2sgUkFJRCAwIGRvbid0IHVzZSBhIGNodW5rc2l6ZSBidXQgY29kZQogICAg
ICAgICAgYXNzdW1lcyBvbmUgc28gc2V0IG9uZS4gKi8KICAgICAgIGZvciAoaSA9IDA7IGkgPCBs
di0+c2VnbWVudF9jb3VudDsgaSsrKQpAQCAtOTkyLDYgKzk5MCwxMCBAQCBncnViX2Rpc2tmaWx0
ZXJfdmdfcmVnaXN0ZXIgKHN0cnVjdCBncnViX2Rpc2tmaWx0ZXJfdmcgKnZnKQogICAgICAgICAg
ICYmIGx2LT5zZWdtZW50c1tpXS5zdHJpcGVfc2l6ZSA9PSAwKQogICAgICAgICBsdi0+c2VnbWVu
dHNbaV0uc3RyaXBlX3NpemUgPSA2NDsKICAgICB9CisgICAgfQorICBmb3IgKGx2ID0gdmctPmx2
czsgbHY7IGx2ID0gbHYtPm5leHQpCisgICAgeworICAgICAgZ3J1Yl9lcnJfdCBlcnI7CgogICAg
ICAgZXJyID0gdmFsaWRhdGVfbHYobHYpOwogICAgICAgaWYgKGVycikKLS0gCjIuMzkuNQoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
