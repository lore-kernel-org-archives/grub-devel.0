Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7D97FC54E67
	for <grub-devel@archiver.kernel.org>; Fri, 15 Mar 2024 19:46:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rlDVN-0006DO-5g; Fri, 15 Mar 2024 15:46:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rlDVK-0006DD-ML
 for grub-devel@gnu.org; Fri, 15 Mar 2024 15:46:11 -0400
Received: from mail-lj1-x22e.google.com ([2a00:1450:4864:20::22e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rlDVI-0004mj-Gq
 for grub-devel@gnu.org; Fri, 15 Mar 2024 15:46:09 -0400
Received: by mail-lj1-x22e.google.com with SMTP id
 38308e7fff4ca-2d2509c66daso35293971fa.3
 for <grub-devel@gnu.org>; Fri, 15 Mar 2024 12:46:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1710531966; x=1711136766; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=uo/NYubSFs4A53GVwofJKQ9msEibjCIrujXDLGLQZdM=;
 b=MPErHtBGf/9qEo8SZkUcI41LP33DpyFngQ/E+IhdAA4o/4niiDJsU2wDRyx4Rf4eDt
 uJSo77mqyDz36FpWRy/11Lpuf9oBLl8MEQdWQ9bnHg70iIDkFOCTCFV+8OKCeFjLaUTr
 nrHiS2uQwBrQthBQ0ZKBwdKrbt8uNEmSGKopOVlW9ExlubClHMnOlvOtxau2NMWS1+yt
 8e9HQNuUV5+K4tnSuBWE/7x1TfUmduw+1O08iQg1i/iGGXiI9Wz3RPrHDPqr0EJFE0mQ
 n4ouaeInC3A9uM1NcPx7NYrBZTSyDjJaYAGF/5NNSET6LQk2I11MxHb5h9Gw3BbPMcn6
 Ze/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1710531966; x=1711136766;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=uo/NYubSFs4A53GVwofJKQ9msEibjCIrujXDLGLQZdM=;
 b=tdATwqA2oFRKtAn+uineTKKsPLZGsT5oGFx9IaYoHVS3zrGqBGwskhTzEKtyrcWW3F
 xfLp6j9cMp5xwr9VMOKKBbmM186miCpcZ873xEnTK1IdCto3QES5JO4j94PKhsYn+uvC
 Y346KRXG1+kBF6ZBEdmonLa9pJWhRNeyy4AGIFX0rVrPTW1VqMkt5pBZNZNQseqaaPUk
 2U9F7/bLxRdzs0mmvdoOeNeIZXV00wKpKIYx/N5c6uHnp1VHqpqPk6DLqE6Aoh3hCHLA
 uHmZc5lYEi9cwu/ZN08tiXyJO/PbRj9HRZXmz3mdoMZVVuVXpyb2gRMPiW/eOX//otD5
 zD6Q==
X-Gm-Message-State: AOJu0Yyxv92tMpdZtSJymOSHuF5j99ZT/GfiWYTyzCRO5alC9FYhXEeV
 MgJSdJ6RwtOuJWPI6QR6mWxizGuXaITy9RTRDON5I0gn5iT918x3jHpwlT+UfWmzKtXbylgA64/
 Llb5cQ4a65OQgR88Ov0/Zs15HMCInqZ+j2jWo2rLR
X-Google-Smtp-Source: AGHT+IGCXYC0s5BBxnF880GsJu/qIyRIvPTbj1J+Ht2ftT8JFIW/pU7d8TLSsuKLOy8YamsGI5C8d0Zs4ATKBnwsq30=
X-Received: by 2002:a2e:a409:0:b0:2d4:430:b0e5 with SMTP id
 p9-20020a2ea409000000b002d40430b0e5mr3933521ljn.44.1710531965498; Fri, 15 Mar
 2024 12:46:05 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 15 Mar 2024 22:45:53 +0300
Message-ID: <CAEaD8JNkDWSxO+FA3SFsnWJZwLH5QZ48Axie0M4R-J0wKrNWsw@mail.gmail.com>
Subject: [PATCH] Add commands for reading and writing raw bytes to CMOS
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="0000000000002e5b200613b84264"
Received-SPF: pass client-ip=2a00:1450:4864:20::22e;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--0000000000002e5b200613b84264
Content-Type: text/plain; charset="UTF-8"

With some coreboot configs setting a byte to a magic value
changes behaviour on next boot. Setting bit-by-bit is
possible but not convenient. Add cmosread and cmoswrite for
convenience.

Signed-off-by: Vladimir Serbinenko <phcoder@gmail.com>

-- 
Regards
Vladimir 'phcoder' Serbinenko

--0000000000002e5b200613b84264
Content-Type: application/octet-stream; 
	name="0001-Add-commands-for-reading-and-writing-raw-bytes-to-CM.patch"
Content-Disposition: attachment; 
	filename="0001-Add-commands-for-reading-and-writing-raw-bytes-to-CM.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_ltt2k4ka0>
X-Attachment-Id: f_ltt2k4ka0

RnJvbSBhMjljZmE3N2UyOTJmZGQwNzkyZWViMGJjMmEwMjg3NTI0YzFkZTFmIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogTW9uLCAxOCBTZXAgMjAyMyAwMjoyMDoxMyArMDIwMApTdWJqZWN0OiBbUEFUQ0hd
IEFkZCBjb21tYW5kcyBmb3IgcmVhZGluZyBhbmQgd3JpdGluZyByYXcgYnl0ZXMgdG8gQ01PUwoK
V2l0aCBzb21lIGNvcmVib290IGNvbmZpZ3Mgc2V0dGluZyBhIGJ5dGUgdG8gYSBtYWdpYyB2YWx1
ZQpjaGFuZ2VzIGJlaGF2aW91ciBvbiBuZXh0IGJvb3QuIFNldHRpbmcgYml0LWJ5LWJpdCBpcwpw
b3NzaWJsZSBidXQgbm90IGNvbnZlbmllbnQuIEFkZCBjbW9zcmVhZCBhbmQgY21vc3dyaXRlIGZv
cgpjb252ZW5pZW5jZS4KClNpZ25lZC1vZmYtYnk6IFZsYWRpbWlyIFNlcmJpbmVua28gPHBoY29k
ZXJAZ21haWwuY29tPgotLS0KIGdydWItY29yZS9jb21tYW5kcy9pMzg2L2Ntb3N0ZXN0LmMgfCA3
NyArKysrKysrKysrKysrKysrKysrKysrKysrKysrKy0KIDEgZmlsZSBjaGFuZ2VkLCA3NiBpbnNl
cnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRz
L2kzODYvY21vc3Rlc3QuYyBiL2dydWItY29yZS9jb21tYW5kcy9pMzg2L2Ntb3N0ZXN0LmMKaW5k
ZXggMWYwYzUzNDFkLi45MjBjZDgxZWIgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9jb21tYW5kcy9p
Mzg2L2Ntb3N0ZXN0LmMKKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2kzODYvY21vc3Rlc3QuYwpA
QCAtMTgsOSArMTgsMTIgQEAKIAogI2luY2x1ZGUgPGdydWIvZGwuaD4KICNpbmNsdWRlIDxncnVi
L2NvbW1hbmQuaD4KKyNpbmNsdWRlIDxncnViL2V4dGNtZC5oPgogI2luY2x1ZGUgPGdydWIvbWlz
Yy5oPgogI2luY2x1ZGUgPGdydWIvY21vcy5oPgogI2luY2x1ZGUgPGdydWIvaTE4bi5oPgorI2lu
Y2x1ZGUgPGdydWIvbW0uaD4KKyNpbmNsdWRlIDxncnViL2Vudi5oPgogCiBHUlVCX01PRF9MSUNF
TlNFICgiR1BMdjMrIik7CiAKQEAgLTk5LDcgKzEwMiw3MSBAQCBncnViX2NtZF9jbW9zc2V0IChz
dHJ1Y3QgZ3J1Yl9jb21tYW5kICpjbWQgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpLAogICByZXR1
cm4gZ3J1Yl9jbW9zX3dyaXRlIChieXRlLCB2YWx1ZSB8ICgxIDw8IGJpdCkpOwogfQogCi1zdGF0
aWMgZ3J1Yl9jb21tYW5kX3QgY21kLCBjbWRfY2xlYW4sIGNtZF9zZXQ7CitzdGF0aWMgZ3J1Yl9l
cnJfdAorZ3J1Yl9jbWRfY21vc3dyaXRlIChzdHJ1Y3QgZ3J1Yl9jb21tYW5kICpjbWQgX19hdHRy
aWJ1dGVfXyAoKHVudXNlZCkpLAorCQkgICAgaW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkKK3sKKyAg
aW50IGJ5dGUgPSAtMSwgdmFsdWUgPSAtMTsKKworICBpZiAoYXJnYyAhPSAyKQorICAgIHJldHVy
biBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfQVJHVU1FTlQsIE5fKCJ0d28gYXJndW1lbnRzIGV4
cGVjdGVkIikpOworCisgIGJ5dGUgPSBncnViX3N0cnRvdWwgKGFyZ3ZbMF0sIE5VTEwsIDApOwor
ICBpZiAoZ3J1Yl9lcnJubykKKyAgICByZXR1cm4gZ3J1Yl9lcnJubzsKKworICBpZiAoYnl0ZSA8
IDAgfHwgYnl0ZSA+PSAweDEwMCkKKyAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFE
X0FSR1VNRU5ULCBOXygiaW52YWxpZCBhZGRyZXNzIikpOworCisgIHZhbHVlID0gZ3J1Yl9zdHJ0
b3VsIChhcmd2WzFdLCBOVUxMLCAwKTsKKyAgaWYgKGdydWJfZXJybm8pCisgICAgcmV0dXJuIGdy
dWJfZXJybm87CisKKyAgaWYgKHZhbHVlIDwgMCB8fCB2YWx1ZSA+PSAweDEwMCkKKyAgICByZXR1
cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0FSR1VNRU5ULCBOXygiaW52YWxpZCB2YWx1ZSIp
KTsKKworICByZXR1cm4gZ3J1Yl9jbW9zX3dyaXRlIChieXRlLCB2YWx1ZSk7Cit9CisKK3N0YXRp
YyBncnViX2Vycl90CitncnViX2NtZF9jbW9zcmVhZCAoZ3J1Yl9leHRjbWRfY29udGV4dF90IGN0
eHQsIGludCBhcmdjLCBjaGFyICoqYXJndikKK3sKKyAgaW50IGJ5dGUgPSAtMTsKKyAgZ3J1Yl91
aW50OF90IHZhbHVlID0gMDsKKyAgZ3J1Yl9lcnJfdCBlcnI7CisKKyAgaWYgKGFyZ2MgIT0gMSkK
KyAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0FSR1VNRU5ULCBOXygib25lIGFy
Z3VtZW50IGV4cGVjdGVkIikpOworCisgIGJ5dGUgPSBncnViX3N0cnRvdWwgKGFyZ3ZbMF0sIE5V
TEwsIDApOworICBpZiAoZ3J1Yl9lcnJubykKKyAgICByZXR1cm4gZ3J1Yl9lcnJubzsKKworICBp
ZiAoYnl0ZSA8IDAgfHwgYnl0ZSA+PSAweDEwMCkKKyAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JV
Ql9FUlJfQkFEX0FSR1VNRU5ULCBOXygiaW52YWxpZCBhZGRyZXNzIikpOworCisgIGVyciA9IGdy
dWJfY21vc19yZWFkIChieXRlLCAmdmFsdWUpOworICBpZiAoZXJyKQorICAgIHJldHVybiBlcnI7
CisKKyAgaWYgKGN0eHQtPnN0YXRlWzJdLnNldCkgeworICAgIGNoYXIgYnVmW3NpemVvZiAoIlhY
IildOworICAgIGdydWJfc25wcmludGYgKGJ1Ziwgc2l6ZW9mIChidWYpLCAiJXgiLCB2YWx1ZSk7
CisgICAgZ3J1Yl9lbnZfc2V0KGN0eHQtPnN0YXRlWzJdLmFyZywgYnVmKTsKKyAgfSBlbHNlCisg
ICAgZ3J1Yl9wcmludGZfKCJDTU9TIHZhbHVlIGF0IDB4JXggaXMgMHgleFxuIiwgYnl0ZSwgdmFs
dWUpOworICByZXR1cm4gR1JVQl9FUlJfTk9ORTsKK30KKworc3RhdGljIGNvbnN0IHN0cnVjdCBn
cnViX2FyZ19vcHRpb24gcmVhZF9vcHRpb25zW10gPQorICB7CisgICAgezAsICd2JywgMCwgTl8o
IlNhdmUgcmVhZCB2YWx1ZSBpbnRvIHZhcmlhYmxlIFZBUk5BTUUuIiksCisgICAgIE5fKCJWQVJO
QU1FIiksIEFSR19UWVBFX1NUUklOR30sCisgICAgezAsIDAsIDAsIDAsIDAsIDB9CisgIH07CisK
K3N0YXRpYyBncnViX2NvbW1hbmRfdCBjbWQsIGNtZF9jbGVhbiwgY21kX3NldCwgY21kX3dyaXRl
Oworc3RhdGljIGdydWJfZXh0Y21kX3QgY21kX3JlYWQ7CiAKIAwKIEdSVUJfTU9EX0lOSVQoY21v
c3Rlc3QpCkBAIC0xMTQsNiArMTgxLDEyIEBAIEdSVUJfTU9EX0lOSVQoY21vc3Rlc3QpCiAJCQkJ
ICAgTl8oIkJZVEU6QklUIiksCiAJCQkJICAgLyogVFJBTlNMQVRPUlM6IEEgYml0IG1heSBiZSBl
aXRoZXIgc2V0ICgxKSBvciBjbGVhciAoMCkuICAqLwogCQkJCSAgIE5fKCJTZXQgYml0IGF0IEJZ
VEU6QklUIGluIENNT1MuIikpOworICBjbWRfcmVhZCA9IGdydWJfcmVnaXN0ZXJfZXh0Y21kX2xv
Y2tkb3duICgiY21vc3JlYWQiLCBncnViX2NtZF9jbW9zcmVhZCwgMCwKKwkJCQkgICAgICAgTl8o
IlstdiBWQVJdIEFERFIiKSwKKwkJCQkgICAgICAgTl8oIlJlYWQgQ01PUyBieXRlIGF0IEFERFIu
IiksIHJlYWRfb3B0aW9ucyk7CisgIGNtZF93cml0ZSA9IGdydWJfcmVnaXN0ZXJfY29tbWFuZF9s
b2NrZG93biAoImNtb3N3cml0ZSIsIGdydWJfY21kX2Ntb3N3cml0ZSwKKwkJCQkJICAgICAgTl8o
IkFERFIgVkFMVUUiKSwKKwkJCQkJICAgICAgTl8oIlNldCBDTU9TIGJ5dGUgYXQgQUREUiB0byBW
QUxVRS4iKSk7CiB9CiAKIEdSVUJfTU9EX0ZJTkkoY21vc3Rlc3QpCkBAIC0xMjEsNCArMTk0LDYg
QEAgR1JVQl9NT0RfRklOSShjbW9zdGVzdCkKICAgZ3J1Yl91bnJlZ2lzdGVyX2NvbW1hbmQgKGNt
ZCk7CiAgIGdydWJfdW5yZWdpc3Rlcl9jb21tYW5kIChjbWRfY2xlYW4pOwogICBncnViX3VucmVn
aXN0ZXJfY29tbWFuZCAoY21kX3NldCk7CisgIGdydWJfdW5yZWdpc3Rlcl9leHRjbWQgKGNtZF9y
ZWFkKTsKKyAgZ3J1Yl91bnJlZ2lzdGVyX2NvbW1hbmQgKGNtZF93cml0ZSk7CiB9Ci0tIAoyLjM5
LjIKCg==
--0000000000002e5b200613b84264
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--0000000000002e5b200613b84264--

