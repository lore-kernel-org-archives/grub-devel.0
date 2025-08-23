Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6B346CA0EE4
	for <grub-devel@archiver.kernel.org>; Sat, 23 Aug 2025 23:09:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1upxMb-0001an-9O; Sat, 23 Aug 2025 19:09:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1upxMY-0001Z5-Ua
 for grub-devel@gnu.org; Sat, 23 Aug 2025 19:09:30 -0400
Received: from mail-il1-x132.google.com ([2607:f8b0:4864:20::132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1upxMX-0000KU-B0
 for grub-devel@gnu.org; Sat, 23 Aug 2025 19:09:30 -0400
Received: by mail-il1-x132.google.com with SMTP id
 e9e14a558f8ab-3e94fc4de34so23232445ab.3
 for <grub-devel@gnu.org>; Sat, 23 Aug 2025 16:09:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1755990567; x=1756595367; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=R91OY6AIvgcGK+AmJFAD4mZBNqi+avTdBz2yEons+zo=;
 b=DpGLahIi1YEAgrpIfMlm21fY1DDPky18hyLW2jHJmkXXZCVCSRc1gucc3rPWDBTIQH
 IKwVyH3JEIEffE+4C40+xRnWlwg97VsU0XfKkH4Mcv9svs6+kbaPPjNEVguhday3yUIP
 ySoobxQLavGy/gRyXn3orH8yuY2TUtreDbxpP4+ZdOELn+C2sVNTz9dsDXy3XMmG9NIA
 XMFq/IIv5i0v5QVO1nd44i7FLI4ARpNCVptGAGxVWcGcKn9CbEpvSmkNXRX7X/72znYj
 dsltMC8JyidlKM2YKb919IrdWltSFUA0n0R2N3u+A+mlfQZrIKgShgoxetsAGqegvW3m
 wAHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1755990567; x=1756595367;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=R91OY6AIvgcGK+AmJFAD4mZBNqi+avTdBz2yEons+zo=;
 b=YLFSPRaZ7MgdqnhQt4R2vAtsbZLzdBzWPI47gxXHIEPQGrGRYeSZwmMKyj6LAA3PcF
 QduIJ1T4HzyW4xgjFifgwJCpznofmkYeQgvkqTw7h+nN3PlMJN6khYWCaTVxkjT48rvT
 0o6key8XFLAAJ4P9Dd0k46Q6/3QlmX/qSGWV8788zouowyrms6LcX2D8XtgId51fODT7
 GmobgFNCq60e5n2x/qZ2IMywHksE10Tx+St57+HApIkUQFxoixniG/jgn1gtjfR6gJEK
 45akYstil4hkFR77ZQBZOgx+zO/PR0s7OgzS+UZuRyVAzLDeNYf6Q/7ASefTkxVEnvKf
 mMVQ==
X-Gm-Message-State: AOJu0Yy9U8Cv1qKjaWz0+ps+rnVNLVs3g+B3O1WwUqsA0YhjD3V6rI2J
 x5W9BAcE4GdWjTflWtMy7I+Fr+dkLgufzVol/Kcm8h1zpTdxpUaUNtAAHB85q13/
X-Gm-Gg: ASbGnctHq3twefn/jOnMKbzKDncelE2IB5rGN/3BFVI0//m5Cg1yv5YIiiKFXBdNFSq
 UwGG3ql9szBoeo+ENcGGNrx7+awkl/FpX7CHN15oJ/UZnb2UP3RqL12V8TGLiYuvRse46eJnRfE
 GKmp5jxzcZKBBxr16BO+v5xvVIe4u92hjdkw7ix1N68B3nXshhXT+g4TW5wvyWPJ+mQoqJh401j
 rdqGHAATNCxw6JUTb0Gbg1IDDeoulpxpaUc1PdNOyA7lU0Ows03JqUwME+cEo2ROPx6rzJzvXMd
 62iTQXmHaPSwbnknHALmjXL3eoKkt/kwuosrhLogVlFQatSBYqLIVXeUP6vy7/Y0Fzk+QX4xkB+
 9LKOi7nzfJmtk+FfAP4MKvrjf6Q+KohUH0AkC/iQBvTsNZz510f7WMUWPvSZtmXZsf+o/OQRJe5
 0Arkd/zgBO6EbxN7QUpOVQ1AGR1F6sjcpOAUck
X-Google-Smtp-Source: AGHT+IE+mkdzF3nuWSWc0izkQvHjXLRsEgnBllt6oJMq1M3jMjpyIzL12rFv/PKVhtDFKGun3LYOZQ==
X-Received: by 2002:a05:6e02:2141:b0:3e6:6487:9a9f with SMTP id
 e9e14a558f8ab-3e91fb2de62mr116889495ab.5.1755990567025; 
 Sat, 23 Aug 2025 16:09:27 -0700 (PDT)
Received: from e039302dk.home.local (204-144-198-4.cgn.imoncommunications.net.
 [204.144.198.4]) by smtp.gmail.com with ESMTPSA id
 e9e14a558f8ab-3ea4ea35fe0sm23790945ab.37.2025.08.23.16.09.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 23 Aug 2025 16:09:26 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com,
	Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH 1/2] INSTALL: Document Libtasn1 Needed for grub-protect
Date: Sat, 23 Aug 2025 18:09:17 -0500
Message-ID: <20250823230918.157344-2-adhamilt@gmail.com>
X-Mailer: git-send-email 2.47.2
In-Reply-To: <20250823230918.157344-1-adhamilt@gmail.com>
References: <20250823230918.157344-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::132;
 envelope-from=adhamilt@gmail.com; helo=mail-il1-x132.google.com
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

VXBkYXRlIElOU1RBTEwgZG9jdW1lbnRhdGlvbiB0byBub3RlIHRoYXQgdGhlIG9wdGlvbmFsCmdy
dWItcHJvdGVjdCB1dGlsaXR5IHJlcXVpcmVzIExpYnRhc24xIHRvIGJ1aWxkLgoKU2lnbmVkLW9m
Zi1ieTogQW5kcmV3IEhhbWlsdG9uIDxhZGhhbWlsdEBnbWFpbC5jb20+Ci0tLQogSU5TVEFMTCB8
IDQgKysrKwogMSBmaWxlIGNoYW5nZWQsIDQgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL0lO
U1RBTEwgYi9JTlNUQUxMCmluZGV4IDcyNDU4NGM1Ny4uZGMxZWI3NjU1IDEwMDY0NAotLS0gYS9J
TlNUQUxMCisrKyBiL0lOU1RBTEwKQEAgLTQ1LDYgKzQ1LDEwIEBAIFRvIGJ1aWxkIEdSVUIncyBn
cmFwaGljYWwgdGVybWluYWwgKGdmeHRlcm0pLCB5b3UgbmVlZDoKIFRvIGJ1aWxkIGdydWItbWtm
b250IHRoZSB1bmljb2RlIGZvbnRzIGFyZSByZXF1aXJlZCAoeGZvbnRzLXVuaWZvbnQgcGFja2Fn
ZQogb24gRGViaWFuKS4KIAorVG8gYnVpbGQgdGhlIG9wdGlvbmFsIGdydWItcHJvdGVjdCB1dGls
aXR5IHRoZSBmb2xsb3dpbmcgaXMgbmVlZGVkOgorCisqIExpYnRhc24xIChsaWJ0YXNuMS02LWRl
diBvbiBEZWJpYW4pCisKIElmIHlvdSB1c2UgYSBkZXZlbG9wbWVudCBzbmFwc2hvdCBvciB3YW50
IHRvIGhhY2sgb24gR1JVQiB5b3UgbWF5CiBuZWVkIHRoZSBmb2xsb3dpbmcuCiAKLS0gCjIuNDcu
MgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
