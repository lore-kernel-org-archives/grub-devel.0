Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 73E46E77188
	for <grub-devel@archiver.kernel.org>; Sat,  4 Jan 2025 20:15:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tUAXy-0000kW-AC; Sat, 04 Jan 2025 15:14:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1tUAXw-0000k6-AJ
 for grub-devel@gnu.org; Sat, 04 Jan 2025 15:14:56 -0500
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1tUAXu-0005HT-OY
 for grub-devel@gnu.org; Sat, 04 Jan 2025 15:14:56 -0500
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4361c705434so95540965e9.3
 for <grub-devel@gnu.org>; Sat, 04 Jan 2025 12:14:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1736021693; x=1736626493; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=d8np7itkvQ1FTM1fYTWgazk4X52canUmHItCZRMB0ww=;
 b=f51+edQIggYlEi8JWhQKc1QndYsVeZ04dprfvTI9wnDWwFfX2sMgMyJ89koTpZImWW
 Zx9h4c+lLmpJgNLtEmE0lcgWy9zA4jsCNfYz6OHZw+pNvgdpJoirVarmN5X+REtlKCvy
 O7Z89HZTCTMIPpyqYFHxVxCw76FiaVTEa6e0spq8Gzu5is9JY4WaKmH8m1+mMf0hG2/Z
 +T5FTyiTnkunvJCztee+y8E+rTjpdJL43mmbgWEmuqAdFhRzmn9vrPJXLXFZh1MwXD6r
 S/Z+5yN7WeX9QVvHFjJWF2iOJH+9DrpagSAqEbO5yNxtRemBbvKEzaAz5HzYnbCX+2EZ
 YchA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1736021693; x=1736626493;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=d8np7itkvQ1FTM1fYTWgazk4X52canUmHItCZRMB0ww=;
 b=h78RxrIYcK46FeVyBrrpJzQaJLqgaEUb7UHgq+dF0HuJ/OgzaI/xc0x6OBDr98EMdB
 mGit9thUyxMkDS1Jn0IisOHiKmEI1Cqq9Zx/MiIuIb+8IZo9cDQlB5pYYMgY3c+stSxC
 yE/96OG+8bmLO+ReDb7ekwiCTYZWNMiY0Fib01Dg6KahHfRRp/8NIN2Hw9QLLuE/Mhsg
 q8kFw5mc0eSBgUYMmcnIqZM68p0rFoBsUAoZHcMIbAIT51lE301g0TxGewq6gq+aEw4a
 xxLMpfYbZyvADKtX6GXsS2KXbK3Uv/MsSd2nR6D3bXuSXJf/W26E0GQU1GQpNG0i3rD1
 udsA==
X-Forwarded-Encrypted: i=1;
 AJvYcCV4qrJBMrfwi7lZ/TnLlUKAeMENEOWMUQPW8/xbtjWLJiHWsn8z48UH/04vCSynAl0XXV2MYO4BRAuz@gnu.org
X-Gm-Message-State: AOJu0YyWmUhpqr/nrZBBYo1XrZjmXJz9KWG6FdzlGVCAxq+sPrgtre9E
 iMYXrFh4TB9ohUpThoSlDNACNXV1bs1l9ljZ5KPAbV7O5n+zVuccebvfmxsmyeQf+7P3UcxcR06
 ios8IQjo4q+ipvBDfMdyfhPNffo2t2rhroPk=
X-Gm-Gg: ASbGnct7vrvMbOpgJmyL+EUa+fpNxcqHpZtbsvalBpgFPJgUQHFVloQXJwISF2vHRSV
 f7QpJJGx8CrYrGjuptdRFRZte5o2W5jrsBMSQ5yYlfq3VeiubQ6OXuBJeUDRP4+miU5oE
X-Google-Smtp-Source: AGHT+IHxCf1ZW1QAmIpZyrVgJF1DYkhpDYJOAs1kR72xF/PSbuq7ltQ2eRtVRRNzAZqwqHydRjSJEXplhzFse5uLT58=
X-Received: by 2002:a05:600c:3ca1:b0:434:a350:207c with SMTP id
 5b1f17b1804b1-43668b5e22fmr407950045e9.23.1736021692889; Sat, 04 Jan 2025
 12:14:52 -0800 (PST)
MIME-Version: 1.0
From: Patrick Plenefisch <simonpatp@gmail.com>
Date: Sat, 4 Jan 2025 15:14:41 -0500
Message-ID: <CAOCpoWc=cHZuye5jC+fjjnSNdH=22uMvQv5gVNpna+CDzZsGvQ@mail.gmail.com>
Subject: [PATCH 2/6 v13] disk/lvm: Remove unused cache_pool
To: Scottie Shore <scottie.shore@gmail.com>, Daniel Kiper <dkiper@net-space.pl>,
 The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::334;
 envelope-from=simonpatp@gmail.com; helo=mail-wm1-x334.google.com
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

Y2FjaGVfcG9vbCBpcyBuZXZlciByZWFkIG9yIHVzZWQsIHJlbW92ZSBpdAoKU2lnbmVkLW9mZi1i
eTogUGF0cmljayBQbGVuZWZpc2NoIDxzaW1vbnBhdHBAZ21haWwuY29tPgpSZXZpZXdlZC1ieTog
RGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KLS0tCiBncnViLWNvcmUvZGlz
ay9sdm0uYyB8IDI1IC0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCAy
NSBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvZGlzay9sdm0uYyBiL2dydWIt
Y29yZS9kaXNrL2x2bS5jCmluZGV4IDM2MDIzMjc5Zi4uMjg2MTMyZDc0IDEwMDY0NAotLS0gYS9n
cnViLWNvcmUvZGlzay9sdm0uYworKysgYi9ncnViLWNvcmUvZGlzay9sdm0uYwpAQCAtMzcsNyAr
MzcsNiBAQCBHUlVCX01PRF9MSUNFTlNFICgiR1BMdjMrIik7CiBzdHJ1Y3QgaWdub3JlZF9mZWF0
dXJlX2x2CiB7CiAgIHN0cnVjdCBncnViX2Rpc2tmaWx0ZXJfbHYgKmx2OwotICBjaGFyICpjYWNo
ZV9wb29sOwogICBjaGFyICpvcmlnaW47CiAgIHN0cnVjdCBpZ25vcmVkX2ZlYXR1cmVfbHYgKm5l
eHQ7CiB9OwpAQCAtMTI3LDcgKzEyNiw2IEBAIGdydWJfbHZtX2ZyZWVfaWdub3JlZF9mZWF0dXJl
X2x2cyAoc3RydWN0Cmlnbm9yZWRfZmVhdHVyZV9sdiAqaWdub3JlZF9mZWF0dXJlX2x2CiAgICAg
fQogICAgICAgZ3J1Yl9mcmVlIChpZ25vcmVkX2ZlYXR1cmUtPmx2KTsKICAgICAgIGdydWJfZnJl
ZSAoaWdub3JlZF9mZWF0dXJlLT5vcmlnaW4pOwotICAgICAgZ3J1Yl9mcmVlIChpZ25vcmVkX2Zl
YXR1cmUtPmNhY2hlX3Bvb2wpOwogICAgICAgZ3J1Yl9mcmVlIChpZ25vcmVkX2ZlYXR1cmUpOwog
ICAgIH0KIH0KQEAgLTg0NCwyOCArODQyLDYgQEAgZ3J1Yl9sdm1fZGV0ZWN0IChncnViX2Rpc2tf
dCBkaXNrLAoKICAgICAgICAgICAgICAgc2tpcF9sdiA9IDE7CgotICAgICAgICAgICAgICBwMiA9
IGdydWJfc3Ryc3RyIChwLCAiY2FjaGVfcG9vbCA9IFwiIik7Ci0gICAgICAgICAgICAgIGlmICgh
cDIpCi0gICAgICAgICAgICBnb3RvIGlnbm9yZWRfZmVhdHVyZV9sdl9mYWlsOwotCi0gICAgICAg
ICAgICAgIHAyID0gZ3J1Yl9zdHJjaHIgKHAyLCAnIicpOwotICAgICAgICAgICAgICBpZiAoIXAy
KQotICAgICAgICAgICAgZ290byBpZ25vcmVkX2ZlYXR1cmVfbHZfZmFpbDsKLQotICAgICAgICAg
ICAgICBwMyA9ICsrcDI7Ci0gICAgICAgICAgICAgIGlmIChwMyA9PSBtZGFfZW5kKQotICAgICAg
ICAgICAgZ290byBpZ25vcmVkX2ZlYXR1cmVfbHZfZmFpbDsKLSAgICAgICAgICAgICAgcDMgPSBn
cnViX3N0cmNociAocDMsICciJyk7Ci0gICAgICAgICAgICAgIGlmICghcDMpCi0gICAgICAgICAg
ICBnb3RvIGlnbm9yZWRfZmVhdHVyZV9sdl9mYWlsOwotCi0gICAgICAgICAgICAgIHN6ID0gcDMg
LSBwMjsKLQotICAgICAgICAgICAgICBpZ25vcmVkX2ZlYXR1cmUtPmNhY2hlX3Bvb2wgPSBncnVi
X21hbGxvYyAoc3ogKyAxKTsKLSAgICAgICAgICAgICAgaWYgKCFpZ25vcmVkX2ZlYXR1cmUtPmNh
Y2hlX3Bvb2wpCi0gICAgICAgICAgICBnb3RvIGlnbm9yZWRfZmVhdHVyZV9sdl9mYWlsOwotICAg
ICAgICAgICAgICBncnViX21lbWNweSAoaWdub3JlZF9mZWF0dXJlLT5jYWNoZV9wb29sLCBwMiwg
c3opOwotICAgICAgICAgICAgICBpZ25vcmVkX2ZlYXR1cmUtPmNhY2hlX3Bvb2xbc3pdID0gJ1ww
JzsKCiAgICAgICAgICAgICAgIHAyID0gZ3J1Yl9zdHJzdHIgKHAsICJvcmlnaW4gPSBcIiIpOwog
ICAgICAgICAgICAgICBpZiAoIXAyKQpAQCAtODk4LDcgKzg3NCw2IEBAIGdydWJfbHZtX2RldGVj
dCAoZ3J1Yl9kaXNrX3QgZGlzaywKICAgICAgICAgICAgICAgaWYgKGlnbm9yZWRfZmVhdHVyZSkK
ICAgICAgICAgICAgIHsKICAgICAgICAgICAgICAgZ3J1Yl9mcmVlIChpZ25vcmVkX2ZlYXR1cmUt
Pm9yaWdpbik7Ci0gICAgICAgICAgICAgIGdydWJfZnJlZSAoaWdub3JlZF9mZWF0dXJlLT5jYWNo
ZV9wb29sKTsKICAgICAgICAgICAgICAgaWYgKGlnbm9yZWRfZmVhdHVyZS0+bHYpCiAgICAgICAg
ICAgICAgICAgewogICAgICAgICAgICAgICAgICAgZ3J1Yl9mcmVlIChpZ25vcmVkX2ZlYXR1cmUt
Pmx2LT5mdWxsbmFtZSk7Ci0tIAoyLjM5LjUKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
