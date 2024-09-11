Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2BB9CEE4985
	for <grub-devel@archiver.kernel.org>; Wed, 11 Sep 2024 09:40:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1soJoW-0005hz-2d; Wed, 11 Sep 2024 05:39:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1soJoU-0005c0-Kv
 for grub-devel@gnu.org; Wed, 11 Sep 2024 05:39:02 -0400
Received: from mail-lf1-x12d.google.com ([2a00:1450:4864:20::12d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1soJoT-00063S-3A
 for grub-devel@gnu.org; Wed, 11 Sep 2024 05:39:02 -0400
Received: by mail-lf1-x12d.google.com with SMTP id
 2adb3069b0e04-53653ff0251so7740946e87.0
 for <grub-devel@gnu.org>; Wed, 11 Sep 2024 02:39:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1726047538; x=1726652338; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=WS02cCadD4frVFf8YeO7DmRm2wVw5oTjxgL/qpowGkA=;
 b=L0c9ckg9A9EVC2GGDRNxmAN5ySH0Ks6XXqDAWVgmW0k5Uy8zpl6lqrSh6lv91P41mq
 QgSRxNeNwOP18D1f1CNkIVuvFUCdQcUYPKO636JZwA06JSJDzI6DmN22bB8EJ50SS3pz
 PlkdLta1CxeKcCyI/WZC8Jz6f0+MYFmFaBeupEqUKEGsJik1AQdeHbLcIJvedDr9Rb5V
 iNAn08cPRs+DqU2xxzg/D1aSNQ1syVdfW4IRaYNe5NqN0D9YFxS3rEnxbnkwZ3CDKa0f
 BMyhexeT+SnD1/lfYFDE1lCxm+E9bW7jGUm6Z/C3WZQjb57VwjYseBPu93chpBcimXx5
 ngRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1726047538; x=1726652338;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=WS02cCadD4frVFf8YeO7DmRm2wVw5oTjxgL/qpowGkA=;
 b=nOA4DPi+p+ZU9JEz3zl5HBfWzPqkwodJSQbDOrVwQ2xqdOMdYWsm5KcoxpoQGHurSl
 S4K8NH+38TSrfehVPe8OSqligg7cKgWye3q0Gh8G8QYRp1KBlfchKYiEWAcIUcbsl7hM
 nqW6QqV4tpDYlM/iGLw2/3ScCoSZFLdqf7SMv88P35ZRdD1xox3bjRdUB20bXXhTU5jc
 7xfTLvqw5Afd8G1DvWJWOh9Rw39PHFNdyOw61RBdZV2NpaPQSyoxGZ674ttKf/FJodYS
 b6O+dgYUuwiSJA+5qmcYlYiIF7N9EEj+vfAfxqcjHgL45d2pd2x9ictE2ZUU+ZeaAqwv
 g2kw==
X-Gm-Message-State: AOJu0YxlslEdG1lDIl5jCKIRvYI1ckqwmDjNUxY1Q3MMv8Q5grEDLzg2
 ZrS9UvYxcZrS02HkZ0+aYAV4rWAZyzGpQ7Ko3Iu4h9aO9ZDmqEpyTRJncw==
X-Google-Smtp-Source: AGHT+IFnajv5NqBjH+467LSghxqPXihZAq87DPuEqJJEtyNgjWY5p7tXgxNXWAl9JLed7yA0uSRC3Q==
X-Received: by 2002:a05:6512:b03:b0:52c:86d6:e8d7 with SMTP id
 2adb3069b0e04-536587b059emr14071785e87.13.1726047538555; 
 Wed, 11 Sep 2024 02:38:58 -0700 (PDT)
Received: from localhost ([5.166.20.5]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5365f870c1csm1509363e87.92.2024.09.11.02.38.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 11 Sep 2024 02:38:57 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH 9/9] grub-shell: Explicitly specify firmware for i386-ieee1275
Date: Wed, 11 Sep 2024 12:37:35 +0300
Message-Id: <20240911093735.1701-9-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240911093735.1701-1-phcoder@gmail.com>
References: <20240911093735.1701-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::12d;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x12d.google.com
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
LQogdGVzdHMvdXRpbC9ncnViLXNoZWxsLmluIHwgNiArKysrKysKIDEgZmlsZSBjaGFuZ2VkLCA2
IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS90ZXN0cy91dGlsL2dydWItc2hlbGwuaW4gYi90
ZXN0cy91dGlsL2dydWItc2hlbGwuaW4KaW5kZXggNGIwOTAwYTMyLi5kZTFlYmE4M2UgMTAwNjQ0
Ci0tLSBhL3Rlc3RzL3V0aWwvZ3J1Yi1zaGVsbC5pbgorKysgYi90ZXN0cy91dGlsL2dydWItc2hl
bGwuaW4KQEAgLTE2NSw2ICsxNjUsMTIgQEAgY2FzZSAiJHtncnViX21vZGluZm9fdGFyZ2V0X2Nw
dX0tJHtncnViX21vZGluZm9fcGxhdGZvcm19IiBpbgogCWNvbnNvbGU9Y29uc29sZQogCXRyaW09
MQogCWRpc2s9ImhkYiAiCisJaWYgISBbIC1mICR7c3JjZGlyfS9vZnd4ODYuYmluIF07IHRoZW4K
KwkgICAgZWNobyAiRmlybXdhcmUgbm90IGZvdW5kLCBwbGVhc2UgaW5zdGFsbCBhbiBhcHByb3By
aWF0ZWx5IG5hbWVkIGNvcHkgaW4gdGhlIHNvdXJjZSBkaXJlY3RvcnkuIiA+JjIKKwkgICAgZXhp
dCAxCisJZmkKKwljcCAke3NyY2Rpcn0vb2Z3eDg2LmJpbiAiJHt3b3JrX2RpcmVjdG9yeX0vb2Z3
eDg2LmJpbiIKKwlxZW11b3B0cz0iLWJpb3MgJHt3b3JrX2RpcmVjdG9yeX0vb2Z3eDg2LmJpbiAt
dmdhIGNpcnJ1cyAkcWVtdW9wdHMiCiAJOzsKICAgICBpMzg2LXFlbXUpCiAJYm9vdD1xZW11Ci0t
IAoyLjM5LjIKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
