Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3C71FC35FF3
	for <grub-devel@archiver.kernel.org>; Fri, 21 Mar 2025 08:02:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tvXII-0001sB-HP; Fri, 21 Mar 2025 03:59:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tvXIG-0001r5-8k
 for grub-devel@gnu.org; Fri, 21 Mar 2025 03:59:52 -0400
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tvXIE-0003QK-En
 for grub-devel@gnu.org; Fri, 21 Mar 2025 03:59:51 -0400
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-39141ffa9fcso1487729f8f.0
 for <grub-devel@gnu.org>; Fri, 21 Mar 2025 00:59:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1742543989; x=1743148789; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=2BzkwHbNDG75hKkK0fhMlwWgmFe+jRINKkBY+QWwUKk=;
 b=MQ/s3LgVzuT0TGrKBY2/l02QSyWP5o6Pwzn45E8UfcRP9ppY26I5WRRRB5ecsAXpJV
 xUvP9A8JzXVjKP5il5ducqQregPcJagRTr2pSFvmjmv1nyMxrELrKt0s4f4AqQ4Vx95a
 VKYOOgGeyrj8b18V6l6LGlt+i7bqPBr8OdxHaFjv8llneunnuIiSk8mWv7H0X8oauoAo
 LSY363uoCwsVul01g+4JeqVS3B68OxdmYHzgmKp0Xuo5E03FUmxNN2/cUjQkPicUQCS9
 mNcmL2I1LmUt/udppxTrbIyAVbT/q+LeS4hRno9TKapEgPICLsHCfBOo9dLiUuKhQ4ev
 dduw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1742543989; x=1743148789;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=2BzkwHbNDG75hKkK0fhMlwWgmFe+jRINKkBY+QWwUKk=;
 b=kKuWys0V0lP3ogU0NW1DObROfiQAFb6OAwLBFN2FeeQuTUgdg8dC9niisph1bP0E4U
 elpLyXU8dvR+J8Pw95YkptPYMltvStDuSedxFYyLOUvr9gXxf7N2GWK6scenW7qKitT7
 XI4pHjFUDtaP4GIrvcJCTViKgIYKPBFgsR8QZytTtZKTWR9P/DKcCqGa20HbiJVRwS2r
 wwU4ZHc6brg2H1wg5eLxSp0exfdexdV0t1U90nMR/Hdj00gxFPjiRTNbA/YeuilDJK6U
 ObcLyx0hS5od3K9WbU6JeD7P1+0MAQ3VqxbrZolCXk24weImifiwSN4kDtGb0EtMndDy
 VHow==
X-Gm-Message-State: AOJu0YxZy9DZaHq7MpEsMB/4pAex/6L9zjzNi/moUKZGR9kt4W8wvVNQ
 w86eL5hbg59BAsZxHInlWKvlave6WEh7R0vDEx75kRm89Ye52xBYCdn8Nj/yjdJePwqEHUJUj8t
 v
X-Gm-Gg: ASbGnct0AgIYmuFxjsq9r6Z4OtxVRHiicBwstyJkqNTtaWkBJRid6pyVqCscv9vaSKk
 bPeXveMTzixnp9QEMgG6WA6+PGCScfxk8rVF7JQHEjkpcjSNuj51CWXYz+/Q9fCXjQ8PRX9a1wL
 FYrVcHbJ7o59U+tF71xv1dnzIvuLGdo1prfuY3fh5bae3p15FlFkQHy1VeVpl+0Cpx5mJnnn0J4
 aEaiH4fqz7sKX0oy/gR5HzADpinVdQLInsxnJ0uz/U+vXy9TDz59LzWNlQwLa8xyyuMaSp5QVTu
 yp5pN/WLjpT/ejUZbYryD4kJrsJbhV8e2Q1t4AyyCIrxBFtmXPDKQzVwX84YgNQfzMsnBdGW48Q
 =
X-Google-Smtp-Source: AGHT+IFoHjLcs7pFud1rA9GyDLCyX8OeQ1lF5XIMc2QSCYB7PFvSxAdBvxEfCQXgHle7wHLOZV69eA==
X-Received: by 2002:a05:6000:1f8f:b0:391:2e0f:efce with SMTP id
 ffacd0b85a97d-3997f8f24ffmr2312558f8f.1.1742543988798; 
 Fri, 21 Mar 2025 00:59:48 -0700 (PDT)
Received: from localhost (111-240-129-118.dynamic-ip.hinet.net.
 [111.240.129.118]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-227811da561sm10258865ad.185.2025.03.21.00.59.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 21 Mar 2025 00:59:48 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v4 09/12] tests/tpm2_key_protector_test: Reset 'ret' on fail
Date: Fri, 21 Mar 2025 15:59:05 +0800
Message-ID: <20250321075908.10523-10-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250321075908.10523-1-glin@suse.com>
References: <20250321075908.10523-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42e;
 envelope-from=glin@suse.com; helo=mail-wr1-x42e.google.com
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
 Glenn Washburn <development@efficientek.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

UmVzZXQgJ3JldCcgdG8gMCB3aGVuIGEgdGVzdCBjYXNlIGZhaWxzIHNvIHRoYXQgdGhlIG90aGVy
IHRlc3QgY2FzZXMKY291bGQgY29udGludWUuCgpTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xp
bkBzdXNlLmNvbT4KLS0tCiB0ZXN0cy90cG0yX2tleV9wcm90ZWN0b3JfdGVzdC5pbiB8IDIgKysK
IDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS90ZXN0cy90cG0y
X2tleV9wcm90ZWN0b3JfdGVzdC5pbiBiL3Rlc3RzL3RwbTJfa2V5X3Byb3RlY3Rvcl90ZXN0Lmlu
CmluZGV4IDA3NDc3YmEyYS4uMGQxMTE1ZTAyIDEwMDY0NAotLS0gYS90ZXN0cy90cG0yX2tleV9w
cm90ZWN0b3JfdGVzdC5pbgorKysgYi90ZXN0cy90cG0yX2tleV9wcm90ZWN0b3JfdGVzdC5pbgpA
QCAtMjkxLDYgKzI5MSw3IEBAIGZvciBpIGluICIkeyFzcmt0ZXN0c1tAXX0iOyBkbwogICAgICAg
ICBlY2hvICJUUE0yIFske3Nya3Rlc3RzWyRpXX1dOiBQQVNTIgogICAgIGVsaWYgWyAiJHtyZXR9
IiAtZXEgMSBdOyB0aGVuCiAgICAgICAgIGVjaG8gIlRQTTIgWyR7c3JrdGVzdHNbJGldfV06IEZB
SUwiCisJcmV0PTAKICAgICBlbHNlCiAJZWNobyAiVW5leHBlY3RlZCBmYWlsdXJlIFske3Nya3Rl
c3RzWyRpXX1dIiA+JjIKIAlleGl0ICR7cmV0fQpAQCAtMzAzLDYgKzMwNCw3IEBAIGlmIFsgIiR7
cmV0fSIgLWVxIDAgXTsgdGhlbgogICAgIGVjaG8gIlRQTTIgW05WIEluZGV4XTogUEFTUyIKIGVs
aWYgWyAiJHtyZXR9IiAtZXEgMSBdOyB0aGVuCiAgICAgZWNobyAiVFBNMiBbTlYgSW5kZXhdOiBG
QUlMIgorICAgIHJldD0wCiBlbHNlCiAgICAgZWNobyAiVW5leHBlY3RlZCBmYWlsdXJlIFtOViBp
bmRleF0iID4mMgogICAgIGV4aXQgJHtyZXR9Ci0tIAoyLjQzLjAKCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
