Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 98C90C36010
	for <grub-devel@archiver.kernel.org>; Mon,  7 Apr 2025 08:31:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u1hsE-0004bW-CO; Mon, 07 Apr 2025 04:30:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1u1hs3-0004FQ-56
 for grub-devel@gnu.org; Mon, 07 Apr 2025 04:30:19 -0400
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1u1hrx-0003Fp-NY
 for grub-devel@gnu.org; Mon, 07 Apr 2025 04:30:18 -0400
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-39c266c1389so2832764f8f.1
 for <grub-devel@gnu.org>; Mon, 07 Apr 2025 01:30:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1744014611; x=1744619411; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=pUZWJT1XYT8jawp5vsq0znJpPny43xlfVc8iZKhfOmM=;
 b=KPPXlyii0CfvtDfOzuNKwLsslzaJAhB5Gy5wQ/dGd1ps4GJv+WE+oJM7518eM1NFch
 rdcXaK8hTmYtuDajkRJbQoeANJADszry7iUG1C9HoCS1cYFtwZBctzT17c07GQOC7AUL
 VbuwetCR2O4EH2YCVnDu9clP3wNYqNVGhM4CsoFHy0Lw31rOpaPtb8F3rqUUe3oOBh60
 DBmhm7iyRV+agWu/HC5q6Dk/mzEwBscP2rUcr/jnC1Csx1srWHrnG7pwhrmEZpJOEXc8
 FH1iICc12U/QGWO4wa0u/VKGJgTZf8l5nSF8FB90Bic6HpNd7s8aycJBkW8wHhmSlsXB
 HVkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744014611; x=1744619411;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=pUZWJT1XYT8jawp5vsq0znJpPny43xlfVc8iZKhfOmM=;
 b=sF6Lv9k6Kjkf7XB5dPkGLJyvGj65y9J/ZyWatk04Jp/GbF7OL0QkCQk3VI2KdKgJee
 dqwrrLga761d4Pg3yEHtx+F6hGCqvpBHAM3/HoSZZ0/a9jn/Sn4rAQ+ZmLPsjXajjVVy
 MFkDxTuDc1IPTJxxJXnu2qcXA3Hb0QpN7n06K4mzxFanz+J0x4a8NhNzbqniv+e8ULCk
 1n5qU61gs9OKIsMk3eLdmS0UjYiFf7ec2ucbjr79mMdqNiQuILF/AlbzlcqicYVDNaKv
 ptUGJHHFAGwOEpYL+SVEZGqBzabHywDYWzPsIqRb8OkfF1CewvggkkPAztLIrWL270yN
 Jgeg==
X-Gm-Message-State: AOJu0YwF81RAu1+GEbXJMO7bAh5TWge/1dc1RaKIeH3PI7ry77WRX9z1
 3Rl1pPXlChzFAjxtzhOWdkwWT6QasL9IYyC6d+Xd6K7rwimlPbm5rvB2KmbwzY1iYjQZCtPR8i5
 T
X-Gm-Gg: ASbGncubqzDm2indDrkDE3KPdXmlFD/NlIdrgcg5xkIRkaJW6jCjYCaNkZTkk5Osiak
 lLEeoVIcICyE3sZM/NIk0Az9+XRqqvR1PgTpuHIfQwm6SSZYuN4STfWe5gsydq+3+fwL7uet15V
 eFFY2xUMN2XttBdV+WBuFE/aATqpGSfnWqHLC4rOVCXPkV2FbuzDmi6GcBOKClzDWzWXs2qV7OF
 V9Mq5W2oCWwfWGvhgQDINBYaCvyH+NV5PUTRo+kJIqFkFUjy6jL9qKa/gPJpliNIqt+KCU/eHS+
 DUdojMeJOMLPws3zTVv+inSLW9e8E9/AFhXHYTTmB/D2oea4FYosGMPVk3jGbTPXscdT3mE5/0c
 =
X-Google-Smtp-Source: AGHT+IFF+EdUkHlepWA0CPbBbH0l2DlnJE04ydsXMfSt9Es90ufSRB2iRPIwb9rcwDI7p7bSvvwqmA==
X-Received: by 2002:a5d:6d88:0:b0:39a:e71d:ef3f with SMTP id
 ffacd0b85a97d-39d07ad8a6dmr8739073f8f.5.1744014610763; 
 Mon, 07 Apr 2025 01:30:10 -0700 (PDT)
Received: from localhost (111-240-140-117.dynamic-ip.hinet.net.
 [111.240.140.117]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2297865e97bsm75436005ad.119.2025.04.07.01.30.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Apr 2025 01:30:10 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v5 10/13] tests/tpm2_key_protector_test: Add more NV index
 mode tests
Date: Mon,  7 Apr 2025 16:29:24 +0800
Message-ID: <20250407082927.13697-11-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250407082927.13697-1-glin@suse.com>
References: <20250407082927.13697-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42d;
 envelope-from=glin@suse.com; helo=mail-wr1-x42d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 mchang@suse.com, patrick.colp@oracle.com,
 Stefan Berger <stefanb@linux.ibm.com>, jejb@linux.ibm.com,
 Glenn Washburn <development@efficientek.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VHdvIG1vcmUgTlYgaW5kZXggdGVzdCBjYXNlcyBhcmUgYWRkZWQgdG8gdGVzdCBrZXkgc2VhbGlu
ZyBhbmQKdW5zZWFsaW5nIHdpdGggdGhlIE5WIGluZGV4IGhhbmRsZSAweDEwMDAwMDAuCgpTaWdu
ZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KUmV2aWV3ZWQtYnk6IFN0ZWZhbiBC
ZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KLS0tCiB0ZXN0cy90cG0yX2tleV9wcm90ZWN0
b3JfdGVzdC5pbiB8IDU3ICsrKysrKysrKysrKysrKysrKysrKystLS0tLS0tLS0tCiAxIGZpbGUg
Y2hhbmdlZCwgNDAgaW5zZXJ0aW9ucygrKSwgMTcgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEv
dGVzdHMvdHBtMl9rZXlfcHJvdGVjdG9yX3Rlc3QuaW4gYi90ZXN0cy90cG0yX2tleV9wcm90ZWN0
b3JfdGVzdC5pbgppbmRleCA0MDk2OTZhMjkuLmZhZTI3ZjllNCAxMDA2NDQKLS0tIGEvdGVzdHMv
dHBtMl9rZXlfcHJvdGVjdG9yX3Rlc3QuaW4KKysrIGIvdGVzdHMvdHBtMl9rZXlfcHJvdGVjdG9y
X3Rlc3QuaW4KQEAgLTIyNiw3ICsyMjYsMjMgQEAgRU9GCiB9CiAKIHRwbTJfc2VhbF91bnNlYWxf
bnYoKSB7Ci0gICAgbnZfaW5kZXg9IjB4ODEwMDAwMDAiCisgICAgaGFuZGxlX3R5cGU9IiQxIgor
ICAgIGtleV90eXBlPSIkMiIKKworICAgIGV4dHJhX29wdD0iIgorICAgIGV4dHJhX2dydWJfb3B0
PSIiCisKKyAgICBpZiBbICIkaGFuZGxlX3R5cGUiID0gIm52aW5kZXgiIF07IHRoZW4KKwludl9p
bmRleD0iMHgxMDAwMDAwIgorICAgIGVsc2UKKwludl9pbmRleD0iMHg4MTAwMDAwMCIKKyAgICBm
aQorCisgICAgaWYgWyAiJGtleV90eXBlIiA9ICJ0cG0ya2V5IiBdOyB0aGVuCisJZXh0cmFfb3B0
PSItLXRwbTJrZXkiCisgICAgZWxzZQorCWV4dHJhX2dydWJfb3B0PSItLXBjcnM9MCwxIgorICAg
IGZpCiAKICAgICBncnViX2NmZz0ke3RwbTJ0ZXN0ZGlyfS90ZXN0Y2FzZS5jZmcKIApAQCAtMjQ3
LDcgKzI2Myw3IEBAIHRwbTJfc2VhbF91bnNlYWxfbnYoKSB7CiAgICAgIyBXcml0ZSB0aGUgVFBN
IHVuc2VhbGluZyBzY3JpcHQKICAgICBjYXQgPiAke2dydWJfY2ZnfSA8PEVPRgogbG9vcGJhY2sg
bHVrcyAoaG9zdCkke2x1a3NmaWxlfQotdHBtMl9rZXlfcHJvdGVjdG9yX2luaXQgLS1tb2RlPW52
IC0tbnZpbmRleD0ke252X2luZGV4fSAtLXBjcnM9MCwxCit0cG0yX2tleV9wcm90ZWN0b3JfaW5p
dCAtLW1vZGU9bnYgLS1udmluZGV4PSR7bnZfaW5kZXh9ICR7ZXh0cmFfZ3J1Yl9vcHR9CiBpZiBj
cnlwdG9tb3VudCAtYSAtLXByb3RlY3RvciB0cG0yOyB0aGVuCiAgICAgY2F0IChjcnlwdG8wKSsx
CiBmaQpAQCAtMjkwLDI4ICszMDYsMzUgQEAgZXhpdF9zdGF0dXM9MAogZm9yIGkgaW4gIiR7IXNy
a3Rlc3RzW0BdfSI7IGRvCiAgICAgdHBtMl9zZWFsX3Vuc2VhbCAke3Nya3Rlc3RzWyRpXX0gfHwg
cmV0PSQ/CiAgICAgaWYgWyAiJHtyZXR9IiAtZXEgMCBdOyB0aGVuCi0gICAgICAgIGVjaG8gIlRQ
TTIgWyR7c3JrdGVzdHNbJGldfV06IFBBU1MiCisJZWNobyAiVFBNMiBbU1JLXVske3Nya3Rlc3Rz
WyRpXX1dOiBQQVNTIgogICAgIGVsaWYgWyAiJHtyZXR9IiAtZXEgMSBdOyB0aGVuCi0gICAgICAg
IGVjaG8gIlRQTTIgWyR7c3JrdGVzdHNbJGldfV06IEZBSUwiCisJZWNobyAiVFBNMiBbU1JLXVsk
e3Nya3Rlc3RzWyRpXX1dOiBGQUlMIgogCXJldD0wCiAJZXhpdF9zdGF0dXM9MQogICAgIGVsc2UK
LQllY2hvICJVbmV4cGVjdGVkIGZhaWx1cmUgWyR7c3JrdGVzdHNbJGldfV0iID4mMgorCWVjaG8g
IlVuZXhwZWN0ZWQgZmFpbHVyZSBbU1JLXVske3Nya3Rlc3RzWyRpXX1dIiA+JjIKIAlleGl0ICR7
cmV0fQogICAgIGZpCiBkb25lCiAKLSMgVGVzdGNhc2UgZm9yIE5WIGluZGV4IG1vZGUKLXRwbTJf
c2VhbF91bnNlYWxfbnYgfHwgcmV0PSQ/Ci1pZiBbICIke3JldH0iIC1lcSAwIF07IHRoZW4KLSAg
ICBlY2hvICJUUE0yIFtOViBJbmRleF06IFBBU1MiCi1lbGlmIFsgIiR7cmV0fSIgLWVxIDEgXTsg
dGhlbgotICAgIGVjaG8gIlRQTTIgW05WIEluZGV4XTogRkFJTCIKLSAgICByZXQ9MAotICAgIGV4
aXRfc3RhdHVzPTEKLWVsc2UKLSAgICBlY2hvICJVbmV4cGVjdGVkIGZhaWx1cmUgW05WIGluZGV4
XSIgPiYyCi0gICAgZXhpdCAke3JldH0KLWZpCisjIFRlc3RjYXNlcyBmb3IgTlYgaW5kZXggbW9k
ZQorZGVjbGFyZSAtYSBudnRlc3RzPSgpCitudnRlc3RzKz0oInBlcnNpc3RlbnQgcmF3IikKK252
dGVzdHMrPSgibnZpbmRleCByYXciKQorbnZ0ZXN0cys9KCJudmluZGV4IHRwbTJrZXkiKQorCitm
b3IgaSBpbiAiJHshbnZ0ZXN0c1tAXX0iOyBkbworICAgIHRwbTJfc2VhbF91bnNlYWxfbnYgJHtu
dnRlc3RzWyRpXX0gfHwgcmV0PSQ/CisgICAgaWYgWyAiJHtyZXR9IiAtZXEgMCBdOyB0aGVuCisJ
ZWNobyAiVFBNMiBbTlYgSW5kZXhdWyR7bnZ0ZXN0c1skaV19XTogUEFTUyIKKyAgICBlbGlmIFsg
IiR7cmV0fSIgLWVxIDEgXTsgdGhlbgorCWVjaG8gIlRQTTIgW05WIEluZGV4XVske252dGVzdHNb
JGldfV06IEZBSUwiCisJcmV0PTAKKwlleGl0X3N0YXR1cz0xCisgICAgZWxzZQorCWVjaG8gIlVu
ZXhwZWN0ZWQgZmFpbHVyZSBbTlYgaW5kZXhdWyR7bnZ0ZXN0c1skaV19XSIgPiYyCisJZXhpdCAk
e3JldH0KKyAgICBmaQorZG9uZQogCiBleGl0ICR7ZXhpdF9zdGF0dXN9Ci0tIAoyLjQzLjAKCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVs
IG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
