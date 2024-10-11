Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DA872D0EE12
	for <grub-devel@archiver.kernel.org>; Fri, 11 Oct 2024 17:27:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1szJ57-0001rI-CG; Fri, 11 Oct 2024 13:05:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julian.klode@canonical.com>)
 id 1szJ4W-0000hD-Px
 for grub-devel@gnu.org; Fri, 11 Oct 2024 13:05:00 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julian.klode@canonical.com>)
 id 1szHU3-0005tQ-Hb
 for grub-devel@gnu.org; Fri, 11 Oct 2024 11:23:17 -0400
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id ABCFD3FE51
 for <grub-devel@gnu.org>; Fri, 11 Oct 2024 15:23:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1728660190;
 bh=yNA/LddKTL6DHoTuT0XWE1HWRbsKLw97wqEoA3tbdDU=;
 h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
 b=T/ayKasUHqUmrdmnLrx0ZVeu3FwsgKnym3QDQU8rujQxmMXMZ+m2SdX1ZvZUe/0Bo
 b1SgpFnJ5Zp6oJTBM7oJX6fbaF8iMFAsUuO0sdlFGGF1ayk9FnCdrIeVajdhJsIghW
 CEvWZ5c8pem7D5auRADxf8yllDmlmfJNE6f8DPmTxjmADJflL0aLMQEBnQgyRO1NMu
 hxXtO2fbznETol6VoinbDQiziln3trYHDMkD8su03mGBiqB4loXONvkGWtm3hIM1aT
 Xpo/Dh531+cJyuB2TFkFSFBvWgn3cgFqT5TUTUqtj+MumVip0AhfM+RANQx7Ghf9bL
 Bp85tUACb4h7Q==
Received: by mail-wm1-f70.google.com with SMTP id
 5b1f17b1804b1-4311407ae76so10604865e9.3
 for <grub-devel@gnu.org>; Fri, 11 Oct 2024 08:23:10 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1728660190; x=1729264990;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=yNA/LddKTL6DHoTuT0XWE1HWRbsKLw97wqEoA3tbdDU=;
 b=kji1iEVzX8koqA7CkK13kgiVoidy6PBOYxN0/99k9rQz02xw+WNs1uF9JIIkLxveML
 lz/f/a+hlTx/XhBzHJhyx/aq3z3stOsNQTXs91P86ZbxIuzg5Unb7n59juKtC15Vjche
 g+x861RqBiHUVZbs2WXDRWPrsUG3sBscmahHdC4rUjIUdQsPIgm0W5unclsxFGLy4WBH
 wYvR/w/5Lf+Jm30W8nZ1g0rFfbs05kCZj+vSqy2ZB54bN9tf7p2EOnYNGQoF4khbEC96
 pD2iwOxONUwX8PAnt2Vj16LFPc7w7qPXY9d2me5iP2J2UOZdxPu/IkvhgOOg38nh77Le
 dg0A==
X-Gm-Message-State: AOJu0YwAuc4U7o02x25wlExgA3tmv3S52ck5Z3y084xdp44MMtwjZCz9
 +xWwNpHk3R/y4nk/kw+yjpoVQD4HdV/p8U3JlMs78P5R9zQs8uIZj7McDJJgMTWVhXbytplUjyO
 S1fpb3u5jL98g3wCrHrqQKlVmksBL+NCoID9yy/f+YohQpgc4rLRTPxEL6o6iQSuLUzDJbo4Bo0
 U=
X-Received: by 2002:a5d:4e0f:0:b0:37c:c5be:1121 with SMTP id
 ffacd0b85a97d-37d55190237mr1841269f8f.9.1728660189765; 
 Fri, 11 Oct 2024 08:23:09 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IECoM3+tC7V0xP6bfz+X92ZDkvg1E6nOZONaCZ+dW8j37r4lTTuCWchG6rrWPVgpd3irBtBJA==
X-Received: by 2002:a5d:4e0f:0:b0:37c:c5be:1121 with SMTP id
 ffacd0b85a97d-37d55190237mr1841253f8f.9.1728660189259; 
 Fri, 11 Oct 2024 08:23:09 -0700 (PDT)
Received: from jak-t14-g3.. ([2a02:908:2812:7d20:8453:a768:7467:e0c1])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-37d4b79fa79sm4246387f8f.72.2024.10.11.08.23.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Oct 2024 08:23:08 -0700 (PDT)
From: Julian Andres Klode <julian.klode@canonical.com>
To: grub-devel@gnu.org
Cc: Julian Andres Klode <julian.klode@canonical.com>
Subject: [PATCH] lockdown: Defer authorization for anything not in allowlist
Date: Fri, 11 Oct 2024 17:23:04 +0200
Message-ID: <20241011152304.453547-1-julian.klode@canonical.com>
X-Mailer: git-send-email 2.45.2
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=julian.klode@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -44
X-Spam_score: -4.5
X-Spam_bar: ----
X-Spam_report: (-4.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.15,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 UPPERCASE_50_75=0.008 autolearn=ham autolearn_force=no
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

Q29weSB0aGUgbGlzdCBvZiB0aGluZ3MgdGhhdCBkbyBub3QgYWZmZWN0IHNlY3VyZSBib290IHN0
YXRlIGZyb20KdGhlIHNoaW1fbG9jayB2ZXJpZmllciB0byB0aGUgbG9ja2Rvd24gdmVyaWZpZXIs
IGFuZCBjaGFuZ2UgdGhlIGNvZGUKdGhlcmUgdG8gZGVmZXIgZm9yIGFueXRoaW5nIG5vdCBpbiB0
aGF0IGxpc3QsIHJhdGhlciB0aGFuIGtub3duCmltYWdlcy4KClRoaXMgcHJldmVudHMgbm9uLXNo
aW0tbG9jayBzeXN0ZW1zIGZyb20gZ2V0dGluZyB2dWxuZXJhYmlsaXRpZXMgaW4KbmV3bHkgYWRk
ZWQgb3IgbWlzc2VkICJpbnNlY3VyZSIgZmlsZSB0eXBlcy4KClNpZ25lZC1vZmYtYnk6IEp1bGlh
biBBbmRyZXMgS2xvZGUgPGp1bGlhbi5rbG9kZUBjYW5vbmljYWwuY29tPgotLS0KIGdydWItY29y
ZS9rZXJuL2xvY2tkb3duLmMgfCA1MCArKysrKysrKysrKysrKysrKysrKysrKy0tLS0tLS0tLS0t
LS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCAzMCBpbnNlcnRpb25zKCspLCAyMCBkZWxldGlvbnMoLSkK
CmRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9sb2NrZG93bi5jIGIvZ3J1Yi1jb3JlL2tlcm4v
bG9ja2Rvd24uYwppbmRleCBhZjZkNDkzY2QuLjQ0YWM2ZmQ2YyAxMDA2NDQKLS0tIGEvZ3J1Yi1j
b3JlL2tlcm4vbG9ja2Rvd24uYworKysgYi9ncnViLWNvcmUva2Vybi9sb2NrZG93bi5jCkBAIC0z
NSwyOCArMzUsMzggQEAgbG9ja2Rvd25fdmVyaWZpZXJfaW5pdCAoZ3J1Yl9maWxlX3QgaW8gX19h
dHRyaWJ1dGVfXyAoKHVudXNlZCkpLAogCiAgIHN3aXRjaCAodHlwZSAmIEdSVUJfRklMRV9UWVBF
X01BU0spCiAgICAgewotICAgIGNhc2UgR1JVQl9GSUxFX1RZUEVfR1JVQl9NT0RVTEU6Ci0gICAg
Y2FzZSBHUlVCX0ZJTEVfVFlQRV9MSU5VWF9LRVJORUw6Ci0gICAgY2FzZSBHUlVCX0ZJTEVfVFlQ
RV9NVUxUSUJPT1RfS0VSTkVMOgotICAgIGNhc2UgR1JVQl9GSUxFX1RZUEVfWEVOX0hZUEVSVklT
T1I6Ci0gICAgY2FzZSBHUlVCX0ZJTEVfVFlQRV9CU0RfS0VSTkVMOgotICAgIGNhc2UgR1JVQl9G
SUxFX1RZUEVfWE5VX0tFUk5FTDoKLSAgICBjYXNlIEdSVUJfRklMRV9UWVBFX1BMQU45X0tFUk5F
TDoKLSAgICBjYXNlIEdSVUJfRklMRV9UWVBFX05UTERSOgotICAgIGNhc2UgR1JVQl9GSUxFX1RZ
UEVfVFJVRUNSWVBUOgotICAgIGNhc2UgR1JVQl9GSUxFX1RZUEVfRlJFRURPUzoKLSAgICBjYXNl
IEdSVUJfRklMRV9UWVBFX1BYRUNIQUlOTE9BREVSOgotICAgIGNhc2UgR1JVQl9GSUxFX1RZUEVf
UENDSEFJTkxPQURFUjoKLSAgICBjYXNlIEdSVUJfRklMRV9UWVBFX0NPUkVCT09UX0NIQUlOTE9B
REVSOgotICAgIGNhc2UgR1JVQl9GSUxFX1RZUEVfRUZJX0NIQUlOTE9BREVEX0lNQUdFOgotICAg
IGNhc2UgR1JVQl9GSUxFX1RZUEVfQUNQSV9UQUJMRToKLSAgICBjYXNlIEdSVUJfRklMRV9UWVBF
X0RFVklDRV9UUkVFX0lNQUdFOgotICAgIGNhc2UgR1JVQl9GSUxFX1RZUEVfRk9OVDoKLSAgICAg
ICpmbGFncyA9IEdSVUJfVkVSSUZZX0ZMQUdTX0RFRkVSX0FVVEg7Ci0KLSAgICAgIC8qIEZhbGwg
dGhyb3VnaC4gKi8KKyAgICAvKiBGaWxlcyB0aGF0IGRvIG5vdCBhZmZlY3Qgc2VjdXJlYm9vdCBz
dGF0ZS4gKi8KKyAgICBjYXNlIEdSVUJfRklMRV9UWVBFX05PTkU6CisgICAgY2FzZSBHUlVCX0ZJ
TEVfVFlQRV9MT09QQkFDSzoKKyAgICBjYXNlIEdSVUJfRklMRV9UWVBFX0xJTlVYX0lOSVRSRDoK
KyAgICBjYXNlIEdSVUJfRklMRV9UWVBFX09QRU5CU0RfUkFNRElTSzoKKyAgICBjYXNlIEdSVUJf
RklMRV9UWVBFX1hOVV9SQU1ESVNLOgorICAgIGNhc2UgR1JVQl9GSUxFX1RZUEVfU0lHTkFUVVJF
OgorICAgIGNhc2UgR1JVQl9GSUxFX1RZUEVfUFVCTElDX0tFWToKKyAgICBjYXNlIEdSVUJfRklM
RV9UWVBFX1BVQkxJQ19LRVlfVFJVU1Q6CisgICAgY2FzZSBHUlVCX0ZJTEVfVFlQRV9QUklOVF9C
TE9DS0xJU1Q6CisgICAgY2FzZSBHUlVCX0ZJTEVfVFlQRV9URVNUTE9BRDoKKyAgICBjYXNlIEdS
VUJfRklMRV9UWVBFX0dFVF9TSVpFOgorICAgIGNhc2UgR1JVQl9GSUxFX1RZUEVfWkZTX0VOQ1JZ
UFRJT05fS0VZOgorICAgIGNhc2UgR1JVQl9GSUxFX1RZUEVfQ0FUOgorICAgIGNhc2UgR1JVQl9G
SUxFX1RZUEVfSEVYQ0FUOgorICAgIGNhc2UgR1JVQl9GSUxFX1RZUEVfQ01QOgorICAgIGNhc2Ug
R1JVQl9GSUxFX1RZUEVfSEFTSExJU1Q6CisgICAgY2FzZSBHUlVCX0ZJTEVfVFlQRV9UT19IQVNI
OgorICAgIGNhc2UgR1JVQl9GSUxFX1RZUEVfS0VZQk9BUkRfTEFZT1VUOgorICAgIGNhc2UgR1JV
Ql9GSUxFX1RZUEVfUElYTUFQOgorICAgIGNhc2UgR1JVQl9GSUxFX1RZUEVfR1JVQl9NT0RVTEVf
TElTVDoKKyAgICBjYXNlIEdSVUJfRklMRV9UWVBFX0NPTkZJRzoKKyAgICBjYXNlIEdSVUJfRklM
RV9UWVBFX1RIRU1FOgorICAgIGNhc2UgR1JVQl9GSUxFX1RZUEVfR0VUVEVYVF9DQVRBTE9HOgor
ICAgIGNhc2UgR1JVQl9GSUxFX1RZUEVfRlNfU0VBUkNIOgorICAgIGNhc2UgR1JVQl9GSUxFX1RZ
UEVfTE9BREVOVjoKKyAgICBjYXNlIEdSVUJfRklMRV9UWVBFX1NBVkVFTlY6CisgICAgY2FzZSBH
UlVCX0ZJTEVfVFlQRV9WRVJJRllfU0lHTkFUVVJFOgorICAgICAgcmV0dXJuIEdSVUJfRVJSX05P
TkU7CiAKICAgICBkZWZhdWx0OgorICAgICAgKmZsYWdzID0gR1JVQl9WRVJJRllfRkxBR1NfREVG
RVJfQVVUSDsKICAgICAgIHJldHVybiBHUlVCX0VSUl9OT05FOwogICAgIH0KIH0KLS0gCjIuNDUu
MgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
