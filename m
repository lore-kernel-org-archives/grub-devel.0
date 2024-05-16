Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 88402C25B74
	for <grub-devel@archiver.kernel.org>; Thu, 16 May 2024 19:35:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s7gsR-0003BF-Tj; Thu, 16 May 2024 15:34:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s7gsQ-0003B4-Up
 for grub-devel@gnu.org; Thu, 16 May 2024 15:34:54 -0400
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s7gsP-0007X0-3k
 for grub-devel@gnu.org; Thu, 16 May 2024 15:34:54 -0400
Received: by mail-ej1-x631.google.com with SMTP id
 a640c23a62f3a-a59b58fe083so319027966b.0
 for <grub-devel@gnu.org>; Thu, 16 May 2024 12:34:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1715888091; x=1716492891; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=3qWtTuWDJBnwEnp+y86l7QrpaNtZVvTAbH+1RuvFOhE=;
 b=LAADEmKzx1YBUl5HNaYX9Jiv3SYXykkGCwefPJaACBXPI6huA86RxpATzU9Yzmmk2D
 RJ3TSrcjLp7OgCG80UEYuCAv2xb6yMGqoeWsL/mzJ673n9FBcHeAhgCItF6K27ichrrM
 453Gy8MJTtnB5MspkCXW+94bMbGMIIWgWSUX/e1jXoVL+dGc51u19+TpIY1WbaB4X+VW
 7ZKmEtFMBVrs2y68Gzf+7J65l/qHO1lXMp7A08f9CGuK1l/9tURycwGHF53S8w9IUHcD
 Fj+NkJM7Px7FsjldXnX47H02i4hwsJk7GVwmYOo3jdH0nskTk6qwNp6M8y0DUQXZvNNw
 rHcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1715888091; x=1716492891;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=3qWtTuWDJBnwEnp+y86l7QrpaNtZVvTAbH+1RuvFOhE=;
 b=rSOsXfgFGYWnQjcxOFCjUjc74sd/4kibVHrqkxqfP5nqsWpNAP3tWfo5pjJJoqdVtf
 icvXbaOzfre0njfLQ4hcJyc7xZYkfa7B7+HFtYIZL6VedtJ76zQkFJo31pJxclZrt7eH
 nd/DSlXw7yjurWO7tNxa6neOjU8O5siHDUHbxjbYmHZcQKF1MGJP4d7ipQjg+LdevcaS
 +QWaKxPwU/v/tDoMcGXtVZXF27kvM2lQCRYgp38dl11w+8b3tIclwEUz7hT9eulchwhX
 yE7PkM+uOnOFgbZM7hAw4Kba/wif6KgYgZ1NlZesNrLdZVrsNH6e5UmW1uJnM5G3p4wJ
 I3Vg==
X-Gm-Message-State: AOJu0YzpMBW6UTRRlG/logeeu5XwZzgHzJLFbw8UP5ZC9OhopOfIr1M9
 6Q80b8JOBVne1hzNKOr3N3izYAUJrSncqjfXvSzA2XdRawtjS0y8px2USjls
X-Google-Smtp-Source: AGHT+IF4oUAsJD9Yj3915G+SL4XV9KJoOfslQutZ4NMPk3wnHlqkF8mc7Zla4wPCC53C2pWvAmqE8A==
X-Received: by 2002:a17:906:7f06:b0:a59:ae57:1660 with SMTP id
 a640c23a62f3a-a5a2d57a756mr1110282866b.32.1715888091133; 
 Thu, 16 May 2024 12:34:51 -0700 (PDT)
Received: from localhost ([5.253.206.60]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-a5a691870absm556565466b.124.2024.05.16.12.34.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 16 May 2024 12:34:50 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH 1/3] Decrease minimal gfxterm size to 10x6
Date: Thu, 16 May 2024 22:34:42 +0300
Message-Id: <20240516193444.4750-1-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::631;
 envelope-from=phcoder@gmail.com; helo=mail-ej1-x631.google.com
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

MTB4NiBpcyBzdGlsbCBtYXJnaW5hbGx5IHVzYWJsZS4gRXJyb3Jpbmcgb3V0IG1heSBsZWF2ZSB1
c2VyIHdpdGhvdXQgYW55IGNvbnNvbGUKClNpZ25lZC1vZmYtYnk6IFZsYWRpbWlyIFNlcmJpbmVu
a28gPHBoY29kZXJAZ21haWwuY29tPgotLS0KIGdydWItY29yZS90ZXJtL2dmeHRlcm0uYyB8IDcg
KysrKy0tLQogMSBmaWxlIGNoYW5nZWQsIDQgaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkK
CmRpZmYgLS1naXQgYS9ncnViLWNvcmUvdGVybS9nZnh0ZXJtLmMgYi9ncnViLWNvcmUvdGVybS9n
Znh0ZXJtLmMKaW5kZXggYWRkYWQ1ZWUyLi5lODczNGEzODggMTAwNjQ0Ci0tLSBhL2dydWItY29y
ZS90ZXJtL2dmeHRlcm0uYworKysgYi9ncnViLWNvcmUvdGVybS9nZnh0ZXJtLmMKQEAgLTIzNCwx
MiArMjM0LDEzIEBAIGdydWJfdmlydHVhbF9zY3JlZW5fc2V0dXAgKHVuc2lnbmVkIGludCB4LCB1
bnNpZ25lZCBpbnQgeSwKIAogICAvKgogICAgKiBUaGVyZSBtdXN0IGJlIGEgbWluaW11bSBudW1i
ZXIgb2Ygcm93cyBhbmQgY29sdW1ucyBmb3IgdGhlIHNjcmVlbiB0bwotICAgKiBtYWtlIHNlbnNl
LiBBcmJpdHJhcmlseSBwaWNrIGhhbGYgb2YgODB4MjQuIElmIGVpdGhlciBkaW1lbnNpb25zIGlz
IDAKKyAgICogbWFrZSBzZW5zZS4gQXJiaXRyYXJpbHkgcGljayAxMHg2LiBJZiBlaXRoZXIgZGlt
ZW5zaW9ucyBpcyAwCiAgICAqIHdlIHdvdWxkIGFsbG9jYXRlIDAgYnl0ZXMgZm9yIHRoZSB0ZXh0
X2J1ZmZlci4KICAgICovCi0gIGlmICh2aXJ0dWFsX3NjcmVlbi5jb2x1bW5zIDwgNDAgfHwgdmly
dHVhbF9zY3JlZW4ucm93cyA8IDEyKQorICBpZiAodmlydHVhbF9zY3JlZW4uY29sdW1ucyA8IDEw
IHx8IHZpcnR1YWxfc2NyZWVuLnJvd3MgPCA2KQogICAgIHJldHVybiBncnViX2Vycm9yIChHUlVC
X0VSUl9CQURfRk9OVCwKLQkJICAgICAgICJmb250OiBnbHlwaHMgdG9vIGxhcmdlIHRvIGZpdCBv
biBzY3JlZW4iKTsKKwkJICAgICAgICJmb250OiBnbHlwaHMgdG9vIGxhcmdlIHRvIGZpdCBvbiBz
Y3JlZW4gKCVkeCVkKSIsCisJCSAgICAgICB2aXJ0dWFsX3NjcmVlbi5jb2x1bW5zLCB2aXJ0dWFs
X3NjcmVlbi5yb3dzKTsKIAogICAvKiBBbGxvY2F0ZSBtZW1vcnkgZm9yIHRleHQgYnVmZmVyLiAg
Ki8KICAgdmlydHVhbF9zY3JlZW4udGV4dF9idWZmZXIgPQotLSAKMi4zOS4yCgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
