Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BFC83C83F1B
	for <grub-devel@archiver.kernel.org>; Mon, 14 Jul 2025 08:28:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ubEV1-0001Un-BK; Mon, 14 Jul 2025 04:25:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1ubEFK-0000Al-4I
 for grub-devel@gnu.org; Mon, 14 Jul 2025 04:09:10 -0400
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1ubEFI-0003ZI-4j
 for grub-devel@gnu.org; Mon, 14 Jul 2025 04:09:09 -0400
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-3a4f72cba73so3225356f8f.1
 for <grub-devel@gnu.org>; Mon, 14 Jul 2025 01:09:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloud.com; s=cloud; t=1752480545; x=1753085345; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=qNHPBMd7voH5y1sHibav1RBS1OxCaZfxkjEeiyYt7Oo=;
 b=WCA2gKOixNtx9S0w5u2BaqZgF/eRVTsJNWP+xsb8vnX5Xn/ECiG/dER0fKl8Yr5tuU
 krSHQK2y34ugFhoh5l5IaEwsoD+AAgIvkOuIFBGJJhsQXwJph8pQy43WpQa8GHmzXdJn
 HOs7LRl1JEXOF9TEtXEIMFE9Br4AT/YKGzYRs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1752480545; x=1753085345;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=qNHPBMd7voH5y1sHibav1RBS1OxCaZfxkjEeiyYt7Oo=;
 b=Xf+ZzvKTzpiQugQC75MMAp06N2IfdT0vuaA72+SnKiFNZXAPRlFhAfejn2Dcp5EJnL
 0RiLN96bRVjAD54BsGaoIiacWVa1487FMBWkAyD9x9uFvFjxkvzwdbbXxRc5PoQ7bqwf
 +qYTiXQTWpHY2YvtWHwzcktxIY39KCGmls5hL0QMYtOmSl0oKbLuYYm4jPRFo+mLQ106
 sxctuRtP+OIpYXs2pwNcBXXYURhmZohWgsf4Zex4ZRkcjpAFjHkErnsVsYDU31etwR+4
 nypHn7LFejsw0P5pBSvkPzj3epXuSxTGuX35fLXATwxExCCm4RsRNNR3ilG8zVNPSQ+w
 gKYA==
X-Gm-Message-State: AOJu0YwfGMHDXZ9NtTPivIOfPmlJy7Uj5maoMLWRrXJXULNWshzNAoDs
 1N/Ul16p2m7TBHAGokWTPOfAohlLYUQIdFU45qx1ySWah+q6j8PQcgzrIYDP1xHiqNdbn7OIBhL
 a3iux
X-Gm-Gg: ASbGncs3xeOJ/Zg03Y+Me4t8L6byTP8DVpHzJ9IV+oJ5H6ytYLzrRkG1V0gHN9aA6mU
 spV0xONnrRnYf8iHUyC/0Cglp84oyn64hWCrKuixOiYW/JYemTagqJ5679dFFnp2xq6OP9qdm7c
 9BwDyJjajgV0QuWPAp/fllsbthgU6ZWWE+0SzmMwGIjpdGRRM6rY+/FpPHdrZB/mk68ClcZhlXH
 vpLr+K2ttGXeXMRd7tEt8GWKpt+QWrs3O2kkw9SrNa+KjdrnO5MrjSCdwaFc5Pw1xpjNMa4poyp
 ijaHmNyVWwcMKqARPgea1L4/kPY6okskMJF8EbQHjuC1jOgyngjKtt3uJp27udzwvL6Lov7DDND
 6dE5i7wALOr3Gysma2GAc4v60bFFnWLk/5stzsucelACmxd0ghk4Hi2ZrEgEudFxyE1xxn4eGhA
 Zk
X-Google-Smtp-Source: AGHT+IHBz3xpwssqTey3Pk1ISiV9oIHTEPesITClSrf97CFUUkox2IkQjjWcxsopOYs101LnNhRhtA==
X-Received: by 2002:a5d:5c12:0:b0:3a3:7117:1bba with SMTP id
 ffacd0b85a97d-3b5f1e9384bmr10370980f8f.24.1752480545492; 
 Mon, 14 Jul 2025 01:09:05 -0700 (PDT)
Received: from localhost.localdomain (146.225.6.51.dyn.plus.net.
 [51.6.225.146]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-3b5e8e0dc3esm11574704f8f.47.2025.07.14.01.09.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Jul 2025 01:09:05 -0700 (PDT)
To: grub-devel@gnu.org
Subject: [PATCH v3] loader/efi/linux: Return correct size from LoadFile
Date: Mon, 14 Jul 2025 09:08:48 +0100
Message-ID: <20250714080859.621875-1-frediano.ziglio@cloud.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42e;
 envelope-from=frediano.ziglio@cloud.com; helo=mail-wr1-x42e.google.com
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
From: Frediano Ziglio via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Frediano Ziglio <frediano.ziglio@cloud.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbSBVRUZJIHNwZWNpZmljYXRpb25zIDIuMTAsIHNlY3Rpb24gMTMuMi4yLAoiRUZJX0xPQURf
RklMRTJfUFJPVE9DT0wuTG9hZEZpbGUiIChzZWUKaHR0cHM6Ly91ZWZpLm9yZy9zcGVjcy9VRUZJ
LzIuMTAvMTNfUHJvdG9jb2xzX01lZGlhX0FjY2Vzcy5odG1sKSwKZm9yIEJ1ZmZlclNpemU6Cgog
ICAgT24gaW5wdXQgdGhlIHNpemUgb2YgQnVmZmVyIGluIGJ5dGVzLiBPbiBvdXRwdXQgd2l0aCBh
IHJldHVybiBjb2RlCiAgICBvZiBFRklfU1VDQ0VTUywgdGhlIGFtb3VudCBvZiBkYXRhIHRyYW5z
ZmVycmVkIHRvIEJ1ZmZlci4gT24gb3V0cHV0CiAgICB3aXRoIGEgcmV0dXJuIGNvZGUgb2YgRUZJ
X0JVRkZFUl9UT09fU01BTEwsIHRoZSBzaXplIG9mIEJ1ZmZlcgogICAgcmVxdWlyZWQgdG8gcmV0
cmlldmUgdGhlIHJlcXVlc3RlZCBmaWxlLgoKc28gc2V0ICpidWZmZXJfc2l6ZSBjb3JyZWN0bHku
CgpTaWduZWQtb2ZmLWJ5OiBGcmVkaWFubyBaaWdsaW8gPGZyZWRpYW5vLnppZ2xpb0BjbG91ZC5j
b20+Ci0tLQpDaGFuZ2VzIHNpbmNlIHYxOgotIGltcHJvdmVkIGNvbW1pdCBtZXNzYWdlCgpDaGFu
Z2VzIHNpbmNlIHYyOgotIHJldHVybiBzaXplIG9ubHkgZm9yIEVGSV9TVUNDRVNTLgotLS0KIGdy
dWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMgfCAyICsrCiAxIGZpbGUgY2hhbmdlZCwgMiBpbnNl
cnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvbGludXguYyBiL2dy
dWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMKaW5kZXggMzZkZWEyOTMxLi4zMzQxNTY3NGMgMTAw
NjQ0Ci0tLSBhL2dydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMKKysrIGIvZ3J1Yi1jb3JlL2xv
YWRlci9lZmkvbGludXguYwpAQCAtMzY1LDYgKzM2NSw4IEBAIGdydWJfZWZpX2luaXRyZF9sb2Fk
X2ZpbGUyIChncnViX2VmaV9sb2FkX2ZpbGUyX3QgKnRoaXMsCiAKICAgaWYgKGdydWJfaW5pdHJk
X2xvYWQgKCZpbml0cmRfY3R4LCBidWZmZXIpKQogICAgIHN0YXR1cyA9IEdSVUJfRUZJX0RFVklD
RV9FUlJPUjsKKyAgaWYgKHN0YXR1cyA9PSBHUlVCX0VGSV9TVUNDRVNTKQorICAgICpidWZmZXJf
c2l6ZSA9IGluaXRyZF9zaXplOwogCiAgIGdydWJfaW5pdHJkX2Nsb3NlICgmaW5pdHJkX2N0eCk7
CiAgIHJldHVybiBzdGF0dXM7Ci0tIAoyLjQzLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
