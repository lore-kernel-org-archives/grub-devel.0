Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 058A8C369CA
	for <grub-devel@archiver.kernel.org>; Fri, 18 Apr 2025 14:55:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u5n6t-00072v-2D; Fri, 18 Apr 2025 10:54:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1u5n6q-00071p-CW
 for grub-devel@gnu.org; Fri, 18 Apr 2025 10:54:28 -0400
Received: from mail-il1-x12b.google.com ([2607:f8b0:4864:20::12b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1u5n6j-0003Ew-G1
 for grub-devel@gnu.org; Fri, 18 Apr 2025 10:54:28 -0400
Received: by mail-il1-x12b.google.com with SMTP id
 e9e14a558f8ab-3d57143ee39so15054175ab.1
 for <grub-devel@gnu.org>; Fri, 18 Apr 2025 07:54:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1744988056; x=1745592856; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=S7Vgfnbwp2uoceED7fyVdwCk/XWOMM9QKM6Na22AZBk=;
 b=QHJm6Y29XSvcoQVYPpyfqtJC5/HMCMNzN+94E0vtVxOoCFTg9OWMA+JcHDW5vlsSjE
 qgHg0SMe64b3Ew0Eij8YjEj8/ciyM0YdxINnsosm8qRVsOaAfUsejarH6ZojZEzWE3xX
 C3JwWyeoV5uXNKqtPhw1yE2cEbToFNYntByPfxHqnMp/4lQwDwpYUx5FBmOocYt+zL8d
 xSkU5jIdJBuFELTxPHSkinFM6VBxECtl2sdx7Iva+tnFuLjguusulv/yZtDqbbnS4xTI
 7E+ka5YszGdHiFg96P16p0OVvzAdq4GGMPQJczQXcYEcMgOxEOuDQNujw+fJNBO+HQvw
 JGIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744988056; x=1745592856;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=S7Vgfnbwp2uoceED7fyVdwCk/XWOMM9QKM6Na22AZBk=;
 b=m1jlJe9Etrge2+uSMQCLH3EsUtd0B2xx/AtYNq76ymHfypzgxYE4m1rEY+IZo90Pr+
 P1HqIuIor0ag1DG6Mi6L6YFFv+QrvcBWK3m2rYD+EswbCC1LULvq5LRsz0uDQN1fc5Ab
 QBpa6pCx038jbI+FQQ04XiIB8wXP9XozczlYFfbnJlZyNbsMa7Xo1fEkN+UbZYGDiIUV
 W98JLdMcTE6r+1R+VJnkWyXl+lhCGKZSsmHNbj1w4tKxG7yKPgOihWsuUEfrTUH8SJqj
 aDFwAleYwgr4MIfhNDkzU/iMvDPJsfLOplk3Ja5IHBLntmkGZrEKyRKyCMudT9EPrUOZ
 wB7A==
X-Gm-Message-State: AOJu0YzPGTSd3akMIDe0myogVdt9Kla63vRksd5zDsHM5uoPNRpcvNGO
 GQxAkYnog8pRFUbAW7KCMQ2pWs1VmkvhEyTv23Xil55BYhmdvkwgIaPoQ5cV
X-Gm-Gg: ASbGncuyOpvU2F4OEISPiGQK4Ye7UTjGdcQ+Z3rDx05sANfsns8VU3GIhUzd1rW7Zz5
 HO5OyHvYXZ4cZlct1i3gS/bTgTzlnFZMgjDG5WTTS5O8PF0D8J9TL1bReZEOKel1BpSYfoKPTLk
 LZRwqmbJV3Q5jIMjmf5KmdDJ5JoVZ69HxU3d7g5rDorgcC2MLnFCiAQ40hAL44caxJSEUckozPv
 bd8n/77Us9+V8nX+vAcurukRDESYpxoEUEM1ILN0Af//8ugAKEfjTWU94kL5itr3K+wbhWiU43L
 9QcTkyHzl9TDHvCCxm9/L4cDBdYRv/0r/9U3vjDmOGQiujGdHt6feXG074uFJPL3q5ftOiNsbuf
 20TNBS30pNp4DhzBKUcbk5/r8kTYLnz1tRqo2u/1a
X-Google-Smtp-Source: AGHT+IGW3ovJP4wm9QObrSzPJiLKpIiq48k0SXSY8ahDj6Cs3d548kskOn9jGr4447cQqF+zhEPiPg==
X-Received: by 2002:a92:c24e:0:b0:3d0:1fc4:edf0 with SMTP id
 e9e14a558f8ab-3d894182618mr29898475ab.15.1744988056413; 
 Fri, 18 Apr 2025 07:54:16 -0700 (PDT)
Received: from localhost.localdomain
 (204-144-197-247.cgn.imoncommunications.net. [204.144.197.247])
 by smtp.gmail.com with ESMTPSA id
 8926c6da1cb9f-4f6a39991d2sm468791173.134.2025.04.18.07.54.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Apr 2025 07:54:15 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, masayuki.moriyama@miraclelinux.com,
 andrea.biardi@viavisolutions.com, Andrew Hamilton <adhamilt@gmail.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v3 2/2] date_unit_test: test dates outside of 32-bit unix range
Date: Fri, 18 Apr 2025 09:54:00 -0500
Message-Id: <20250418145400.55884-3-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20250418145400.55884-1-adhamilt@gmail.com>
References: <20250418145400.55884-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::12b;
 envelope-from=adhamilt@gmail.com; helo=mail-il1-x12b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

U2lnbmVkLW9mZi1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+ClNp
Z25lZC1vZmYtYnk6IEFuZHJldyBIYW1pbHRvbiA8YWRoYW1pbHRAZ21haWwuY29tPgotLS0KIHRl
c3RzL2RhdGVfdW5pdF90ZXN0LmMgfCAzNSArKysrKysrKysrKysrKysrKysrKysrKysrKy0tLS0t
LS0tLQogMSBmaWxlIGNoYW5nZWQsIDI2IGluc2VydGlvbnMoKyksIDkgZGVsZXRpb25zKC0pCgpk
aWZmIC0tZ2l0IGEvdGVzdHMvZGF0ZV91bml0X3Rlc3QuYyBiL3Rlc3RzL2RhdGVfdW5pdF90ZXN0
LmMKaW5kZXggOTk3NzRmMTk5Li5jNzZmMzdjYjUgMTAwNjQ0Ci0tLSBhL3Rlc3RzL2RhdGVfdW5p
dF90ZXN0LmMKKysrIGIvdGVzdHMvZGF0ZV91bml0X3Rlc3QuYwpAQCAtMjUsMTIgKzI1LDEzIEBA
CiAjaW5jbHVkZSA8Z3J1Yi90ZXN0Lmg+CiAKIHN0YXRpYyB2b2lkCi1kYXRlX3Rlc3QgKGdydWJf
aW50MzJfdCB2KQorZGF0ZV90ZXN0IChncnViX2ludDY0X3QgdikKIHsKICAgc3RydWN0IGdydWJf
ZGF0ZXRpbWUgZHQ7CiAgIHRpbWVfdCB0ID0gdjsKICAgc3RydWN0IHRtICpnOwogICBpbnQgdzsK
KyAgZ3J1Yl9pbnQ2NF90IGJhY2sgPSAwOwogCiAgIGcgPSBnbXRpbWUgKCZ0KTsKIApAQCAtMzgs
MjggKzM5LDMzIEBAIGRhdGVfdGVzdCAoZ3J1Yl9pbnQzMl90IHYpCiAKICAgdyA9IGdydWJfZ2V0
X3dlZWtkYXkgKCZkdCk7CiAKLSAgZ3J1Yl90ZXN0X2Fzc2VydCAoZy0+dG1fc2VjID09IGR0LnNl
Y29uZCwgInRpbWUgJWQgYmFkIHNlY29uZDogJWQgdnMgJWQiLCB2LAorICBncnViX2RhdGV0aW1l
MnVuaXh0aW1lICgmZHQsICZiYWNrKTsKKworICBncnViX3Rlc3RfYXNzZXJ0IChnLT50bV9zZWMg
PT0gZHQuc2Vjb25kLCAidGltZSAlbGxkIGJhZCBzZWNvbmQ6ICVkIHZzICVkIiwgKGxvbmcgbG9u
Zyl2LAogCQkgICAgZy0+dG1fc2VjLCBkdC5zZWNvbmQpOwotICBncnViX3Rlc3RfYXNzZXJ0IChn
LT50bV9taW4gPT0gZHQubWludXRlLCAidGltZSAlZCBiYWQgbWludXRlOiAlZCB2cyAlZCIsIHYs
CisgIGdydWJfdGVzdF9hc3NlcnQgKGctPnRtX21pbiA9PSBkdC5taW51dGUsICJ0aW1lICVsbGQg
YmFkIG1pbnV0ZTogJWQgdnMgJWQiLCAobG9uZyBsb25nKXYsCiAJCSAgICBnLT50bV9taW4sIGR0
Lm1pbnV0ZSk7Ci0gIGdydWJfdGVzdF9hc3NlcnQgKGctPnRtX2hvdXIgPT0gZHQuaG91ciwgInRp
bWUgJWQgYmFkIGhvdXI6ICVkIHZzICVkIiwgdiwKKyAgZ3J1Yl90ZXN0X2Fzc2VydCAoZy0+dG1f
aG91ciA9PSBkdC5ob3VyLCAidGltZSAlbGxkIGJhZCBob3VyOiAlZCB2cyAlZCIsIChsb25nIGxv
bmcpdiwKIAkJICAgIGctPnRtX2hvdXIsIGR0LmhvdXIpOwotICBncnViX3Rlc3RfYXNzZXJ0IChn
LT50bV9tZGF5ID09IGR0LmRheSwgInRpbWUgJWQgYmFkIGRheTogJWQgdnMgJWQiLCB2LAorICBn
cnViX3Rlc3RfYXNzZXJ0IChnLT50bV9tZGF5ID09IGR0LmRheSwgInRpbWUgJWxsZCBiYWQgZGF5
OiAlZCB2cyAlZCIsIChsb25nIGxvbmcpdiwKIAkJICAgIGctPnRtX21kYXksIGR0LmRheSk7Ci0g
IGdydWJfdGVzdF9hc3NlcnQgKGctPnRtX21vbiArIDEgPT0gZHQubW9udGgsICJ0aW1lICVkIGJh
ZCBtb250aDogJWQgdnMgJWQiLCB2LAorICBncnViX3Rlc3RfYXNzZXJ0IChnLT50bV9tb24gKyAx
ID09IGR0Lm1vbnRoLCAidGltZSAlbGxkIGJhZCBtb250aDogJWQgdnMgJWQiLChsb25nIGxvbmcp
diwKIAkJICAgIGctPnRtX21vbiArIDEsIGR0Lm1vbnRoKTsKICAgZ3J1Yl90ZXN0X2Fzc2VydCAo
Zy0+dG1feWVhciArIDE5MDAgPT0gZHQueWVhciwKLQkJICAgICJ0aW1lICVkIGJhZCB5ZWFyOiAl
ZCB2cyAlZCIsIHYsCisgICAgICAgICAgICAgICAgICAgInRpbWUgJWxsZCBiYWQgeWVhcjogJWQg
dnMgJWQiLCAobG9uZyBsb25nKXYsCiAJCSAgICBnLT50bV95ZWFyICsgMTkwMCwgZHQueWVhcik7
Ci0gIGdydWJfdGVzdF9hc3NlcnQgKGctPnRtX3dkYXkgPT0gdywgInRpbWUgJWQgYmFkIHdlZWsg
ZGF5OiAlZCB2cyAlZCIsIHYsCisgIGdydWJfdGVzdF9hc3NlcnQgKGctPnRtX3dkYXkgPT0gdywg
InRpbWUgJWxsZCBiYWQgd2VlayBkYXk6ICVkIHZzICVkIiwgKGxvbmcgbG9uZyl2LAogCQkgICAg
Zy0+dG1fd2RheSwgdyk7CisgIGdydWJfdGVzdF9hc3NlcnQgKGJhY2sgPT0gdiwgInRpbWUgJWxs
ZCBiYWQgYmFjayB0cmFuc2Zvcm06ICVsbGQiLCAobG9uZyBsb25nKXYsCisgICAgICAgICAgICAg
ICAgICAgKGxvbmcgbG9uZyliYWNrKTsKIH0KIAogc3RhdGljIHZvaWQKIGRhdGVfdGVzdF9pdGVy
ICh2b2lkKQogewotICBncnViX2ludDMyX3QgdGVzdHNbXSA9IHsgLTEsIDAsICsxLCAtMjEzMzE1
NjI1NSwgR1JVQl9JTlQzMl9NSU4sCisgIGdydWJfaW50MzJfdCB0ZXN0c1tdID0geyAtMSwgMCwg
KzEsIDk3ODIyNDU1MiwgLTIxMzMxNTYyNTUsIC0yMTEwMDk0MzIxLCBHUlVCX0lOVDMyX01JTiwK
IAkJCSAgIEdSVUJfSU5UMzJfTUFYIH07CisgIGdydWJfaW50NjRfdCB0ZXN0czY0W10gPSB7IDU3
NzQ5NjUyMDBMTCwgNDEwODcwMDcyNUxMLCAtNTAyOTE3OTc5MkxMIH07CiAgIHVuc2lnbmVkIGk7
CiAKICAgZm9yIChpID0gMDsgaSA8IEFSUkFZX1NJWkUgKHRlc3RzKTsgaSsrKQpAQCAtNzEsNiAr
NzcsMTcgQEAgZGF0ZV90ZXN0X2l0ZXIgKHZvaWQpCiAgICAgICBkYXRlX3Rlc3QgKHgpOwogICAg
ICAgZGF0ZV90ZXN0ICgteCk7CiAgICAgfQorICBpZiAoc2l6ZW9mICh0aW1lX3QpID4gNCkKKyAg
ICB7CisgICAgICBmb3IgKGkgPSAwOyBpIDwgQVJSQVlfU0laRSAodGVzdHM2NCk7IGkrKykKKyAg
ICAgICAgZGF0ZV90ZXN0ICh0ZXN0czY0W2ldKTsKKyAgICAgIGZvciAoaSA9IDA7IGkgPCAxMDAw
MDAwMDsgaSsrKQorICAgICAgICB7CisgICAgICAgICAgLyogUmFuZ2VzIGZyb20gMDA2NCB0byA2
ODY5LiAgKi8KKyAgICAgICAgICBncnViX2ludDY0X3QgeCA9IHJhbmQgKCkgKyAocmFuZCAoKSAl
IDEwMCAtIDI4KSAqIChncnViX3VpbnQ2NF90KUdSVUJfSU5UMzJfTUFYOworICAgICAgICAgIGRh
dGVfdGVzdCAoeCk7CisgICAgICAgIH0KKyAgICB9CiB9CiAKIEdSVUJfVU5JVF9URVNUICgiZGF0
ZV91bml0X3Rlc3QiLCBkYXRlX3Rlc3RfaXRlcik7Ci0tIAoyLjM5LjUKCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
