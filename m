Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 76508C25B74
	for <grub-devel@archiver.kernel.org>; Thu, 16 May 2024 18:29:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s7fqL-0003tt-Qd; Thu, 16 May 2024 14:28:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s7fq9-0003rx-A2
 for grub-devel@gnu.org; Thu, 16 May 2024 14:28:29 -0400
Received: from mail-lf1-x12c.google.com ([2a00:1450:4864:20::12c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s7fq7-0000Dl-PO
 for grub-devel@gnu.org; Thu, 16 May 2024 14:28:29 -0400
Received: by mail-lf1-x12c.google.com with SMTP id
 2adb3069b0e04-51f0f6b613dso1507173e87.1
 for <grub-devel@gnu.org>; Thu, 16 May 2024 11:28:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1715884104; x=1716488904; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=/iSY5yI2t2/pPDUtzcNtXC69dIii03IdTA7m6GsePE4=;
 b=QQMENtVF+EAFnSZP7ibA4s2VhBHnxMaHiJhMzVrowrCE7YPBh+jz5TKRfdi1Vj7XN9
 w+DvOwrLQFASEP17007K79BzOGQgD7Q3NuXjfDQJOWJ5wvSYaxHTlN4YiM9MVttuV5e+
 cK3zfur4yefkWPPrpLbSGICaaqTbUYVktrsN72XpNPFHvb66YJZido0tLbLtUTy1W9zW
 tJxonNT7cE7EZ9pUYKF3TV482j39vCrXCx+RvthSlBRbqZsxHUADEIBGPftm3Wd1jH7c
 Q8eXDAxM9lUvHZvAfB+E+pm3FhiFPKu4THbiH7wWzIqxt6089fuG/wcvTsgSruhzHAu5
 8BRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1715884104; x=1716488904;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=/iSY5yI2t2/pPDUtzcNtXC69dIii03IdTA7m6GsePE4=;
 b=bDzL+toqA/htm34NI7TLEs/BWsKEAYCf6QS2S6w3PcKl1UwfW3aYG4TMHClpXmlUlE
 D2eq+hIqnmeu2U6curOXa5D6D8CUWPm0ReqSSEyfmP6CK/XtbhsAJ4a+FSt/5qAdvYrI
 5DALg7EqNBYuenWQSDvLX1VepRle4LHpNWFOP3Sccjz/X//8pt8j6Uiz7a4dSKsVplsR
 HyoTSNV/950e78wyisFnTIVaHhB/b1Nfr9eDr01qbTFbhPQ6kFYirlY7f2l0psvAUDEK
 nEFzR5VZb6KdYMv5n29xw3zHSvsMnmM+jEuptAAJoOoG6oaJXGrhAVqwXs81Jxgrqrbi
 sNsw==
X-Gm-Message-State: AOJu0YyUhqVf83dOgH9VOCVfMMSSI2KnKU+Yg9r+ttwviDPmllushQgb
 8rnAmxmjsi9+0K44+fP0P97L1nSENQxTRlx27EBHRkTn+Cs70JGgD9uHY3Jx
X-Google-Smtp-Source: AGHT+IEqjjNtQWvigRAj95uCKas/7Nru4vMoBbuNhrVF2MRd0jwB5YLinYI8DJUBnD6GDkEG6bmB4g==
X-Received: by 2002:ac2:4c55:0:b0:51b:cf34:a517 with SMTP id
 2adb3069b0e04-5220fc7350bmr15679654e87.2.1715884104295; 
 Thu, 16 May 2024 11:28:24 -0700 (PDT)
Received: from localhost ([5.253.206.60]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-a5a179c7d70sm994832766b.125.2024.05.16.11.28.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 16 May 2024 11:28:23 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH 3/3] keccak: Disable acceleration with SSE asm
Date: Thu, 16 May 2024 21:27:43 +0300
Message-Id: <20240516182743.2350-3-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240516182743.2350-1-phcoder@gmail.com>
References: <20240516182743.2350-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::12c;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x12c.google.com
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

LS0tCiBncnViLWNvcmUvbGliL2xpYmdjcnlwdC9jaXBoZXIva2VjY2FrLmMgfCAyICstCiAxIGZp
bGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9n
cnViLWNvcmUvbGliL2xpYmdjcnlwdC9jaXBoZXIva2VjY2FrLmMgYi9ncnViLWNvcmUvbGliL2xp
YmdjcnlwdC9jaXBoZXIva2VjY2FrLmMKaW5kZXggMTFlNjRiM2U3Li44YjU3MDI2M2IgMTAwNjQ0
Ci0tLSBhL2dydWItY29yZS9saWIvbGliZ2NyeXB0L2NpcGhlci9rZWNjYWsuYworKysgYi9ncnVi
LWNvcmUvbGliL2xpYmdjcnlwdC9jaXBoZXIva2VjY2FrLmMKQEAgLTI1MSw3ICsyNTEsNyBAQCBr
ZWNjYWtfYWJzb3JiX2xhbmUzMmJpKHUzMiAqbGFuZSwgdTMyIHgwLCB1MzIgeDEpCiAvKiBDb25z
dHJ1Y3QgZ2VuZXJpYyA2NC1iaXQgaW1wbGVtZW50YXRpb24uICovCiAjaWZkZWYgVVNFXzY0QklU
CiAKLSNpZiBfX0dOVUNfXyA+PSA0ICYmIGRlZmluZWQoX194ODZfNjRfXykKKyNpZiBfX0dOVUNf
XyA+PSA0ICYmIGRlZmluZWQoX194ODZfNjRfXykgJiYgMAogCiBzdGF0aWMgaW5saW5lIHZvaWQg
YWJzb3JiX2xhbmVzNjRfOCh1NjQgKmRzdCwgY29uc3QgYnl0ZSAqaW4pCiB7Ci0tIAoyLjM5LjIK
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
