Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E4F49D4A605
	for <grub-devel@archiver.kernel.org>; Fri, 16 Jan 2026 06:13:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vgd4w-0008Hs-6x; Fri, 16 Jan 2026 01:13:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1vgd4t-0008Fg-Vp
 for grub-devel@gnu.org; Fri, 16 Jan 2026 01:13:00 -0500
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1vgd4s-0002X3-I0
 for grub-devel@gnu.org; Fri, 16 Jan 2026 01:12:59 -0500
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-47ff94b46afso10954315e9.1
 for <grub-devel@gnu.org>; Thu, 15 Jan 2026 22:12:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1768543976; x=1769148776; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=8zH1kPKiPWhhDy6fgSOoNwdUWSdUUGILg5HPtZh5MnY=;
 b=ZvuR96AMOAM+SiNkEDwkIz2N5bWOQoT71/0akseOZ6AQL7nTdEzf99y6iBwBSfMuk5
 3j4OtBrisABBzqxMSwh4fHdV94rn7sAPLkqMRWHyyrcmfJQcnT/1uSEplqIavCwEMWff
 FH7XYie0uDAxIjNhbn501tubAUgaKpaXO1TBHK2c+knGFphRVMu1QZEmTS12hXhpn49e
 5zj9dfSSKehasTZEKnGDUUKFd/t4yJkvw4q4o94HxJK0ZOtikSO5y7oAiA0lT3hJBYQ5
 krlG5yBKcaCgiRBQM2Gfo4NWt/YXmCD4v9+FibSaT5kmOidEA5lAxg34GV/YNZTO3yBL
 vvBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1768543976; x=1769148776;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=8zH1kPKiPWhhDy6fgSOoNwdUWSdUUGILg5HPtZh5MnY=;
 b=c9ZxhwGo1efHwgKDYrLqyFTtNrCHRtMqGPWa92OxWOnO5aWEAF0bIHx6nYJiA3mlRu
 LBFL/3jbadOdOeA5sG86Hn/jfjYGIxQUCMI7BKl0oWfKjTu7+yHH97SctAXgZKis4F5+
 paSzUKhsss7puYD1eOaYazD+TEQVPA28dmqf3Mws6CrCTvRUft7K1sjMTqP51D/ua86P
 6St8Y0yxnM5vC/AxNQ/QWrOvlKvY54CiqQoZ7oaEjPJLqcxrEOjhMa6FXAfGNM0SwRU0
 DBOPEzRLqvLNEROCrUy/Hmj6mqJVnZ+nuTR+DR+OX+H1vY8U4l7PYoCZX7EmoU3/ApGV
 oTbA==
X-Gm-Message-State: AOJu0Yw2jJUALRywjlnICjGqJ3m6nbZMf/rJfIqUiWkUH5Ucek/GrkAa
 W4efypoCf4uR18bvogRM5cu/aIJpqWFonF3Si5zTci0oHZxjtCqCPkikCNtWTtLD6MGDEdSUYg4
 r21gx
X-Gm-Gg: AY/fxX5hLGnCT73J+qmMVKphNU7VFc7tb0gD4KNEDkot31Ig5M030N5j06NURkDgh9Q
 UOI2LVkydej4xEtrG6p2QilQo3fEiTgRxpCl77iD9toLFJIFpuazUhIxpriNfcroIrHZ2dc8Ymh
 0a8PrcaProtW5FGI4ASy+nIT4eFSfFdHz8514DAo1XskP9drGCDtLA6qu44E6OmKiZPcl0MJccI
 pAh+Qh/e7DNyPJLoOaj+hZw+W0wVV4xeRz39q5TEPZcYVYvO0f3Tu1pwWlXx5Rf3lEXjLwrFAUX
 qZnu7N3ioBGuitnUHL2csgxQXNHZd4h9WN3Dr214UOk8T5fEEbHDgDC2L+HNMmkQYZhEEHjJtH1
 Avjj2yHWcVO9KXvlSsx4bJMJ1Bm9lQMEOlA6wXaOtdJ0D5vniLLXyIjgySyl5NdBObdeXJ3YATP
 CEP8McGdwfg4CILq6yysitKZjn9mzATtLGiTGAjw==
X-Received: by 2002:a05:600c:5545:b0:47e:e051:79ee with SMTP id
 5b1f17b1804b1-47f4289ac05mr38338785e9.3.1768543976137; 
 Thu, 15 Jan 2026 22:12:56 -0800 (PST)
Received: from localhost (111-240-141-30.dynamic-ip.hinet.net.
 [111.240.141.30]) by smtp.gmail.com with UTF8SMTPSA id
 d2e1a72fcca58-81fa1291fbcsm1031707b3a.55.2026.01.15.22.12.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 15 Jan 2026 22:12:55 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 0/3] Add Multi-Factor Authentication (MFA) key protector
Date: Fri, 16 Jan 2026 14:12:49 +0800
Message-ID: <20260116061252.569068-1-glin@suse.com>
X-Mailer: git-send-email 2.51.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::32b;
 envelope-from=glin@suse.com; helo=mail-wm1-x32b.google.com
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
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBwYXRjaCBzZXJpZXMgaW50cm9kdWNlcyB0aGUgTXVsdGktRmFjdG9yIEF1dGhlbnRpY2F0
aW9uIChNRkEpIGtleQpwcm90ZWN0b3IgbW9kdWxlIHRvIEdSVUIuCgpDdXJyZW50bHksIEdSVUIg
c3VwcG9ydHMgdW5sb2NraW5nIGVuY3J5cHRlZCBwYXJ0aXRpb25zIChlLmcuLCBMVUtTKSB2aWEK
c2luZ2xlLWZhY3RvciBtZXRob2RzIHN1Y2ggYXMgYSBwYXNzcGhyYXNlLCBhIGtleSBmaWxlLCBv
ciB0aGUga2V5CnVuc2VhbGVkIGJ5IFRQTTIuIFRvIGVuaGFuY2Ugc2VjdXJpdHksIHRoaXMgc2Vy
aWVzIGltcGxlbWVudHMgYQpzcGxpdC1rZXkgYXJjaGl0ZWN0dXJlIHdoZXJlIHRoZSBmaW5hbCBk
aXNrIGVuY3J5cHRpb24ga2V5IGlzIGRlcml2ZWQgYnkKY29tYmluaW5nIHBhcnRpYWwga2V5cyBm
cm9tIHR3byBkaXN0aW5jdCBzb3VyY2VzLiBUaGlzIGVuc3VyZXMgdGhhdApjb21wcm9taXNpbmcg
YSBzaW5nbGUgZmFjdG9yIChlLmcuLCBzdGVhbGluZyBhIFVTQiBkcml2ZSB3aXRoIGEga2V5IGZp
bGUpCmlzIGluc3VmZmljaWVudCB0byB1bmxvY2sgdGhlIGRpc2suCgpUaGUgbWZhIG1vZHVsZSBh
Y3RzIGFzIGEgbWV0YS1wcm90ZWN0b3IgdGhhdCBvcmNoZXN0cmF0ZXMgdGhlIHJldHJpZXZhbApv
ZiBrZXkgc2VnbWVudHMgZnJvbSB0d28gdW5kZXJseWluZyBrZXkgcHJvdGVjdG9ycy4gVGhlIGZp
bmFsIGtleSBpcwpjb25zdHJ1Y3RlZCBieSBjb25jYXRlbmF0aW5nIHRoZSBvdXRwdXQgb2YgRmFj
dG9yIDEgYW5kIEZhY3RvciAyLgoKVG8gc3VwcG9ydCB0aGlzLCB0aGUgc2VyaWVzIGFsc28gaW50
cm9kdWNlcyB0d28gYmFzaWMga2V5IHByb3RlY3RvcnM6Ci0gRmlsZSBrZXkgcHJvdGVjdG9yOiBS
ZWFkcyBhIGtleSAob3IgcGFydGlhbCBrZXkpIGZyb20gYSBmaWxlIG9uIGRpc2suCi0gUGFzc3dv
cmQga2V5IHByb3RlY3RvcjogUHJvbXB0cyB0aGUgdXNlciBmb3IgYSBwYXNzcGhyYXNlCiAgICAg
ICAgICAgICAgICAgICAgICAgICAgKG9yIHVzZXMgYSBzdGF0aWMgc3RyaW5nKS4KCkEgdHlwaWNh
bCB3b3JrZmxvdyBpbnZvbHZlcyBjb21iaW5pbmcgYSBrZXkgZmlsZSBzdG9yZWQgb24gYW4gZXh0
ZXJuYWwKZHJpdmUgd2l0aCBhIHVzZXItc3VwcGxpZWQgcGFzc3BocmFzZToKCiAgZmlsZV9rZXlf
cHJvdGVjdG9yX2luaXQgLWsgKGhkMCxncHQxKS9lZmkvZ3J1Yi9rZXlmaWxlLmJpbgogIG1mYV9r
ZXlfcHJvdGVjdG9yX2luaXQgLTEgZmlsZSAtMiBwYXNzd29yZAogIGNyeXB0b21vdW50IC11IDxV
VUlEPiAtUCBtZmEKCkFsdGVybmF0aXZlbHksIHRoZSBrZXkgZmlsZSBjYW4gYmUgc2VhbGVkIHdp
dGggdGhlIFRQTS4KCiAgdHBtMl9rZXlfcHJvdGVjdG9yX2luaXQgLVQgKGhkMCxncHQxKS9lZmkv
Z3J1Yi9zZWFsZWQudHBtCiAgbWZhX2tleV9wcm90ZWN0b3JfaW5pdCAtMSB0cG0yIC0yIHBhc3N3
b3JkCiAgY3J5cHRvbW91bnQgLXUgPFVVSUQ+IC1QIG1mYQoKTk9URTogUGFzc3dvcmQga2V5IHBy
b3RlY3RvciBpcyBpbml0aWFsaXplZCBpbXBsaWNpdGx5IHNvCiAgICAgICdwd19rZXlfcHJvdGVj
dG9yX2luaXQnIGlzIHVzdWFsbHkgb21pdHRlZC4KCkdhcnkgTGluICgzKToKICBrZXlfcHJvdGVj
dG9yOiBBZGQgTUZBIGtleSBwcm90ZWN0b3IKICBkb2NzOiBBZGQgZG9jdW1lbnRhdGlvbiBmb3Ig
TUZBIGtleSBwcm90ZWN0b3IKICB0ZXN0czogQWRkIG1mYV9rZXlfcHJvdGVjdG9yX3Rlc3QKCiBN
YWtlZmlsZS51dGlsLmRlZiAgICAgICAgICAgICAgIHwgICA2ICsKIGRvY3MvZ3J1Yi50ZXhpICAg
ICAgICAgICAgICAgICAgfCAxODggKysrKysrKysrKysKIGdydWItY29yZS9NYWtlZmlsZS5jb3Jl
LmRlZiAgICAgfCAgIDUgKwogZ3J1Yi1jb3JlL2NvbW1hbmRzL21mYS5jICAgICAgICB8IDU3NiAr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKwogdGVzdHMvbWZhX2tleV9wcm90ZWN0b3Jf
dGVzdC5pbiB8IDEyMyArKysrKysrCiA1IGZpbGVzIGNoYW5nZWQsIDg5OCBpbnNlcnRpb25zKCsp
CiBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL2NvbW1hbmRzL21mYS5jCiBjcmVhdGUgbW9k
ZSAxMDA2NDQgdGVzdHMvbWZhX2tleV9wcm90ZWN0b3JfdGVzdC5pbgoKLS0gCjIuNTEuMAoKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
