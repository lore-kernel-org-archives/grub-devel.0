Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0B5C4C25B78
	for <grub-devel@archiver.kernel.org>; Thu, 16 May 2024 18:44:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s7g56-00026H-Jm; Thu, 16 May 2024 14:43:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s7g54-00025q-Re
 for grub-devel@gnu.org; Thu, 16 May 2024 14:43:54 -0400
Received: from mail-ed1-x52d.google.com ([2a00:1450:4864:20::52d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s7g53-0003fG-Dq
 for grub-devel@gnu.org; Thu, 16 May 2024 14:43:54 -0400
Received: by mail-ed1-x52d.google.com with SMTP id
 4fb4d7f45d1cf-572a93890d1so4150182a12.3
 for <grub-devel@gnu.org>; Thu, 16 May 2024 11:43:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1715885030; x=1716489830; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=qSujle063a163oVtUY2r0ZQYKv3kkFrjbsdkatzFEq0=;
 b=kkkd1euGcOQYLGL6ZnXXwye08TN3YnTb61QZTbzQ3Yb9OVkdEnDJKhQQ0wUoGINBYh
 m9Esua6U4CoT2NXY6RCA6BcWpcHfSkXxJqwzzptUyMhKEX0dqX3XIGRH+Lt0TudzxJYE
 9Ze1Q+qNIWSCP9Pi5s/d1aR41SmrXATKRhlgeMBEAszw57+TjWFc8JyIMBnvYIcxIXpA
 pPR1s1U00ax5YVVRMXn4KrdiM805QmuvbMM1BeSMQeCWXoMmzL+AIpxH27mstcw/e/Dk
 LMllvN3pYXeCuuqIZKQz/yCKyuNuCLjBLSHq6Bk+8AJ7DvGNq948TFCA2Otq7AIL9VDR
 /bOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1715885030; x=1716489830;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=qSujle063a163oVtUY2r0ZQYKv3kkFrjbsdkatzFEq0=;
 b=AlJt5ncx6zfouE6qRzNMfuO6T+3Rnat878bv/DznwXNN+x+S969r2fAmwLH9WbQyu+
 1fAIXk0CJiOAr/o/296eG1Mw+1HurIFl558O3po92/05NCxrxjl4YhM0y0sp5C/coAIA
 Cjiy5fsU47XxIE3pKq7zm8YSuKaZcQgUDJMs+r9eZmrtcUfep7bk2Ix5i3bJ/+yBXRQU
 yQexGZHEvN9paFxVhNoM7htvoYYKYpBksTFnAflsCgNiK9CPrIJUdiVxzrT10a8NB246
 L1HiBQQdXlzQ0kmeFX+ykfbdka5g9Vp37r72IoeXS58nfiOh/844mypTeGgZBWwmiE1F
 p4hA==
X-Gm-Message-State: AOJu0Yw/LQ3CRcMjTfpjXoOOT5KnOnRAjQRs8Y02Z33dcJLnnYbMG9nV
 BhcGZJV6IbDK8k2B+NnMOD9C9bCov64IcplQrNnEK/oCo6NdllzLtFtekGcu
X-Google-Smtp-Source: AGHT+IFdSvMsq3QB4n9CPTFPfv8nqLG57cBkdfCuBaK2D9LpOy6/q0KBE5AdQp+Vv7fQ7pBbbigmFg==
X-Received: by 2002:a17:906:4f04:b0:a5a:15b6:413d with SMTP id
 a640c23a62f3a-a5a2d675d5amr1900501866b.69.1715885030407; 
 Thu, 16 May 2024 11:43:50 -0700 (PDT)
Received: from localhost ([5.253.206.60]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-a5a179c7da8sm1013984566b.99.2024.05.16.11.43.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 16 May 2024 11:43:50 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH] Add --noefistub option for linux
Date: Thu, 16 May 2024 21:43:46 +0300
Message-Id: <20240516184346.2592-1-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::52d;
 envelope-from=phcoder@gmail.com; helo=mail-ed1-x52d.google.com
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

SW4gc29tZSBjYXNlcyBsaWtlIGxvYWRpbmcga2VybmVsIGZyb20gbmF0aXZlIGRpc2sgKGUuZy4g
bnZtZSkgbm90CnN1cHBvcnRlZCBieSBFRkkgaW4gcXVlc3Rpb24gZWZpIHN0dWIgaXMgbm90IGFu
IG9wdGlvbi4gQWxsb3cKdXNlciB0byBkaXNhYmxlIGVmaSBzdHViIGFuZCBmYWxsYmFjayB0byBv
bGRlciBwcm90b2NvbAotLS0KIGdydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMgfCAxMCArKysr
KysrKystCiAxIGZpbGUgY2hhbmdlZCwgOSBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpk
aWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvbGludXguYyBiL2dydWItY29yZS9sb2Fk
ZXIvZWZpL2xpbnV4LmMKaW5kZXggYmZiZDk1YWVlLi4wYmY5ZDljYmIgMTAwNjQ0Ci0tLSBhL2dy
dWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMKKysrIGIvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvbGlu
dXguYwpAQCAtNDU5LDEwICs0NTksMTggQEAgZ3J1Yl9jbWRfbGludXggKGdydWJfY29tbWFuZF90
IGNtZCBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSksCiAgIGdydWJfZmlsZV90IGZpbGUgPSAwOwog
ICBzdHJ1Y3QgbGludXhfYXJjaF9rZXJuZWxfaGVhZGVyIGxoOwogICBncnViX2Vycl90IGVycjsK
KyAgaW50IGZvcmNlX2xlZ2FjeSA9IDA7CiAKICAgZ3J1Yl9kbF9yZWYgKG15X21vZCk7CiAKLSAg
aWYgKGdydWJfaXNfc2hpbV9sb2NrX2VuYWJsZWQgKCkgPT0gdHJ1ZSkKKyAgaWYgKGFyZ2MgPiAw
ICYmIGdydWJfc3RyY21wKGFyZ3ZbMF0sICItLW5vZWZpc3R1YiIpID09IDApCisgICAgeworICAg
ICAgZm9yY2VfbGVnYWN5ID0gMTsKKyAgICAgIGFyZ3YrKzsKKyAgICAgIGFyZ2MtLTsKKyAgICB9
CisKKyAgaWYgKGdydWJfaXNfc2hpbV9sb2NrX2VuYWJsZWQgKCkgPT0gdHJ1ZSB8fCBmb3JjZV9s
ZWdhY3kpCiAgICAgewogI2lmIGRlZmluZWQoX19pMzg2X18pIHx8IGRlZmluZWQoX194ODZfNjRf
XykKICAgICAgIGdydWJfZHByaW50ZiAoImxpbnV4IiwgInNoaW1fbG9jayBlbmFibGVkLCBmYWxs
aW5nIGJhY2sgdG8gbGVnYWN5IExpbnV4IGtlcm5lbCBsb2FkZXJcbiIpOwotLSAKMi4zOS4yCgoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
