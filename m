Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1CD0AC369AB
	for <grub-devel@archiver.kernel.org>; Tue, 15 Apr 2025 23:00:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u4pGK-0005YX-18; Tue, 15 Apr 2025 19:00:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u4pFt-0005Ob-9Z
 for grub-devel@gnu.org; Tue, 15 Apr 2025 18:59:52 -0400
Received: from mail-lj1-x22f.google.com ([2a00:1450:4864:20::22f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u4pFq-0007uU-Jf
 for grub-devel@gnu.org; Tue, 15 Apr 2025 18:59:48 -0400
Received: by mail-lj1-x22f.google.com with SMTP id
 38308e7fff4ca-310447fe59aso53197011fa.0
 for <grub-devel@gnu.org>; Tue, 15 Apr 2025 15:59:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1744757984; x=1745362784; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=zN7MCjRXKIh2JDhN8+Oz4zr7qnOZVP0mpwlOmBFnBbA=;
 b=AzgY4ikNlYon8ul6AcLkyKX1KOB2q6vE3LSWU+BQw0O2aJAfnJrFHraqg+ulFDIRNd
 kNe9k7GoJG8SlJiHR0oP2ko9NQX5pW31KkOFVuwsF+1Td70Mo7npa+DtGkUZPCTE4IoF
 P+nbg47lD2pENLGVs7q8qHYE5nZjR42V4yHFOQ/OxTXvODnC5DeZIfTxMBrV451OE465
 WGLidOuxXCbG/imBixpSxumAmrgoZeuf9U2KEkSJhJFVln5LBkKFfmzBFPHVeZSTOdEN
 /wd2QmbXAmdaY9cJ7Es02E9WjU5E8/JJxS84Oey8W53Biu5dEUG+xJnkD6lhofq4yWpu
 F7oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744757984; x=1745362784;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=zN7MCjRXKIh2JDhN8+Oz4zr7qnOZVP0mpwlOmBFnBbA=;
 b=iFPq+9KkgbX9iYNjUtVUu2Q9ZdBEbHq7MQaeunLt+A4ov3eO4qSkdq41j3Jusa6aoe
 LYU/OR5oy84jGFc7ltxcDfOMfvFcigA8DMd9un0SNHlYQu8CpxXkvQZ+yMC9+ASm2duq
 fT4A0YentUigYB/jurj3BO4qhzczObMBgekRx9rhGaohlTVo5WwGp+cL5X42TX92QyFt
 T/BghIOr593KZQkED55duwF6G3UjqHupvCVe0cHchMDczlaAYTqzpW1LZ6ZxlAuUcpbG
 UbjT/QSDq2V0qToNdZ7q9VjLyGfyyeN96cp9LUv90tUbYkHBdrrFTzLhhe5XKiJ/Ifra
 FcHQ==
X-Gm-Message-State: AOJu0YzKKbPJEiV9O0tsNqyA/53w+z0CFI0Ot5DVO+RYzNiViec82d1h
 Z0KOMy61OBRaDgnMTwXg6ZFmcQBB2pvsBj1nTeBNqcqKkXYoYYWy7IoX/SaA
X-Gm-Gg: ASbGncvEMxVp5P8bacE6w27l8QzrSdGwg0jLAJDGv0NBbZO6dDYcF4HzbyOtUAuls2n
 Yllpp28K3HcZDPHJf6baISZlQGGWpu36/6CEfal18HnqOQ2bFJvQO+6V31eli174DSYW4ddBibm
 /452O1qYlXzmRrzuGydP9Kcd7/wxrOExupcsP/8G/4bLAclKbAhawMdsBu2+y0ROiSIe2wxX4kW
 ivDvX5miSykfIO4bzAeTmuITMOzIE/3z5PnGtBNs7UmSR4AOiEvEchhKkMoraPEupyHCwmdx/YU
 0lGyHEh/CezFCI9mvoRpikrU32jPCpo5aKqkbFF2+P2DF7iNjBj1W2o=
X-Google-Smtp-Source: AGHT+IEqjzbzyZRIvHqHSpdjAq3407DCaN362GrugtcDOME3aFvAy/0Na4RJSJruuCPHv3Q6QGdXPg==
X-Received: by 2002:a05:651c:1988:b0:30c:aae:6d4e with SMTP id
 38308e7fff4ca-3107c2dc549mr2187791fa.23.1744757984306; 
 Tue, 15 Apr 2025 15:59:44 -0700 (PDT)
Received: from localhost (vds2213055.my-ihor.ru. [94.142.141.192])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-30f4649d682sm23070701fa.3.2025.04.15.15.59.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Apr 2025 15:59:43 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v12 11/13] import_gcry: Make compatible with python 3.4
Date: Tue, 15 Apr 2025 22:57:06 +0000
Message-ID: <20250415225914.361036-12-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250415225914.361036-1-phcoder@gmail.com>
References: <20250415225914.361036-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::22f;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22f.google.com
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
LQogdXRpbC9pbXBvcnRfZ2NyeS5weSB8IDEwICsrKysrLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCA1
IGluc2VydGlvbnMoKyksIDUgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvdXRpbC9pbXBvcnRf
Z2NyeS5weSBiL3V0aWwvaW1wb3J0X2djcnkucHkKaW5kZXggYjZkZGRlOWNkLi4zOTZjZTBmNjgg
MTAwNjQ0Ci0tLSBhL3V0aWwvaW1wb3J0X2djcnkucHkKKysrIGIvdXRpbC9pbXBvcnRfZ2NyeS5w
eQpAQCAtMjQ5LDE1ICsyNDksMTUgQEAgZm9yIGNpcGhlcl9maWxlIGluIGNpcGhlcl9maWxlczoK
ICAgICAgICAgICAgICAgICBpZiBub3QgcmUuc2VhcmNoICgiICp9OyIsIGxpbmUpIGlzIE5vbmU6
CiAgICAgICAgICAgICAgICAgICAgIGVzY2FwZW5sID0gIiBcXCIgaWYgaXNtZGRlZmluZSBlbHNl
ICIiCiAgICAgICAgICAgICAgICAgICAgIGlmIG5vdCBpc2NvbW1hOgotICAgICAgICAgICAgICAg
ICAgICAgICAgZncud3JpdGUgKGYiICAgICx7ZXNjYXBlbmx9XG4iKQotICAgICAgICAgICAgICAg
ICAgICBmdy53cml0ZSAoZiIgICAgR1JVQl9VVElMX01PRE5BTUUoXCIlc1wiKXtlc2NhcGVubH1c
biIgJSBtb2RuYW1lKTsKKyAgICAgICAgICAgICAgICAgICAgICAgIGZ3LndyaXRlICgiICAgICwl
c1xuIiAlIGVzY2FwZW5sKQorICAgICAgICAgICAgICAgICAgICBmdy53cml0ZSAoIiAgICBHUlVC
X1VUSUxfTU9ETkFNRShcIiVzXCIpJXNcbiIgJSAobW9kbmFtZSwgZXNjYXBlbmwpKQogICAgICAg
ICAgICAgICAgICAgICBpZiBpc21kOgogICAgICAgICAgICAgICAgICAgICAgICAgaWYgbm90ICht
ZG5hbWUgaW4gbWRibG9ja3NpemVzKToKICAgICAgICAgICAgICAgICAgICAgICAgICAgICBwcmlu
dCAoIkVSUk9SOiBVbmtub3duIGRpZ2VzdCBibG9ja3NpemU6ICVzXG4iCiAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICUgbWRuYW1lKQogICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIGV4aXQgKDEpCi0gICAgICAgICAgICAgICAgICAgICAgICBmdy53cml0ZSAoZiIgICAgLmJs
b2Nrc2l6ZSA9ICVze2VzY2FwZW5sfVxuIgotICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICUgbWRibG9ja3NpemVzIFttZG5hbWVdKQorICAgICAgICAgICAgICAgICAgICAgICAgZncu
d3JpdGUgKCIgICAgLmJsb2Nrc2l6ZSA9ICVzJXNcbiIKKyAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAlIChtZGJsb2Nrc2l6ZXMgW21kbmFtZV0sIGVzY2FwZW5sKSkKICAgICAgICAg
ICAgICAgICAgICAgaXNtZCA9IEZhbHNlCiAgICAgICAgICAgICAgICAgICAgIGlzbWRkZWZpbmUg
PSBGYWxzZQogICAgICAgICAgICAgICAgICAgICBtZGFyZyA9IDAKQEAgLTM2MSw3ICszNjEsNyBA
QCBmb3IgY2lwaGVyX2ZpbGUgaW4gY2lwaGVyX2ZpbGVzOgogICAgICAgICAgICAgaWYgaXNjIGFu
ZCBub3QgbSBpcyBOb25lOgogICAgICAgICAgICAgICAgIGJzID0gbS5ncm91cHMoKVswXQogICAg
ICAgICAgICAgICAgIGJpdHMgPSBtLmdyb3VwcygpWzJdCi0gICAgICAgICAgICAgICAgbWRuYW1l
ID0gZiJfZ2NyeV9kaWdlc3Rfc3BlY19ibGFrZTJ7YnN9X3tiaXRzfSIKKyAgICAgICAgICAgICAg
ICBtZG5hbWUgPSAiX2djcnlfZGlnZXN0X3NwZWNfYmxha2UyJXNfJXMiICUgKGJzLCBiaXRzKQog
ICAgICAgICAgICAgICAgIG1kbmFtZXMuYXBwZW5kIChtZG5hbWUpCiAKICAgICAgICAgICAgIG0g
PSByZS5tYXRjaCAoIihjb25zdCApP2djcnlfbWRfc3BlY190IiwgbGluZSkKLS0gCjIuNDkuMAoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
