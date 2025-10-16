Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1625ACCD194
	for <grub-devel@archiver.kernel.org>; Thu, 16 Oct 2025 09:10:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v9Jyr-0004DE-0q; Thu, 16 Oct 2025 05:09:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1v9Jyq-0004D4-5j
 for grub-devel@gnu.org; Thu, 16 Oct 2025 05:09:04 -0400
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1v9Jyk-00077y-9l
 for grub-devel@gnu.org; Thu, 16 Oct 2025 05:09:02 -0400
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-426edfffc66so285836f8f.1
 for <grub-devel@gnu.org>; Thu, 16 Oct 2025 02:08:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1760605736; x=1761210536; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=sXAU+jXR1amBTshvqNTwWcYdY18r/RjN7kqkm+HCfJg=;
 b=e/evMkYWS/ozoQjDpkQmfSUIq/HyDIkifktR1bs5MuLvJwPNHbAulev/KYT0tU9zzn
 Rv6ZZHfA9NJWrSPJIS/cDKaA9034hIReiJg21UTCv/aLpUtW3RDKDj7UegXrWn9xNXpW
 sYC59Y8OM+qU0sjOXVQ6AqS8H2q+v26ucch3ThBwwuiGdmmmeQfI9+c5vCICX/9Ds/Ha
 /kKAzmV1tAYcsidvnoA7O0Vl00Kc1BT6FFK510OPZQpvjhcRtuS/p00MsDazmq8bqCi6
 eu5CQR9+V0lkBJrbuyr+sIwlYC8Ai8tEAqPCPMoLcBDWy8MEI1+PL+xujqPBqiJCHDub
 byfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760605736; x=1761210536;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=sXAU+jXR1amBTshvqNTwWcYdY18r/RjN7kqkm+HCfJg=;
 b=l3/SBTOQccq8vU0W76h2fq74RZaDgb/nhCN/ZMlygNjjFU9o4KQnqUq+dmvEkBQ9NQ
 fbTHhJtntrbGkkZz/IITvdrB3ChbueanhNoMRFU9/E82worLjSflvPFTrHSOFQQlYpJO
 WyBDooqu4Ap4Zlyvp9hji1msH2VKEr5vJuuHtuWKEmEWwJEptL5rM9zYJK0QgX5PMYha
 0ky8uPetJ9mirPeZj8NgU1Wl+oWHX+GRO0+HFOC3+LAFUjl7i7x1D9yg1Y3XoKgVS4UP
 XyDB8NlZkxOEayjAq12Oq51DK6v6dGh9Pn2AOQDwG7FCIpprICP+H2OldnfWy9jAm/P1
 rQQQ==
X-Gm-Message-State: AOJu0Yz+cUaUNhfXTI5Z34SNt+25EY+BeOrvxSnKD2jCDUJCBCoFLqS+
 9D/ijKTM1Ogyagft2iBsiz7mND9EjCGa2aeed8Shg1PpkE/IUsXFcTuro4PABOfhIvZ9O7THPRL
 xtrHT
X-Gm-Gg: ASbGncuuDzIj5kO7eDlkzXlsBbMaOKnOsa0x4qAAq/qv+hwBcZyUFDTUCDJsQxFYK/5
 NF0rEVwxQIReYJ+Ls4L51MZcAORnoROEctaUqnb3DOVuRmSKbamYqxjMnu6BdCslj93s0/sPcoD
 QBC0qHtimcKkilLajEuLYXMTT2/SSfiNKaB48KOz8iHR0GBwTKpFSvIIUk4rDl4tfy+rheyn/nC
 Nnu0/SS2+cHz4lf96KKUH5skWdH595jSfeYmEdoKWu0buAZRMjz1HLlk8/BobgQmMoBQMndX9jW
 g3grRcnokJIh0fN7mEHjUgoRgiAV1YeQbhz0yy8tmOEMg78/qUJ18yAcgDB2SvROrl3qe96Lo7M
 AmILgetksjR/sWrSa3me7+I8WmNUp8SoL4ITn52HGuxrGEb/pLrx7lOpt6Ft6F62t2oZvt/Omp6
 i6U7yROKC3ka4crJtCgqr1y0ESRYfxfw==
X-Google-Smtp-Source: AGHT+IHWGbM8POvdmYK2JZqf2uFt9gBYnsID569NYkt8dlBToGrKAisYEW2/330BcCC3kGJOpDbL3w==
X-Received: by 2002:a05:6000:2509:b0:3ee:11d1:2a1e with SMTP id
 ffacd0b85a97d-426fb6a748bmr2188258f8f.10.1760605736054; 
 Thu, 16 Oct 2025 02:08:56 -0700 (PDT)
Received: from localhost (111-240-155-173.dynamic-ip.hinet.net.
 [111.240.155.173]) by smtp.gmail.com with UTF8SMTPSA id
 d2e1a72fcca58-7992d09a87asm21575562b3a.46.2025.10.16.02.08.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 16 Oct 2025 02:08:55 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v2 09/10] libgcrypt: Add hardware acceleration for gcry_sha512
Date: Thu, 16 Oct 2025 17:08:25 +0800
Message-ID: <20251016090826.14983-10-glin@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251016090826.14983-1-glin@suse.com>
References: <20251016090826.14983-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::429;
 envelope-from=glin@suse.com; helo=mail-wr1-x429.google.com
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
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>, Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RW5hYmxlIGhhcmR3YXJlIGFjY2VsZXJhdGlvbiBmb3IgdGhlIGdjcnlfc2hhNTEyIG1vZHVsZSB3
aGVuIGJ1aWxkaW5nCmZvciB0aGUgeDg2XzY0IEVGSSB0YXJnZXQuCgpTaWduZWQtb2ZmLWJ5OiBH
YXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVs
LmtpcGVyQG9yYWNsZS5jb20+Ci0tLQogY29uZi9NYWtlZmlsZS5leHRyYS1kaXN0ICAgICAgICAg
ICAgICAgICAgICAgIHwgIDEgKwogLi4uLzE2X2J1aWxkX3NoYTUxMl94ODZfNjRfZWZpX29wdF9j
b2RlLnBhdGNoIHwgMzUgKysrKysrKysrKysrKysrKysrKwogMiBmaWxlcyBjaGFuZ2VkLCAzNiBp
bnNlcnRpb25zKCspCiBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQt
cGF0Y2hlcy8xNl9idWlsZF9zaGE1MTJfeDg2XzY0X2VmaV9vcHRfY29kZS5wYXRjaAoKZGlmZiAt
LWdpdCBhL2NvbmYvTWFrZWZpbGUuZXh0cmEtZGlzdCBiL2NvbmYvTWFrZWZpbGUuZXh0cmEtZGlz
dAppbmRleCBmNTI0Zjk0NGIuLjg0NmQ0NTM0MSAxMDA2NDQKLS0tIGEvY29uZi9NYWtlZmlsZS5l
eHRyYS1kaXN0CisrKyBiL2NvbmYvTWFrZWZpbGUuZXh0cmEtZGlzdApAQCAtNTAsNiArNTAsNyBA
QCBFWFRSQV9ESVNUICs9IGdydWItY29yZS9saWIvbGliZ2NyeXB0LXBhdGNoZXMvMTIta2RmLXVz
ZS1ncnViX2Rpdm1vZDY0LnBhdGNoCiBFWFRSQV9ESVNUICs9IGdydWItY29yZS9saWIvbGliZ2Ny
eXB0LXBhdGNoZXMvMTNfYWRkX2h3ZmVhdHVyZXMucGF0Y2gKIEVYVFJBX0RJU1QgKz0gZ3J1Yi1j
b3JlL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8xNF9maXhfYnVpbGRfc2hhZXh0LnBhdGNoCiBFWFRS
QV9ESVNUICs9IGdydWItY29yZS9saWIvbGliZ2NyeXB0LXBhdGNoZXMvMTVfYnVpbGRfc2hhMjU2
X3g4Nl82NF9lZmlfb3B0X2NvZGUucGF0Y2gKK0VYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2xpYi9s
aWJnY3J5cHQtcGF0Y2hlcy8xNl9idWlsZF9zaGE1MTJfeDg2XzY0X2VmaV9vcHRfY29kZS5wYXRj
aAogCiBFWFRSQV9ESVNUICs9IGdydWItY29yZS9saWIvbGlidGFzbjEtcGF0Y2hlcy8wMDAxLWxp
YnRhc24xLWRpc2FibGUtY29kZS1ub3QtbmVlZGVkLWluLWdydWIucGF0Y2gKIEVYVFJBX0RJU1Qg
Kz0gZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1wYXRjaGVzLzAwMDItbGlidGFzbjEtcmVwbGFjZS1z
dHJjYXQtd2l0aC1zdHJjcHktaW4tX2FzbjFfc3RyX2NhdC5wYXRjaApkaWZmIC0tZ2l0IGEvZ3J1
Yi1jb3JlL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8xNl9idWlsZF9zaGE1MTJfeDg2XzY0X2VmaV9v
cHRfY29kZS5wYXRjaCBiL2dydWItY29yZS9saWIvbGliZ2NyeXB0LXBhdGNoZXMvMTZfYnVpbGRf
c2hhNTEyX3g4Nl82NF9lZmlfb3B0X2NvZGUucGF0Y2gKbmV3IGZpbGUgbW9kZSAxMDA2NDQKaW5k
ZXggMDAwMDAwMDAwLi45Y2RkZTg4MzAKLS0tIC9kZXYvbnVsbAorKysgYi9ncnViLWNvcmUvbGli
L2xpYmdjcnlwdC1wYXRjaGVzLzE2X2J1aWxkX3NoYTUxMl94ODZfNjRfZWZpX29wdF9jb2RlLnBh
dGNoCkBAIC0wLDAgKzEsMzUgQEAKK0Zyb20gZjYyYzJjNzU2NTIzN2JiZjA1OTIyMGU5MGQzZjFm
OGM4ZDZlZWJkNSBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKK0Zyb206IEdhcnkgTGluIDxnbGlu
QHN1c2UuY29tPgorRGF0ZTogV2VkLCAzIFNlcCAyMDI1IDE2OjI2OjU1ICswODAwCitTdWJqZWN0
OiBbUEFUQ0ggNC80XSBsaWJnY3J5cHQ6IEFkZCBoYXJkd2FyZSBhY2NlbGVyYXRpb24gZm9yIGdj
cnlfc2hhNTEyCisKK0VuYWJsZSBoYXJkd2FyZSBhY2NlbGVyYXRpb24gZm9yIHRoZSBnY3J5X3No
YTUxMiBtb2R1bGUgd2hlbiBidWlsZGluZworZm9yIHRoZSB4ODZfNjQgRUZJIHRhcmdldC4KKwor
U2lnbmVkLW9mZi1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+CistLS0KKyBncnViLWNvcmUv
TWFrZWZpbGUuZ2NyeS5kZWYgfCA3ICsrKysrKy0KKyAxIGZpbGUgY2hhbmdlZCwgNiBpbnNlcnRp
b25zKCspLCAxIGRlbGV0aW9uKC0pCisKK2RpZmYgLS1naXQgYS9ncnViLWNvcmUvTWFrZWZpbGUu
Z2NyeS5kZWYgYi9ncnViLWNvcmUvTWFrZWZpbGUuZ2NyeS5kZWYKK2luZGV4IGFjMWQ5YTA4OC4u
NjRlYTVlZTI0IDEwMDY0NAorLS0tIGEvZ3J1Yi1jb3JlL01ha2VmaWxlLmdjcnkuZGVmCisrKysg
Yi9ncnViLWNvcmUvTWFrZWZpbGUuZ2NyeS5kZWYKK0BAIC0xODYsOCArMTg2LDEzIEBAIG1vZHVs
ZSA9IHsKKyAgIG5hbWUgPSBnY3J5X3NoYTUxMjsKKyAgIGNvbW1vbiA9IGxpYi9saWJnY3J5cHQt
Z3J1Yi9jaXBoZXIvc2hhNTEyLmM7CisgICBjb21tb24gPSBsaWIvbGliZ2NyeXB0LWdydWIvY2lw
aGVyL2hhc2gtY29tbW9uLmM7CisrICB4ODZfNjRfZWZpID0gbGliL2xpYmdjcnlwdC1ncnViL2Np
cGhlci9zaGE1MTItc3NzZTMtYW1kNjQuUzsKKysgIHg4Nl82NF9lZmkgPSBsaWIvbGliZ2NyeXB0
LWdydWIvY2lwaGVyL3NoYTUxMi1hdngtYW1kNjQuUzsKKysgIHg4Nl82NF9lZmkgPSBsaWIvbGli
Z2NyeXB0LWdydWIvY2lwaGVyL3NoYTUxMi1hdngyLWJtaTItYW1kNjQuUzsKKysgIHg4Nl82NF9l
ZmkgPSBsaWIvbGliZ2NyeXB0LWdydWIvY2lwaGVyL3NoYTUxMi1hdng1MTItYW1kNjQuUzsKKysK
KyAgIGNmbGFncyA9ICckKENGTEFHU19HQ1JZKSAtV25vLWNhc3QtYWxpZ24nOworLSAgY3BwZmxh
Z3MgPSAnJChDUFBGTEFHU19HQ1JZKSc7CisrICBjcHBmbGFncyA9ICckKENQUEZMQUdTX0dDUlkp
IC1EVVNFX1NIQTUxMiAkKENQUEZMQUdTX0dDUllfQVNNKSc7CisgfTsKKyAKKyBtb2R1bGUgPSB7
CistLSAKKzIuNTEuMAorCi0tIAoyLjUxLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdu
dS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
