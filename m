Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 66ABFC369D9
	for <grub-devel@archiver.kernel.org>; Sat,  3 May 2025 08:06:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uB7sj-0003e7-RE; Sat, 03 May 2025 04:05:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uB7si-0003dz-UO
 for grub-devel@gnu.org; Sat, 03 May 2025 04:05:56 -0400
Received: from mail-lf1-x131.google.com ([2a00:1450:4864:20::131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uB7sh-00083F-Ar
 for grub-devel@gnu.org; Sat, 03 May 2025 04:05:56 -0400
Received: by mail-lf1-x131.google.com with SMTP id
 2adb3069b0e04-54b10956398so3106852e87.0
 for <grub-devel@gnu.org>; Sat, 03 May 2025 01:05:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1746259552; x=1746864352; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=SvoHWurEHjJUhyyvbIdmPXNElFSdTTxiT2xXWqNySeg=;
 b=PxCGV6Vfcg7p9dcp4RlJac++z1/8gcgaajGZfIVIY/ET6bi5usxJSdxfTVL+5EG4Dm
 lGpVsoSE3zjT6l+QVIzUO81TSPYo5986QBls5D9reUJLpGjcl9NcQEujwmM3UHJy8zzn
 zI3GQtEbSYMaCLHRHS5Jrmp6/LmSqadoDwNGR/rxBMYVJFNpYusimV1yvyY7kUf9bjj1
 8IfHKZDG53tYVYfnah4N8+73ou9lICkPTPI8q0wDrabYLzgWq+lYy5QqsadqwscYFmm7
 QPdfE66uA6X6gz4MlnnfUBztD9YjB/jOPJUalujRPU7K4lSSrgC7XJ3Mw6gthBMmIz8Q
 QwmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1746259552; x=1746864352;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=SvoHWurEHjJUhyyvbIdmPXNElFSdTTxiT2xXWqNySeg=;
 b=AMSM4n4/H8Z3rNAHRR+m1FUYo3Pz61bFwUKhXUM4I640aL7vzq2MqUBG79qxAjXFkX
 P2BjCmuMJfEfTWKy5LBjMlXQthCW8N0Ttmt3yzoexZotkR//g7r3oQYBXhZKcLTC1owN
 0ab9brHIlO6FEAnILSalV4cZ2urTm3QH2sPNANjWgMIP06jnqXQjl16o2RW5bgitr6LH
 ymrwpGWMiC+MR6BspEmauvTCLJ76372Xoyr2l1+XbmwXZpB1l/zXGgRMYok4BxhzaOBx
 rBvWGhRdo8kHAHedO1ZqUVrG1Lq93Q/5E4oMlbrpR3lcBTzT4oQQAxGWqfMQ7fCYp+Tq
 bt4A==
X-Gm-Message-State: AOJu0Yy1IwYT94L4CESkMjLDtRiywuo8MyvuWYL+NItX6ODxuPQIORdE
 Bf9sTxVE60SxQCqPOWukk5OAc1q9+COiDWO2AQ96UQ7/zGEH2tgCEoPCFA==
X-Gm-Gg: ASbGncsAiGfu/PTJjXPIGn/T3nd9A/R0lbWDkEYhCT4no2NmsVCnlGWBEfwaWZBvscY
 x0vz4x9p4sHqSfkCqqwt6ouRHUqQUbagtn9Gz8B9YDH/XjSCclsW3zrNnp1aw2/RwkAwe1c6rZi
 J0hEX5yoUmycGIBX/rkSr7/CvsYssQC+xqHBX42TK5Cn4v3T1wzLwQXzZbpu1BU11II0dNwsEs8
 smousTeb0i8cPbJsg6C7WCmEp+19zeFPkuk8MyC4FKGsJto5snjrZWDw+YOtI8P+Hetsnqgym8y
 EwH9xtNI4gsm9U6ZIzbR4dUfPyaihoEBKqEx1/lL8A4v
X-Google-Smtp-Source: AGHT+IGY/xiVLaBvhTjKscdBaUCb98cmTGWI7dukwnZEUMXKVuNUwTM0QmbGVsSvweqZQRIO4DOq9w==
X-Received: by 2002:a05:6512:3f23:b0:54d:6b7b:4ff2 with SMTP id
 2adb3069b0e04-54ea7a443camr2573669e87.4.1746259552139; 
 Sat, 03 May 2025 01:05:52 -0700 (PDT)
Received: from localhost ([178.178.93.161]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-54ea94f183esm686728e87.171.2025.05.03.01.05.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 03 May 2025 01:05:51 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v2 4/5] Force mcmodel=large on x64 and riscv64
Date: Sat,  3 May 2025 08:04:25 +0000
Message-ID: <20250503080528.13240-5-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250503080528.13240-1-phcoder@gmail.com>
References: <20250503080528.13240-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::131;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x131.google.com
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

U2lnbmVkLW9mZi1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0t
LQogY29uZmlndXJlLmFjIHwgNCArKystCiAxIGZpbGUgY2hhbmdlZCwgMyBpbnNlcnRpb25zKCsp
LCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvY29uZmlndXJlLmFjIGIvY29uZmlndXJlLmFj
CmluZGV4IGZiZWVhMGM3MC4uZTM0ZTNjZDU5IDEwMDY0NAotLS0gYS9jb25maWd1cmUuYWMKKysr
IGIvY29uZmlndXJlLmFjCkBAIC0xMzIyLDggKzEzMjIsMTAgQEAgaWYgdGVzdCAiJHRhcmdldF9j
cHUiID0geDg2XzY0IHx8IHRlc3QgIiR0YXJnZXRfY3B1IiA9IHNwYXJjNjQgfHwgdGVzdCAiJHRh
cmdldF8KICAgXSkKICAgaWYgdGVzdCAieCRncnViX2N2X2NjX21jbW9kZWwiID0geHllczsgdGhl
bgogICAgIFRBUkdFVF9DRkxBR1M9IiRUQVJHRVRfQ0ZMQUdTIC1tY21vZGVsPWxhcmdlIgotICBl
bGlmIHRlc3QgIiR0YXJnZXRfY3B1IiA9IHNwYXJjNjQgfHwgdGVzdCAiJHRhcmdldF9jcHUiID0g
cmlzY3Y2NDsgdGhlbgorICBlbGlmIHRlc3QgIiR0YXJnZXRfY3B1IiA9IHNwYXJjNjQgOyB0aGVu
CiAgICAgVEFSR0VUX0NGTEFHUz0iJFRBUkdFVF9DRkxBR1MgLW1jbW9kZWw9bWVkYW55IgorICBl
bHNlCisgICAgQUNfTVNHX0VSUk9SKFstbWNtb2RlbD1sYXJnZSBub3Qgc3VwcG9ydGVkLCB1cGdy
YWRlIHlvdXIgZ2NjXSkKICAgZmkKIGZpCiAKLS0gCjIuNDkuMAoKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
