Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7F2E7F55437
	for <grub-devel@archiver.kernel.org>; Wed, 25 Feb 2026 00:50:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vv35t-0005NK-GE; Tue, 24 Feb 2026 19:49:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vv35g-0005M4-It
 for grub-devel@gnu.org; Tue, 24 Feb 2026 19:49:26 -0500
Received: from mail-qk1-x732.google.com ([2607:f8b0:4864:20::732])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vv35d-00049y-4p
 for grub-devel@gnu.org; Tue, 24 Feb 2026 19:49:22 -0500
Received: by mail-qk1-x732.google.com with SMTP id
 af79cd13be357-8cb38e6d164so758373485a.3
 for <grub-devel@gnu.org>; Tue, 24 Feb 2026 16:49:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1771980560; x=1772585360; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=V/Bn2HmhX2pBMougOm8oeakzxOmwIjmPgSrzvEYSQII=;
 b=CwbL93axpJMARTooE9KUT0PaQWqF1R3e1HZzhfyLPRRNDp6ncG0c4tsFPoUcPXYcb0
 Q9HwljSoZCGcTAeFV9qt2R5x+2/qxB7gMOT8YMwcDW6gkMbnTnrPDAt+LiL7wQdkydfv
 GZG9DhdFhQF/a8/zJ5ZZ99Gl6rxtAHA0y0bQuyadQweTWIQ/FNqnH0YvaxQBtWhnkBTR
 zaVQ9esdbLAgsOz41zXdvKyShxgo8bEVdaaaHI63IvgcRxhN4DzlzcMDGsXRb8Xuw03r
 SRbBweiT0aGeoxCUifgPgRbIEYNg6VYMUZXO8wKWF/VWX0VjJUuwHWVOyme6qmWPv3xD
 Cn6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1771980560; x=1772585360;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=V/Bn2HmhX2pBMougOm8oeakzxOmwIjmPgSrzvEYSQII=;
 b=agYE2luWPmxCreBqYB8KMNZlnFrs+ulbi/keHk3zmDnzWILX70fn9valWYnB3zEKY/
 QnBCDrHAA2GI6PqVlcIzmHfBuOlE2CsAKfbJUoa3a60O5W9ZP6AuvA6qvBFUALteFkYa
 qqFotux1j62Kli7u8fgSNO1zelBBW3C0TnGsM1RY9+hy+D3lCV9vMmUvJQ8UZNlV92s/
 KodGrEjWUwBhjAhyC5bt7GCQFr2J1jrYnxIN0pUG5ZETEByiXXW/EblEBkfgVphFDgij
 0ECS3ruNXKTqB56ZKrl+Fa33a2yTjLEeOhawpdZOpGgaNRvyzgxeerwOFmSTjC8slZ/o
 JN/g==
X-Gm-Message-State: AOJu0YyUjGsd5GYaCDVM0DaD5Jn4bogvcuIHsLfoM6xuiuOvv7odtlnY
 v+BcalZa4+604HiuiZurtOGbi7HzJJyDvydhePCul/ZiTN24zdqDK62fxkUiKw==
X-Gm-Gg: ATEYQzxmEJCQkzQsm9SL0m/1euCvNsX+8Klk4sFIMoaY0+RTAdskMVzYVP7PpifsEga
 8J3TlCv6w//I6jg6lkzwWQsfYwfn5jt6+Rnu9wjqJr8QqlY91sh+GpEqscfUK3veBvy/sLSQ0nm
 +rqUzRH3LS8yfPzklIxzVKgPLJXAJLI4mm/SO04eTPT9b6gWB7HJtiwNI2gudLXYfIxs0TVyR3W
 DMC3qPiIVPGXV763zRXH54F2JtSdnYjPjg0soL38DxV1UIu6LRUMRsYCrzBq7rPRn0J53ECgtr0
 aFGWB4j/QdUkjwWysBnqxQBsw6AX0TDgb1GW16dz4HHHYDwoAEGuwnq48tFn5nBEA9DxgtDgDPi
 z8/oMO6ZMW4jCTiNnRtqlDQpuc5h5bkgcNWzVQhCfdi0jx1OKDhxm5Pvn5n2W8Kl9zIcC9YX/XG
 C2jJ//7QUYLxN+OFFqpWzzsy+2u/tz6WPwPJA=
X-Received: by 2002:a05:620a:c4c:b0:8c7:176b:ebbe with SMTP id
 af79cd13be357-8cbb58a0a79mr89580985a.57.1771980559724; 
 Tue, 24 Feb 2026 16:49:19 -0800 (PST)
Received: from localhost.localdomain ([2602:47:d950:ab00:9e6b:ff:fe52:2d0a])
 by smtp.googlemail.com with ESMTPSA id
 6a1803df08f44-8997c8adf68sm103190396d6.20.2026.02.24.16.49.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 24 Feb 2026 16:49:19 -0800 (PST)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Cc: Nicholas Vinson <nvinson234@gmail.com>,
	dkiper@net-space.pl
Subject: [PATCH v2 1/4] grub-core/osdep/linux/ofpath.c: Update strstr() calls
Date: Tue, 24 Feb 2026 19:48:39 -0500
Message-ID: <9b4a2318a57add6b06670bceaf3105c6981d92c0.1771980262.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1771980262.git.nvinson234@gmail.com>
References: <cover.1771980262.git.nvinson234@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::732;
 envelope-from=nvinson234@gmail.com; helo=mail-qk1-x732.google.com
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

V2l0aCBDMjMsIHN0cnN0cigpIHJldHVybnMgYSAnY29uc3QgY2hhciAqJyBpZiBpdHMgZmlyc3Qg
YWdydW1lbnQgaXMKJ2NvbnN0IGNoYXIgKicsIGFuZCB0aGVzZSBjaGFuZ2VzIGFyZSBpbXBsZW1l
bnRlZCBpbiBnbGliYy0yLjQzLgoKQXMgYSByZXN1bHQsIHRoZSBmaXJzdCBzdHJzdHIoKSBjYWxs
IGluIGNoZWNrX3NhcygpIG5vdyByZXR1cm5zIGEgJ2NvbnN0CmNoYXIgKicgaW5zdGVhZCBvZiAn
Y2hhciAqJyBiZWNhdXNlIHN5c2ZzX3BhdGggaXMgYSAnY29uc3QgY2hhciAqJy4gVGhpcwp0cmln
Z2VycyBhICJkaXNjYXJkcyBxdWFsaWZpZXJzIiB3YXJuaW5nLCB0aGF0IGlzIGxhdGVyIHByb21v
dGVkIHRvIGFuCmVycm9yIGFuZCB1bHRpbWF0ZWx5IGNhdXNlcyB0aGUgYnVpbGQgdG8gZmFpbC4K
ClRvIGZpeCB0aGUgaXNzdWUsIHRoaXMgcGF0Y2ggY29udmVydHMgJ2VkJywgdGhlIHBvaW50ZXIg
dGhhdCBzdG9yZXMKc3Ryc3RyKCkncyByZXR1cm4gdmFsdWUsIHRvIGEgJ2NvbnN0IGNoYXIgKicu
IFJlbW92ZXMgdGhlIHhzdHJkdXAoKQpjYWxsIGFuZCBjbGVhbnMgdXAgdGhlIHJlc3Qgb2YgdGhl
IGZ1bmN0aW9uIGJ5IHVwZGF0aW5nIHRoZSAqcHJpbnRmKCkKY2FsbHMgYW5kIHVzaW5nIHBvaW50
ZXIgYXJ0aGltZXRpYyB0byBjb21wdXRlIGxlbmd0aHMgaW5zdGVhZCBvZgpzdHJsZW4oKS4KClNp
Z25lZC1vZmYtYnk6IE5pY2hvbGFzIFZpbnNvbiA8bnZpbnNvbjIzNEBnbWFpbC5jb20+Ci0tLQog
Z3J1Yi1jb3JlL29zZGVwL2xpbnV4L29mcGF0aC5jIHwgMjUgKysrKysrKysrKysrLS0tLS0tLS0t
LS0tLQogMSBmaWxlIGNoYW5nZWQsIDEyIGluc2VydGlvbnMoKyksIDEzIGRlbGV0aW9ucygtKQoK
ZGlmZiAtLWdpdCBhL2dydWItY29yZS9vc2RlcC9saW51eC9vZnBhdGguYyBiL2dydWItY29yZS9v
c2RlcC9saW51eC9vZnBhdGguYwppbmRleCAyNGE0ZDVjOGQuLjBlYmZlYTQ0YyAxMDA2NDQKLS0t
IGEvZ3J1Yi1jb3JlL29zZGVwL2xpbnV4L29mcGF0aC5jCisrKyBiL2dydWItY29yZS9vc2RlcC9s
aW51eC9vZnBhdGguYwpAQCAtNDg4LDggKzQ4OCwxMSBAQCBjaGVja19oYmFfaWRlbnRpZmllcnMg
KGNvbnN0IGNoYXIgKnN5c2ZzX3BhdGgsIGludCAqdmVuZG9yLCBpbnQgKmRldmljZV9pZCkKIHN0
YXRpYyB2b2lkCiBjaGVja19zYXMgKGNvbnN0IGNoYXIgKnN5c2ZzX3BhdGgsIGludCAqdGd0LCB1
bnNpZ25lZCBsb25nIGludCAqc2FzX2FkZHJlc3MpCiB7Ci0gIGNoYXIgKmVkID0gc3Ryc3RyIChz
eXNmc19wYXRoLCAiZW5kX2RldmljZSIpOwotICBjaGFyICpwLCAqcSwgKnBhdGg7CisgIGNvbnN0
IGNoYXIgKmVkID0gc3Ryc3RyIChzeXNmc19wYXRoLCAiZW5kX2RldmljZSIpOworICBpbnQgcF9s
ZW47CisgIGludCBlZF9sZW47CisgIGNvbnN0IGNoYXIgKnE7CisgIGNoYXIgKnBhdGg7CiAgIGNo
YXIgcGh5WzIxXTsKICAgaW50IGZkOwogICBzaXplX3QgcGF0aF9zaXplOwpAQCAtNDk4LDIwICs1
MDEsMTYgQEAgY2hlY2tfc2FzIChjb25zdCBjaGFyICpzeXNmc19wYXRoLCBpbnQgKnRndCwgdW5z
aWduZWQgbG9uZyBpbnQgKnNhc19hZGRyZXNzKQogICAgIHJldHVybjsKIAogICAvKiBTQVMgZGV2
aWNlcyBhcmUgaWRlbnRpZmllZCB1c2luZyBkaXNrQCRQSFlfSUQgKi8KLSAgcCA9IHhzdHJkdXAg
KHN5c2ZzX3BhdGgpOwotICBlZCA9IHN0cnN0cihwLCAiZW5kX2RldmljZSIpOwotICBpZiAoIWVk
KQotICAgIHJldHVybjsKLQogICBxID0gZWQ7CiAgIHdoaWxlICgqcSAmJiAqcSAhPSAnLycpCiAg
ICAgcSsrOwotICAqcSA9ICdcMCc7CisgIHBfbGVuID0gKGludCkgKHEgLSBzeXNmc19wYXRoKTsK
KyAgZWRfbGVuID0gKGludCkgKHEgLSBlZCk7CiAKLSAgcGF0aF9zaXplID0gKHN0cmxlbiAocCkg
KyBzdHJsZW4gKGVkKQotCSAgICAgICArIHNpemVvZiAoIiVzL3Nhc19kZXZpY2UvJXMvcGh5X2lk
ZW50aWZpZXIiKSk7CisgIHBhdGhfc2l6ZSA9IChwX2xlbiArIGVkX2xlbiArIHNpemVvZiAoIiVz
L3Nhc19kZXZpY2UvJXMvcGh5X2lkZW50aWZpZXIiKSk7CiAgIHBhdGggPSB4bWFsbG9jIChwYXRo
X3NpemUpOwotICBzbnByaW50ZiAocGF0aCwgcGF0aF9zaXplLCAiJXMvc2FzX2RldmljZS8lcy9w
aHlfaWRlbnRpZmllciIsIHAsIGVkKTsKKyAgc25wcmludGYgKHBhdGgsIHBhdGhfc2l6ZSwgIiUu
KnMvc2FzX2RldmljZS8lLipzL3BoeV9pZGVudGlmaWVyIiwgcF9sZW4sCisJICAgIHN5c2ZzX3Bh
dGgsIGVkX2xlbiwgZWQpOwogICBmZCA9IG9wZW4gKHBhdGgsIE9fUkRPTkxZKTsKICAgaWYgKGZk
IDwgMCkKICAgICBncnViX3V0aWxfZXJyb3IgKF8oImNhbm5vdCBvcGVuIGAlcyc6ICVzIiksIHBh
dGgsIHN0cmVycm9yIChlcnJubykpOwpAQCAtNTI0LDcgKzUyMyw4IEBAIGNoZWNrX3NhcyAoY29u
c3QgY2hhciAqc3lzZnNfcGF0aCwgaW50ICp0Z3QsIHVuc2lnbmVkIGxvbmcgaW50ICpzYXNfYWRk
cmVzcykKIAogICBzc2NhbmYgKHBoeSwgIiVkIiwgdGd0KTsKIAotICBzbnByaW50ZiAocGF0aCwg
cGF0aF9zaXplLCAiJXMvc2FzX2RldmljZS8lcy9zYXNfYWRkcmVzcyIsIHAsIGVkKTsKKyAgc25w
cmludGYgKHBhdGgsIHBhdGhfc2l6ZSwgIiUuKnMvc2FzX2RldmljZS8lLipzL3Nhc19hZGRyZXNz
IiwgcF9sZW4sCisJICAgIHN5c2ZzX3BhdGgsIGVkX2xlbiwgZWQpOwogICBmZCA9IG9wZW4gKHBh
dGgsIE9fUkRPTkxZKTsKICAgaWYgKGZkIDwgMCkKICAgICBncnViX3V0aWxfZXJyb3IgKF8oImNh
bm5vdCBvcGVuIGAlcyc6ICVzIiksIHBhdGgsIHN0cmVycm9yIChlcnJubykpOwpAQCAtNTM1LDcg
KzUzNSw2IEBAIGNoZWNrX3NhcyAoY29uc3QgY2hhciAqc3lzZnNfcGF0aCwgaW50ICp0Z3QsIHVu
c2lnbmVkIGxvbmcgaW50ICpzYXNfYWRkcmVzcykKICAgc3NjYW5mIChwaHksICIlbHgiLCBzYXNf
YWRkcmVzcyk7CiAKICAgZnJlZSAocGF0aCk7Ci0gIGZyZWUgKHApOwogICBjbG9zZSAoZmQpOwog
fQogCi0tIAoyLjUzLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
