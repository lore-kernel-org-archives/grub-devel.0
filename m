Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A8558E77188
	for <grub-devel@archiver.kernel.org>; Sat,  4 Jan 2025 20:13:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tUAVp-0007J9-Fn; Sat, 04 Jan 2025 15:12:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1tUAVo-0007J0-En
 for grub-devel@gnu.org; Sat, 04 Jan 2025 15:12:44 -0500
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1tUAVn-00055y-4G
 for grub-devel@gnu.org; Sat, 04 Jan 2025 15:12:44 -0500
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-385dece873cso4906970f8f.0
 for <grub-devel@gnu.org>; Sat, 04 Jan 2025 12:12:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1736021560; x=1736626360; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=npp/rq24VywnKaLZCe5NfQF5QnBQHW+YSNB2N7zj4Ko=;
 b=m/7ar9AD76zxHQ7DULspyTTOLiTcdpicqldkr8lwDSU/YpvOlWjAUZzVSCvBORm/7A
 eCKxnAmi+uaaEeaRSDKHQbb/LvllKMKHus/pNbrtkOrsAn3o+aMUA/1UxoO7B6/4ry4c
 PZUvqT5Ghx+rl465vXU5hCbjuR6SYLUrw51SCvNGD9BLC9oKzIaVWeO0j+rchw3pvRZn
 w1ASNsYPR2FX3hj9Y/uzHK7w7P95GLuAsjFkB4ai4VKRcPwc3toZXIBzsVgdsPnPT4qT
 HI2WkUHAKsNMyjpBADlv32A/yN3vYjm2spRZ4qUfFAn4mCzNerltWMCsC1eABtUIWDVS
 8F1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1736021560; x=1736626360;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=npp/rq24VywnKaLZCe5NfQF5QnBQHW+YSNB2N7zj4Ko=;
 b=L7u1K+o5DhfVwxU/ZDxDzPRDvlmHB3yK2kMyGx5yyRREQnn6vvREZgutXmly/YdYAX
 kn4tZLSCqHtj1zCMEYL47hvnsmqKMASK/H98QqGmrd2NdDW6RWN9tJc7we5kWtTJ57zW
 njBSLMetXpyPHFTR/0xjlDidnq6JCELXT1upWVy7B0mzrh4ysRWB/0qe4w2EX95dMqiT
 4nC45wUdiLTWW1AJ0xv+M/ffU40MOd3QcJhrorZdAsmYOKB11Kxkj61cJ3QLOgDl2i1E
 wwGs15iHFyF78RMeNkkQEjnZ61VK2ohbDnzUScEq2tDUiOpFN/vX0+qu+COJSajEcn6F
 aWiQ==
X-Forwarded-Encrypted: i=1;
 AJvYcCWgy4i1l5pHW/1y/SO4qkrXvopft8HQOPqpobP7/mbxs01kpIzexz/92FSDE45Eemh8MvfOrh5JRi/a@gnu.org
X-Gm-Message-State: AOJu0YxtXFc+EX7H0NIycFeVyhyQUcIwyvqGJUZu/WeeRwPAqDlZ+WCw
 By82kKNwNP9yNeTaI2vUkQj+mGi1pL8f0wY2xemTPhgA9KoiXhCx4MByoOFGlKMPvBkTWum3JzZ
 PSD4sW/7xaLNsiNNG3jNhIClJY9YH7QG2Lp0=
X-Gm-Gg: ASbGncuH8DlRQh6ZuEjbdfDNggSOseJBM7PeR6C72PKSF+UILNdqw01FDdrNobYDlzH
 mvo4X7loYPK7xYh2yLu0iFBtlCebXVN1RM2fvCp6KIVoQfV3raXZoDm65A0hnAk/ajhSU
X-Google-Smtp-Source: AGHT+IHO8XvRqadLseLoc5x3tv3RJxQkmR7KpntPHQWmAJTSGpf2rdCIJdbb1ypC42RXUE1TRKGyPEbarVK+Md153Mw=
X-Received: by 2002:a05:6000:1543:b0:386:41bd:53b4 with SMTP id
 ffacd0b85a97d-38a222002d9mr44708026f8f.34.1736021559594; Sat, 04 Jan 2025
 12:12:39 -0800 (PST)
MIME-Version: 1.0
From: Patrick Plenefisch <simonpatp@gmail.com>
Date: Sat, 4 Jan 2025 15:12:28 -0500
Message-ID: <CAOCpoWd-jRgnRg=w0a_8Ej_cnT56i0hiL_QOK0z3Yh94iOmQuA@mail.gmail.com>
Subject: [PATCH 6/6 v13] lvm: Add support for cachevol lv
To: Scottie Shore <scottie.shore@gmail.com>, Daniel Kiper <dkiper@net-space.pl>,
 The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::429;
 envelope-from=simonpatp@gmail.com; helo=mail-wr1-x429.google.com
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

TWFyayBjYWNoZXZvbCBsdidzIGFzIGlnbm9yZWQgZmVhdHVyZXMsIHdoaWNoIGlzIHRydWUKb25s
eSBpZiB0aGV5IGFyZSBjb25maWd1cmVkIGFzICJ3cml0ZXRocm91Z2giLiBUaGlzIHBhdGNoCmRv
ZXMgbm90IGxldCBncnViIGJvb3QgZnJvbSAid3JpdGViYWNrIiBjYWNoZS1lbmFibGVkIGx2J3MK
ClNpZ25lZC1vZmYtYnk6IFBhdHJpY2sgUGxlbmVmaXNjaCA8c2ltb25wYXRwQGdtYWlsLmNvbT4K
UmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Ci0tLQog
Z3J1Yi1jb3JlL2Rpc2svbHZtLmMgfCAyICsrCiAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25z
KCspCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2Rpc2svbHZtLmMgYi9ncnViLWNvcmUvZGlzay9s
dm0uYwppbmRleCBhYmI1YjEyYWUuLjAyZTM1OTgyNyAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2Rp
c2svbHZtLmMKKysrIGIvZ3J1Yi1jb3JlL2Rpc2svbHZtLmMKQEAgLTgxMSw2ICs4MTEsOCBAQCBn
cnViX2x2bV9kZXRlY3QgKGdydWJfZGlza190IGRpc2ssCiAgICAgICAgICAgICovCiAgICAgICAg
ICAgZWxzZSBpZiAoZ3J1Yl9zdHJuY21wIChwLCAiY2FjaGVcIiIsCiAgICAgICAgICAgICAgICAg
ICAgc2l6ZW9mICgiY2FjaGVcIiIpIC0gMSkgPT0gMAorICAgICAgICAgICAgICAgICAgIHx8IGdy
dWJfc3RybmNtcCAocCwgImNhY2hlK0NBQ0hFX1VTRVNfQ0FDSEVWT0xcIiIsCisgICAgICAgICAg
ICAgICAgICAgc2l6ZW9mICgiY2FjaGUrQ0FDSEVfVVNFU19DQUNIRVZPTFwiIikgLSAxKSA9PSAw
CiAgICAgICAgICAgICAgICAgICAgfHwgZ3J1Yl9zdHJuY21wIChwLCAiaW50ZWdyaXR5XCIiLAog
ICAgICAgICAgICAgICAgICAgIHNpemVvZiAoImludGVncml0eVwiIikgLSAxKSA9PSAwKQogICAg
ICAgICAgICAgewotLSAKMi4zOS41CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
