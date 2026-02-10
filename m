Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0EC6CE94628
	for <grub-devel@archiver.kernel.org>; Tue, 10 Feb 2026 00:46:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vpbs6-0000xa-5w; Mon, 09 Feb 2026 19:44:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vpbrt-0000vx-Rq
 for grub-devel@gnu.org; Mon, 09 Feb 2026 19:44:42 -0500
Received: from mail-qv1-xf2e.google.com ([2607:f8b0:4864:20::f2e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vpbrf-00018f-2q
 for grub-devel@gnu.org; Mon, 09 Feb 2026 19:44:41 -0500
Received: by mail-qv1-xf2e.google.com with SMTP id
 6a1803df08f44-896f82e5961so3276246d6.0
 for <grub-devel@gnu.org>; Mon, 09 Feb 2026 16:44:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1770684265; x=1771289065; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Yj94Uc+fDDASnn1Us7yYTzDEYZsKrq9lFqcnxPBR45o=;
 b=L8V+Ss1ZgVwVfPx+jFHZNlWB7uOECEBfP8DHkypzAXlJc3rARUpPrKBzRFWUMBRIih
 O53FwpRuvMhMXPff2IkKV6PdJlK3U7pgIvk6iRjVB9l1uKLbmZjNYeGFlshTAu74aFZU
 nN+xz0u84exHr1uuVH/391sE/aKBXNbe7ohRzSwVWV5zy0rX8YeAG/LwiBsdMnHEKks9
 UTxn2EeS638J9NTi0wIaQtdxlU0zxjzu+FCaTZ0/Ldf5illTgXQtCuIz9mANKhjcI+3j
 4xi3i44lIKViy1ZncZYlG0xLYd/m0wMDDpT7nZn7cdibWYuYSBXpbyFGoemVq39UI6M7
 xxkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1770684265; x=1771289065;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=Yj94Uc+fDDASnn1Us7yYTzDEYZsKrq9lFqcnxPBR45o=;
 b=g3jNQ0MXjvjc5auKq8DDRxokmfzUMnCzVJGaYtCHs6VMbVUwrWafUXQy3tiBIaQCPI
 4xlYPqPhE1I0zYhXXuGUXeb4MJxlbosH00X4ZZQkIiXVzup/BRTpzo/9+C2sepioRTV3
 UJmo0CQ7H+d/jonskUTzNlM2hzuoczcxyQzK1OCI4ftsO+2E2pdEhD9qXlNXoN9ha4cc
 u4RuBJWyuoFYvJnAybaUbM/J3LCEsU9ZCL/+BI7fbOnqz/IRQvCNj1J71mH8Cp7WZKfK
 LtI/svvmNYMftzVP/lM3CRBBEKhKf4CcsQvGCJiptUufy2axhDECQ0ahvpjzXUTwN8Uv
 vt0Q==
X-Gm-Message-State: AOJu0YwWdZ4O7lDLYNETveJt0dGsvAASd5IQ+/BzYrIwrQ1M82sYBJic
 ziTjTXo6FFI/oC4TLItltrIZN+X4JaIMxOx0FlUmNZP4F65YLksekV3SIozjZw==
X-Gm-Gg: AZuq6aLMYh6htpxoj3QjxJHeQ3yso2JRKHPvdwPjSOfSqc4GiefD39hVeQgKqmTrUaq
 AH+yjhoZsep7FRg9eVgayfFbFhLrAJjaZE1jJA3zQGcxxK2DzofhRKsKx4lTUElEyltuLnwwPLi
 vFOUkp/R4spJuLzgHY+AQavWEhIhRuqrkMo+kTI9bWolQCgSG0+lCtl0J3lAN9mS1NUC1Y+TtcC
 PrGUl3JGs03hu5FvWpkf3RsoUsDxcC53Gmq82S5qNjs4gwFEI+s8hFYrVZUsY7+52+IHUuhWqaT
 RfOiZ1v/UdyZLntNx8+prjNEA/DqVskeDwQRZhy6YWNaaxVTmnkLpra8NvUm6BsQcS69hH44908
 jDsrqtNITHn1B86u+TIgL11ftN6Eckf1lOT276knx53FwQV7+A+cNh+HqvfvgakTEpOb/xu2Taq
 0CuuC1pUELy0+RMBTNWiz5wdKM1QTybifoqNs=
X-Received: by 2002:a0c:e805:0:b0:895:48b9:4fb5 with SMTP id
 6a1803df08f44-89548b9538emr101670016d6.9.1770684264817; 
 Mon, 09 Feb 2026 16:44:24 -0800 (PST)
Received: from localhost.localdomain ([2602:47:d950:ab00:9e6b:ff:fe52:2d0a])
 by smtp.googlemail.com with ESMTPSA id
 af79cd13be357-8caf9a15b25sm905519385a.26.2026.02.09.16.44.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 09 Feb 2026 16:44:24 -0800 (PST)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Cc: Nicholas Vinson <nvinson234@gmail.com>, floppym@gentoo.org,
 dkiper@net-space.pl
Subject: [PATCH v2 7/8] configure: drop -Ttext checks for i386-pc
Date: Mon,  9 Feb 2026 19:43:35 -0500
Message-ID: <8e7054cc0c9ed3054b8f8ac5cfff0f0eac8a207c.1770683931.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1770683931.git.nvinson234@gmail.com>
References: <cover.1770683931.git.nvinson234@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2e;
 envelope-from=nvinson234@gmail.com; helo=mail-qv1-xf2e.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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

VGhlIGkzODYtcGMgdGFyZ2V0IG5vdyB1c2VzIGEgbGlua2VyIHNjcmlwdCwgc28gLVR0ZXh0IGlz
IG5vIGxvbmdlcgpyZXF1aXJlZC4KClNpZ25lZC1vZmYtYnk6IE5pY2hvbGFzIFZpbnNvbiA8bnZp
bnNvbjIzNEBnbWFpbC5jb20+Ci0tLQogYWNpbmNsdWRlLm00IHwgMTMgKysrKysrKysrKysrLQog
Y29uZmlndXJlLmFjIHwgMjEgKysrKysrKysrKysrKysrKysrKy0tCiAyIGZpbGVzIGNoYW5nZWQs
IDMxIGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvYWNpbmNsdWRl
Lm00IGIvYWNpbmNsdWRlLm00CmluZGV4IGZhNzg0MGYwOS4uNDc4YWFiNmQzIDEwMDY0NAotLS0g
YS9hY2luY2x1ZGUubTQKKysrIGIvYWNpbmNsdWRlLm00CkBAIC05Myw3ICs5MywxOCBAQCBlbHNl
CiBmaQogZ3J1Yl9jdl9wcm9nX29iamNvcHlfYWJzb2x1dGU9eWVzCiBmb3IgbGlua19hZGRyIGlu
IDB4MjAwMCAweDgwMDAgMHg3QzAwOyBkbwotICBpZiBBQ19UUllfQ09NTUFORChbJHtDQy1jY30g
JHtUQVJHRVRfQ0ZMQUdTfSAke1RBUkdFVF9MREZMQUdTfSAtbm9zdGRsaWIgJHtUQVJHRVRfSU1H
X0xERkxBR1NfQUN9ICR7VEFSR0VUX0lNR19CQVNFX0xET1BUfSwkbGlua19hZGRyIGNvbmZ0ZXN0
Lm8gLW8gY29uZnRlc3QuZXhlY10pOyB0aGVuIDoKKworICB0YXJnZXRfaW1nX2Jhc2VfbGQ9IiR7
VEFSR0VUX0lNR19CQVNFX0xET1BUfSIKKyAgY2FzZSAiJHRhcmdldF9pbWdfYmFzZV9sZCIgaW4K
KyAgICAqX2dydWJfdGV4dF9iYXNlKQorICAgICAgdGFyZ2V0X2ltZ19iYXNlX2xkPSIke3Rhcmdl
dF9pbWdfYmFzZV9sZH09JGxpbmtfYWRkciIKKyAgICA7OworICAgICopCisgICAgICB0YXJnZXRf
aW1nX2Jhc2VfbGQ9IiR7dGFyZ2V0X2ltZ19iYXNlX2xkfSwkbGlua19hZGRyIgorICAgIDs7Cisg
IGVzYWMKKworICBpZiBBQ19UUllfQ09NTUFORChbJHtDQy1jY30gJHtUQVJHRVRfQ0ZMQUdTfSAk
e1RBUkdFVF9MREZMQUdTfSAtbm9zdGRsaWIgJHtUQVJHRVRfSU1HX0xERkxBR1NfQUN9ICR7dGFy
Z2V0X2ltZ19iYXNlX2xkfSBjb25mdGVzdC5vIC1vIGNvbmZ0ZXN0LmV4ZWNdKTsgdGhlbiA6CiAg
IGVsc2UKICAgICBBQ19NU0dfRVJST1IoWyR7Q0MtY2N9IGNhbm5vdCBsaW5rIGF0IGFkZHJlc3Mg
JGxpbmtfYWRkcl0pCiAgIGZpCmRpZmYgLS1naXQgYS9jb25maWd1cmUuYWMgYi9jb25maWd1cmUu
YWMKaW5kZXggMzEwNmJiMTFkLi4zY2NiMGU2ZWYgMTAwNjQ0Ci0tLSBhL2NvbmZpZ3VyZS5hYwor
KysgYi9jb25maWd1cmUuYWMKQEAgLTE0NjksNyArMTQ2OSwxMyBAQCBlbHNlCiAgIFRBUkdFVF9J
TUdfTERTQ1JJUFQ9CiAgIFRBUkdFVF9JTUdfTERGTEFHUz0nLVdsLC1OJwogICBUQVJHRVRfSU1H
X0xERkxBR1NfQUM9Jy1XbCwtTicKLSAgVEFSR0VUX0lNR19CQVNFX0xET1BUPSItV2wsLVR0ZXh0
IgorICBpZiB0ZXN0ICJ4JHRhcmdldF9jcHUtJHBsYXRmb3JtIiAhPSAieGkzODYtcGMiOyB0aGVu
CisgICAgVEFSR0VUX0lNR19CQVNFX0xET1BUPSItV2wsLVR0ZXh0IgorICBlbHNlCisgICAgVEFS
R0VUX0lNR19CQVNFX0xET1BUPSItV2wsLS1kZWZzeW0sX2dydWJfdGV4dF9iYXNlIgorICAgIFRB
UkdFVF9JTUdfTERTQ1JJUFQ9JyQodG9wX3NyY2RpciknIi9jb25mL2kzODYtcGMta2VybmVsLmxk
cyIKKyAgICBUQVJHRVRfSU1HX0xERkxBR1NfQUM9Ii1XbCwtVCR7c3JjZGlyfS9jb25mL2kzODYt
cGMta2VybmVsLmxkcyIKKyAgZmkKICAgVEFSR0VUX0lNR19DRkxBR1M9CiBmaQogCkBAIC0xODAy
LDcgKzE4MDgsMTggQEAgaWYgdGVzdCAieCR0YXJnZXRfY3B1IiA9IHhpMzg2OyB0aGVuCiAgIGlm
IHRlc3QgIiRwbGF0Zm9ybSIgIT0gZW11ICYmIHRlc3QgIngkVEFSR0VUX0FQUExFX0xJTktFUiIg
IT0geDEgOyB0aGVuCiAgICAgaWYgdGVzdCAhIC16ICIkVEFSR0VUX0lNR19MRFNDUklQVCI7IHRo
ZW4KICAgICAgICMgQ2hlY2sgc3ltYm9scyBwcm92aWRlZCBieSBsaW5rZXIgc2NyaXB0LgotICAg
ICAgQ0ZMQUdTPSIkVEFSR0VUX0NGTEFHUyAtbm9zdGRsaWIgJHtUQVJHRVRfSU1HX0xERkxBR1Nf
QUN9ICR7VEFSR0VUX0lNR19CQVNFX0xET1BUfSwweDgwMDAiCisgICAgICB0YXJnZXRfaW1nX2Jh
c2VfbGQ9IiR7VEFSR0VUX0lNR19CQVNFX0xET1BUfSIKKyAgICAgIGNhc2UgIiR0YXJnZXRfaW1n
X2Jhc2VfbGQiIGluCisgICAgICAgICpfZ3J1Yl90ZXh0X2Jhc2UpCisgICAgICAgICAgdGFyZ2V0
X2ltZ19iYXNlX2xkPSIke3RhcmdldF9pbWdfYmFzZV9sZH09IgorICAgICAgICA7OworICAgICAg
ICAqKQorICAgICAgICAgIHRhcmdldF9pbWdfYmFzZV9sZD0iJHt0YXJnZXRfaW1nX2Jhc2VfbGR9
LCIKKyAgICAgICAgOzsKKyAgICAgIGVzYWMKKyAgICAgIHRhcmdldF9pbWdfYmFzZV9sZD0iJHt0
YXJnZXRfaW1nX2Jhc2VfbGR9MHg4MDAwIgorICAgICAgQ0ZMQUdTPSIkVEFSR0VUX0NGTEFHUyAt
bm9zdGRsaWIgJHtUQVJHRVRfSU1HX0xERkxBR1NfQUN9ICR7dGFyZ2V0X2ltZ19iYXNlX2xkfSIK
KyAgICAgIHRhcmdldF9pbWdfYmFzZV9sZD0iIgogICAgIGZpCiAgICAgZ3J1Yl9DSEVDS19CU1Nf
U1RBUlRfU1lNQk9MCiAgICAgZ3J1Yl9DSEVDS19FTkRfU1lNQk9MCi0tIAoyLjUzLjAKCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
