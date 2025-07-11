Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 42764C8303C
	for <grub-devel@archiver.kernel.org>; Fri, 11 Jul 2025 08:00:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ua8ft-00087m-Oq; Fri, 11 Jul 2025 04:00:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1ua8fr-00085N-JD
 for grub-devel@gnu.org; Fri, 11 Jul 2025 04:00:03 -0400
Received: from mail-wm1-x341.google.com ([2a00:1450:4864:20::341])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1ua8fp-0007Yd-EW
 for grub-devel@gnu.org; Fri, 11 Jul 2025 04:00:03 -0400
Received: by mail-wm1-x341.google.com with SMTP id
 5b1f17b1804b1-45363645a8eso13058655e9.1
 for <grub-devel@gnu.org>; Fri, 11 Jul 2025 01:00:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloud.com; s=cloud; t=1752220799; x=1752825599; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=+dDMSnTypoTyuCGt0pDU27lJckJxF47dCOtEXDG4mm4=;
 b=RMbIx3p/y7KXt6WCm4Hla1YmkN/21mRZbE81sIc/2rhLkz27REgPqMBCjkithp+VSs
 2PQCf84nrG2z3Hl/XILm8USWXAaY2d4GeMD5MhdIoG+vcMZQNLWQu1vrPacWt6tciC8t
 bfDtj9ZRMet3OO5eQpFbAh1BE73r1h4jUpGpI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1752220799; x=1752825599;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=+dDMSnTypoTyuCGt0pDU27lJckJxF47dCOtEXDG4mm4=;
 b=Qtpz235ueiJAPV1NQ9fMi420hZ5W781DXdKbu3OlFYsmYPv5Uldzzdwt7ryIJb59xP
 lHHnt2cJ1ARleZScP+xUkVggfoSjDVnmYGnMwff6yEY/cqsXUzZw8M/eVqr0jH6T4Nnq
 DgeYFweG1nt2A1MK8yMJdJaGCCdAFSaBYwbKmCPJQl5QOlSpxET1CMySGVE0UOdjp2Uu
 MimAA8cn3fJAH+YCwbbvYux0Fx5RfFb8yO4tpvFQfpIP2Yyx7KziK+bLD5P8to9+SqKF
 9hRTCgRfRDnXIJrGoyhNSxt51A4l6GTz6JNo8VyG8vpogKyDH7HPifd+y+Q//I7Lps05
 LYnw==
X-Gm-Message-State: AOJu0YwKDZvKUWlh0RoBF7dqXMWKwn8tLgaIHjmRZG3ssxg4UymhO3U9
 h81GpTNjAr3WeMNd1JC4DSPbYWuE2FZ5r/ynKeMy3cPr54XgknHoOQ96AB/cLc6EesIKmEdrDRn
 /BPO7HGzEnFd4
X-Gm-Gg: ASbGncuXVRLrezSPuKsXwObC6XHC0xin2iO2FJBR39IaQJ5R7fqPanJNoQzMtwUuF4x
 p/cHFJB5DqWLDPrv7fmc5Ie2++k8pgtfbW7CGOT6FNlp32n9AoEkOeOigC7FCVBRWpr0h1UQ/Y/
 UJVF8zB+JAPDm5vQH7znVLUgAcbwFJcw47M/Nl0wgMc3hkZwT5RA5X8TtV/MnZzvKjAMSVFF8r0
 kFi0UKsLWBiX2IEIcLJ7FU/kxxZFdTzXYhoDy1YvduCQ6iaBwSEggLe2yGgfVnqA8w8E6a/Olqb
 dKt3g4KePtl/GCXG7ioMCur21l9cc5HMNn6I9a0eM9iBv3b0pK4PaKUJ+oE57dqoXsBjKlkvpMV
 P8y3P+jEbqqydRzjfGEc+dlMIyS3DZ7+zHVDQg/eYtSvxB8TFzReLNcZiFvdec//8Fg==
X-Google-Smtp-Source: AGHT+IEtOFegF3slYu9so5jmY0sXYwsL0oYtM5pYanzhldFcod7gJwQv6lNOV9tCF7ftG6dmdm2Srw==
X-Received: by 2002:a05:600c:1c97:b0:43c:eeee:b70a with SMTP id
 5b1f17b1804b1-454f4259c3emr15148595e9.22.1752220799199; 
 Fri, 11 Jul 2025 00:59:59 -0700 (PDT)
Received: from localhost.localdomain (253.226.6.51.dyn.plus.net.
 [51.6.226.253]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-454d511cb48sm76596455e9.36.2025.07.11.00.59.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Jul 2025 00:59:58 -0700 (PDT)
To: grub-devel@gnu.org
Subject: [PATCH v2] loader/efi/linux: Return correct size from LoadFile
Date: Fri, 11 Jul 2025 08:59:50 +0100
Message-ID: <20250711075952.174504-1-frediano.ziglio@cloud.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::341;
 envelope-from=frediano.ziglio@cloud.com; helo=mail-wm1-x341.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Frediano Ziglio via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Frediano Ziglio <frediano.ziglio@cloud.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbSBVRUZJIHNwZWNpZmljYXRpb25zIDIuMTAsIHNlY3Rpb24gMTMuMi4yLAoiRUZJX0xPQURf
RklMRTJfUFJPVE9DT0wuTG9hZEZpbGUiIChzZWUKaHR0cHM6Ly91ZWZpLm9yZy9zcGVjcy9VRUZJ
LzIuMTAvMTNfUHJvdG9jb2xzX01lZGlhX0FjY2Vzcy5odG1sKSwKZm9yIEJ1ZmZlclNpemU6Cgog
ICAgT24gaW5wdXQgdGhlIHNpemUgb2YgQnVmZmVyIGluIGJ5dGVzLiBPbiBvdXRwdXQgd2l0aCBh
IHJldHVybiBjb2RlCiAgICBvZiBFRklfU1VDQ0VTUywgdGhlIGFtb3VudCBvZiBkYXRhIHRyYW5z
ZmVycmVkIHRvIEJ1ZmZlci4gT24gb3V0cHV0CiAgICB3aXRoIGEgcmV0dXJuIGNvZGUgb2YgRUZJ
X0JVRkZFUl9UT09fU01BTEwsIHRoZSBzaXplIG9mIEJ1ZmZlcgogICAgcmVxdWlyZWQgdG8gcmV0
cmlldmUgdGhlIHJlcXVlc3RlZCBmaWxlLgoKc28gc2V0ICpidWZmZXJfc2l6ZSBjb3JyZWN0bHku
CgpTaWduZWQtb2ZmLWJ5OiBGcmVkaWFubyBaaWdsaW8gPGZyZWRpYW5vLnppZ2xpb0BjbG91ZC5j
b20+Ci0tLQpDaGFuZ2VzIHNpbmNlIHYxOgotIGltcHJvdmVkIGNvbW1pdCBtZXNzYWdlCi0tLQog
Z3J1Yi1jb3JlL2xvYWRlci9lZmkvbGludXguYyB8IDEgKwogMSBmaWxlIGNoYW5nZWQsIDEgaW5z
ZXJ0aW9uKCspCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvbGludXguYyBiL2dy
dWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMKaW5kZXggMzZkZWEyOTMxLi5jYWVlYmUxZWMgMTAw
NjQ0Ci0tLSBhL2dydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMKKysrIGIvZ3J1Yi1jb3JlL2xv
YWRlci9lZmkvbGludXguYwpAQCAtMzYzLDYgKzM2Myw3IEBAIGdydWJfZWZpX2luaXRyZF9sb2Fk
X2ZpbGUyIChncnViX2VmaV9sb2FkX2ZpbGUyX3QgKnRoaXMsCiAKICAgZ3J1Yl9kcHJpbnRmICgi
bGludXgiLCAiUHJvdmlkaW5nIGluaXRyZCB2aWEgRUZJX0xPQURfRklMRTJfUFJPVE9DT0xcbiIp
OwogCisgICpidWZmZXJfc2l6ZSA9IGluaXRyZF9zaXplOwogICBpZiAoZ3J1Yl9pbml0cmRfbG9h
ZCAoJmluaXRyZF9jdHgsIGJ1ZmZlcikpCiAgICAgc3RhdHVzID0gR1JVQl9FRklfREVWSUNFX0VS
Uk9SOwogCi0tIAoyLjQzLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0
cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
