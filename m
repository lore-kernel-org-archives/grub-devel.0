Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 21E4BC5B552
	for <grub-devel@archiver.kernel.org>; Sat, 31 May 2025 16:05:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uLOhz-0007Gb-Mf; Sat, 31 May 2025 12:05:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uLOhv-0007Fe-9q
 for grub-devel@gnu.org; Sat, 31 May 2025 12:05:16 -0400
Received: from mail-io1-xd33.google.com ([2607:f8b0:4864:20::d33])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uLOht-0002mp-L8
 for grub-devel@gnu.org; Sat, 31 May 2025 12:05:14 -0400
Received: by mail-io1-xd33.google.com with SMTP id
 ca18e2360f4ac-86cfe449f06so64414539f.0
 for <grub-devel@gnu.org>; Sat, 31 May 2025 09:05:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1748707512; x=1749312312; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=hJNwAj1dg6T/q1dckEvDnhchlJqEhBx8EedVhD32EnE=;
 b=ScaWmTGxEXUp0MzSJ3X+w1qgnaGRykw/IuBSNTKO4WICcYJN1zYaUxFqI8l1uDo86z
 IvLpTXjUZVu6SqFFdsoUQMQJW6lF3r2TZbakvEmF5dFBzZ1Bu0ejpthpNF6fldll39IQ
 AR8XUoBfOdwHIL8DZhRIhnbhe4GWDEho8983PtQMg5U1MEwwrg6uTIJIFMKZcvOF/8dw
 MYgkhgJLukzKHI2J1c0P2NtLObENECwLIY6mXMOUQS2Z7AxL3C6yk3dMpzKmmQICefBy
 ycAvxOSB9nU9KgqkyXfMiCVWVeza5KHGEEaayT8Q5bkMFs67h6yaGQ2xNhMEgDpCcor+
 luNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1748707512; x=1749312312;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=hJNwAj1dg6T/q1dckEvDnhchlJqEhBx8EedVhD32EnE=;
 b=jlxrz7cx+znyGEb4VKbMpxQq93E8+tmUCF7vjga0gc3sRu+9ij36rAlwHNl8GJwKSw
 JSstSuzGwDKTeccljZQak+YjhCgzQv014iXSH3HPxu86Rzu8fThOI4kStMZsDS/9XMdP
 f20i78UoZ/hNGeLNms/mgckz/YcQrNEcpx6Fe1mdRZ8jwzu9ckFVtt+1usvzMToL/tNk
 Su4Dv/LGBPTj8xLXtpcltSYmNUWXc+G0EDGdxYQhNXo3jb+z/ezVI+8lX69busqYqzrP
 TSyzo1jpPFsJZ65sE4pSg9wrLUh821d4Pzhs5j2VUUFZwFHFKzqmB/6txhvbazTPXgW1
 SCJw==
X-Gm-Message-State: AOJu0Yyq5cxczA0u4K4+KnoXTw37wSIxTAYmhzNYfH/8lif+blOXIazy
 6fju2j+K/QhLgEgUBaM2xrvmANd1jLwAkBwrwOJsnS8qUp849Iiy4qdFCAEByYyX
X-Gm-Gg: ASbGncteMHORdiJ66tfdx235z5DrvaMajQzNttJiwH3uHdsAP/fvD18aVeE9lsDZyXt
 udmhgvcmaBoOaA+oT7VnqIjhtTxM+mu/tTwYcqBZfoSKo5jn1ZEbmckxrdPTc1Ij1hzdURHhTVr
 /fj9CcZBG0HMJc9HQRVoPb4z7NBxHSUKIIRiv5UQAATjpE0itbPW85xunV2dJ18cYIvDHu26BXU
 WHTe4kOvZ9mvw/9VRFZLWN9RXfVUWTWj38NT574nq1Ly+/4DoQgSjyHVCQN4cib8ZA5KN97fvyO
 wk1azy6swuXELh4yRKtOjnnm9q3l4Si1dty/pg52WaS2JvU0Yzc3YNwNiV6Uc/tcbf+v+6+NHq2
 C6r3FCWZubtvHojSIYVKEZ6kj/mPXAVdm2stKYdYtkReGiRqV7+U=
X-Google-Smtp-Source: AGHT+IEDxYL4VoXR3hReUgYrLW/KhawbG4zsgnQ0Wxai+2soWxXj8gBWjm35EL7gLat3pZPM4WbYQA==
X-Received: by 2002:a05:6e02:3c82:b0:3dc:7d79:1a5c with SMTP id
 e9e14a558f8ab-3dd9cbf6c41mr58650595ab.20.1748707511937; 
 Sat, 31 May 2025 09:05:11 -0700 (PDT)
Received: from localhost.localdomain
 (204-144-197-247.cgn.imoncommunications.net. [204.144.197.247])
 by smtp.gmail.com with ESMTPSA id
 8926c6da1cb9f-4fdd7dfe4a5sm947507173.16.2025.05.31.09.05.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 31 May 2025 09:05:10 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, rudi@heitbaum.com, phcoder@gmail.com,
 Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH 2/2] util/grub-protect: Correct uninit 'err' Variable
Date: Sat, 31 May 2025 11:04:58 -0500
Message-Id: <20250531160458.484804-3-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20250531160458.484804-1-adhamilt@gmail.com>
References: <20250531160458.484804-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::d33;
 envelope-from=adhamilt@gmail.com; helo=mail-io1-xd33.google.com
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

SW4gZnVuY3Rpb24gcHJvdGVjdF90cG0yX2V4cG9ydF90cG0ya2V5LCB0aGUgJ2VycicgdmFyaWFi
bGUKaXMgdW5pbml0aWFsaXplZCBpbiB0aGUgbm9ybWFsIChlcnJvciBmcmVlKSBwYXRoLCBzbyBl
bnN1cmUgdGhpcwpkZWZhdWx0cyB0byBHUlVCX0VSUl9OT05FLgoKVGhpcyBjYXVzZXMgdGhlIEdS
VUIgYnVpbGQgdG8gZmFpbCB3aXRoIGNsYW5nIChvYnNlcnZlZCB3aXRoCmNsYW5nLTE0KS4KCkZp
eGVzOiA1OTM0YmY1MWMgKHV0aWwvZ3J1Yi1wcm90ZWN0OiBTdXBwb3J0IE5WIGluZGV4IG1vZGUp
CgpTaWduZWQtb2ZmLWJ5OiBBbmRyZXcgSGFtaWx0b24gPGFkaGFtaWx0QGdtYWlsLmNvbT4KLS0t
CiB1dGlsL2dydWItcHJvdGVjdC5jIHwgMiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9u
KCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvdXRpbC9ncnViLXByb3RlY3QuYyBiL3V0
aWwvZ3J1Yi1wcm90ZWN0LmMKaW5kZXggNDBkNGEzZmM1Li45Y2EyODk3MTkgMTAwNjQ0Ci0tLSBh
L3V0aWwvZ3J1Yi1wcm90ZWN0LmMKKysrIGIvdXRpbC9ncnViLXByb3RlY3QuYwpAQCAtNzAzLDcg
KzcwMyw3IEBAIHByb3RlY3RfdHBtMl9leHBvcnRfdHBtMmtleSAoY29uc3QgcHJvdGVjdF9hcmdz
X3QgKmFyZ3MsIHRwbTJfc2VhbGVkX2tleV90ICpzZWFsCiAgIHN0cnVjdCBncnViX3RwbTJfYnVm
ZmVyIHByaXZfYnVmOwogICBpbnQgaTsKICAgaW50IHJldDsKLSAgZ3J1Yl9lcnJfdCBlcnI7Cisg
IGdydWJfZXJyX3QgZXJyID0gR1JVQl9FUlJfTk9ORTsKIAogICBpZiAoZGVyX2J1ZiA9PSBOVUxM
KQogICAgIHJldHVybiBHUlVCX0VSUl9CQURfQVJHVU1FTlQ7Ci0tIAoyLjM5LjUKCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
