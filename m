Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8295CE77188
	for <grub-devel@archiver.kernel.org>; Mon,  6 Jan 2025 07:07:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tUhBl-0001TA-0U; Mon, 06 Jan 2025 02:06:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tUhBi-0001SP-2J
 for grub-devel@gnu.org; Mon, 06 Jan 2025 02:06:10 -0500
Received: from mail-qv1-xf2e.google.com ([2607:f8b0:4864:20::f2e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tUhBf-0001XO-5C
 for grub-devel@gnu.org; Mon, 06 Jan 2025 02:06:09 -0500
Received: by mail-qv1-xf2e.google.com with SMTP id
 6a1803df08f44-6dccccd429eso127246886d6.3
 for <grub-devel@gnu.org>; Sun, 05 Jan 2025 23:06:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1736147165;
 x=1736751965; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=65V026AD8PxzIFyb4zhlv80g1a5F1S+B/JI6MVZ7fNE=;
 b=e9EgCBX42J57+JfyBELXaDmIB0kLhAJFl8gWrltX2cdgJ6jnFwywaMYpP29YN0jpTK
 z9fB27aNLpPXHEaJEe12TVWOAg2XsgAwGj0qq/oAWD55s6WwPF9E4FquIU/8xmGKrX5r
 xsZTytsYrRynmFrAqsqhYorrzhtyqTaExcDT7v+GcSO+CPtcG68Zjd6g6MpFsD8tUM5r
 /vFgnMrNIXNZDjGD20gKF2tfm2e4FNM3peqjECUXofe/nmDpO764XSSrXAc9/ooFIelP
 AwLGYuSKIZHUyceLzYqYUFrg83C702QjFPejJDkv9NrBKIS2kZfFrqmoc+ZEf/Rhq/Ak
 KIug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1736147165; x=1736751965;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=65V026AD8PxzIFyb4zhlv80g1a5F1S+B/JI6MVZ7fNE=;
 b=s11CjnTHDXUyE/wPSV92rBnl8Qv/ulcoW5cxpP/gkRwsz1XdcISJPEEh4+h3aVQpZe
 Q+Ay21KXyiTfjzMENqo+9ZjDY9XMbPuJzf8GNjjCtHzdVcuM0Ay6ktfu6jXrMJQyZ+d6
 r3k1Q8kXjx++FTCJl++YAgyKJyWKP5NWX+moirfgITtgOPg0MNOTUJwtJazG9TrfVrag
 Vx/dRF7RqY37CBq94im/RN+dTIRl4qDFYpCzfMsicNhgwGtdxlDwSefBwDev8xDeqIdu
 4elgOshj6GaAZoxs//rXjkL9Oug/bXqTzPzxDABjOu1fGrdp0C5QF5wLUXIWHB10N87R
 4rbg==
X-Gm-Message-State: AOJu0YwbcYJtZxBAEqRQQgFxBtXeZELM+fIU6NzBAQiiR6Gb5purxSrJ
 DRm7XY+hIeYoJlydQuSWc9ZPUtK+dhJyeQ6+uGoqvil7HVlx4NzLBw0uiG7iPknbFJlk1LmQxsQ
 =
X-Gm-Gg: ASbGncsHm3joCxr4F7Yk5aWGT9DNR/MmWQDQndvSyhEnXyeOpx0I4RBNLxE6wfK5XaV
 78BAPbLJB+3Fis8snMwbK8mlWUFiRmzAuqpnQPK6V4NvZYeiwLzeyGkC7J/NQ1Vo3cs1+PCxVdK
 z0+ZbFvH/68PuMbtiDI5W0LrNn4Zg76vGeDL/n0iNv+CFqOAfdeOMRQDyMCSwv7vAChigNEjqTK
 C49xbcOwFBOjNht+YLjD60eexMYmNUdLz3Dy2iU3f0pv2YO5LN3I3+YIruhIEgq34zTCD8hMdFW
 bA==
X-Google-Smtp-Source: AGHT+IE+al7o7UKzyN2Tm+d71rsoSXhUZ4tuzeSy+rGzUfkXqmoer6ntGpxMCBdaW1yGl6rwY0zIBA==
X-Received: by 2002:a05:6214:2f88:b0:6d4:1425:6d2d with SMTP id
 6a1803df08f44-6dd233af1a6mr969999586d6.43.1736147164916; 
 Sun, 05 Jan 2025 23:06:04 -0800 (PST)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-6dd180ea960sm167856976d6.12.2025.01.05.23.06.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 05 Jan 2025 23:06:03 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Vladimir Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v4 1/6] commands/ls: Return proper GRUB_ERR_* for functions
 returning type grub_err_t
Date: Mon,  6 Jan 2025 01:02:39 -0600
Message-Id: <9086cccd8a0fc71f4344f0c94246aafb72a8ec85.1736132547.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1736132547.git.development@efficientek.com>
References: <cover.1736132547.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2e;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf2e.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

QWxzbywgcmVtb3ZlIHVudXNlZCBjb2RlLgoKU2lnbmVkLW9mZi1ieTogR2xlbm4gV2FzaGJ1cm4g
PGRldmVsb3BtZW50QGVmZmljaWVudGVrLmNvbT4KLS0tCiBncnViLWNvcmUvY29tbWFuZHMvbHMu
YyB8IDUgKystLS0KIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25z
KC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2xzLmMgYi9ncnViLWNvcmUvY29t
bWFuZHMvbHMuYwppbmRleCA2YTFjN2Y1ZDM2MjYuLjllNjliMTkzNzFkNSAxMDA2NDQKLS0tIGEv
Z3J1Yi1jb3JlL2NvbW1hbmRzL2xzLmMKKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2xzLmMKQEAg
LTI0Niw3ICsyNDYsNiBAQCBncnViX2xzX2xpc3RfZmlsZXMgKGNoYXIgKmRpcm5hbWUsIGludCBs
b25nbGlzdCwgaW50IGFsbCwgaW50IGh1bWFuKQogCSAgaWYgKGN0eC5kaXJuYW1lID09IE5VTEwp
CiAJICAgIGdvdG8gZmFpbDsKIAotCSAgYWxsID0gMTsKIAkgIGdydWJfbWVtc2V0ICgmaW5mbywg
MCwgc2l6ZW9mIChpbmZvKSk7CiAJICBpZiAobG9uZ2xpc3QpCiAJICAgIHByaW50X2ZpbGVzX2xv
bmcgKHAsICZpbmZvLCAmY3R4KTsKQEAgLTI2OCw3ICsyNjcsNyBAQCBncnViX2xzX2xpc3RfZmls
ZXMgKGNoYXIgKmRpcm5hbWUsIGludCBsb25nbGlzdCwgaW50IGFsbCwgaW50IGh1bWFuKQogCiAg
IGdydWJfZnJlZSAoZGV2aWNlX25hbWUpOwogCi0gIHJldHVybiAwOworICByZXR1cm4gR1JVQl9F
UlJfTk9ORTsKIH0KIAogc3RhdGljIGdydWJfZXJyX3QKQEAgLTI4NCw3ICsyODMsNyBAQCBncnVi
X2NtZF9scyAoZ3J1Yl9leHRjbWRfY29udGV4dF90IGN0eHQsIGludCBhcmdjLCBjaGFyICoqYXJn
cykKICAgICAgIGdydWJfbHNfbGlzdF9maWxlcyAoYXJnc1tpXSwgc3RhdGVbMF0uc2V0LCBzdGF0
ZVsyXS5zZXQsCiAJCQkgIHN0YXRlWzFdLnNldCk7CiAKLSAgcmV0dXJuIDA7CisgIHJldHVybiBH
UlVCX0VSUl9OT05FOwogfQogCiBzdGF0aWMgZ3J1Yl9leHRjbWRfdCBjbWQ7Ci0tIAoyLjM0LjEK
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
