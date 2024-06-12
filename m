Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BD174C27C53
	for <grub-devel@archiver.kernel.org>; Wed, 12 Jun 2024 15:11:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sHPcy-0001zO-Mt; Wed, 12 Jun 2024 11:11:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sHPcx-0001zG-UB
 for grub-devel@gnu.org; Wed, 12 Jun 2024 11:11:07 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sHPct-0008BZ-PY
 for grub-devel@gnu.org; Wed, 12 Jun 2024 11:11:07 -0400
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id DDA5E40C83
 for <grub-devel@gnu.org>; Wed, 12 Jun 2024 15:10:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1718205059;
 bh=chlfFXLPFV6UxYwy5+uAnN4n4g0c/ZjnqGsnezTceXU=;
 h=From:To:Cc:Subject:Date:Message-Id:MIME-Version;
 b=IL56+FO+SZ2pmkl/gTfeKIJSQm7fqjbbMsG9Jf8HUTv6obhXyqI/babgNgn+6R49R
 541yiTwNX8hWzZ7wxRaw61vu+OdLEjZXWAx39qPDLssFEQ6FTPY5PrHHZzAn5YIEzO
 w0ixZ4jt65BRS0Mi/hyXmgwJV3N/thDK1SI/eWyfsjqIS53UVvkfPDZ0pTT7wluL3V
 jV6p2eG9cmj0lsgyXebVUFuNYQq5+0IO2Y4D7/96EGcqj5AxhJkIQbKGEb1HncJAtr
 BwxovL7mTwKl5LMFlRA4sh6eDrQ2b82GXrB4MU+scsR0Zwp0Lw6kfKA1xETjGhd5zQ
 F6T8ljQe+yKDA==
Received: by mail-wm1-f71.google.com with SMTP id
 5b1f17b1804b1-4217104c425so33613415e9.0
 for <grub-devel@gnu.org>; Wed, 12 Jun 2024 08:10:59 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1718205059; x=1718809859;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=chlfFXLPFV6UxYwy5+uAnN4n4g0c/ZjnqGsnezTceXU=;
 b=TcUyu84gUjVOhsWZsGyxMh1LjcUGuc329VH66ie2DPatKEw1xJXMrEWMH+ynIZGb4R
 O2whL0h1S3ICUjiPZRJ2eN5nLMGkIM9SfOlMQCLjy0npQavmOe/JwseHzTTvYYB72Lj9
 QC3H42qFLKyo4p0VGV2eV6aDMJY+Pe/rJGDzw3o6FCK1V7G3gi7EJiJ7uU5COY7rvSG9
 KFXpgOs7AqxOQ/S3+5/FGvTBs1trxvUK/InLJGKleDFd7L2SSqmmryrZAZWhSMr78ZS9
 W2CgAy6/lUbn66CvqaI2qg2ZcPxoHZUbgWVgFaFGzdA6zDXY+3naGGMQLwz0iI9MyOKU
 Pq0Q==
X-Gm-Message-State: AOJu0Yz75Li+h55nnpphxThdv9x9ytuOddoY3oGd+b5BAlltsMM18UK3
 rORV/F97zP2YU0v+B1eEFikXPNKSQwSnavM0p53GkIVrRg/E4gWeAWdsCT2m/UyySBpBjSv5a1g
 Y+wFzYxaFbICrRpjPnYaVUVeC/EaNSczgaWqcpTH5Q1vFbfN5bP1J+sZ3GPrpUeAY91f9GA6s
X-Received: by 2002:a05:600c:c11:b0:421:8e64:5f36 with SMTP id
 5b1f17b1804b1-422863ae0damr17851815e9.14.1718205059587; 
 Wed, 12 Jun 2024 08:10:59 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IHEzXH5cOztBQ32J0VrzjV3AYPIWa0xIhHp2jn+yMasNWb80ppLWdzoYyhwL+x57I5D5Exp7w==
X-Received: by 2002:a05:600c:c11:b0:421:8e64:5f36 with SMTP id
 5b1f17b1804b1-422863ae0damr17851625e9.14.1718205059242; 
 Wed, 12 Jun 2024 08:10:59 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-35f2024b1c8sm9779567f8f.39.2024.06.12.08.10.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 12 Jun 2024 08:10:58 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH 1/3] kern/efi/mm: Change grub_efi_mm_add_regions() to keep
 track of map allocation size
Date: Wed, 12 Jun 2024 16:10:49 +0100
Message-Id: <20240612151051.1897689-1-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -45
X-Spam_score: -4.6
X-Spam_bar: ----
X-Spam_report: (-4.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.143,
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

SWYgdGhlIG1hcCB3YXMgdG9vIGJpZyBmb3IgdGhlIGluaXRpYWwgYWxsb2NhdGlvbiwgaXQgd2Fz
IGZyZWVkIGFuZCByZXBsYWNlZAp3aXRoIGEgYmlnZ2VyIG9uZSwgYnV0IHRoZSBmcmVlIGNhbGwg
c3RpbGwgdXNlZCB0aGUgaGFyZC1jb2RlZCBzaXplLgoKU2VlbXMgbGlrZSB0aGlzIHdhc24ndCBo
aXQgZm9yIGEgbG9uZyB0aW1lLCBiZWNhdXNlIG1vc3QgZmlybXdhcmUgbWFwcwpmaXQgaW50byAx
MksuCgpUaGlzIGJ1ZyB3YXMgdHJpZ2VycmVkIG9uIFByb2plY3QgTXUgZmlybXdhcmUgd2l0aCBh
IGJpZyBtZW1vcnkgbWFwLCBhbmQKcmVzdWx0cyBpbiB0aGUgaGVhcCBnZXR0aW5nIHRyYXNoZWQg
YW5kIHRoZSBmaXJtd2FyZSBBU1NFUlRJTkcgb24KY29ycnVwdGVkIGhlYXAgZ3VhcmQgdmFsdWVz
IHdoZW4gR1JVQiBleGl0cy4KClNpZ25lZC1vZmYtYnk6IE1hdGUgS3VrcmkgPG1hdGUua3VrcmlA
Y2Fub25pY2FsLmNvbT4KLS0tCiBncnViLWNvcmUva2Vybi9lZmkvbW0uYyB8IDE0ICsrKysrKyst
LS0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgNyBpbnNlcnRpb25zKCspLCA3IGRlbGV0aW9ucygtKQoK
ZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL2VmaS9tbS5jIGIvZ3J1Yi1jb3JlL2tlcm4vZWZp
L21tLmMKaW5kZXggNmE2ZmJhODkxLi40ZmVjMTg4YWUgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9r
ZXJuL2VmaS9tbS5jCisrKyBiL2dydWItY29yZS9rZXJuL2VmaS9tbS5jCkBAIC01NzQsMTMgKzU3
NCwxNSBAQCBncnViX2VmaV9tbV9hZGRfcmVnaW9ucyAoZ3J1Yl9zaXplX3QgcmVxdWlyZWRfYnl0
ZXMsIHVuc2lnbmVkIGludCBmbGFncykKICAgZ3J1Yl9lZmlfbWVtb3J5X2Rlc2NyaXB0b3JfdCAq
bWVtb3J5X21hcF9lbmQ7CiAgIGdydWJfZWZpX21lbW9yeV9kZXNjcmlwdG9yX3QgKmZpbHRlcmVk
X21lbW9yeV9tYXA7CiAgIGdydWJfZWZpX21lbW9yeV9kZXNjcmlwdG9yX3QgKmZpbHRlcmVkX21l
bW9yeV9tYXBfZW5kOworICBncnViX2VmaV91aW50bl90IGFsbG9jX3NpemU7CiAgIGdydWJfZWZp
X3VpbnRuX3QgbWFwX3NpemU7CiAgIGdydWJfZWZpX3VpbnRuX3QgZGVzY19zaXplOwogICBncnVi
X2Vycl90IGVycjsKICAgaW50IG1tX3N0YXR1czsKIAogICAvKiBQcmVwYXJlIGEgbWVtb3J5IHJl
Z2lvbiB0byBzdG9yZSB0d28gbWVtb3J5IG1hcHMuICAqLwotICBtZW1vcnlfbWFwID0gZ3J1Yl9l
ZmlfYWxsb2NhdGVfYW55X3BhZ2VzICgyICogQllURVNfVE9fUEFHRVMgKE1FTU9SWV9NQVBfU0la
RSkpOworICBhbGxvY19zaXplID0gMiAqIEJZVEVTX1RPX1BBR0VTIChNRU1PUllfTUFQX1NJWkUp
OworICBtZW1vcnlfbWFwID0gZ3J1Yl9lZmlfYWxsb2NhdGVfYW55X3BhZ2VzIChhbGxvY19zaXpl
KTsKICAgaWYgKCEgbWVtb3J5X21hcCkKICAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJf
T1VUX09GX01FTU9SWSwgImNhbm5vdCBhbGxvY2F0ZSBtZW1vcnkgZm9yIG1lbW9yeSBtYXAiKTsK
IApAQCAtNTkxLDE0ICs1OTMsMTMgQEAgZ3J1Yl9lZmlfbW1fYWRkX3JlZ2lvbnMgKGdydWJfc2l6
ZV90IHJlcXVpcmVkX2J5dGVzLCB1bnNpZ25lZCBpbnQgZmxhZ3MpCiAKICAgaWYgKG1tX3N0YXR1
cyA9PSAwKQogICAgIHsKLSAgICAgIGdydWJfZWZpX2ZyZWVfcGFnZXMKLQkoKGdydWJfZWZpX3Bo
eXNpY2FsX2FkZHJlc3NfdCkgKChncnViX2FkZHJfdCkgbWVtb3J5X21hcCksCi0JIDIgKiBCWVRF
U19UT19QQUdFUyAoTUVNT1JZX01BUF9TSVpFKSk7CisgICAgICBncnViX2VmaV9mcmVlX3BhZ2Vz
ICgoZ3J1Yl9lZmlfcGh5c2ljYWxfYWRkcmVzc190KSAoZ3J1Yl9hZGRyX3QpIG1lbW9yeV9tYXAs
IGFsbG9jX3NpemUpOwogCiAgICAgICAvKiBGcmVlaW5nL2FsbG9jYXRpbmcgb3BlcmF0aW9ucyBt
YXkgaW5jcmVhc2UgbWVtb3J5IG1hcCBzaXplLiAgKi8KICAgICAgIG1hcF9zaXplICs9IGRlc2Nf
c2l6ZSAqIDMyOwogCi0gICAgICBtZW1vcnlfbWFwID0gZ3J1Yl9lZmlfYWxsb2NhdGVfYW55X3Bh
Z2VzICgyICogQllURVNfVE9fUEFHRVMgKG1hcF9zaXplKSk7CisgICAgICBhbGxvY19zaXplID0g
MiAqIEJZVEVTX1RPX1BBR0VTIChtYXBfc2l6ZSk7CisgICAgICBtZW1vcnlfbWFwID0gZ3J1Yl9l
ZmlfYWxsb2NhdGVfYW55X3BhZ2VzIChhbGxvY19zaXplKTsKICAgICAgIGlmICghIG1lbW9yeV9t
YXApCiAJcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX09VVF9PRl9NRU1PUlksICJjYW5ub3Qg
YWxsb2NhdGUgbWVtb3J5IGZvciBuZXcgbWVtb3J5IG1hcCIpOwogCkBAIC02NDIsOCArNjQzLDcg
QEAgZ3J1Yl9lZmlfbW1fYWRkX3JlZ2lvbnMgKGdydWJfc2l6ZV90IHJlcXVpcmVkX2J5dGVzLCB1
bnNpZ25lZCBpbnQgZmxhZ3MpCiAjZW5kaWYKIAogICAvKiBSZWxlYXNlIHRoZSBtZW1vcnkgbWFw
cy4gICovCi0gIGdydWJfZWZpX2ZyZWVfcGFnZXMgKChncnViX2FkZHJfdCkgbWVtb3J5X21hcCwK
LQkJICAgICAgIDIgKiBCWVRFU19UT19QQUdFUyAoTUVNT1JZX01BUF9TSVpFKSk7CisgIGdydWJf
ZWZpX2ZyZWVfcGFnZXMgKChncnViX2VmaV9waHlzaWNhbF9hZGRyZXNzX3QpIChncnViX2FkZHJf
dCkgbWVtb3J5X21hcCwgYWxsb2Nfc2l6ZSk7CiAKICAgcmV0dXJuIEdSVUJfRVJSX05PTkU7CiB9
Ci0tIAoyLjM5LjIKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
