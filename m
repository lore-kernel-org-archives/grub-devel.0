Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B104FC3601E
	for <grub-devel@archiver.kernel.org>; Mon,  7 Apr 2025 08:30:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u1hrj-00042w-0H; Mon, 07 Apr 2025 04:29:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1u1hrf-0003tM-Qy
 for grub-devel@gnu.org; Mon, 07 Apr 2025 04:29:55 -0400
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1u1hrd-0002zc-CK
 for grub-devel@gnu.org; Mon, 07 Apr 2025 04:29:55 -0400
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-43d04dc73b7so45568005e9.3
 for <grub-devel@gnu.org>; Mon, 07 Apr 2025 01:29:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1744014590; x=1744619390; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=/X4QQ2piABnXmYIo/UFd9WPoDxj/I/oMQ0RK6efphUo=;
 b=QD4ghAncAgHJ2vkOvpuwXLv1Y0CBDZVeOroUwiweNCCLrECSy1g2najfE9XZgHAtlw
 OOs1eFV9SSqbCEqOOS4KVlKqN5MzjbgOD3iF88Yx85hoPok+PruafbsDkFv/cEW2vbgg
 AvvF/c85QMF6zM2SEXtZmfce3aInd7lxjJVu72ahMtgrkRBMPL02PnvE9pMeD9TPY5pX
 hn+f8vy5WFNO7fYh7CaX9743yJA4ZBcYQugFmMvohN6TNvdAfczeOXTB1dWKHKKCLwuR
 T/gRvmnq7tE3i124E2oRnd2RXOYzKgtK0ro+YQRU5949mpFNEDKt0kaX8aD0bamScat1
 Wtvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744014590; x=1744619390;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=/X4QQ2piABnXmYIo/UFd9WPoDxj/I/oMQ0RK6efphUo=;
 b=fYGQvZX+r/0agpe5o6xAN67LVUmhq7ojv7kI1XDIqz+vCLF3vLAf4gaFF0ane47KD/
 4IZMce9kyNNn3yLiBxqlll399KpBrzogQ/Qy4ThRgFbfJ4KlmeAhUSaLtuloE33kKyOl
 SwuonoA4bEfXqTlBeWg3MNPh4VNhBFkBLqx+mX5SbN6SqlDvOUcIuq1mDhH//sa1Caye
 +8LzklQQcsl5LzsekGNrHcJ/4M0vB54b+oqWr8yP7Y+S02OaVmbUbORrWfeRE+P4Q1QE
 dOKXX9P5Kj8DqoPfSGSJHzEbQpAwTu+BvAVemKOEC2B5CBifI9EecQlVKzmLARvIQAMg
 VD1A==
X-Gm-Message-State: AOJu0YziAqM+T7YFtv5sLTKRlvhX/TgJ+66JHyIIL7mgcbBuLGIrJ9gs
 0GIWlEcT7TzBk2pUQGX1Nl7XrK8phWDBdXlITUMTZEbsokrvDcckJIpRV/bqp29qAI3omkOQjZ4
 2
X-Gm-Gg: ASbGncsCxqg/mfuPIHxjzbZkE71JfSSTMQ486hEJdBFw2apx3XW1DO92FVNfzme7khs
 p+aiSDOE1vZ7sa6ZLNnenKVcXxx27QTLgQMguhIIPvTWTKDedYuruWNPF29gZxsVeUJd2sBQTFd
 k3Fs7a8Z0QkBbNBfPE8jnaFkI2fKeQFj7s3SvZI6RTY3snPWZag5pcZjG+8WthTYHyGDoJWZPbF
 QCmIlO+Wri67fRmtfqfKe9GdzqTKUkH83A1LDNztct1bi11X6Hq8Du1j0advQ9N4yficR41ZL1y
 ZM+eVGEQifaeMBKHte1i2Ly3qkxs8u/M+069hC2cmjREv1s++bPGp5BLgGZOmxAeiENP2k2q0Yg
 =
X-Google-Smtp-Source: AGHT+IGMEut478YvyYjLQ2jdK9/vL+XhJ2Mt//6UBS6AQG3LEUHp/YAaS8ygvf9WWG2wxKBEm3ysVg==
X-Received: by 2002:a5d:6489:0:b0:391:2dea:c9a5 with SMTP id
 ffacd0b85a97d-39d0de141camr8883975f8f.20.1744014590057; 
 Mon, 07 Apr 2025 01:29:50 -0700 (PDT)
Received: from localhost (111-240-140-117.dynamic-ip.hinet.net.
 [111.240.140.117]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2297865bd80sm75585845ad.118.2025.04.07.01.29.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Apr 2025 01:29:49 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v5 03/13] tss2: Fix the missing authCommand
Date: Mon,  7 Apr 2025 16:29:17 +0800
Message-ID: <20250407082927.13697-4-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250407082927.13697-1-glin@suse.com>
References: <20250407082927.13697-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::336;
 envelope-from=glin@suse.com; helo=mail-wm1-x336.google.com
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 mchang@suse.com, patrick.colp@oracle.com,
 Stefan Berger <stefanb@linux.ibm.com>, jejb@linux.ibm.com,
 Glenn Washburn <development@efficientek.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Z3J1Yl90cG0yX3JlYWRwdWJsaWMoKSBhbmQgZ3J1Yl90cG0yX3Rlc3RwYXJtcygpIGRpZG4ndCBj
aGVjawonYXV0aENvbW1hbmQnIHdoZW4gbWFyc2hhbGluZyB0aGUgaW5wdXQgZGF0YSBidWZmZXIu
IEN1cnJlbnRseSwgdGhlcmUgaXMKbm8gY2FsbGVyIHVzaW5nIG5vbi1OVUxMICdhdXRoQ29tbWFu
ZCcuIEhvd2V2ZXIsIHRvIGF2b2lkIHRoZSBwb3RlbnRpYWwKaXNzdWUsIHRoZSBjb25kaXRpb25h
bCBjaGVjayBpcyBhZGRlZCB0byBpbnNlcnQgJ2F1dGhDb21tYW5kJyBpbnRvIHRoZQppbnB1dCBi
dWZmZXIgaWYgbmVjZXNzYXJ5LgoKQWxzbyBmaXggYSBmZXcgcG9pbnRlciBjaGVja3MuCgpTaWdu
ZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KUmV2aWV3ZWQtYnk6IFN0ZWZhbiBC
ZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8
ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Ci0tLQogZ3J1Yi1jb3JlL2xpYi90c3MyL3RwbTJfY21k
LmMgfCAxMCArKysrKysrLS0tCiAxIGZpbGUgY2hhbmdlZCwgNyBpbnNlcnRpb25zKCspLCAzIGRl
bGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9saWIvdHNzMi90cG0yX2NtZC5jIGIv
Z3J1Yi1jb3JlL2xpYi90c3MyL3RwbTJfY21kLmMKaW5kZXggY2QwYzZmZDMxLi4yMTFkODA3ZDUg
MTAwNjQ0Ci0tLSBhL2dydWItY29yZS9saWIvdHNzMi90cG0yX2NtZC5jCisrKyBiL2dydWItY29y
ZS9saWIvdHNzMi90cG0yX2NtZC5jCkBAIC0zNDEsNiArMzQxLDggQEAgZ3J1Yl90cG0yX3JlYWRw
dWJsaWMgKGNvbnN0IFRQTUlfREhfT0JKRUNUX3Qgb2JqZWN0SGFuZGxlLAogICAvKiBNYXJzaGFs
ICovCiAgIGdydWJfdHBtMl9idWZmZXJfaW5pdCAoJmluKTsKICAgZ3J1Yl90cG0yX2J1ZmZlcl9w
YWNrX3UzMiAoJmluLCBvYmplY3RIYW5kbGUpOworICBpZiAoYXV0aENvbW1hbmQgIT0gTlVMTCkK
KyAgICBncnViX1RzczJfTVVfVFBNU19BVVRIX0NPTU1BTkRfTWFyc2hhbCAoJmluLCBhdXRoQ29t
bWFuZCk7CiAgIGlmIChpbi5lcnJvciAhPSAwKQogICAgIHJldHVybiBUUE1fUkNfRkFJTFVSRTsK
IApAQCAtMzk4LDcgKzQwMCw3IEBAIGdydWJfdHBtMl9sb2FkIChjb25zdCBUUE1JX0RIX09CSkVD
VF90IHBhcmVudF9oYW5kbGUsCiAgIC8qIE1hcnNoYWwgKi8KICAgZ3J1Yl90cG0yX2J1ZmZlcl9p
bml0ICgmaW4pOwogICBncnViX3RwbTJfYnVmZmVyX3BhY2tfdTMyICgmaW4sIHBhcmVudF9oYW5k
bGUpOwotICBpZiAoYXV0aENvbW1hbmQpCisgIGlmIChhdXRoQ29tbWFuZCAhPSBOVUxMKQogICAg
IGdydWJfVHNzMl9NVV9UUE1TX0FVVEhfQ09NTUFORF9NYXJzaGFsICgmaW4sIGF1dGhDb21tYW5k
KTsKICAgZ3J1Yl9Uc3MyX01VX1RQTTJCX01hcnNoYWwgKCZpbiwgaW5Qcml2YXRlLT5zaXplLCBp
blByaXZhdGUtPmJ1ZmZlcik7CiAgIGdydWJfVHNzMl9NVV9UUE0yQl9QVUJMSUNfTWFyc2hhbCAo
JmluLCBpblB1YmxpYyk7CkBAIC00NjEsOSArNDYzLDkgQEAgZ3J1Yl90cG0yX2xvYWRleHRlcm5h
bCAoY29uc3QgVFBNU19BVVRIX0NPTU1BTkRfdCAqYXV0aENvbW1hbmQsCiAKICAgLyogTWFyc2hh
bCAqLwogICBncnViX3RwbTJfYnVmZmVyX2luaXQgKCZpbik7Ci0gIGlmIChhdXRoQ29tbWFuZCkK
KyAgaWYgKGF1dGhDb21tYW5kICE9IE5VTEwpCiAgICAgZ3J1Yl9Uc3MyX01VX1RQTVNfQVVUSF9D
T01NQU5EX01hcnNoYWwgKCZpbiwgYXV0aENvbW1hbmQpOwotICBpZiAoaW5Qcml2YXRlKQorICBp
ZiAoaW5Qcml2YXRlICE9IE5VTEwpCiAgICAgZ3J1Yl9Uc3MyX01VX1RQTTJCX1NFTlNJVElWRV9N
YXJzaGFsICgmaW4sIGluUHJpdmF0ZSk7CiAgIGVsc2UKICAgICBncnViX3RwbTJfYnVmZmVyX3Bh
Y2tfdTE2ICgmaW4sIDApOwpAQCAtMTAyMyw2ICsxMDI1LDggQEAgZ3J1Yl90cG0yX3Rlc3RwYXJt
cyAoY29uc3QgVFBNVF9QVUJMSUNfUEFSTVNfdCAqcGFybXMsCiAgIC8qIE1hcnNoYWwgKi8KICAg
Z3J1Yl90cG0yX2J1ZmZlcl9pbml0ICgmaW4pOwogICBncnViX1RzczJfTVVfVFBNVF9QVUJMSUNf
UEFSTVNfTWFyc2hhbCAoJmluLCBwYXJtcyk7CisgIGlmIChhdXRoQ29tbWFuZCAhPSBOVUxMKQor
ICAgIGdydWJfVHNzMl9NVV9UUE1TX0FVVEhfQ09NTUFORF9NYXJzaGFsICgmaW4sIGF1dGhDb21t
YW5kKTsKICAgaWYgKGluLmVycm9yICE9IDApCiAgICAgcmV0dXJuIFRQTV9SQ19GQUlMVVJFOwog
Ci0tIAoyLjQzLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
