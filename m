Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B5D7FC47DDF
	for <grub-devel@archiver.kernel.org>; Thu,  1 Feb 2024 09:30:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rVTOA-0004Nv-Ff; Thu, 01 Feb 2024 04:29:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1rVTO9-0004Nm-Jw
 for grub-devel@gnu.org; Thu, 01 Feb 2024 04:29:41 -0500
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1rVTO7-0000Gu-JZ
 for grub-devel@gnu.org; Thu, 01 Feb 2024 04:29:41 -0500
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 921583F17F
 for <grub-devel@gnu.org>; Thu,  1 Feb 2024 09:29:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1706779774;
 bh=umj1mA6hUL4q4CDOUA1EFUZIf6dKDPkZaK4CjTQN5jg=;
 h=From:To:Cc:Subject:Date:Message-Id:MIME-Version;
 b=dRxCax6fwqcawRCFZzEXpu2xut+YpW5CR72e09r87QoNFVsGLERdgT3UsC6UxnXmD
 iQPXyI7sHOabXJv0A5AsEUj3U8GEhEyAltjVZmnK7rsxpeEUXA8qtRP5Ix5m9HCknK
 Hr1RI397A2pgiQJIGCeZa4gKPEXwGm4Ft3JPEGnO01CDsw2MdxUalvP3wwNKfbtc2A
 SRcig45vHuzbGQazSXiECgdr9IfkDDjOiSFTp/OeHiAdT9833XWqSl8m6CcSwyce/J
 HjEBGqHHLWzXM1cUBKzDU4KoF2SseeZigtwVhd+z3XwPhIq4V/mPzKhkCc2MlrZXuR
 8nw7PHZidDp6g==
Received: by mail-wr1-f69.google.com with SMTP id
 ffacd0b85a97d-33aebf85ce9so267907f8f.1
 for <grub-devel@gnu.org>; Thu, 01 Feb 2024 01:29:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1706779772; x=1707384572;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=umj1mA6hUL4q4CDOUA1EFUZIf6dKDPkZaK4CjTQN5jg=;
 b=Dkl0MEzslNUz58KIipm5GqCLlNBpf6ZmPrb/wgK8kyWrpbpKrwKdZnMRn1SU8s4xyj
 CEY2+Sl0UXIUt/gil0FTxjSq8wzqJl/eaLlj/GM5/Whr/UrigtS3+1Vd77RL9bRFKrfF
 GUYdYajOJHpnlFQ5+w4UuMbCbSxwUuwt2nQEc4ksuuOwn8JLD6Xfs0RvSb88y/1pEaZd
 xpHG5jVz0frZVJ327O8WpAYnc7pk208PaTbq1TBJ0gUc/0XAdfXSE3NNODyPa39O6yVw
 GsvmTAm67PdkRzw0BFXfUBC+Ed7H2sJwkX6smBE8Z7Vc2ted3rOjZNfNUXLoxmsu+eYU
 95HQ==
X-Gm-Message-State: AOJu0Yx4ZfUqeA7vjopEDk2aKsHSvqiu+IILHmliRTBV1HGlKQ4FK3uf
 qgz8JLGbospyetvbO7uFJlftwbHIqMzXHNmPK/3OgEgDFNh60ye/XP1PDj0bGeISIduyZRDQw1/
 Ildytc//gVw5ZIpFfkfZzmtFQmGwT0o6+NrYra1fxv0cIpatIGsaJeiQWaIdvYHzO1qP2kF8u
X-Received: by 2002:a5d:4c91:0:b0:33b:1802:3480 with SMTP id
 z17-20020a5d4c91000000b0033b18023480mr438390wrs.66.1706779772499; 
 Thu, 01 Feb 2024 01:29:32 -0800 (PST)
X-Google-Smtp-Source: AGHT+IG2talwoBtnJN1+jFvAK3+RQ9EQkGu9hZ77bKjJBYtN0JifNNTdZD41SnvXPP1ziagdupGnNQ==
X-Received: by 2002:a5d:4c91:0:b0:33b:1802:3480 with SMTP id
 z17-20020a5d4c91000000b0033b18023480mr438378wrs.66.1706779772173; 
 Thu, 01 Feb 2024 01:29:32 -0800 (PST)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 bt3-20020a056000080300b0033ae6fa7f20sm12789291wrb.65.2024.02.01.01.29.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 01 Feb 2024 01:29:31 -0800 (PST)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: mate.kukri@canonical.com
Subject: [PATCH] grub-install: Use `GRUB_DISTRIBUTOR` value as EFI boot option
 title
Date: Thu,  1 Feb 2024 09:29:17 +0000
Message-Id: <20240201092916.53774-1-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -56
X-Spam_score: -5.7
X-Spam_bar: -----
X-Spam_report: (-5.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.292,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

LSBBbGxvdyBlbnRyaWVzIHRvIGJlIGNhbGxlZCB0aGluZ3MgbGlrZSAiRGViaWFuIiBhbmQgIlVi
dW50dSIuCi0gSWYgdGhlcmUgaXMgbm8gYEdSVUJfRElTVFJJQlVUT1JgIGFzc3VtZSBpdCBpcyAi
R1JVQiIuCi0gV2hlbiBkZWxldGluZyBwcmV2aW91cyBib290IG9wdGlvbnMsIGFsbG93IG1hdGNo
aW5nIGFnYWluc3QgYm90aAogIHRoZSBvbGQgImVmaV9kaXN0cmlidXRvciIgdmFsdWUgYW5kIHRo
ZSBuZXcgImVmaV90aXRsZSIgb25lLgoKU2lnbmVkLW9mZi1ieTogTWF0ZSBLdWtyaSA8bWF0ZS5r
dWtyaUBjYW5vbmljYWwuY29tPgotLS0KIGdydWItY29yZS9vc2RlcC91bml4L3BsYXRmb3JtLmMg
fCAxMyArKysrKysrKystLS0tCiBpbmNsdWRlL2dydWIvdXRpbC9pbnN0YWxsLmggICAgIHwgIDMg
KystCiB1dGlsL2dydWItaW5zdGFsbC5jICAgICAgICAgICAgIHwgMTEgKysrKysrKystLS0KIDMg
ZmlsZXMgY2hhbmdlZCwgMTkgaW5zZXJ0aW9ucygrKSwgOCBkZWxldGlvbnMoLSkKCmRpZmYgLS1n
aXQgYS9ncnViLWNvcmUvb3NkZXAvdW5peC9wbGF0Zm9ybS5jIGIvZ3J1Yi1jb3JlL29zZGVwL3Vu
aXgvcGxhdGZvcm0uYwppbmRleCBkZTcxMjIxMWMuLjdlZmVlZjhhNyAxMDA2NDQKLS0tIGEvZ3J1
Yi1jb3JlL29zZGVwL3VuaXgvcGxhdGZvcm0uYworKysgYi9ncnViLWNvcmUvb3NkZXAvdW5peC9w
bGF0Zm9ybS5jCkBAIC0xMzQsNyArMTM0LDggQEAgZ3J1Yl9pbnN0YWxsX3JlbW92ZV9lZmlfZW50
cmllc19ieV9kaXN0cmlidXRvciAoY29uc3QgY2hhciAqZWZpX2Rpc3RyaWJ1dG9yKQogaW50CiBn
cnViX2luc3RhbGxfcmVnaXN0ZXJfZWZpIChncnViX2RldmljZV90IGVmaWRpcl9ncnViX2RldiwK
IAkJCSAgIGNvbnN0IGNoYXIgKmVmaWZpbGVfcGF0aCwKLQkJCSAgIGNvbnN0IGNoYXIgKmVmaV9k
aXN0cmlidXRvcikKKwkJCSAgIGNvbnN0IGNoYXIgKmVmaV9kaXN0cmlidXRvciwKKwkJCSAgIGNv
bnN0IGNoYXIgKmVmaV90aXRsZSkKIHsKICAgY29uc3QgY2hhciAqIGVmaWRpcl9kaXNrOwogICBp
bnQgZWZpZGlyX3BhcnQ7CkBAIC0xNTMsOCArMTU0LDEyIEBAIGdydWJfaW5zdGFsbF9yZWdpc3Rl
cl9lZmkgKGdydWJfZGV2aWNlX3QgZWZpZGlyX2dydWJfZGV2LAogI2lmZGVmIF9fbGludXhfXwog
ICBncnViX3V0aWxfZXhlYyAoKGNvbnN0IGNoYXIgKiBbXSl7ICJtb2Rwcm9iZSIsICItcSIsICJl
Zml2YXJzIiwgTlVMTCB9KTsKICNlbmRpZgotICAvKiBEZWxldGUgb2xkIGVudHJpZXMgZnJvbSB0
aGUgc2FtZSBkaXN0cmlidXRvci4gICovCisgIC8qIERlbGV0ZSBlbnRyaWVzIG5hbWVkIHdpdGgg
dGhlIHByZXZpb3VzICJlZmlfZGlzdHJpYnV0b3IiIHNjaGVtZS4gICovCiAgIHJldCA9IGdydWJf
aW5zdGFsbF9yZW1vdmVfZWZpX2VudHJpZXNfYnlfZGlzdHJpYnV0b3IgKGVmaV9kaXN0cmlidXRv
cik7CisgIGlmIChyZXQpCisgICAgcmV0dXJuIHJldDsKKyAgLyogQWxzZSBkZWxldGUgcHJldmlv
dXMgZW50cmllcyB3aXRoIHRoZSAiZWZpX3RpdGxlIiBzY2hlbWUuICAqLworICByZXQgPSBncnVi
X2luc3RhbGxfcmVtb3ZlX2VmaV9lbnRyaWVzX2J5X2Rpc3RyaWJ1dG9yIChlZmlfdGl0bGUpOwog
ICBpZiAocmV0KQogICAgIHJldHVybiByZXQ7CiAKQEAgLTE2NCwxMyArMTY5LDEzIEBAIGdydWJf
aW5zdGFsbF9yZWdpc3Rlcl9lZmkgKGdydWJfZGV2aWNlX3QgZWZpZGlyX2dydWJfZGV2LAogICAg
IHJldCA9IGdydWJfdXRpbF9leGVjICgoY29uc3QgY2hhciAqIFtdKXsgImVmaWJvb3RtZ3IiLCAi
LXEiLAogCSAgIi1jIiwgIi1kIiwgZWZpZGlyX2Rpc2ssCiAJICAiLXAiLCBlZmlkaXJfcGFydF9z
dHIsICItdyIsCi0JICAiLUwiLCBlZmlfZGlzdHJpYnV0b3IsICItbCIsCisJICAiLUwiLCBlZmlf
dGl0bGUsICItbCIsCiAJICBlZmlmaWxlX3BhdGgsIE5VTEwgfSk7CiAgIGVsc2UKICAgICByZXQg
PSBncnViX3V0aWxfZXhlYyAoKGNvbnN0IGNoYXIgKiBbXSl7ICJlZmlib290bWdyIiwKIAkgICIt
YyIsICItZCIsIGVmaWRpcl9kaXNrLAogCSAgIi1wIiwgZWZpZGlyX3BhcnRfc3RyLCAiLXciLAot
CSAgIi1MIiwgZWZpX2Rpc3RyaWJ1dG9yLCAiLWwiLAorCSAgIi1MIiwgZWZpX3RpdGxlLCAiLWwi
LAogCSAgZWZpZmlsZV9wYXRoLCBOVUxMIH0pOwogICBmcmVlIChlZmlkaXJfcGFydF9zdHIpOwog
ICByZXR1cm4gcmV0OwpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL3V0aWwvaW5zdGFsbC5oIGIv
aW5jbHVkZS9ncnViL3V0aWwvaW5zdGFsbC5oCmluZGV4IDM1Y2YxN2E4ZC4uZjFjYzlmMjc0IDEw
MDY0NAotLS0gYS9pbmNsdWRlL2dydWIvdXRpbC9pbnN0YWxsLmgKKysrIGIvaW5jbHVkZS9ncnVi
L3V0aWwvaW5zdGFsbC5oCkBAIC0yMjcsNyArMjI3LDggQEAgZ3J1Yl9pbnN0YWxsX2dldF9kZWZh
dWx0X3g4Nl9wbGF0Zm9ybSAodm9pZCk7CiBpbnQKIGdydWJfaW5zdGFsbF9yZWdpc3Rlcl9lZmkg
KGdydWJfZGV2aWNlX3QgZWZpZGlyX2dydWJfZGV2LAogCQkJICAgY29uc3QgY2hhciAqZWZpZmls
ZV9wYXRoLAotCQkJICAgY29uc3QgY2hhciAqZWZpX2Rpc3RyaWJ1dG9yKTsKKwkJCSAgIGNvbnN0
IGNoYXIgKmVmaV9kaXN0cmlidXRvciwKKwkJCSAgIGNvbnN0IGNoYXIgKmVmaV90aXRsZSk7CiAK
IHZvaWQKIGdydWJfaW5zdGFsbF9yZWdpc3Rlcl9pZWVlMTI3NSAoaW50IGlzX3ByZXAsIGNvbnN0
IGNoYXIgKmluc3RhbGxfZGV2aWNlLApkaWZmIC0tZ2l0IGEvdXRpbC9ncnViLWluc3RhbGwuYyBi
L3V0aWwvZ3J1Yi1pbnN0YWxsLmMKaW5kZXggN2RjNTY1N2JiLi5jNjdmMjg4NzMgMTAwNjQ0Ci0t
LSBhL3V0aWwvZ3J1Yi1pbnN0YWxsLmMKKysrIGIvdXRpbC9ncnViLWluc3RhbGwuYwpAQCAtODQ3
LDcgKzg0Nyw3IEBAIGludAogbWFpbiAoaW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkKIHsKICAgaW50
IGlzX2VmaSA9IDA7Ci0gIGNvbnN0IGNoYXIgKmVmaV9kaXN0cmlidXRvciA9IE5VTEw7CisgIGNv
bnN0IGNoYXIgKmVmaV9kaXN0cmlidXRvciA9IE5VTEwsICplZmlfdGl0bGUgPSBOVUxMOwogICBj
b25zdCBjaGFyICplZmlfZmlsZSA9IE5VTEw7CiAgIGNoYXIgKipncnViX2RldmljZXM7CiAgIGdy
dWJfZnNfdCBncnViX2ZzOwpAQCAtMTE0MCw2ICsxMTQwLDkgQEAgbWFpbiAoaW50IGFyZ2MsIGNo
YXIgKmFyZ3ZbXSkKICAgICAgICovCiAgICAgICBjaGFyICp0OwogICAgICAgZWZpX2Rpc3RyaWJ1
dG9yID0gYm9vdGxvYWRlcl9pZDsKKyAgICAgIGVmaV90aXRsZSA9IGNvbmZpZy5ncnViX2Rpc3Ry
aWJ1dG9yOworICAgICAgaWYgKCFlZmlfdGl0bGUgfHwgZWZpX3RpdGxlWzBdID09ICdcMCcpCisJ
ZWZpX3RpdGxlID0gIkdSVUIiOwogICAgICAgaWYgKHJlbW92YWJsZSkKIAl7CiAJICAvKiBUaGUg
c3BlY2lmaWNhdGlvbiBtYWtlcyBzdHJpY3RlciByZXF1aXJlbWVudHMgb2YgcmVtb3ZhYmxlCkBA
IC0xOTU4LDcgKzE5NjEsOCBAQCBtYWluIChpbnQgYXJnYywgY2hhciAqYXJndltdKQogCSAgICAg
IGludCByZXQ7CiAJICAgICAgcmV0ID0gZ3J1Yl9pbnN0YWxsX3JlZ2lzdGVyX2VmaSAoZWZpZGly
X2dydWJfZGV2LAogCQkJCQkgICAgICAgIlxcU3lzdGVtXFxMaWJyYXJ5XFxDb3JlU2VydmljZXMi
LAotCQkJCQkgICAgICAgZWZpX2Rpc3RyaWJ1dG9yKTsKKwkJCQkJICAgICAgIGVmaV9kaXN0cmli
dXRvciwKKwkJCQkJICAgICAgIGVmaV90aXRsZSk7CiAJICAgICAgaWYgKHJldCkKIAkgICAgICAg
IGdydWJfdXRpbF9lcnJvciAoXygiZWZpYm9vdG1nciBmYWlsZWQgdG8gcmVnaXN0ZXIgdGhlIGJv
b3QgZW50cnk6ICVzIiksCiAJCQkJIHN0cmVycm9yIChyZXQpKTsKQEAgLTIwMDYsNyArMjAxMCw4
IEBAIG1haW4gKGludCBhcmdjLCBjaGFyICphcmd2W10pCiAJCQkgIChwYXJ0ID8gIiwiOiAiIiks
IChwYXJ0ID8gOiAiIikpOwogCSAgZ3J1Yl9mcmVlIChwYXJ0KTsKIAkgIHJldCA9IGdydWJfaW5z
dGFsbF9yZWdpc3Rlcl9lZmkgKGVmaWRpcl9ncnViX2RldiwKLQkJCQkJICAgZWZpZmlsZV9wYXRo
LCBlZmlfZGlzdHJpYnV0b3IpOworCQkJCQkgICBlZmlmaWxlX3BhdGgsIGVmaV9kaXN0cmlidXRv
ciwKKwkJCQkJICAgZWZpX3RpdGxlKTsKIAkgIGlmIChyZXQpCiAJICAgIGdydWJfdXRpbF9lcnJv
ciAoXygiZWZpYm9vdG1nciBmYWlsZWQgdG8gcmVnaXN0ZXIgdGhlIGJvb3QgZW50cnk6ICVzIiks
CiAJCQkgICAgIHN0cmVycm9yIChyZXQpKTsKLS0gCjIuMzkuMgoKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
