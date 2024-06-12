Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D5E87C27C53
	for <grub-devel@archiver.kernel.org>; Wed, 12 Jun 2024 11:13:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sHLuj-0003vP-VT; Wed, 12 Jun 2024 07:13:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tobias.heider@canonical.com>)
 id 1sHLui-0003vA-Td
 for grub-devel@gnu.org; Wed, 12 Jun 2024 07:13:12 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tobias.heider@canonical.com>)
 id 1sHLuh-00041p-6b
 for grub-devel@gnu.org; Wed, 12 Jun 2024 07:13:12 -0400
Received: from mail-ed1-f71.google.com (mail-ed1-f71.google.com
 [209.85.208.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id A4E1D3F363
 for <grub-devel@gnu.org>; Wed, 12 Jun 2024 11:13:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1718190786;
 bh=D1OuioUSJJ9zzjgWjFU/17BeSkqgauKfC7gzsZczYDQ=;
 h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
 b=EAegbweb6DbkLCm94mz/J4PFdWR7BOJT6Ls3NxR+53WbTMvq7Ka+C7nkVdsuSKQzR
 MBHQJ5iuA+s/8DvbNagAPbdcWV/vZ6JTXW1NLnqAwDrJQMl84m3gwXz5pxzRejIaSK
 4qaw407oHRrz0xQw63I2JRr8ntjYvBJ/RoctCrZOfq7pWhO2/62TXERdNALMHDshVL
 nfrfTSOe+hb8wsr//gf17FYWC0JZqi9XKlhNmewEZBGnAZ5KfPSIyRYK18Ctfla/zF
 Jc9X/9pmCLumv/KFspKahZ21SrdF8xJPeH2ZxGhuNFdwnSW52turOcBPeASdMN22Xl
 bNHN5eSOBeOfw==
Received: by mail-ed1-f71.google.com with SMTP id
 4fb4d7f45d1cf-57caaaecc6fso394188a12.2
 for <grub-devel@gnu.org>; Wed, 12 Jun 2024 04:13:06 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1718190785; x=1718795585;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=D1OuioUSJJ9zzjgWjFU/17BeSkqgauKfC7gzsZczYDQ=;
 b=tx5qHFNY/CgG4KByWiO/nlFtmVXPKVs9HHzOBwCxif4GJuPgmUMS0P4N0nu2vJ5QIK
 Q3n5x+l3MmKiWhlYKHkmBbZEmKxX1Po0OHDf5An0mnvx7716brd+3kWpiiFtXtDxFZYF
 MEulMcidBLiFCuX4tTiatSGkFfWfhEIetW7nEpQMPQgmU7epuJroQ/rFDyBwIgx8ZtXm
 dI/H/nuyTqUac0FU0k51Oqr7+UUDF9CI2QOkWnw8oJrUZt5NXGoXIFf4QU+v/zQXkiXY
 kcllK2utjMcfnC/XaRm3m9TOnWbPEvNWptkN93kG/LFweswWySO+tyoJEOmUJ5FWogbq
 Jz9Q==
X-Gm-Message-State: AOJu0YxJANKxLl1GdmWaelC6Fp+XZq94F8L0szhpr8gCNgdvEVr+xamV
 4eLD2I57w3wMEhP/zmCndlpgfpwYKlRWC/6geLQ/I5iy1FlvystTYSXI/CCqbgjlc34zXhLl1TB
 yytvRQqdOqdZ8E9yp1unJAC0KCpRG04JY/Euw5xHgzYNAbT3UZO7rfB8YSqxouudNEm0Ums28
X-Received: by 2002:a17:907:9445:b0:a6e:f869:dfcd with SMTP id
 a640c23a62f3a-a6f47f52d65mr119893066b.6.1718190785250; 
 Wed, 12 Jun 2024 04:13:05 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IH10PPnHDknB2/j3aGDWqeoEdT6r+5vETxT2NJ55rDNsbq5hqn+dZ5n3GYZ3dp13jkTBLkhdA==
X-Received: by 2002:a17:907:9445:b0:a6e:f869:dfcd with SMTP id
 a640c23a62f3a-a6f47f52d65mr119892266b.6.1718190784838; 
 Wed, 12 Jun 2024 04:13:04 -0700 (PDT)
Received: from shodan.fritz.box
 (p200300eeaf23e70020261b4817626650.dip0.t-ipconnect.de.
 [2003:ee:af23:e700:2026:1b48:1762:6650])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-a6f188a5162sm436378266b.81.2024.06.12.04.13.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 12 Jun 2024 04:13:04 -0700 (PDT)
From: Tobias Heider <tobias.heider@canonical.com>
To: grub-devel@gnu.org
Cc: Tobias Heider <tobias.heider@canonical.com>
Subject: [PATCH 1/2] loader/efi/fdt: Add fdtdump command to access device tree
Date: Wed, 12 Jun 2024 13:12:28 +0200
Message-ID: <20240612111229.737034-1-tobias.heider@canonical.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=tobias.heider@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -45
X-Spam_score: -4.6
X-Spam_bar: ----
X-Spam_report: (-4.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.141,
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

VGhlIGZkdGR1bXAgY29tbWFuZCBhbGxvd3MgZHVtcGluZyBhcmJpdHJhcnkgZGV2aWNlIHRyZWUg
cHJvcGVydGllcwphbmQgc2F2aW5nIHRoZW0gdG8gYSB2YXJpYWJsZSBzaW1pbGFyIHRvIHRoZSBz
bWJpb3MgY29tbWFuZC4KClRoaXMgaXMgdXNlZnVsIGluIHNjcmlwdHMgd2hlcmUgZnVydGhlciBh
Y3Rpb25zIHN1Y2ggYXMgc2VsZWN0aW5nIGEKa2VybmVsIG9yIGxvYWRpbmcgYW5vdGhlciBkZXZp
Y2UgdHJlZSBkZXBlbmQgb24gdGhlIGNvbXBhdGlibGUgb3IKbW9kZWwgdmFsdWVzIG9mIHRoZSBk
ZXZpY2UgdHJlZSBwcm92aWRlZCBieSB0aGUgZmlybXdhcmUuCgpGb3Igbm93IG9ubHkgdGhlIHJv
b3QgbGV2ZWwgcHJvcGVydGllcyBvZiB0aGUgZHRiIGFyZSBleHBvc2VkLgoKU2lnbmVkLW9mZi1i
eTogVG9iaWFzIEhlaWRlciA8dG9iaWFzLmhlaWRlckBjYW5vbmljYWwuY29tPgotLS0KIGdydWIt
Y29yZS9sb2FkZXIvZWZpL2ZkdC5jIHwgNTEgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKy0KIDEgZmlsZSBjaGFuZ2VkLCA1MCBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0p
CgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvZmR0LmMgYi9ncnViLWNvcmUvbG9h
ZGVyL2VmaS9mZHQuYwppbmRleCA0Mzk5NjRiOWMuLjhmYTBiM2IwOSAxMDA2NDQKLS0tIGEvZ3J1
Yi1jb3JlL2xvYWRlci9lZmkvZmR0LmMKKysrIGIvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvZmR0LmMK
QEAgLTEsNiArMSw3IEBACiAvKgogICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2Fk
ZXIKICAqICBDb3B5cmlnaHQgKEMpIDIwMTMtMjAxNSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9u
LCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDI0ICAgICAgIENhbm9uaWNhbCwgTHRkLgogICoK
ICAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9v
ciBtb2RpZnkKICAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1Ymxp
YyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQpAQCAtMTgsMTUgKzE5LDE4IEBACiAKICNpbmNsdWRl
IDxncnViL2ZkdC5oPgogI2luY2x1ZGUgPGdydWIvbW0uaD4KKyNpbmNsdWRlIDxncnViL2Vudi5o
PgogI2luY2x1ZGUgPGdydWIvZXJyLmg+CiAjaW5jbHVkZSA8Z3J1Yi9kbC5oPgogI2luY2x1ZGUg
PGdydWIvY29tbWFuZC5oPgorI2luY2x1ZGUgPGdydWIvZXh0Y21kLmg+CiAjaW5jbHVkZSA8Z3J1
Yi9maWxlLmg+CiAjaW5jbHVkZSA8Z3J1Yi9lZmkvZWZpLmg+CiAjaW5jbHVkZSA8Z3J1Yi9lZmkv
ZmR0bG9hZC5oPgogI2luY2x1ZGUgPGdydWIvZWZpL21lbW9yeS5oPgogI2luY2x1ZGUgPGdydWIv
Y3B1L2VmaS9tZW1vcnkuaD4KIAorc3RhdGljIHZvaWQgKmZ3X2ZkdDsKIHN0YXRpYyB2b2lkICps
b2FkZWRfZmR0Owogc3RhdGljIHZvaWQgKmZkdDsKIApAQCAtMzYsNiArNDAsMTMgQEAgc3RhdGlj
IHZvaWQgKmZkdDsKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgc2l6ZW9mIChGRFRfQURE
Ul9DRUxMU19TVFJJTkcpICsgXAogICAgICAgICAgICAgICAgICAgICAgICAgICAgICBzaXplb2Yg
KEZEVF9TSVpFX0NFTExTX1NUUklORykpCiAKK3N0YXRpYyBjb25zdCBzdHJ1Y3QgZ3J1Yl9hcmdf
b3B0aW9uIG9wdGlvbnNfZmR0ZHVtcFtdID0geworICB7InByb3AiLAkncCcsIDAsIE5fKCJHZXQg
cHJvcGVydHkuIiksIE5fKCJwcm9wIiksIEFSR19UWVBFX1NUUklOR30sCisgIHsic2V0IiwgICAg
ICAgJ1wwJywgMCwgTl8oIlN0b3JlIHRoZSB2YWx1ZSBpbiB0aGUgZ2l2ZW4gdmFyaWFibGUgbmFt
ZS4iKSwKKyAgICAgICAgICAgICAgICAgICAgICAgICBOXygidmFyaWFibGUiKSwgQVJHX1RZUEVf
U1RSSU5HfSwKKyAgezAsIDAsIDAsIDAsIDAsIDB9Cit9OworCiB2b2lkICoKIGdydWJfZmR0X2xv
YWQgKGdydWJfc2l6ZV90IGFkZGl0aW9uYWxfc2l6ZSkKIHsKQEAgLTUxLDcgKzYyLDcgQEAgZ3J1
Yl9mZHRfbG9hZCAoZ3J1Yl9zaXplX3QgYWRkaXRpb25hbF9zaXplKQogICBpZiAobG9hZGVkX2Zk
dCkKICAgICByYXdfZmR0ID0gbG9hZGVkX2ZkdDsKICAgZWxzZQotICAgIHJhd19mZHQgPSBncnVi
X2VmaV9nZXRfZmlybXdhcmVfZmR0KCk7CisgICAgcmF3X2ZkdCA9IGZ3X2ZkdDsKIAogICBpZiAo
cmF3X2ZkdCkKICAgICAgIHNpemUgPSBncnViX2ZkdF9nZXRfdG90YWxzaXplIChyYXdfZmR0KTsK
QEAgLTE2NywxMCArMTc4LDQ3IEBAIG91dDoKICAgcmV0dXJuIGdydWJfZXJybm87CiB9CiAKK3N0
YXRpYyBncnViX2Vycl90CitncnViX2NtZF9mZHRkdW1wIChncnViX2V4dGNtZF9jb250ZXh0X3Qg
Y3R4dCwKKyAgICAgICAgICAgICAgICAgaW50IGFyZ2MgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkp
LAorICAgICAgICAgICAgICAgICBjaGFyICoqYXJndiBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSkp
Cit7CisgIHN0cnVjdCBncnViX2FyZ19saXN0ICpzdGF0ZSA9IGN0eHQtPnN0YXRlOworICBjb25z
dCBjaGFyICp2YWx1ZSA9IE5VTEw7CisKKyAgaWYgKGZ3X2ZkdCA9PSBOVUxMKQorICAgICAgcmV0
dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0lPLAorICAgICAgICAgICAgICAgICAgICAgICAgIE5f
KCJObyBkZXZpY2UgdHJlZSBmb3VuZCIpKTsKKworICBpZiAoc3RhdGVbMF0uc2V0KQorICAgIHsK
KyAgICAgIHZhbHVlID0gZ3J1Yl9mZHRfZ2V0X3Byb3AoZndfZmR0LCAwLCBzdGF0ZVswXS5hcmcs
IE5VTEwpOworICAgIH0KKworICBpZiAodmFsdWUgPT0gTlVMTCkKKyAgICByZXR1cm4gZ3J1Yl9l
cnJvciAoR1JVQl9FUlJfT1VUX09GX1JBTkdFLAorICAgICAgICAgICAgICAgICAgICAgICBOXygi
ZmFpbGVkIHRvIHJldHJpZXZlIHRoZSBwcm9wIGZpZWxkIikpOworCisgIGlmIChzdGF0ZVsxXS5z
ZXQpCisgICAgZ3J1Yl9lbnZfc2V0IChzdGF0ZVsxXS5hcmcsIHZhbHVlKTsKKyAgZWxzZQorICAg
IGdydWJfcHJpbnRmICgiJXNcbiIsIHZhbHVlKTsKKworICByZXR1cm4gR1JVQl9FUlJfTk9ORTsK
K30KKwogc3RhdGljIGdydWJfY29tbWFuZF90IGNtZF9kZXZpY2V0cmVlOworc3RhdGljIGdydWJf
ZXh0Y21kX3QgY21kX2ZkdGR1bXA7CiAKIEdSVUJfTU9EX0lOSVQgKGZkdCkKIHsKKyAgZndfZmR0
ID0gZ3J1Yl9lZmlfZ2V0X2Zpcm13YXJlX2ZkdCgpOworCisgIGNtZF9mZHRkdW1wID0KKyAgICBn
cnViX3JlZ2lzdGVyX2V4dGNtZCAoImZkdGR1bXAiLCBncnViX2NtZF9mZHRkdW1wLCAwLAorICAg
ICAgICAgICAgICAgICAgICAgICAgICBOXygiWy1wXSBbLS1zZXQgdmFyaWFibGVdIiksCisgICAg
ICAgICAgICAgICAgICAgICAgICAgIE5fKCJSZXRyaWV2ZSBkZXZpY2UgdHJlZSBpbmZvcm1hdGlv
bi4iKSwKKyAgICAgICAgICAgICAgICAgICAgICAgICAgb3B0aW9uc19mZHRkdW1wKTsKICAgY21k
X2RldmljZXRyZWUgPQogICAgIGdydWJfcmVnaXN0ZXJfY29tbWFuZF9sb2NrZG93biAoImRldmlj
ZXRyZWUiLCBncnViX2NtZF9kZXZpY2V0cmVlLCAwLAogCQkJCSAgICBOXygiTG9hZCBEVEIgZmls
ZS4iKSk7CkBAIC0xNzksNCArMjI3LDUgQEAgR1JVQl9NT0RfSU5JVCAoZmR0KQogR1JVQl9NT0Rf
RklOSSAoZmR0KQogewogICBncnViX3VucmVnaXN0ZXJfY29tbWFuZCAoY21kX2RldmljZXRyZWUp
OworICBncnViX3VucmVnaXN0ZXJfZXh0Y21kIChjbWRfZmR0ZHVtcCk7CiB9Ci0tIAoyLjQzLjAK
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
