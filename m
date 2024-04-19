Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 13C0CC05052
	for <grub-devel@archiver.kernel.org>; Fri, 19 Apr 2024 08:34:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rxjgU-0002a5-LK; Fri, 19 Apr 2024 04:33:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rxjfk-0001JL-6t
 for grub-devel@gnu.org; Fri, 19 Apr 2024 04:32:41 -0400
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rxjfh-000490-Ri
 for grub-devel@gnu.org; Fri, 19 Apr 2024 04:32:39 -0400
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-418c979ddf3so13020965e9.0
 for <grub-devel@gnu.org>; Fri, 19 Apr 2024 01:32:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1713515556; x=1714120356; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=mByHkv4q8mN3OlAHwRfuU8iLWl94w3bFn1YKkCh3lRI=;
 b=f4Mgy+5JH3G9ee83gMPQnq+AbBiihWIaAGy9mT17JyMLX3egghwjW935zqNgZaEXKx
 VEks1B5T++XrnJzugmsKg1vHqCM5T0d1w0orkN4mr3IBKb67S3hqf2A995uIQ2htuElW
 kJ/JbD13CW67yoG7/6ID8uZudSKm+dM3MgX2XP6ffuSp53I16PJqh3veGUu4U+C/WfJD
 AT0uium3sEPeQ2LDTqhsxTA9QJJB/bDTCjry7zWanpwkg4alTdwVbKTeZPPBjWPdvLPP
 cLcnQkELyT0ABQJs647PkegPtjuCNAy3FGVybmMofmBQMaqz2RKLYA6yD0sJHlDrftwo
 tq3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1713515556; x=1714120356;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=mByHkv4q8mN3OlAHwRfuU8iLWl94w3bFn1YKkCh3lRI=;
 b=HKK+PTnSQFo9sXxaITy53VxWsd8xZJ1E4H+/F9eN1QAR5bjIsgfh3ntv05YuP1fh81
 O28OKlJfwC9B7UcmDQixOaWh4xtmSw3s7fgaAbyOEEi5RkrwgpAGfs6DXz52/hXZJlwX
 C1Pcr/17+PqGEoTo8XX3ysxef5MiwxXbKnteKx9Z2P106plYHbKwITBVK+6wAqQCdkdr
 0VTTJX4nd9wjFXzUvJPXX1QJG0/OWvs+avZe6HGq625rpOCsWNx8iOl/pgvwStBMRVLJ
 YWnnGGnebrkYpc/J+u5l+5jgkTwDFPcKLSIAECXRFtFcV9YFm3eU30Y8TD66+y6cZo0G
 o3cg==
X-Gm-Message-State: AOJu0YyA0yg08MaT93ar9Jx0lvo1MrNoPEZ5/ZHzKIWrGuTBx2tUoczL
 BdYJGG7nm61J9s2VzQNvCsVqxvq4ITNrx74GsIyb0pMFqly/p2MP43TvOuEnYbidsEI7S4v+Rlt
 w
X-Google-Smtp-Source: AGHT+IGkhcMmwy1YDuAYGlcbdAQjMqPTjewM39Htq0loR8s65qhNlJkupVi/tacL76WNq7rkpcdPBg==
X-Received: by 2002:a05:600c:4691:b0:418:427e:21f0 with SMTP id
 p17-20020a05600c469100b00418427e21f0mr892321wmo.8.1713515556161; 
 Fri, 19 Apr 2024 01:32:36 -0700 (PDT)
Received: from localhost (111-240-132-174.dynamic-ip.hinet.net.
 [111.240.132.174]) by smtp.gmail.com with ESMTPSA id
 je12-20020a05600c1f8c00b004183edc31adsm9376518wmb.44.2024.04.19.01.32.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 19 Apr 2024 01:32:35 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v12 18/20] diskfilter: look up cryptodisk devices first
Date: Fri, 19 Apr 2024 16:31:02 +0800
Message-Id: <20240419083104.22350-19-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240419083104.22350-1-glin@suse.com>
References: <20240419083104.22350-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::335;
 envelope-from=glin@suse.com; helo=mail-wm1-x335.google.com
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
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Fabian Vogt <fvogt@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

V2hlbiB1c2luZyBkaXNrIGF1dG8tdW5sb2NraW5nIHdpdGggVFBNIDIuMCwgdGhlIHR5cGljYWwg
Z3J1Yi5jZmcgbWF5Cmxvb2sgbGlrZSB0aGlzOgoKICB0cG0yX2tleV9wcm90ZWN0b3JfaW5pdCAt
LXRwbTJrZXk9KGhkMCxncHQxKS9ib290L2dydWIyL3NlYWxlZC50cG0KICBjcnlwdG9tb3VudCAt
dSA8UEFSVC1VVUlEPiAtUCB0cG0yCiAgc2VhcmNoIC0tZnMtdXVpZCAtLXNldD1yb290IDxGUy1V
VUlEPgoKU2luY2UgdGhlIGRpc2sgc2VhcmNoIG9yZGVyIGlzIGJhc2VkIG9uIHRoZSBvcmRlciBv
ZiBtb2R1bGUgbG9hZGluZywgdGhlCmF0dGFja2VyIGNvdWxkIGluc2VydCBhIG1hbGljaW91cyBk
aXNrIHdpdGggdGhlIHNhbWUgRlMtVVVJRCByb290IHRvCnRyaWNrIGdydWIyIHRvIGJvb3QgaW50
byB0aCBtYWxpY2lvdXMgcm9vdCBhbmQgZnVydGhlciBkdW1wIG1lbW9yeSB0bwpzdGVhbCB0aGUg
dW5zZWFsZWQga2V5LgoKVG8gZGVmZW5kIHN1Y2ggYXR0YWNrLCB3ZSBjYW4gc3BlY2lmeSB0aGUg
aGludCBwcm92aWRlZCBieSAnZ3J1Yi1wcm9iZScKdG8gc2VhcmNoIHRoZSBlbmNyeXB0ZWQgcGFy
dGl0aW9uIGZpcnN0OgoKc2VhcmNoIC0tZnMtdXVpZCAtLXNldD1yb290IC0taGludD0nY3J5cHRv
dXVpZC88UEFSVC1VVUlEPicgPEZTLVVVSUQ+CgpIb3dldmVyLCBmb3IgTFZNIG9uIGEgZW5jcnlw
dGVkIHBhcnRpdGlvbiwgdGhlIHNlYXJjaCBoaW50IHByb3ZpZGVkIGJ5CidncnViLXByb2JlJyBp
czoKCiAgLS1oaW50PSdsdm1pZC88VkctVVVJRD4vPExWLVVVSUQ+JwoKSXQgZG9lc24ndCBndWFy
YW50ZWUgdG8gbG9vayB1cCB0aGUgbG9naWNhbCB2b2x1bWUgZnJvbSB0aGUgZW5jcnlwdGVkCnBh
cnRpdGlvbiwgc28gdGhlIGF0dGFja2VyIG1heSBoYXZlIHRoZSBjaGFuY2UgdG8gZm9vbCBncnVi
MiB0byBib290CmludG8gdGhlIG1hbGljaW91cyBkaXNrLgoKVG8gbWluaW5pemUgdGhlIGF0dGFj
ayBzdXJmYWNlLCB0aGlzIGNvbW1pdCB0d2Vha3MgdGhlIGRpc2sgZGV2aWNlIHNlYXJjaAppbiBk
aXNrZmlsdGVyIHRvIGxvb2sgdXAgY3J5cHRvZGlzayBkZXZpY2VzIGZpcnN0IGFuZCB0aGVuIG90
aGVycywgc28KdGhhdCB0aGUgYXV0by11bmxvY2tlZCBkaXNrIHdpbGwgYmUgZm91bmQgZmlyc3Qs
IG5vdCB0aGUgYXR0YWNrZXIncyBkaXNrLgoKU2lnbmVkLW9mZi1ieTogR2FyeSBMaW4gPGdsaW5A
c3VzZS5jb20+CkNjOiBGYWJpYW4gVm9ndCA8ZnZvZ3RAc3VzZS5jb20+Ci0tLQogZ3J1Yi1jb3Jl
L2Rpc2svZGlza2ZpbHRlci5jIHwgMzUgKysrKysrKysrKysrKysrKysrKysrKysrKystLS0tLS0t
LS0KIDEgZmlsZSBjaGFuZ2VkLCAyNiBpbnNlcnRpb25zKCspLCA5IGRlbGV0aW9ucygtKQoKZGlm
ZiAtLWdpdCBhL2dydWItY29yZS9kaXNrL2Rpc2tmaWx0ZXIuYyBiL2dydWItY29yZS9kaXNrL2Rp
c2tmaWx0ZXIuYwppbmRleCAyMWUyMzk1MTEuLmRmMTk5MjMwNSAxMDA2NDQKLS0tIGEvZ3J1Yi1j
b3JlL2Rpc2svZGlza2ZpbHRlci5jCisrKyBiL2dydWItY29yZS9kaXNrL2Rpc2tmaWx0ZXIuYwpA
QCAtMjI2LDE1ICsyMjYsMzIgQEAgc2Nhbl9kZXZpY2VzIChjb25zdCBjaGFyICphcm5hbWUpCiAg
IGludCBuZWVkX3Jlc2NhbjsKIAogICBmb3IgKHB1bGwgPSAwOyBwdWxsIDwgR1JVQl9ESVNLX1BV
TExfTUFYOyBwdWxsKyspCi0gICAgZm9yIChwID0gZ3J1Yl9kaXNrX2Rldl9saXN0OyBwOyBwID0g
cC0+bmV4dCkKLSAgICAgIGlmIChwLT5pZCAhPSBHUlVCX0RJU0tfREVWSUNFX0RJU0tGSUxURVJf
SUQKLQkgICYmIHAtPmRpc2tfaXRlcmF0ZSkKLQl7Ci0JICBpZiAoKHAtPmRpc2tfaXRlcmF0ZSkg
KHNjYW5fZGlza19ob29rLCBOVUxMLCBwdWxsKSkKLQkgICAgcmV0dXJuOwotCSAgaWYgKGFybmFt
ZSAmJiBpc19sdl9yZWFkYWJsZSAoZmluZF9sdiAoYXJuYW1lKSwgMSkpCi0JICAgIHJldHVybjsK
LQl9CisgICAgeworICAgICAgLyogbG9vayB1cCB0aGUgY3J5dG9kaXNrIGRldmljZXMgZmlyc3Qg
Ki8KKyAgICAgIGZvciAocCA9IGdydWJfZGlza19kZXZfbGlzdDsgcDsgcCA9IHAtPm5leHQpCisJ
aWYgKHAtPmlkID09IEdSVUJfRElTS19ERVZJQ0VfQ1JZUFRPRElTS19JRAorCSAgICAmJiBwLT5k
aXNrX2l0ZXJhdGUpCisJICB7CisJICAgIGlmICgocC0+ZGlza19pdGVyYXRlKSAoc2Nhbl9kaXNr
X2hvb2ssIE5VTEwsIHB1bGwpKQorCSAgICAgIHJldHVybjsKKwkgICAgaWYgKGFybmFtZSAmJiBp
c19sdl9yZWFkYWJsZSAoZmluZF9sdiAoYXJuYW1lKSwgMSkpCisJICAgICAgcmV0dXJuOworCSAg
ICBicmVhazsKKwkgIH0KKworICAgICAgLyogY2hlY2sgdGhlIGRldmljZXMgb3RoZXIgdGhhbiBj
cnl0b2Rpc2sgKi8KKyAgICAgIGZvciAocCA9IGdydWJfZGlza19kZXZfbGlzdDsgcDsgcCA9IHAt
Pm5leHQpCisJaWYgKHAtPmlkID09IEdSVUJfRElTS19ERVZJQ0VfQ1JZUFRPRElTS19JRCkKKwkg
IGNvbnRpbnVlOworCWVsc2UgaWYgKHAtPmlkICE9IEdSVUJfRElTS19ERVZJQ0VfRElTS0ZJTFRF
Ul9JRAorCSAgICAmJiBwLT5kaXNrX2l0ZXJhdGUpCisJICB7CisJICAgIGlmICgocC0+ZGlza19p
dGVyYXRlKSAoc2Nhbl9kaXNrX2hvb2ssIE5VTEwsIHB1bGwpKQorCSAgICAgIHJldHVybjsKKwkg
ICAgaWYgKGFybmFtZSAmJiBpc19sdl9yZWFkYWJsZSAoZmluZF9sdiAoYXJuYW1lKSwgMSkpCisJ
ICAgICAgcmV0dXJuOworCSAgfQorICAgIH0KIAogICBzY2FuX2RlcHRoID0gMDsKICAgbmVlZF9y
ZXNjYW4gPSAxOwotLSAKMi4zNS4zCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
