Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 11399CD1293
	for <grub-devel@archiver.kernel.org>; Sat, 31 Aug 2024 02:46:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1skE7h-0004CL-A7; Fri, 30 Aug 2024 22:45:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1skE7f-0004Bq-Dh
 for grub-devel@gnu.org; Fri, 30 Aug 2024 22:45:55 -0400
Received: from mail-oi1-x229.google.com ([2607:f8b0:4864:20::229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1skE7b-0003uB-Kr
 for grub-devel@gnu.org; Fri, 30 Aug 2024 22:45:52 -0400
Received: by mail-oi1-x229.google.com with SMTP id
 5614622812f47-3df0c4a65baso1388995b6e.2
 for <grub-devel@gnu.org>; Fri, 30 Aug 2024 19:45:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1725072349; x=1725677149; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=gOOEroTfaN9cC/g6/0w8v41t2oa2OUTVxwJM5lCBEjo=;
 b=QBQWpvevBdjwQylRyv2IxAp3R8bqwOGhfl4D1kU5xIjpzP6uJyiCmjRl6z9xvZt2jL
 aiF+9bixN8F7qLT9lDTo3GfpC24heFbRPv8Pp1nqqRQx0khdrOFZP0ko5ltA1hNLf+N3
 H4EqV8UDIjmBHYJVYPvn6xlJyPbZWUn53dw/9iTmV4DbZOfRggR7+euNh6IvkpvywpiY
 jigHRaexSBWgLnqFa5cRATjXWNhTLUG8qxC1HTTX77S3UrjG+HoxGZ63qsEMBqeq9fKR
 n2S4My2g3cZYmTyfviwJL+lBMUqDH4wLsZqfO1ee+M9LMjDMvABf2vR6e0T4appVRNyi
 Y5eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725072349; x=1725677149;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=gOOEroTfaN9cC/g6/0w8v41t2oa2OUTVxwJM5lCBEjo=;
 b=bCIiXtUgnGCsv3PHr+aQ8zHXaD3q/uy5qfN3us/ST5PRHlKhEzaRwtcdmFsku156gn
 OPHmcmJkV5jKcCc2aOhBzLkpTkldffT1BJCMHp/s/O2rM73diUsCb1xUl+QUMMXjMFCn
 +sqEup4+g7nH1Azsjv3zNQxwRNqJ0JWwFNv1TDGkLa7sCsDl0GyYJ3tXittzD0nY3h0Z
 SNuX/pUvAWlaZDJ5X+gU+pf/W9qN9XJJFjwBerLFq4iY82bhIw2tQcekGeYw0umbhTW9
 7f6ezsNrmC5T46VUNjTbqRXhIf0yMfFLm03R596cIoOfGHRqoC3kXhSMQVNzRJFWYuk3
 InBg==
X-Gm-Message-State: AOJu0YwlLpVcYxTUx9qQdxpHOARmQMt/YB/7le8C8Zg5GNZDqoktbaze
 EoVD08GlCsV0KG/dkYHRHuLMEFDtHDg1l27Iu+nB9cIK0IqGhiX5mmbX7Q==
X-Google-Smtp-Source: AGHT+IFgMgAI3uqaVPL6Tk4jr7E2t9GJUqDLZ2CnH60xPT9X6skkucgh843uvQLUOEYLbBKjmP63rA==
X-Received: by 2002:a05:6808:f04:b0:3d9:23ad:1ff9 with SMTP id
 5614622812f47-3df05e5ef4emr7529020b6e.34.1725072349246; 
 Fri, 30 Aug 2024 19:45:49 -0700 (PDT)
Received: from localhost.localdomain
 (204-144-197-214.cgn.imoncommunications.net. [204.144.197.214])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-45682ceed35sm19961701cf.55.2024.08.30.19.45.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 30 Aug 2024 19:45:48 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH] net/net: Delete Routes for Deleted Interfaces
Date: Fri, 30 Aug 2024 21:45:00 -0500
Message-Id: <20240831024500.155395-1-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::229;
 envelope-from=adhamilt@gmail.com; helo=mail-oi1-x229.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

V2l0aCB0aGlzIHVwZGF0ZSwgcm91dGVzIG1hcHBlZCB0byBhIGRlbGV0ZWQgaW50ZXJmYWNlIHdp
bGwgYmUgZGVsZXRlZC4KClNpZ25lZC1vZmYtYnk6IEFuZHJldyBIYW1pbHRvbiA8YWRoYW1pbHRA
Z21haWwuY29tPgotLS0KIGdydWItY29yZS9uZXQvbmV0LmMgfCAxNyArKysrKysrKysrKysrKysr
KwogMSBmaWxlIGNoYW5nZWQsIDE3IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9ncnViLWNv
cmUvbmV0L25ldC5jIGIvZ3J1Yi1jb3JlL25ldC9uZXQuYwppbmRleCA4Y2FkNGZiNmQuLjUxZTBk
ZDMxMiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL25ldC9uZXQuYworKysgYi9ncnViLWNvcmUvbmV0
L25ldC5jCkBAIC03MTgsNiArNzE4LDIzIEBAIGdydWJfY21kX2RlbGFkZHIgKHN0cnVjdCBncnVi
X2NvbW1hbmQgKmNtZCBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSksCiAgICAgcmV0dXJuIGdydWJf
ZXJyb3IgKEdSVUJfRVJSX0lPLAogCQkgICAgICAgTl8oInlvdSBjYW4ndCBkZWxldGUgdGhpcyBh
ZGRyZXNzIikpOwogCisgIHN0cnVjdCBncnViX25ldF9yb3V0ZSAqcm91dGU7CisgIHN0cnVjdCBn
cnViX25ldF9yb3V0ZSAqKnByZXY7CisKKyAgLyogUmVtb3ZlIGFueSBleGlzdGluZyByb3V0ZXMg
dXNpbmcgdGhpcyBpbnRlcmZhY2UuICovCisgIGZvciAocHJldiA9ICZncnViX25ldF9yb3V0ZXMs
IHJvdXRlID0gKnByZXY7IHJvdXRlOworICAgICAgIHByZXYgPSAmKCgqcHJldiktPm5leHQpLCBy
b3V0ZSA9ICpwcmV2KQorICAgIHsKKyAgICAgIGlmIChncnViX3N0cmNtcCAocm91dGUtPmludGVy
ZmFjZS0+bmFtZSwgaW50ZXItPm5hbWUpID09IDApCisgICAgICAgIHsKKyAgICAgICAgICAqcHJl
diA9IHJvdXRlLT5uZXh0OworICAgICAgICAgIGdydWJfZnJlZSAocm91dGUtPm5hbWUpOworICAg
ICAgICAgIGdydWJfZnJlZSAocm91dGUpOworICAgICAgICAgIGlmICgqcHJldiA9PSBOVUxMKQor
ICAgICAgICAgICAgYnJlYWs7CisgICAgICAgIH0KKyAgICB9CisKICAgZ3J1Yl9uZXRfbmV0d29y
a19sZXZlbF9pbnRlcmZhY2VfdW5yZWdpc3RlciAoaW50ZXIpOwogICBncnViX2ZyZWUgKGludGVy
LT5uYW1lKTsKICAgZ3J1Yl9mcmVlIChpbnRlcik7Ci0tIAoyLjM5LjIKCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
