Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 63AEAC47077
	for <grub-devel@archiver.kernel.org>; Tue, 16 Jan 2024 09:24:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rPfe3-0005UO-1j; Tue, 16 Jan 2024 04:22:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rPfe0-0005Tg-UB
 for grub-devel@gnu.org; Tue, 16 Jan 2024 04:22:04 -0500
Received: from mail-lf1-x136.google.com ([2a00:1450:4864:20::136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rPfdy-0007Nt-Qs
 for grub-devel@gnu.org; Tue, 16 Jan 2024 04:22:04 -0500
Received: by mail-lf1-x136.google.com with SMTP id
 2adb3069b0e04-50eabd1c701so11713188e87.3
 for <grub-devel@gnu.org>; Tue, 16 Jan 2024 01:22:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1705396921; x=1706001721; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=mByHkv4q8mN3OlAHwRfuU8iLWl94w3bFn1YKkCh3lRI=;
 b=V+GNAkX17S+5KiBY4o7uFM3LOdady23fNlVTuPdGYKSbbMd49z7A2kAtRS8VwXyNlB
 qxlJI1grBG+NeyPe3zKeA0Zxa15gkX567/P3x3Xwm3ZdDQEpcz0ctlp9eiUu/hJOFR8z
 JvUSnBbknSNkKSdn8W1eTZucHk3hvgt0HGCOxvq8ZV9cAB7u7ceAb32rTWeBrPfZbr4S
 rrDC0MlMr6eKnJfDgCNENtVsRebkZvIYYqW5qxCPWP1bTyCPEsnuVPNy+0ty7OW4s7bX
 4ibW/N4xvOxuOkZ0fbmD63zHW/Vo6gNG3cW5qOB0q8p8rid4b+i4SYtyfkEAW/yDDR59
 1ojw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1705396921; x=1706001721;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=mByHkv4q8mN3OlAHwRfuU8iLWl94w3bFn1YKkCh3lRI=;
 b=p6pK61HCAwf5xNHo4t3i6AeOG3bszF/H9n8w8mvqKTfnnETiV2RLHcCghGuuLAX6xj
 7U8Mwy/nPu59Z9A3X1OaDq/2GvM68u7st5ZXLJki9R5AiXk3o3VQuEKFXpePz2ufJD2U
 ZEUCgN+iNBt6Fd23bXYMIuk0UIg+AjzGrBychEw9mY1ACKvmiysmkl1lsRlSPWx+Qsyq
 JT84yK36rbD/2rA6FEDI6xrc+PEYo/VEU9aO/1aGDkOtmmfM53yYEX4a8tqEV/+wHFmP
 Z+WUTdOcwys2r38ZRiziAjqrLrFiWtkydtSeyGLpEM+L9MdVBf7i/4oau2MVnlqXZXlc
 UX3A==
X-Gm-Message-State: AOJu0YxdwlAEmYYDb7SkuWViR5nmGS5JigG+J2Dwg31LdyTmkMNX3pah
 rZjMiKz8nsUw07kAiHW0QmIXJ56/Y5VfqqkifruRNa4EE1E=
X-Google-Smtp-Source: AGHT+IHIlJsyIe8CZR3KdRJr9RzTsF8Qot9ix5bHdYS0g1RbxuRyZ2vJ0BF6t5lUGjmw1UDVMJk/EA==
X-Received: by 2002:a05:6512:eaa:b0:50e:9353:b8b6 with SMTP id
 bi42-20020a0565120eaa00b0050e9353b8b6mr4417871lfb.93.1705396921366; 
 Tue, 16 Jan 2024 01:22:01 -0800 (PST)
Received: from localhost (111-240-149-174.dynamic-ip.hinet.net.
 [111.240.149.174]) by smtp.gmail.com with ESMTPSA id
 c185-20020a6335c2000000b005cee9115cb3sm9625858pga.0.2024.01.16.01.22.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 16 Jan 2024 01:22:00 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v8 20/22] diskfilter: look up cryptodisk devices first
Date: Tue, 16 Jan 2024 17:20:58 +0800
Message-Id: <20240116092100.1221-21-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240116092100.1221-1-glin@suse.com>
References: <20240116092100.1221-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::136;
 envelope-from=glin@suse.com; helo=mail-lf1-x136.google.com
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
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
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
