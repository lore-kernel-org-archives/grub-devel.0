Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B8546E77184
	for <grub-devel@archiver.kernel.org>; Thu, 19 Dec 2024 08:12:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tOBeB-0001yk-Fr; Thu, 19 Dec 2024 03:12:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tOBeA-0001yF-6f
 for grub-devel@gnu.org; Thu, 19 Dec 2024 03:12:38 -0500
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tOBe3-0008Ul-EM
 for grub-devel@gnu.org; Thu, 19 Dec 2024 03:12:32 -0500
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-385d7b4da2bso393455f8f.1
 for <grub-devel@gnu.org>; Thu, 19 Dec 2024 00:12:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1734595950; x=1735200750; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=z62jbh6eYx+9/zqgVFnlFPm8WcDzL3vXS6KmTWlp2vQ=;
 b=S2mbjhd8qxbjscQURFK5ZiRUv4IHfJKqsdpRE6MWWoK5N98i/VnAMc8wxmru3tnbWZ
 tWnqixecOJ2z3dIkyYWyWJGGLqeF3P+cYyC693QEnqYMd917UimjyIE33T6QpXlSPCoS
 J4QhF/3fRX/n0m3TdUBtjX0hu50PmHErzC3EehA3h45gPZ2TAxwUYuuo2TU1M+9lJCH5
 Evnlq0Zb9CuzseTOFrjzR0xRVCLQZ8bgGyt4dzuScCQp0tM06rTNKL51oJDzo3Lh5+ys
 X1BtFakm1giY+9PdLZ0RTVSSnxgIEYRp1ryaPtew7d1+bZwelE4Fb9NRp0eJUrduFBMG
 DD9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1734595950; x=1735200750;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=z62jbh6eYx+9/zqgVFnlFPm8WcDzL3vXS6KmTWlp2vQ=;
 b=ezDdTPaC9qAT3JSRxKouaUiAiOPOeUuDaqeOWcsCsvyq8uFDHu95HqGWBtVUBh6yGj
 MorvpU8ifOsMATB1AMpINocRlf2ApkcWKJ2+6PVt3cNqNXJwBj3McXwBS6WCJ2t0LZKa
 unleTTlifIRYdO9/4Vr2NED+Iof/ZMjJgpP/HlFARx5VWck4PvmzinwGyBTuR9Pj8gqw
 WCdBj0ED4JrfJBlFyWMFxKKKkttz+Miyg+QILHZCZPduBfjSMKGLVkO3/i+izrSoDvR0
 dZ2/ymgWJV2wDrMVxv1Jc49D8TfSyQSDYm8x13LB3c7oCQqR8euuskoDzvkHURf9Q8vb
 4X9g==
X-Gm-Message-State: AOJu0Yw5pxR2YCgUnmf6tkQzTLhqgDBXil3DVelobxRkJ6MZagYx7RKz
 QYTMbNlx6S3rHF4eBOUJ+xRJhpVNwKDsTaRbxA8UNAX3O9Q73JcJLcLz+uDmiqFHmVSAflv2Zbd
 F
X-Gm-Gg: ASbGncvRmdpCXW07mDpdww99r49SN9z6TPQkSvQ1+4r8qAzqWRkftSMV0hV3NHsOnQP
 +sazzj1ZxwmoUzUgOzz8qiculT7z6K89UZcgTMH24sFHqknWBhXkkC4SVDW/gZikMA/NI8DPLSR
 3IqmJXh+L9IQGFTqzAq5O9sdZwKH5nLHjvixSeZB45OXkfm45Tz/VjsGFEgLEiFue3JJFNQtBQB
 aFgoxhOiUXN6t7C+zBKaKyiQohpy+/mFPLvEIPKs0eYsetDsRnm/kA27ql3fl/apT/ClyAcqshK
 D2IbT1jA
X-Google-Smtp-Source: AGHT+IHL0Ec4jHkfNg0faWIMqTCm25nYxl0DiMsVDu+kEp9vM1wZb6siB0ttl0D9H00POIXtEoBm2A==
X-Received: by 2002:a05:6000:1a8d:b0:386:144d:680f with SMTP id
 ffacd0b85a97d-38a19b3cd11mr2215926f8f.54.1734595949707; 
 Thu, 19 Dec 2024 00:12:29 -0800 (PST)
Received: from localhost (111-240-151-87.dynamic-ip.hinet.net.
 [111.240.151.87]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-219dc9d4bf9sm7116495ad.160.2024.12.19.00.12.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 19 Dec 2024 00:12:29 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 02/10] tpm2_key_protector: Add 'tpm2_dump_pcr' command
Date: Thu, 19 Dec 2024 16:12:12 +0800
Message-ID: <20241219081220.22076-3-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20241219081220.22076-1-glin@suse.com>
References: <20241219081220.22076-1-glin@suse.com>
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
 Stefan Berger <stefanb@linux.ibm.com>, jejb@linux.ibm.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhlIHVzZXIgbWF5IG5lZWQgdG8gaW5zcGVjdCB0aGUgVFBNIDIuMCBQQ1IgdmFsdWVzIHdpdGgg
dGhlIEdSVUIgc2hlbGwsCnNvIHRoZSBuZXcgJ3RwbTJfZHVtcF9wY3InIGNvbW1hbmQgaXMgYWRk
ZWQgdG8gcHJpbnQgYWxsIFBDUnMgb2YgdGhlCnNwZWNpZmllZCBiYW5rLgoKU2lnbmVkLW9mZi1i
eTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+Ci0tLQogLi4uL2NvbW1hbmRzL3RwbTJfa2V5X3By
b3RlY3Rvci9tb2R1bGUuYyAgICAgIHwgMzUgKysrKysrKysrKysrKysrKysrKwogMSBmaWxlIGNo
YW5nZWQsIDM1IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvY29tbWFuZHMv
dHBtMl9rZXlfcHJvdGVjdG9yL21vZHVsZS5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL3RwbTJfa2V5
X3Byb3RlY3Rvci9tb2R1bGUuYwppbmRleCBkNWU1MzBmNzcuLjBhNWQ4MWU0YyAxMDA2NDQKLS0t
IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL3RwbTJfa2V5X3Byb3RlY3Rvci9tb2R1bGUuYworKysgYi9n
cnViLWNvcmUvY29tbWFuZHMvdHBtMl9rZXlfcHJvdGVjdG9yL21vZHVsZS5jCkBAIC0xNjAsNiAr
MTYwLDggQEAgc3RhdGljIGdydWJfZXh0Y21kX3QgdHBtMl9wcm90ZWN0b3JfaW5pdF9jbWQ7CiBz
dGF0aWMgZ3J1Yl9leHRjbWRfdCB0cG0yX3Byb3RlY3Rvcl9jbGVhcl9jbWQ7CiBzdGF0aWMgdHBt
Ml9wcm90ZWN0b3JfY29udGV4dF90IHRwbTJfcHJvdGVjdG9yX2N0eCA9IHswfTsKIAorc3RhdGlj
IGdydWJfY29tbWFuZF90IHRwbTJfZHVtcF9wY3JfY21kOworCiBzdGF0aWMgZ3J1Yl9lcnJfdAog
dHBtMl9wcm90ZWN0b3Jfc3JrX3JlYWRfZmlsZSAoY29uc3QgY2hhciAqZmlsZXBhdGgsIHZvaWQg
KipidWZmZXIsIGdydWJfc2l6ZV90ICpidWZmZXJfc2l6ZSkKIHsKQEAgLTEzMTUsNiArMTMxNywz
MyBAQCBzdGF0aWMgc3RydWN0IGdydWJfa2V5X3Byb3RlY3RvciB0cG0yX2tleV9wcm90ZWN0b3Ig
PQogICAgIC5yZWNvdmVyX2tleSA9IHRwbTJfcHJvdGVjdG9yX3JlY292ZXJfa2V5CiAgIH07CiAK
K3N0YXRpYyBncnViX2Vycl90Cit0cG0yX2R1bXBfcGNyIChncnViX2NvbW1hbmRfdCBjbWQgX19h
dHRyaWJ1dGVfXygoX191bnVzZWRfXykpLAorCSAgICAgICBpbnQgYXJnYywgY2hhciAqYXJndltd
KQoreworICBUUE1fQUxHX0lEX3QgcGNyX2Jhbms7CisKKyAgaWYgKGFyZ2MgPT0gMCkKKyAgICBw
Y3JfYmFuayA9IFRQTV9BTEdfU0hBMjU2OworICBlbHNlIGlmIChncnViX3N0cmNtcCAoYXJndlsw
XSwgInNoYTEiKSA9PSAwKQorICAgIHBjcl9iYW5rID0gVFBNX0FMR19TSEExOworICBlbHNlIGlm
IChncnViX3N0cmNtcCAoYXJndlswXSwgInNoYTI1NiIpID09IDApCisgICAgcGNyX2JhbmsgPSBU
UE1fQUxHX1NIQTI1NjsKKyAgZWxzZSBpZiAoZ3J1Yl9zdHJjbXAgKGFyZ3ZbMF0sICJzaGEzODQi
KSA9PSAwKQorICAgIHBjcl9iYW5rID0gVFBNX0FMR19TSEEzODQ7CisgIGVsc2UgaWYgKGdydWJf
c3RyY21wIChhcmd2WzBdLCAic2hhNTEyIikgPT0gMCkKKyAgICBwY3JfYmFuayA9IFRQTV9BTEdf
U0hBNTEyOworICBlbHNlCisgICAgeworICAgICAgZ3J1Yl9wcmludGYgKCJVbmtub3duIFBDUiBi
YW5rXG4iKTsKKyAgICAgIHJldHVybiBHUlVCX0VSUl9CQURfQVJHVU1FTlQ7CisgICAgfQorCisg
IHRwbTJfcHJvdGVjdG9yX2R1bXBfcGNyIChwY3JfYmFuayk7CisKKyAgcmV0dXJuIEdSVUJfRVJS
X05PTkU7Cit9CisKIEdSVUJfTU9EX0lOSVQgKHRwbTJfa2V5X3Byb3RlY3RvcikKIHsKICAgdHBt
Ml9wcm90ZWN0b3JfaW5pdF9jbWQgPQpAQCAtMTMzNiw2ICsxMzY1LDEwIEBAIEdSVUJfTU9EX0lO
SVQgKHRwbTJfa2V5X3Byb3RlY3RvcikKIAkJCSAgTl8oIkNsZWFyIHRoZSBUUE0yIGtleSBwcm90
ZWN0b3IgaWYgcHJldmlvdXNseSBpbml0aWFsaXplZC4iKSwKIAkJCSAgTlVMTCk7CiAgIGdydWJf
a2V5X3Byb3RlY3Rvcl9yZWdpc3RlciAoJnRwbTJfa2V5X3Byb3RlY3Rvcik7CisKKyAgdHBtMl9k
dW1wX3Bjcl9jbWQgPQorICAgIGdydWJfcmVnaXN0ZXJfY29tbWFuZCAoInRwbTJfZHVtcF9wY3Ii
LCB0cG0yX2R1bXBfcGNyLCBOXygiRHVtcCBUUE0yIFBDUnMiKSwKKwkJCSAgIE5fKCJQcmludCBh
bGwgUENScyBvZiB0aGUgc3BlY2lmaWVkIFRQTSAyLjAgYmFuayIpKTsKIH0KIAogR1JVQl9NT0Rf
RklOSSAodHBtMl9rZXlfcHJvdGVjdG9yKQpAQCAtMTM0NSw0ICsxMzc4LDYgQEAgR1JVQl9NT0Rf
RklOSSAodHBtMl9rZXlfcHJvdGVjdG9yKQogICBncnViX2tleV9wcm90ZWN0b3JfdW5yZWdpc3Rl
ciAoJnRwbTJfa2V5X3Byb3RlY3Rvcik7CiAgIGdydWJfdW5yZWdpc3Rlcl9leHRjbWQgKHRwbTJf
cHJvdGVjdG9yX2NsZWFyX2NtZCk7CiAgIGdydWJfdW5yZWdpc3Rlcl9leHRjbWQgKHRwbTJfcHJv
dGVjdG9yX2luaXRfY21kKTsKKworICBncnViX3VucmVnaXN0ZXJfY29tbWFuZCAodHBtMl9kdW1w
X3Bjcl9jbWQpOwogfQotLSAKMi40My4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
