Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6E5A4C48BF6
	for <grub-devel@archiver.kernel.org>; Mon, 19 Feb 2024 03:29:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rbuLN-0000Hq-0w; Sun, 18 Feb 2024 22:29:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1rbuLL-0000H6-Dw
 for grub-devel@gnu.org; Sun, 18 Feb 2024 22:29:23 -0500
Received: from mail-lj1-x235.google.com ([2a00:1450:4864:20::235])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1rbuLH-0000oN-Is
 for grub-devel@gnu.org; Sun, 18 Feb 2024 22:29:23 -0500
Received: by mail-lj1-x235.google.com with SMTP id
 38308e7fff4ca-2d22b8c6e0dso18138421fa.2
 for <grub-devel@gnu.org>; Sun, 18 Feb 2024 19:29:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1708313354; x=1708918154; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to;
 bh=yClglDIIeZolbU1Fydb5KNm0cBOG6Ii81aKCf9SdnCQ=;
 b=SabZih2Vu/D1e+W6tJQuPlusuj7QoVqJw95TlwwtxBTaw2DeCWbumPLprrPoTVHVhF
 tP2tTdUK2MV+IhFOEYGEWpMJcG883klXTQwxipLkxM0GFryYMmtgbs6PSj5Ig5n2lvOD
 uv3tskLN5ACWSQMfMNLi1HrJVkJXyGqNUwWcyVNctuG0Mw3I1f2RlFyqS3fgFnNWb4dg
 /W0X7zQwwq1XcQI8PWLpOBrIUiXMisyXF3nSqBD0KlpSojYIDAsOLw5UecY+KB1WpeAF
 +bJjUZGgzfjL5SO3s58AKwM3UvcN77jm+5eixZa5uoifcGwTEg+/kz7zXBZqxdUzwOmU
 2Uog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1708313354; x=1708918154;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=yClglDIIeZolbU1Fydb5KNm0cBOG6Ii81aKCf9SdnCQ=;
 b=hAsxzLfRXjqztn0iNDFkUSRIlzQtq/2NJr4uyiae+4Ty/eEJPADQHZOiVfrXMEdJL2
 0/bsQQH87a1kS/tXVVgWRu7MrLpbUy/YcieancUPdHuiSSUU5dNIxpK409s9EhD7r3uI
 UWtT1V+fcp/A9vOtbJHw9YsJz71Gi1iQ/cx5DmD2tlQhGIEzwdFYSIOdlw235Kt8ZnaZ
 KuOJ30rgBdjyoi5VlPszvZOqNVDO7OY7sSyrJVRZzPnIve9WiUK47LyFxVlfgOBqubFP
 v0fgCae6mSeb6z+teG2GAv6WJw9Nvxi5qKISs6/evI6o/fA0GGc2Vxg6WtfxMF/vhMbr
 eUSw==
X-Gm-Message-State: AOJu0YwsT20ff8Yb/EaS4BZSNebpeP1nrJEVpFItkbkeu9+eay/tmItB
 8hQ+zerftogRbHJlWjR2PKhpHmj+fDO9eUJnDw3hG7EBFYNIjCesT2beZMhT/qh1sYDVrvBziDH
 6SII=
X-Google-Smtp-Source: AGHT+IErTONGz/BgzWBRBI8w7Wq1BaXPs5oScUSI13ovbf3yVPJ6qoUj/ljwDcBvrqxqfoQGTBIoWQ==
X-Received: by 2002:a2e:879a:0:b0:2d1:12bb:6613 with SMTP id
 n26-20020a2e879a000000b002d112bb6613mr7417308lji.30.1708313354096; 
 Sun, 18 Feb 2024 19:29:14 -0800 (PST)
Received: from localhost (118-168-141-38.dynamic-ip.hinet.net.
 [118.168.141.38]) by smtp.gmail.com with ESMTPSA id
 x15-20020a170902ec8f00b001db3efca159sm3312664plg.132.2024.02.18.19.29.13
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 18 Feb 2024 19:29:13 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH] gfxmenu: resolve false grub_errno disrupting boot process
Date: Mon, 19 Feb 2024 11:29:11 +0800
Message-ID: <20240219032911.12730-1-mchang@suse.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::235;
 envelope-from=mchang@suse.com; helo=mail-lj1-x235.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

V2hlbiBlbmFibGluZyBnZnhtZW51IGFuZCBjaG9vc2luZyB0byBib290IHRoZSBYZW4gaHlwZXJ2
aXNvciBmcm9tIGl0cwptZW51LCBhbiBlcnJvciBvY2N1cnJlZDoKCiJlcnJvcjogLi4vLi4vZ3J1
Yi1jb3JlL3ZpZGVvL2JpdG1hcF9zY2FsZS5jOjQyOm51bGwgc3JjIGJpdG1hcCBpbgpncnViX3Zp
ZGVvX2NyZWF0ZV9zY2FsZWQuIgoKVGhlIGVycm9yIGlzIHJldHVybmVkIGJ5IGdydWJfdmlkZW9f
Yml0bWFwX2NyZWF0ZV9zY2FsZWQoKSB3aGVuIHRoZQpzb3VyY2UgcGl4bWFwIGlzIG5vdCB0aGVy
ZS4gVGhlIGluaXRfYmFja2dyb3VuZCgpIHVzZXMgaXQgdG8gc2NhbGUgdXAKdGhlIGJhY2tncm91
bmQgaW1hZ2Ugc28gaXQgY2FuIGZ1bGx5IGZpdCBpbnRvIHRoZSBzY3JlZW4gcmVzb2x1dGlvbi4K
Ckhvd2V2ZXIgbm90IGFsbCBiYWNrZ3JvdW5kcyBhcmUgc2V0IGJ5IGEgaW1hZ2UsIGllIHRoZSAi
ZGVza3RvcC1pbWFnZSIKcHJvcGVydHkgb2YgdGhlIHRoZW1lIGZpbGUuIEluc3RlYWQgYSBjb2xv
ciBjb2RlIG1heSBiZSB1c2VkLCBmb3IKZXhhbXBsZSBvcGVuU1VTRSdzIGdyZWVuIGJhY2tncm91
bmQgdXNlcyAiZGVza3RvcC1jb2xvciIgcHJvcGVydHk6CgogZGVza3RvcC1jb2xvcjogIiMwRDIw
MkYiCgpTbyBpdCBpcyBhYnNvbHV0ZWx5IGZpbmUgdG8gY2FsbCBpbml0X2JhY2tncm91bmQoKSB3
aXRob3V0IGEgcmF3IHBpeG1hcAppZiBjb2xvciBjb2RlIGlzIHVzZWQuIEEgbWlzc2luZyBjaGVj
ayBoYXMgdG8gYmUgYWRkZWQgdG8gZW5zdXJlIHRoZQpncnViX2Vycm5vIHdpbGwgbm90IGJlIGVy
cm9uZW91c2x5IHNldCBhbmQgZ2V0cyBpbiB0aGUgd2F5IG9mIGVuc3VpbmcKYm9vdCBwcm9jZXNz
LgoKVGhlIHJlYXNvbiBpdCBoYXBwZW5zIHNwb3JhZGljYWxseSBpcyBkdWUgdG8gZ3J1Yl9lcnJu
byBpcyByZXNldCB0bwpHUlVCX0VSUl9OT05FIGluIG90aGVyIHBsYWNlcyBpZiBhIGZ1bmN0aW9u
J3MgZXJyb3IgcmV0dXJuIGNhbiBiZQppZ25vcmVkLiBJbiBwYXJ0aWN1bGFyIHRoaXMgaHVuayBp
biBncnViX2dmeG1lbnVfY3JlYXRlX2JveCgpIGRvZXMgdGhlCm1ham9yaXR5IG9mIHRoZSByZXNl
dCBvZiBncnViX2Vycm5vIHJldHVybmVkIGJ5IGluaXRfYmFja2dyb3VuZCgpLCBidXQKdGhlIHBh
dGggbWF5IG5vdCBiZSBhbHdheXMgY2hvc2VuLgoKICAgIGdydWJfdmlkZW9fYml0bWFwX2xvYWQg
KCZib3gtPnJhd19waXhtYXBzW2ldLCBwYXRoKTsKICAgIGdydWJfZnJlZSAocGF0aCk7CgogICAg
LyogSWdub3JlIG1pc3NpbmcgcGl4bWFwcy4gICovCiAgICBncnViX2Vycm5vID0gR1JVQl9FUlJf
Tk9ORTsKCkluIGFueSBjYXNlLCB3ZSBjYW5ub3QgYWNjb3VudCBvbiBzdWNoIHJhbmRvbSBiZWhh
dmlvciBhbmQgc2hvdWxkIG9ubHkKcmV0dXJuIGdydWJfZXJybm8gaWYgaXQgaXMganVzdGlmaWVk
LgoKU2lnbmVkLW9mZi1ieTogTWljaGFlbCBDaGFuZyA8bWNoYW5nQHN1c2UuY29tPgotLS0KIGdy
dWItY29yZS9nZnhtZW51L3ZpZXcuYyB8IDUgKysrKysKIDEgZmlsZSBjaGFuZ2VkLCA1IGluc2Vy
dGlvbnMoKykKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvZ2Z4bWVudS92aWV3LmMgYi9ncnViLWNv
cmUvZ2Z4bWVudS92aWV3LmMKaW5kZXggNjM1ODAwNGIyLi44ZWQzZmQxZTYgMTAwNjQ0Ci0tLSBh
L2dydWItY29yZS9nZnhtZW51L3ZpZXcuYworKysgYi9ncnViLWNvcmUvZ2Z4bWVudS92aWV3LmMK
QEAgLTU1Niw2ICs1NTYsMTEgQEAgaW5pdF9iYWNrZ3JvdW5kIChncnViX2dmeG1lbnVfdmlld190
IHZpZXcpCiAgIGlmICh2aWV3LT5zY2FsZWRfZGVza3RvcF9pbWFnZSkKICAgICByZXR1cm47CiAK
KyAgLyogWW91IGRvbid0IGhhdmUgdG8gc2NhbGUgYSByYXcgaW1hZ2UgaWYgaXQncyBub3QgcHJl
c2VudDsgdGhpcyBwcmV2ZW50cworICAgKiBzZXR0aW5nIGdydWJfZXJybm8gYW5kIGRpc3J1cHRp
bmcgYSBjb21tYW5kJ3MgZXhlY3V0aW9uLiAqLworICBpZiAodmlldy0+cmF3X2Rlc2t0b3BfaW1h
Z2UgPT0gTlVMTCkKKyAgICByZXR1cm47CisKICAgc3RydWN0IGdydWJfdmlkZW9fYml0bWFwICpz
Y2FsZWRfYml0bWFwOwogICBpZiAodmlldy0+ZGVza3RvcF9pbWFnZV9zY2FsZV9tZXRob2QgPT0K
ICAgICAgIEdSVUJfVklERU9fQklUTUFQX1NFTEVDVElPTl9NRVRIT0RfU1RSRVRDSCkKLS0gCjIu
NDMuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
