Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 278FDC3601A
	for <grub-devel@archiver.kernel.org>; Mon,  7 Apr 2025 08:30:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u1hrg-0003vR-Hk; Mon, 07 Apr 2025 04:29:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1u1hrc-0003m9-Bj
 for grub-devel@gnu.org; Mon, 07 Apr 2025 04:29:52 -0400
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1u1hra-0002zC-1e
 for grub-devel@gnu.org; Mon, 07 Apr 2025 04:29:52 -0400
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-43d0618746bso28211775e9.2
 for <grub-devel@gnu.org>; Mon, 07 Apr 2025 01:29:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1744014587; x=1744619387; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=50cwm6I3rURFtbyCeDYIwdykS2QvAwmgMniL9qA4SIc=;
 b=G2w2rVou8L3w39QWmNzQ62uvWdWuvQdXrGnJpusXlOsrMOZ9Er4JQYEbvB9mvEC9qi
 GH/YZLkcXmdoOWjPLdO2eCg5Afq1mmLxK3XQ3q7cHM/WjD8cnU498ojXG/CxPr9L3g4U
 qLGW77TADYQaTQdsk550PGXiN/RpeD0+48xZrIwDAqwiWw8B9P7HVTUhcp0/oeHl+TnE
 dsFtc/iuYt+0/yFwZmEyN92UAAeyKJRBbpuwSmZKNsquS6ifpVB7PJGgfRJ84MpZlF6j
 OqErjZy+d2APu+FN7D3pj+lLyU0sgy+CX1CoeI18lus0O8+BUsJxPq1bsacXaPIUtaYJ
 08ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744014587; x=1744619387;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=50cwm6I3rURFtbyCeDYIwdykS2QvAwmgMniL9qA4SIc=;
 b=eACTX0lLikAM6Mc4KxS7KBYZ9hGKY3DqCt+Xwh+YI1HylpbD+QFqSDkTUv6I3k0dmE
 S5s0oIQhLQFH3AM5mM5AmBATTmWUT+X/hZ/yde4er1LqK5R3OfWnnBHyKy+duIDntKLG
 VS0xZduQrsc4PqKEtKkWu0Ys+JBtJWzR3llqYJPm6ZAnB7FzKRr2JYIm1Nww8m8v755U
 NHJGfsMbani9M/h1U0G1j5zPFP4xzQ0X3OZt9jWCBeMalDA6JyuR0aBYH4aCqUvk71U/
 7PcaSZZbuoIILaM8O2Q0GE7/jTRLqLR1AvZCVTz8S8lDrt+8Mn208tmZPRYqHNP5qSMK
 p4tg==
X-Gm-Message-State: AOJu0YwgG/6ctMHXIPGpbdfVlerlKOHMOk3FgFO1czX3MGg25JoLD+GH
 QWgIgtP5Bof/SmMe019VoJIhvzqU/Gn7zurgnCEKwkE6bLk0xm94PrA1z+pzVnM61glSioymREq
 h
X-Gm-Gg: ASbGncs2OORGErJHce4luBj/l0O4Dl1F3U/UTTTxTsDg91XaYWSxADQjmx19amnqDPN
 YtAVy/If1eDRo7ZjoP1YCtQ8QWJ3bzA7i79daPGa7xm0QZSenhCupBX+I2YoM/Co8dypSgCeCPO
 RG/iQnnyRqNQTUS9gV3FTWZ4ciG507QaRjtpNhZRAUGzyQe868OKpSZOnzh3eybxwcRcrI7MIrl
 L4Zo6Dr4upkzTY6+E6HR9u84MQ4kPSTZpepJhIsefB3xWsf8SPS8sQijDvJsKUE8hrsPQYLYc0Y
 gUVmh2Cij0PPYLCNKDvRDCkFnxJ854ky1m/YDygG8oOn9pdKQsmsY/BJll0ibj4YkqNC5FLwDg9
 mZ2ajqf5pEg==
X-Google-Smtp-Source: AGHT+IHEqQAVm0NrCW0aUQnJPWdBusS9nznIw0trS/2s7vuDL9AaWaJ2ZD+LzArgiXFBzjlZ3/ZuYw==
X-Received: by 2002:a5d:5f52:0:b0:391:2fe3:24ec with SMTP id
 ffacd0b85a97d-39cb3596c9dmr8457063f8f.14.1744014587008; 
 Mon, 07 Apr 2025 01:29:47 -0700 (PDT)
Received: from localhost (111-240-140-117.dynamic-ip.hinet.net.
 [111.240.140.117]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-739d97ee5bdsm7935781b3a.49.2025.04.07.01.29.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Apr 2025 01:29:46 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v5 02/13] tpm2_key_protector: Add 'tpm2_dump_pcr' command
Date: Mon,  7 Apr 2025 16:29:16 +0800
Message-ID: <20250407082927.13697-3-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250407082927.13697-1-glin@suse.com>
References: <20250407082927.13697-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::332;
 envelope-from=glin@suse.com; helo=mail-wm1-x332.google.com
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

VGhlIHVzZXIgbWF5IG5lZWQgdG8gaW5zcGVjdCB0aGUgVFBNIDIuMCBQQ1IgdmFsdWVzIHdpdGgg
dGhlIEdSVUIgc2hlbGwsCnNvIHRoZSBuZXcgJ3RwbTJfZHVtcF9wY3InIGNvbW1hbmQgaXMgYWRk
ZWQgdG8gcHJpbnQgYWxsIFBDUnMgb2YgdGhlCnNwZWNpZmllZCBiYW5rLgoKQWxzbyB1cGRhdGUg
dGhlIGRvY3VtZW50IGZvciB0aGUgbmV3IGNvbW1hbmQuCgpTaWduZWQtb2ZmLWJ5OiBHYXJ5IExp
biA8Z2xpbkBzdXNlLmNvbT4KVGVzdGVkLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4
LmlibS5jb20+ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUu
Y29tPgotLS0KIGRvY3MvZ3J1Yi50ZXhpICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICB8
IDEzICsrKysrKysKIC4uLi9jb21tYW5kcy90cG0yX2tleV9wcm90ZWN0b3IvbW9kdWxlLmMgICAg
ICB8IDM1ICsrKysrKysrKysrKysrKysrKysKIDIgZmlsZXMgY2hhbmdlZCwgNDggaW5zZXJ0aW9u
cygrKQoKZGlmZiAtLWdpdCBhL2RvY3MvZ3J1Yi50ZXhpIGIvZG9jcy9ncnViLnRleGkKaW5kZXgg
ZDliMjZmYTM2Li41NGQzYWI1MmYgMTAwNjQ0Ci0tLSBhL2RvY3MvZ3J1Yi50ZXhpCisrKyBiL2Rv
Y3MvZ3J1Yi50ZXhpCkBAIC02NDg4LDYgKzY0ODgsNyBAQCB5b3UgZm9yZ2V0IGEgY29tbWFuZCwg
eW91IGNhbiBydW4gdGhlIGNvbW1hbmQgQGNvbW1hbmR7aGVscH0KICogdGVzdDo6ICAgICAgICAg
ICAgICAgICAgICAgICAgQ2hlY2sgZmlsZSB0eXBlcyBhbmQgY29tcGFyZSB2YWx1ZXMKICogdHBt
Ml9rZXlfcHJvdGVjdG9yX2luaXQ6OiAgICAgSW5pdGlhbGl6ZSB0aGUgVFBNMiBrZXkgcHJvdGVj
dG9yCiAqIHRwbTJfa2V5X3Byb3RlY3Rvcl9jbGVhcjo6ICAgIENsZWFyIHRoZSBUUE0yIGtleSBw
cm90ZWN0b3IKKyogdHBtMl9kdW1wX3Bjcjo6ICAgICAgICAgICAgICAgRHVtcCBUUE0yIFBDUnMK
ICogdHJ1ZTo6ICAgICAgICAgICAgICAgICAgICAgICAgRG8gbm90aGluZywgc3VjY2Vzc2Z1bGx5
CiAqIHRydXN0OjogICAgICAgICAgICAgICAgICAgICAgIEFkZCBwdWJsaWMga2V5IHRvIGxpc3Qg
b2YgdHJ1c3RlZCBrZXlzCiAqIHVuc2V0OjogICAgICAgICAgICAgICAgICAgICAgIFVuc2V0IGFu
IGVudmlyb25tZW50IHZhcmlhYmxlCkBAIC04MTA0LDYgKzgxMDUsMTggQEAga2V5IGFuZCB1bnNl
YWwgaXQgd2l0aCB0aGUgZ2l2ZW4gUENSIGxpc3QgYW5kIGJhbmsuCiBDbGVhciB0aGUgVFBNMiBr
ZXkgcHJvdGVjdG9yIGlmIHByZXZpb3VzbHkgaW5pdGlhbGl6ZWQuCiBAZW5kIGRlZmZuCiAKK0Bu
b2RlIHRwbTJfZHVtcF9wY3IKK0BzdWJzZWN0aW9uIHRwbTJfZHVtcF9wY3IKKworQGRlZmZuIENv
bW1hbmQgdHBtMl9kdW1wX3BjciBbQHZhcntiYW5rfV0KK1ByaW50IGFsbCBQQ1JzIG9mIHRoZSBz
cGVjaWZpZWQgVFBNIDIuMCBAdmFye2Jhbmt9LiBUaGUgc3VwcG9ydGVkIGJhbmtzIGFyZQorQHNh
bXB7c2hhMX0sIEBzYW1we3NoYTI1Nn0sIEBzYW1we3NoYTM4NH0sIGFuZCBAc2FtcHtzaGE1MTJ9
LiBJZiBAdmFye2Jhbmt9CitpcyBub3Qgc3BlY2lmaWVkLCBAc2FtcHtzaGEyNTZ9IGlzIGNob3Nl
biBieSBkZWZhdWx0LgorCitTaW5jZSBHUlVCIG1lYXN1cmVzIGV2ZXJ5IGNvbW1hbmQgaW50byBQ
Q1IgOCwgaW52b2tpbmcgQGNvbW1hbmR7dHBtMl9kdW1wX3Bjcn0KK2Fsc28gZXh0ZW5kcyBQQ1Ig
OCwgc28gUENSIDggd2lsbCBub3QgYmUgYSBzdGFibGUgdmFsdWUgaW4gR1JVQiBzaGVsbC4KK0Bl
bmQgZGVmZm4KKwogQG5vZGUgdHJ1ZQogQHN1YnNlY3Rpb24gdHJ1ZQogCmRpZmYgLS1naXQgYS9n
cnViLWNvcmUvY29tbWFuZHMvdHBtMl9rZXlfcHJvdGVjdG9yL21vZHVsZS5jIGIvZ3J1Yi1jb3Jl
L2NvbW1hbmRzL3RwbTJfa2V5X3Byb3RlY3Rvci9tb2R1bGUuYwppbmRleCBkNWU1MzBmNzcuLjBh
NWQ4MWU0YyAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL3RwbTJfa2V5X3Byb3RlY3Rv
ci9tb2R1bGUuYworKysgYi9ncnViLWNvcmUvY29tbWFuZHMvdHBtMl9rZXlfcHJvdGVjdG9yL21v
ZHVsZS5jCkBAIC0xNjAsNiArMTYwLDggQEAgc3RhdGljIGdydWJfZXh0Y21kX3QgdHBtMl9wcm90
ZWN0b3JfaW5pdF9jbWQ7CiBzdGF0aWMgZ3J1Yl9leHRjbWRfdCB0cG0yX3Byb3RlY3Rvcl9jbGVh
cl9jbWQ7CiBzdGF0aWMgdHBtMl9wcm90ZWN0b3JfY29udGV4dF90IHRwbTJfcHJvdGVjdG9yX2N0
eCA9IHswfTsKIAorc3RhdGljIGdydWJfY29tbWFuZF90IHRwbTJfZHVtcF9wY3JfY21kOworCiBz
dGF0aWMgZ3J1Yl9lcnJfdAogdHBtMl9wcm90ZWN0b3Jfc3JrX3JlYWRfZmlsZSAoY29uc3QgY2hh
ciAqZmlsZXBhdGgsIHZvaWQgKipidWZmZXIsIGdydWJfc2l6ZV90ICpidWZmZXJfc2l6ZSkKIHsK
QEAgLTEzMTUsNiArMTMxNywzMyBAQCBzdGF0aWMgc3RydWN0IGdydWJfa2V5X3Byb3RlY3RvciB0
cG0yX2tleV9wcm90ZWN0b3IgPQogICAgIC5yZWNvdmVyX2tleSA9IHRwbTJfcHJvdGVjdG9yX3Jl
Y292ZXJfa2V5CiAgIH07CiAKK3N0YXRpYyBncnViX2Vycl90Cit0cG0yX2R1bXBfcGNyIChncnVi
X2NvbW1hbmRfdCBjbWQgX19hdHRyaWJ1dGVfXygoX191bnVzZWRfXykpLAorCSAgICAgICBpbnQg
YXJnYywgY2hhciAqYXJndltdKQoreworICBUUE1fQUxHX0lEX3QgcGNyX2Jhbms7CisKKyAgaWYg
KGFyZ2MgPT0gMCkKKyAgICBwY3JfYmFuayA9IFRQTV9BTEdfU0hBMjU2OworICBlbHNlIGlmIChn
cnViX3N0cmNtcCAoYXJndlswXSwgInNoYTEiKSA9PSAwKQorICAgIHBjcl9iYW5rID0gVFBNX0FM
R19TSEExOworICBlbHNlIGlmIChncnViX3N0cmNtcCAoYXJndlswXSwgInNoYTI1NiIpID09IDAp
CisgICAgcGNyX2JhbmsgPSBUUE1fQUxHX1NIQTI1NjsKKyAgZWxzZSBpZiAoZ3J1Yl9zdHJjbXAg
KGFyZ3ZbMF0sICJzaGEzODQiKSA9PSAwKQorICAgIHBjcl9iYW5rID0gVFBNX0FMR19TSEEzODQ7
CisgIGVsc2UgaWYgKGdydWJfc3RyY21wIChhcmd2WzBdLCAic2hhNTEyIikgPT0gMCkKKyAgICBw
Y3JfYmFuayA9IFRQTV9BTEdfU0hBNTEyOworICBlbHNlCisgICAgeworICAgICAgZ3J1Yl9wcmlu
dGYgKCJVbmtub3duIFBDUiBiYW5rXG4iKTsKKyAgICAgIHJldHVybiBHUlVCX0VSUl9CQURfQVJH
VU1FTlQ7CisgICAgfQorCisgIHRwbTJfcHJvdGVjdG9yX2R1bXBfcGNyIChwY3JfYmFuayk7CisK
KyAgcmV0dXJuIEdSVUJfRVJSX05PTkU7Cit9CisKIEdSVUJfTU9EX0lOSVQgKHRwbTJfa2V5X3By
b3RlY3RvcikKIHsKICAgdHBtMl9wcm90ZWN0b3JfaW5pdF9jbWQgPQpAQCAtMTMzNiw2ICsxMzY1
LDEwIEBAIEdSVUJfTU9EX0lOSVQgKHRwbTJfa2V5X3Byb3RlY3RvcikKIAkJCSAgTl8oIkNsZWFy
IHRoZSBUUE0yIGtleSBwcm90ZWN0b3IgaWYgcHJldmlvdXNseSBpbml0aWFsaXplZC4iKSwKIAkJ
CSAgTlVMTCk7CiAgIGdydWJfa2V5X3Byb3RlY3Rvcl9yZWdpc3RlciAoJnRwbTJfa2V5X3Byb3Rl
Y3Rvcik7CisKKyAgdHBtMl9kdW1wX3Bjcl9jbWQgPQorICAgIGdydWJfcmVnaXN0ZXJfY29tbWFu
ZCAoInRwbTJfZHVtcF9wY3IiLCB0cG0yX2R1bXBfcGNyLCBOXygiRHVtcCBUUE0yIFBDUnMiKSwK
KwkJCSAgIE5fKCJQcmludCBhbGwgUENScyBvZiB0aGUgc3BlY2lmaWVkIFRQTSAyLjAgYmFuayIp
KTsKIH0KIAogR1JVQl9NT0RfRklOSSAodHBtMl9rZXlfcHJvdGVjdG9yKQpAQCAtMTM0NSw0ICsx
Mzc4LDYgQEAgR1JVQl9NT0RfRklOSSAodHBtMl9rZXlfcHJvdGVjdG9yKQogICBncnViX2tleV9w
cm90ZWN0b3JfdW5yZWdpc3RlciAoJnRwbTJfa2V5X3Byb3RlY3Rvcik7CiAgIGdydWJfdW5yZWdp
c3Rlcl9leHRjbWQgKHRwbTJfcHJvdGVjdG9yX2NsZWFyX2NtZCk7CiAgIGdydWJfdW5yZWdpc3Rl
cl9leHRjbWQgKHRwbTJfcHJvdGVjdG9yX2luaXRfY21kKTsKKworICBncnViX3VucmVnaXN0ZXJf
Y29tbWFuZCAodHBtMl9kdW1wX3Bjcl9jbWQpOwogfQotLSAKMi40My4wCgoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
