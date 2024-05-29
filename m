Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E3685C27C44
	for <grub-devel@archiver.kernel.org>; Wed, 29 May 2024 02:19:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sC8tu-00046T-Rk; Tue, 28 May 2024 22:18:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sC8ts-000460-3R
 for grub-devel@gnu.org; Tue, 28 May 2024 22:18:48 -0400
Received: from mail-lj1-x22c.google.com ([2a00:1450:4864:20::22c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sC8tq-0007Uv-GX
 for grub-devel@gnu.org; Tue, 28 May 2024 22:18:47 -0400
Received: by mail-lj1-x22c.google.com with SMTP id
 38308e7fff4ca-2e716e302bdso17659781fa.1
 for <grub-devel@gnu.org>; Tue, 28 May 2024 19:18:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1716949124; x=1717553924; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=lKL4Un2qaMl1lVSpZHCA3zQlbrQyJi6H4z+S+xSLcPw=;
 b=btUA8keYBCcplsKb562vxSBCgyZAhaR9s087gEBQV1GCPKJyHwYs4JS7FFnQ+N/8qZ
 RIbRz+ZWmG9MqcBPkP8Jf+qFykc6zcnm5ndAa+OOK/kotnOqOyceFdHSHErPeehPQjjC
 66vz6M+P1u8+SGd40yeAUNeFwepX4cbLJK/qvpPWnjkzQN22xyy38G4dMtXHSA/spFZP
 fwmxyo2mtJLAudqOAXZOr5i5CyxndfueEsPI/qsVAy4gWH3EPIZLZIKjP4mvk98w0u6u
 +qQcgbnLvSW1u0dJmrXy3zGxvnh+0sLhitnLccjFPcUEbI3spo4ZbrRWD1RcIC1w4JKe
 PvHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1716949124; x=1717553924;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=lKL4Un2qaMl1lVSpZHCA3zQlbrQyJi6H4z+S+xSLcPw=;
 b=uGFSbcvWNc6S7VLvI4WgulPqU8P3V22u5eAxsrU+fHi4CNkL/sTfF9Z2UKU9Aw5s8N
 C+hQN5bhuLVv3FunqMlptrgIlx9tbxyhCTLL8MZe5/Cc8qhU1nL+aTNw1Q7HANXvysG8
 fOZbMrbgrgSCzhbJnSm51zXuPWMXgf2/z5q+bXYb8T5XI/i9vzPFvKFLcdpF0i0IS9Ln
 eelufD9KnnD/BrwGK4ggJrKQyjju1wTZrplBGYrd52Lft72rqqYE+/jvXo44c5d0UwuF
 ekAtNee3XurCYna/xheN6wX271hcMXxgi7QS0lAR4Aoj08agvwkbvPP+KS4qHy2/GbRc
 pqqw==
X-Gm-Message-State: AOJu0YwHgDzg3eRnGETYf0QMt/irA9hwMUIJ04yU2XK/9juNlAN3Ut98
 m8QTHgcYZ7utuSvRWYzGKeEDTiDdm3No5jOiuIfhzBbJYZYJnuNUMvr8Xf6hD0O9DLmbZgSY0qu
 s
X-Google-Smtp-Source: AGHT+IFhJ6jn/6o03+pd+OiuB0wbfj0nC9QipMXXklHSrnvDFw5O+hByJePxVRQgywydoVzqmD/uzw==
X-Received: by 2002:a2e:9e45:0:b0:2e1:f38c:bd63 with SMTP id
 38308e7fff4ca-2e95b096cc7mr74572861fa.15.1716949123652; 
 Tue, 28 May 2024 19:18:43 -0700 (PDT)
Received: from GaryLaptop (111-240-145-154.dynamic-ip.hinet.net.
 [111.240.145.154]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-2bf5f50d294sm8483914a91.20.2024.05.28.19.18.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 28 May 2024 19:18:43 -0700 (PDT)
Date: Wed, 29 May 2024 10:18:39 +0800
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v3 3/5] Adjust import script, definitions and API users
 for libgcrypt 1.10
Message-ID: <20240529021839.7le2beupll3v67w3@GaryLaptop>
References: <20240524173007.988-1-phcoder@gmail.com>
 <20240524173007.988-3-phcoder@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240524173007.988-3-phcoder@gmail.com>
Received-SPF: permerror client-ip=2a00:1450:4864:20::22c;
 envelope-from=glin@suse.com; helo=mail-lj1-x22c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBNYXkgMjQsIDIwMjQgYXQgMDg6MzA6MDRQTSArMDMwMCwgVmxhZGltaXIgU2VyYmlu
ZW5rbyB3cm90ZToKPiBkaWZmIC0tZ2l0IGEvY29uZi9NYWtlZmlsZS5jb21tb24gYi9jb25mL01h
a2VmaWxlLmNvbW1vbgo+IGluZGV4IGI4ZjIxNmY2Yy4uMWZkM2ZjOWRhIDEwMDY0NAo+IC0tLSBh
L2NvbmYvTWFrZWZpbGUuY29tbW9uCj4gKysrIGIvY29uZi9NYWtlZmlsZS5jb21tb24KPiBAQCAt
ODEsOCArODEsOCBAQCBDUFBGTEFHU19HTlVMSUIgPSAtSSQodG9wX2J1aWxkZGlyKS9ncnViLWNv
cmUvbGliL2dudWxpYiAtSSQodG9wX3NyY2RpcikvZ3J1Yi1jbwo+ICBDRkxBR1NfUE9TSVggPSAt
Zm5vLWJ1aWx0aW4KPiAgQ1BQRkxBR1NfUE9TSVggPSAtSSQodG9wX3NyY2RpcikvZ3J1Yi1jb3Jl
L2xpYi9wb3NpeF93cmFwCj4gIAo+IC1DRkxBR1NfR0NSWSA9IC1Xbm8tZXJyb3IgLVduby1taXNz
aW5nLWZpZWxkLWluaXRpYWxpemVycyAtV25vLXJlZHVuZGFudC1kZWNscyAtV25vLXVuZGVmICQo
Q0ZMQUdTX1BPU0lYKQo+IC1DUFBGTEFHU19HQ1JZID0gLUkkKHRvcF9zcmNkaXIpL2dydWItY29y
ZS9saWIvbGliZ2NyeXB0X3dyYXAgJChDUFBGTEFHU19QT1NJWCkgLURfR0NSWVBUX0lOX0xJQkdD
UllQVD0xIC1JJCh0b3Bfc3JjZGlyKS9pbmNsdWRlL2dydWIvZ2NyeXB0Cj4gK0NGTEFHU19HQ1JZ
ID0gLVduby1lcnJvcj1zaWduLWNvbXBhcmUgLVduby1lcnJvcj1zaGlmdC1jb3VudC1vdmVyZmxv
dyAtV25vLW1pc3NpbmctZmllbGQtaW5pdGlhbGl6ZXJzIC1Xbm8tcmVkdW5kYW50LWRlY2xzIC1X
bm8tdW5kZWYgJChDRkxBR1NfUE9TSVgpCj4gK0NQUEZMQUdTX0dDUlkgPSAtSSQodG9wX3NyY2Rp
cikvZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHRfd3JhcCAkKENQUEZMQUdTX1BPU0lYKSAtRF9HQ1JZ
UFRfSU5fTElCR0NSWVBUPTEgLURfR0NSWVBUX0NPTkZJR19IX0lOQ0xVREVEPTEgLURIQVZFX1NU
UlRPVUw9MSAtSSQodG9wX3NyY2RpcikvaW5jbHVkZS9ncnViL2djcnlwdAo+ICAKPiAgQ1BQRkxB
R1NfRUZJRU1VID0gLUkkKHRvcF9zcmNkaXIpL2dydWItY29yZS9lZmllbXUvcnVudGltZQo+ICAK
VGhlICdzaGlmdC1jb3VudC1vdmVyZmxvdycgd2FybmluZ3MgaXMgY2F1c2VkIGJ5IHUzMiBNRF9O
QkxPQ0tTX1RZUEUuCkknZCBwcm9wb3NlIHRvIGFkZCAiI2RlZmluZSBVU0VfU0hBNTEyIDEiIHRv
IGNpcGhlcl93cmFwLmggdG8gY2hhbmdlCk1EX05CTE9DS1NfVFlQRSB0byB1NjQgdG8gZml4IHRo
ZSB3YXJuaW5ncy4KCkdhcnkgTGluCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
