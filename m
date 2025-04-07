Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A24C8C3601A
	for <grub-devel@archiver.kernel.org>; Mon,  7 Apr 2025 08:31:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u1hs6-0004L2-3T; Mon, 07 Apr 2025 04:30:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1u1hry-0004DF-Et
 for grub-devel@gnu.org; Mon, 07 Apr 2025 04:30:17 -0400
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1u1hru-00034u-9L
 for grub-devel@gnu.org; Mon, 07 Apr 2025 04:30:14 -0400
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-39c1efc4577so2139183f8f.0
 for <grub-devel@gnu.org>; Mon, 07 Apr 2025 01:30:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1744014608; x=1744619408; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=AhBYqcQZVtfOGV7C/7WJkDxfGQBQTkR8gkKi5TYWc40=;
 b=bxyWsle8odMJvQ6NeKnFPINUdbDroHY6FCLmR78rmlOx+COn1x+f+pbfsBJKrOXni/
 emXng/zUlEArHkoxDRWXIBNhBDGJSeizlC2wIRZDmvjOt966SxrKiV90pu1xelIGh8rl
 aCYnly8zHAsItRuI5yf58U5Co0QGkO47aztd9QLY4qSsZb3+QWruoSFzOAPePEF1eC+H
 mP6C0h3gKbp1saMbvzyCpqEnUUfU+704LqUevFew2TAKbYB8eaO/9yEgDSKEKwfx6k+L
 wsqrRX+w/4WxoPaVVfgT7frCQrP3t+4VM6YC/hG21DgIc3ol0mOSvTE5+FfSGB5iQeN8
 43IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744014608; x=1744619408;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=AhBYqcQZVtfOGV7C/7WJkDxfGQBQTkR8gkKi5TYWc40=;
 b=jFnJHnwTDiByrHn1xMoWipggdsBscdiSEEIE903UhCrJTrsB/2meMcpMgMbAtYEhto
 jTs2i/c7TOoQTYzIWLKe9TzMZK6QcRFFaohvYL2KPla4fIp+ppN7LA6cTMPEMSenHO6o
 BVXMWH1YeqWsjwN3B0YY0+s1H1JtujQryuK4gTeWcbcIPuaZ8jA1uMEc2r47KGcvaofU
 S47/q+mCGQxFJz+bRrAr5IkrfiWcNPvGqeCs8EfCOBs5jM7pJpwqcpWkK1BMDq5MIW6M
 DCssDtm1vZDftzvs/sHZrM6RIPE/7vzRTizYVWnD9/z8IbeEEWkuCyjP1UgzJswfhDhe
 AsCg==
X-Gm-Message-State: AOJu0Yy5VY60QrVi2Lllri/l1/TjA3qnCAe6eHg8lkksaObRsu0/7v2c
 FoTaC+bd9Yy83PFiDwNmHZpz9rBRIcrHnsVMZJSmw/b0WIHGxszuLo2uHDh6f82LJObT0bVoKj7
 F
X-Gm-Gg: ASbGncuqHonnb0iMZP2Mg9rEGZBGvWDQC/ozyP1/oiyIt4MxsEQZcoarufTjioU4+Dn
 gFV3v9wiErQ7uocQijOMt4Q5m4ePPm5qupSY2hWWI7SvUoGIz+iZLn5G/eIkrviQ2FeaKjvGh06
 S/3BxW2GsnSZN7Z/mKRfEG0I5XqypYjWM3myKWdbFh2Hy3ZC+cU35cwUyY7/WMAH+JglGAGhtVP
 +taJz9ggu4HfFyutJQw7JaVkukwE9dEeYqVDrJInitTWZh1cMoPdjcDloGGGF6F/sTwVaelNfIB
 p0df08tNviufKxHkBOU0WHAEU0s9MFiifMJvCAtkwU+pihK0Vi4rVf1aQzE4lWXyMyR3TBQsakI
 =
X-Google-Smtp-Source: AGHT+IFeJG7etop3ruQrV1BCn04QwzAosvQpMWKVjZezAjDFD6WTq8ir/fdG5cOO1UAT8Odtsf9MkQ==
X-Received: by 2002:a05:6000:420b:b0:397:8ef9:9963 with SMTP id
 ffacd0b85a97d-39cba97f7e0mr8580464f8f.55.1744014607744; 
 Mon, 07 Apr 2025 01:30:07 -0700 (PDT)
Received: from localhost (111-240-140-117.dynamic-ip.hinet.net.
 [111.240.140.117]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-739d9ea07d5sm7938929b3a.88.2025.04.07.01.30.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Apr 2025 01:30:07 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v5 09/13] tests/tpm2_key_protector_test: Reset 'ret' on fail
Date: Mon,  7 Apr 2025 16:29:23 +0800
Message-ID: <20250407082927.13697-10-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250407082927.13697-1-glin@suse.com>
References: <20250407082927.13697-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::431;
 envelope-from=glin@suse.com; helo=mail-wr1-x431.google.com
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

UmVzZXQgJ3JldCcgdG8gMCB3aGVuIGEgdGVzdCBjYXNlIGZhaWxzIHNvIHRoYXQgdGhlIG90aGVy
IHRlc3QgY2FzZXMKY291bGQgY29udGludWUuCgpBbHNvIHNldCB0aGUgZXhpdCBzdGF0dXMgdG8g
MSB3aGVuIGVuY291bnRlcmluZyBhIGZhaWx1cmUgdG8gcmVmbGVjdCB0aGUKdGVzdCByZXN1bHQu
CgpTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KLS0tCiB0ZXN0cy90cG0y
X2tleV9wcm90ZWN0b3JfdGVzdC5pbiB8IDggKysrKysrKy0KIDEgZmlsZSBjaGFuZ2VkLCA3IGlu
c2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS90ZXN0cy90cG0yX2tleV9w
cm90ZWN0b3JfdGVzdC5pbiBiL3Rlc3RzL3RwbTJfa2V5X3Byb3RlY3Rvcl90ZXN0LmluCmluZGV4
IDA3NDc3YmEyYS4uNDA5Njk2YTI5IDEwMDY0NAotLS0gYS90ZXN0cy90cG0yX2tleV9wcm90ZWN0
b3JfdGVzdC5pbgorKysgYi90ZXN0cy90cG0yX2tleV9wcm90ZWN0b3JfdGVzdC5pbgpAQCAtMjg1
LDEyICsyODUsMTYgQEAgc3JrdGVzdHMrPSgiRUNDIHBlcnNpc3RlbnQgbm9fZmFsbGJhY2tfc3Jr
IikKIHNya3Rlc3RzKz0oIlJTQSB0cmFuc2llbnQgZmFsbGJhY2tfc3JrIikKIHNya3Rlc3RzKz0o
IkVDQyB0cmFuc2llbnQgZmFsbGJhY2tfc3JrIikKIAorZXhpdF9zdGF0dXM9MAorCiBmb3IgaSBp
biAiJHshc3JrdGVzdHNbQF19IjsgZG8KICAgICB0cG0yX3NlYWxfdW5zZWFsICR7c3JrdGVzdHNb
JGldfSB8fCByZXQ9JD8KICAgICBpZiBbICIke3JldH0iIC1lcSAwIF07IHRoZW4KICAgICAgICAg
ZWNobyAiVFBNMiBbJHtzcmt0ZXN0c1skaV19XTogUEFTUyIKICAgICBlbGlmIFsgIiR7cmV0fSIg
LWVxIDEgXTsgdGhlbgogICAgICAgICBlY2hvICJUUE0yIFske3Nya3Rlc3RzWyRpXX1dOiBGQUlM
IgorCXJldD0wCisJZXhpdF9zdGF0dXM9MQogICAgIGVsc2UKIAllY2hvICJVbmV4cGVjdGVkIGZh
aWx1cmUgWyR7c3JrdGVzdHNbJGldfV0iID4mMgogCWV4aXQgJHtyZXR9CkBAIC0zMDMsOSArMzA3
LDExIEBAIGlmIFsgIiR7cmV0fSIgLWVxIDAgXTsgdGhlbgogICAgIGVjaG8gIlRQTTIgW05WIElu
ZGV4XTogUEFTUyIKIGVsaWYgWyAiJHtyZXR9IiAtZXEgMSBdOyB0aGVuCiAgICAgZWNobyAiVFBN
MiBbTlYgSW5kZXhdOiBGQUlMIgorICAgIHJldD0wCisgICAgZXhpdF9zdGF0dXM9MQogZWxzZQog
ICAgIGVjaG8gIlVuZXhwZWN0ZWQgZmFpbHVyZSBbTlYgaW5kZXhdIiA+JjIKICAgICBleGl0ICR7
cmV0fQogZmkKIAotZXhpdCAwCitleGl0ICR7ZXhpdF9zdGF0dXN9Ci0tIAoyLjQzLjAKCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
