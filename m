Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9D590C83F17
	for <grub-devel@archiver.kernel.org>; Fri, 18 Jul 2025 08:40:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ucgch-00075x-FM; Fri, 18 Jul 2025 04:39:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1ucgcS-0006lR-VK
 for grub-devel@gnu.org; Fri, 18 Jul 2025 04:39:05 -0400
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1ucgcQ-0000t6-D6
 for grub-devel@gnu.org; Fri, 18 Jul 2025 04:39:04 -0400
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-3a531fcaa05so795978f8f.3
 for <grub-devel@gnu.org>; Fri, 18 Jul 2025 01:39:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1752827941; x=1753432741; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to; bh=h5TYcloSBxaEx1xms4r3blZGAY8jM/WCLoBuVWmh5vc=;
 b=VScOeyP71/mesiJtvW4kaMPGE6WWzwFQVRPnQEN1ge8QJwEm0mfDZLAlodpTlkhKY/
 tW+2jmoaZbsASxT4qFmXU1IHD1tiC6FFmhoNcQFLUgRbIEAYIeUXBsq4V0t1OfXjW3zr
 XqBlzK/Zd4OkG7zh3oPL6i7Yy2QG8WLX84Qoixibg77+fmTDF9AFZGXOnofgFYyFe1yL
 t6O1y/tcFq/kJ83K9DN+5rhNVhw1DcUOWyWoQCPuIMeiCV2ImCI2gh2pzojqgzImK2qx
 zqRBMGH+ZDnOPb8L5ACOs/F1gU08hLe67y2KWRSmM8qvB7u/UXnBZBZJqY9ivD1+3khB
 J50w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1752827941; x=1753432741;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=h5TYcloSBxaEx1xms4r3blZGAY8jM/WCLoBuVWmh5vc=;
 b=lI6mkg9Q5G1zr8KW7cIJwY6qU0QHtjeWfuj/8Qb9EAnpqTO7G8GX/41Z6tzX+Tin8X
 IWpuhGnTPGecX3rbsmxO0AymPifGr2nClRHy6B5ymMB2ah2DjbXL7rn34758CwpGrhWk
 l9MaeYg5dPSrpy09ZmiHUvf0QoUWokZNVNHxWWakODKWLYz0FNQrBAKgdiW4EvfjBrt3
 VrowcqoIRuHnmcOFi61HPtDfozM38f1iAnRU9hsB82RNT5/Y6gTUUFnLViIW+dSBCqNl
 z9P/njBe2LvytvqeFbI7CP05DVePfgFzcWOfQM0dktPe4caLQhQnqeym1jQS/RtEHC9E
 nrdQ==
X-Gm-Message-State: AOJu0YwuECKOTOjoCSCkxL3DU5aFRVUyge20y0+trRi53ZYD/c+hJTfp
 lCoAE5NJv/ynL/uJUj/V0myEelD8Z97hiKnbCvxfkyQJwuFer5DgMD5hjd7hOv8ix1+oH702Pgd
 /RLYj
X-Gm-Gg: ASbGncu3r/lcG0AWKlNRroBrROK5gc9ONWZZp947+0+c9LUMEBRNiKkutJOWNmn0cBl
 h9fzPMng/PhnLVLHFMdpzwgZRzjlTl7Jyx9ewbnA9rPnjh0GaT+so1a5Irnl9AfKcoMcGsElzKD
 h8V+t73pNdbAw+EEMIaCOLb6E+Y7ZhYL9w5fPVOPGQN05TB9cHBXJZrFZhWLp6KKje57mdedDJE
 n9qPM8lxuV9CKKB5EP0nVmYYfJuPWcpoN2fTamFzyNioqecqW4h8d240BDWNBAQI+uwEJuw4LBJ
 8dVxD+Y1EfvzC6oZP1HXF+u5Yzee7r4S4bRDaOckZlfg8Us/R/5COKGSI5r/7WsKC9lF01ehvBL
 KAHa7A2Jp6cmEV61ITeIxM957xyt+zn8Xd+EfI30To/lH0cqpGw==
X-Google-Smtp-Source: AGHT+IHQ9BVg98gg+MYbe7Oq9bMxqhExIp342I5M7VHFAV///0d6NJJYRdFeXFlWmTWTa5jIrVV2lg==
X-Received: by 2002:a05:6000:2892:b0:3b3:bd27:f2b0 with SMTP id
 ffacd0b85a97d-3b60e51b916mr7508950f8f.43.1752827940700; 
 Fri, 18 Jul 2025 01:39:00 -0700 (PDT)
Received: from localhost (111-240-134-99.dynamic-ip.hinet.net.
 [111.240.134.99]) by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-23e3b5e2e5csm8712855ad.14.2025.07.18.01.38.59
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Jul 2025 01:39:00 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [RFC PATCH 6/6] libgcrypt-grub: fix missing-prototypes error in
 sha256-intel-shaext.c
Date: Fri, 18 Jul 2025 16:38:41 +0800
Message-ID: <20250718083841.9275-7-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250718083841.9275-1-glin@suse.com>
References: <20250718083841.9275-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::430;
 envelope-from=glin@suse.com; helo=mail-wr1-x430.google.com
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
Cc: Gary Lin <glin@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

U2lnbmVkLW9mZi1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+Ci0tLQogLi4uLzExX2ZpeF9i
dWlsZF9zaGFleHQucGF0Y2ggICAgICAgICAgICAgICAgIHwgMzAgKysrKysrKysrKysrKysrKysr
KwogMSBmaWxlIGNoYW5nZWQsIDMwIGluc2VydGlvbnMoKykKIGNyZWF0ZSBtb2RlIDEwMDY0NCBn
cnViLWNvcmUvbGliL2xpYmdjcnlwdC1wYXRjaGVzLzExX2ZpeF9idWlsZF9zaGFleHQucGF0Y2gK
CmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC1wYXRjaGVzLzExX2ZpeF9idWls
ZF9zaGFleHQucGF0Y2ggYi9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC1wYXRjaGVzLzExX2ZpeF9i
dWlsZF9zaGFleHQucGF0Y2gKbmV3IGZpbGUgbW9kZSAxMDA2NDQKaW5kZXggMDAwMDAwMDAwLi5j
MzA3ZmQwZGQKLS0tIC9kZXYvbnVsbAorKysgYi9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC1wYXRj
aGVzLzExX2ZpeF9idWlsZF9zaGFleHQucGF0Y2gKQEAgLTAsMCArMSwzMCBAQAorRnJvbSBmMDQx
OTFjNTkyMTc1OWRmODYxYWUxZDQ4YWVlYjI3MzM0MjZhOTE2IE1vbiBTZXAgMTcgMDA6MDA6MDAg
MjAwMQorRnJvbTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+CitEYXRlOiBGcmksIDE4IEp1bCAy
MDI1IDE1OjM0OjIxICswODAwCitTdWJqZWN0OiBbUEFUQ0ggMi8yXSBsaWJnY3J5cHQtZ3J1Yjog
Zml4IG1pc3NpbmctcHJvdG90eXBlcyBlcnJvciBpbgorIHNoYTI1Ni1pbnRlbC1zaGFleHQuYwor
CitTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KKy0tLQorIGdydWItY29y
ZS9saWIvbGliZ2NyeXB0LWdydWIvY2lwaGVyL3NoYTI1Ni1pbnRlbC1zaGFleHQuYyB8IDUgKysr
KysKKyAxIGZpbGUgY2hhbmdlZCwgNSBpbnNlcnRpb25zKCspCisKK2RpZmYgLS1naXQgYS9ncnVi
LWNvcmUvbGliL2xpYmdjcnlwdC1ncnViL2NpcGhlci9zaGEyNTYtaW50ZWwtc2hhZXh0LmMgYi9n
cnViLWNvcmUvbGliL2xpYmdjcnlwdC1ncnViL2NpcGhlci9zaGEyNTYtaW50ZWwtc2hhZXh0LmMK
K2luZGV4IDQ4YzA5ZWVmZS4uN2VjNDlmMDVlIDEwMDY0NAorLS0tIGEvZ3J1Yi1jb3JlL2xpYi9s
aWJnY3J5cHQtZ3J1Yi9jaXBoZXIvc2hhMjU2LWludGVsLXNoYWV4dC5jCisrKysgYi9ncnViLWNv
cmUvbGliL2xpYmdjcnlwdC1ncnViL2NpcGhlci9zaGEyNTYtaW50ZWwtc2hhZXh0LmMKK0BAIC05
NSw2ICs5NSwxMSBAQCB0eXBlZGVmIHN0cnVjdCB1MTI4X3MKKyAgIHUzMiBhLCBiLCBjLCBkOwor
IH0gdTEyOF90OworIAorKworK3Vuc2lnbmVkIGludCBBU01fRlVOQ19BVFRSCisrX2djcnlfc2hh
MjU2X3RyYW5zZm9ybV9pbnRlbF9zaGFleHQodTMyIHN0YXRlWzhdLCBjb25zdCB1bnNpZ25lZCBj
aGFyICpkYXRhLAorKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHNpemVfdCBu
Ymxrcyk7CisrCisgLyoKKyAgKiBUcmFuc2Zvcm0gbmJsa3MqNjQgYnl0ZXMgKG5ibGtzKjE2IDMy
LWJpdCB3b3JkcykgYXQgREFUQS4KKyAgKi8KKy0tIAorMi40My4wCisKLS0gCjIuNDMuMAoKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
