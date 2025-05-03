Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6B530C3ABB0
	for <grub-devel@archiver.kernel.org>; Sat,  3 May 2025 08:12:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uB7yS-0006QY-Vs; Sat, 03 May 2025 04:11:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uB7yK-0006MX-UY
 for grub-devel@gnu.org; Sat, 03 May 2025 04:11:47 -0400
Received: from mail-lf1-x131.google.com ([2a00:1450:4864:20::131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uB7yJ-0001O7-Eu
 for grub-devel@gnu.org; Sat, 03 May 2025 04:11:44 -0400
Received: by mail-lf1-x131.google.com with SMTP id
 2adb3069b0e04-54b0d638e86so3242410e87.1
 for <grub-devel@gnu.org>; Sat, 03 May 2025 01:11:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1746259901; x=1746864701; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=I4j4ND+QEeprWsfKXjDyz9E7ZedwSPwldp46ujJzUTw=;
 b=GmOLpaEt19VB5NHIeA8hVEVGmrconREsmveBzYZdIoo2fN/A8UlCkSrd6h2oMHh5yp
 gSAM1e93DZZmAkShLcehWV5eGAQRa23L184UaPHQPHiVNi2ajLVMIX+j9opOQnPDPlNj
 qQcqei4Lg3zZst7QP4zjelooUcALZ7mHzmTwegjJpW5jP5rdYi2fvHShX+CVRkAMOF1L
 qMK5ajk4J/x9dCUOPtmjA57LBCtF2SHJI+DMRKACF2RONYfER0nsjTUaQ0JR3QwP0uZ/
 yCSdAZZhqFHJ3L6LPfuvVeawRiGln23VsqsLt3eRhS7OHDKOmq77hAl/5EXc52VzOit6
 z4gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1746259901; x=1746864701;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=I4j4ND+QEeprWsfKXjDyz9E7ZedwSPwldp46ujJzUTw=;
 b=FSr6yMf/dNfZ5FeC5aLI+oA6lVV4KAzL4bTBYu/UqUX/dHnLPIjGNXzF/KgQNpx9Se
 pBnYVk9ipi3FJ1nxW7BWe/624mGFzJOfG2NzyrTM0iZVtPtjlYqJkAp9EcEvda35vVGM
 cxMRBcot9adws6cwXLXp+hIGepGkV4z/k7jGFpjtVfFiZLbTu4lCuWrnSf8Q3WAIzYi6
 7O0UbjwD03vQalNYFQLzHoHfO4zX0CQxEyQmlQedcwkkU8vz6IHgLsUrNan64bB9zCll
 zG5Dzcovgn0G0qGZE1jcBZEeSR+eA69P8GLXK4qpcn8xEZfPfN50bY/9ATQxhEx2KaiD
 HxgQ==
X-Gm-Message-State: AOJu0YzbBG52RqTRX9IKYKns7KVhF/RAb3o1DqHjjXq83patBIvusq59
 iNt0Qs8kBmIpcGacMD+kRIlU8ulnJB0O3S0aDWZHCa4bMe2/KtxGTn1FDQ==
X-Gm-Gg: ASbGncs4bEfsyV4rxyAmH0d8AS7pzpvn6rSiKTOYhug1a1f8XzdiwzXIU7Y+nBkKNyb
 es05KPJslMEWZWMTjBS4E0I+EZWRBCjf6g9awqT+/oPGDtFDU+C1Vp3u+C18TeLPumA9cs0ncND
 5+JHsavoOm15QcyIHffOV5evTjsT+feTNB5xBqnqAA+cBdNb//4BPWWpMKrZUkbNIFudMUHq4Jn
 5Tm6m3uvOPazvInUSBA5HDUCNZnjmjBI3Ukim2EPoKSPOe6Uc5YPHMuGlWP//JMaHn0H6mP53Gh
 4g6n/3J4Wj/WloXugLjibucgJQ4onrvR0Jb800I2ik8h
X-Google-Smtp-Source: AGHT+IFdoajz+H2x8m0yWv2nedsaFpZZJ4Lt7t6EA0yMXGcZCqOyEYhkimNPMJrwoe/4pV1S2IW6XQ==
X-Received: by 2002:a05:6512:3d0d:b0:54a:cc25:dbe9 with SMTP id
 2adb3069b0e04-54f9f8732c1mr105715e87.26.1746259901167; 
 Sat, 03 May 2025 01:11:41 -0700 (PDT)
Received: from localhost ([178.178.93.161]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-54ea94c55a0sm702808e87.86.2025.05.03.01.11.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 03 May 2025 01:11:40 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v2 9/9] render-label: Supports canonical paths not starting
 with /
Date: Sat,  3 May 2025 08:06:57 +0000
Message-ID: <20250503081104.13555-10-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250503081104.13555-1-phcoder@gmail.com>
References: <20250503081104.13555-1-phcoder@gmail.com>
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

T24gd2luZG93cyBjYW5vbmljYWwgcGF0aCBzdGFydHMgd2l0aCBkcml2ZSBsZXR0ZXIKClNpZ25l
ZC1vZmYtYnk6IFZsYWRpbWlyIFNlcmJpbmVua28gPHBoY29kZXJAZ21haWwuY29tPgotLS0KIHV0
aWwvcmVuZGVyLWxhYmVsLmMgfCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyks
IDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS91dGlsL3JlbmRlci1sYWJlbC5jIGIvdXRpbC9y
ZW5kZXItbGFiZWwuYwppbmRleCA0MzJhNWMzZDIuLmU3ODE3NTE4MCAxMDA2NDQKLS0tIGEvdXRp
bC9yZW5kZXItbGFiZWwuYworKysgYi91dGlsL3JlbmRlci1sYWJlbC5jCkBAIC0xNjQsNyArMTY0
LDcgQEAgZ3J1Yl91dGlsX3JlbmRlcl9sYWJlbCAoY29uc3QgY2hhciAqbGFiZWxfZm9udCwKIAkJ
ICAgICAgIHN0cmVycm9yIChlcnJubykpOwogICAgIH0KIAotICBmb250ZnVsbCA9IHhhc3ByaW50
ZiAoIihob3N0KS8lcyIsIHQpOworICBmb250ZnVsbCA9IHhhc3ByaW50ZiAoIihob3N0KSVzIiwg
dCk7CiAgIGZyZWUgKHQpOwogCiAgIGdydWJfZm9udF9sb2FkZXJfaW5pdCAoKTsKLS0gCjIuNDku
MAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
