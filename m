Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7D396CCD1AB
	for <grub-devel@archiver.kernel.org>; Wed, 22 Oct 2025 01:30:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vBNfR-0004mB-CD; Tue, 21 Oct 2025 21:29:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1vBNfP-0004li-DT
 for grub-devel@gnu.org; Tue, 21 Oct 2025 21:29:31 -0400
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1vBNfN-0001hu-Iy
 for grub-devel@gnu.org; Tue, 21 Oct 2025 21:29:31 -0400
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-3f99ac9acc4so1689275f8f.3
 for <grub-devel@gnu.org>; Tue, 21 Oct 2025 18:29:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1761096568; x=1761701368; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=+/ysoGs3GQ+vyvhLjyy42DDQRUs+67g71tQBMoppCsk=;
 b=L1roFt5EMDnGd9Q/AiF9CHllxdTG+Kyw2gUo8caS/ZKj8SZrHW/cEiax1ARdXQrheD
 /gqRqc+HbZI+6rwR7bSMrDTVSD0BM2aqzlgihtRqtz2jSCnmGDbfHHkTWoo0HgoEZ54B
 aCeMws4loWgfAMiPP7km+okePqZLh6mOyuI8dkPbreReeTWmy83+YfEQbpCE0VVa3LeZ
 Fy5TBaU8kQrv6fBAWASc223HtyzWP764cDPmggtsj8NIHGFi3uxhUxX2HZdIUcMuxYSJ
 9PVp96aNLwyNTQpRwaeMfueSVEjiNWmhG+np6AbMKW7RhGokPOO+eLgqIndTwsaIp+tH
 Hj1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1761096568; x=1761701368;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=+/ysoGs3GQ+vyvhLjyy42DDQRUs+67g71tQBMoppCsk=;
 b=DjycFHi1JhDtvYh/HR642H1qV0BzfkY+K86qXug0LyXpAJ1k+44ngbMkAzbnZTNi0z
 c7citm8escmBYaI8RpYfO+jx8NrlYjtdU+kqMxSwb4coaxEICWUuFqS5EfoYZz8eVIAu
 1GDOdtuNJi/K+gIv8dgiqB24HhNBvPqaHp+duOjbOnhBzviQUQ7CTrBEQlktKXKBr5qu
 MnWHWnp5CJhZEwfm2r06vOOO8Z/ys5nuxNmuMZy46XWiaWkaGQogH3CjWoXcwGc18Zkc
 lMG++Sp68coB94qN6Fh3vo3dD5g6yWWJEVrlKCqm/UEscYfe1brlXFqU/BJYOkhbcPbl
 1xsw==
X-Gm-Message-State: AOJu0YxrYRMnXuB2GiuWnYxen9E2w/WHRXdYYgKBnOL4Hg4mWpthg3ii
 WN5hcrA59UBs6SOmLtui9ivTBs8oh+yGDgM8CkhaqwgdHUJL+roMmXr3v2EE6Z2ORGzfPwG5JH4
 A7QUx
X-Gm-Gg: ASbGncsCPs/Z4Y+iWjlTj5nLay+98sYrBXUU2/5ZVpv5wwKsdzVifD8tQW9yHDR/jZ/
 SPTIUTT5KGiMCMzZTldUrhEJdcCHFX4rgtU4nduhinSHuOG4G1aSEwl9p022aQxMAc0OfAqNstE
 WGC+a8M4/COW1JBdjvb0yH3jukdz0VE564b8yJ20uq9Z1TimId+xbPSi4V31jijslCuUZ+axJmI
 2VJ/XK+mDNrGMSIsnbEJi3bxc57erS4r7/DG2+Xg+MrWR4/EBoicKeyon4tmGmLAMKg7nfciXVJ
 g9CYm2S9d5AKmvH4lhy01oUd8aw0vmmtWU6jPsVE+VflEEwcHJd+5jRjsBT77UVkQGeMm+gQGcJ
 bafaC7lrOUgheyNBvMQexLew7L3GwzxMJQh0u+9GMI/WrWAYQM/9LnWqcSMknY6lI6cksEtITzq
 O5e7eZel3D8udCRRNHML7sRF/Up+9ssAWLaD+u/Pua7ZnBbpH6
X-Google-Smtp-Source: AGHT+IFAfHHvZ/isQ3GQHiYwzK48dhi3GeZkh2FzhR3E84ABaiFcgqkP7pN/4vC5KCUXj33F48RRsg==
X-Received: by 2002:a05:6000:2911:b0:426:ffaa:8e9c with SMTP id
 ffacd0b85a97d-42704d83d30mr13363245f8f.13.1761096567864; 
 Tue, 21 Oct 2025 18:29:27 -0700 (PDT)
Received: from localhost (111-240-153-41.dynamic-ip.hinet.net.
 [111.240.153.41]) by smtp.gmail.com with UTF8SMTPSA id
 d2e1a72fcca58-7a2300f256dsm12648862b3a.50.2025.10.21.18.29.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 21 Oct 2025 18:29:27 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v3 08/10] libgcrypt: Add hardware acceleration for gcry_sha256
Date: Wed, 22 Oct 2025 09:28:58 +0800
Message-ID: <20251022012900.15861-9-glin@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251022012900.15861-1-glin@suse.com>
References: <20251022012900.15861-1-glin@suse.com>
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
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>, Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RW5hYmxlIGhhcmR3YXJlIGFjY2VsZXJhdGlvbiBmb3IgdGhlIGdjcnlfc2hhMjU2IG1vZHVsZSB3
aGVuIGJ1aWxkaW5nCmZvciB0aGUgeDg2XzY0IEVGSSB0YXJnZXQuCgpTaWduZWQtb2ZmLWJ5OiBH
YXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVs
LmtpcGVyQG9yYWNsZS5jb20+Ci0tLQogY29uZi9NYWtlZmlsZS5leHRyYS1kaXN0ICAgICAgICAg
ICAgICAgICAgICAgIHwgIDEgKwogLi4uLzE1X2J1aWxkX3NoYTI1Nl94ODZfNjRfZWZpX29wdF9j
b2RlLnBhdGNoIHwgNDMgKysrKysrKysrKysrKysrKysrKwogMiBmaWxlcyBjaGFuZ2VkLCA0NCBp
bnNlcnRpb25zKCspCiBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQt
cGF0Y2hlcy8xNV9idWlsZF9zaGEyNTZfeDg2XzY0X2VmaV9vcHRfY29kZS5wYXRjaAoKZGlmZiAt
LWdpdCBhL2NvbmYvTWFrZWZpbGUuZXh0cmEtZGlzdCBiL2NvbmYvTWFrZWZpbGUuZXh0cmEtZGlz
dAppbmRleCBjZWJmNzgwYjUuLmY1MjRmOTQ0YiAxMDA2NDQKLS0tIGEvY29uZi9NYWtlZmlsZS5l
eHRyYS1kaXN0CisrKyBiL2NvbmYvTWFrZWZpbGUuZXh0cmEtZGlzdApAQCAtNDksNiArNDksNyBA
QCBFWFRSQV9ESVNUICs9IGdydWItY29yZS9saWIvbGliZ2NyeXB0LXBhdGNoZXMvMTEta2RmLXJl
bW92ZS11bnN1cHBvcnRlZC1rZGZzLnBhdAogRVhUUkFfRElTVCArPSBncnViLWNvcmUvbGliL2xp
YmdjcnlwdC1wYXRjaGVzLzEyLWtkZi11c2UtZ3J1Yl9kaXZtb2Q2NC5wYXRjaAogRVhUUkFfRElT
VCArPSBncnViLWNvcmUvbGliL2xpYmdjcnlwdC1wYXRjaGVzLzEzX2FkZF9od2ZlYXR1cmVzLnBh
dGNoCiBFWFRSQV9ESVNUICs9IGdydWItY29yZS9saWIvbGliZ2NyeXB0LXBhdGNoZXMvMTRfZml4
X2J1aWxkX3NoYWV4dC5wYXRjaAorRVhUUkFfRElTVCArPSBncnViLWNvcmUvbGliL2xpYmdjcnlw
dC1wYXRjaGVzLzE1X2J1aWxkX3NoYTI1Nl94ODZfNjRfZWZpX29wdF9jb2RlLnBhdGNoCiAKIEVY
VFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1wYXRjaGVzLzAwMDEtbGlidGFzbjEt
ZGlzYWJsZS1jb2RlLW5vdC1uZWVkZWQtaW4tZ3J1Yi5wYXRjaAogRVhUUkFfRElTVCArPSBncnVi
LWNvcmUvbGliL2xpYnRhc24xLXBhdGNoZXMvMDAwMi1saWJ0YXNuMS1yZXBsYWNlLXN0cmNhdC13
aXRoLXN0cmNweS1pbi1fYXNuMV9zdHJfY2F0LnBhdGNoCmRpZmYgLS1naXQgYS9ncnViLWNvcmUv
bGliL2xpYmdjcnlwdC1wYXRjaGVzLzE1X2J1aWxkX3NoYTI1Nl94ODZfNjRfZWZpX29wdF9jb2Rl
LnBhdGNoIGIvZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8xNV9idWlsZF9zaGEyNTZf
eDg2XzY0X2VmaV9vcHRfY29kZS5wYXRjaApuZXcgZmlsZSBtb2RlIDEwMDY0NAppbmRleCAwMDAw
MDAwMDAuLjhjYWI5Yjg2NgotLS0gL2Rldi9udWxsCisrKyBiL2dydWItY29yZS9saWIvbGliZ2Ny
eXB0LXBhdGNoZXMvMTVfYnVpbGRfc2hhMjU2X3g4Nl82NF9lZmlfb3B0X2NvZGUucGF0Y2gKQEAg
LTAsMCArMSw0MyBAQAorRnJvbSAzNDQzYjIxM2JiODcxMTIxNDRkNzUzNjc4ZDBmMWJiYmM3MmIy
YjdhIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQorRnJvbTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5j
b20+CitEYXRlOiBGcmksIDE4IEp1bCAyMDI1IDE1OjIzOjI1ICswODAwCitTdWJqZWN0OiBbUEFU
Q0ggMy80XSBsaWJnY3J5cHQ6IEFkZCBoYXJkd2FyZSBhY2NlbGVyYXRpb24gZm9yIGdjcnlfc2hh
MjU2CisKK0VuYWJsZSBoYXJkd2FyZSBhY2NlbGVyYXRpb24gZm9yIHRoZSBnY3J5X3NoYTI1NiBt
b2R1bGUgd2hlbiBidWlsZGluZworZm9yIHRoZSB4ODZfNjQgRUZJIHRhcmdldC4KKworU2lnbmVk
LW9mZi1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+CistLS0KKyBncnViLWNvcmUvTWFrZWZp
bGUuZ2NyeS5kZWYgfCA4ICsrKysrKystCisgMSBmaWxlIGNoYW5nZWQsIDcgaW5zZXJ0aW9ucygr
KSwgMSBkZWxldGlvbigtKQorCitkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL01ha2VmaWxlLmdjcnku
ZGVmIGIvZ3J1Yi1jb3JlL01ha2VmaWxlLmdjcnkuZGVmCitpbmRleCBjOGNhZjE3ZGMuLmFjMWQ5
YTA4OCAxMDA2NDQKKy0tLSBhL2dydWItY29yZS9NYWtlZmlsZS5nY3J5LmRlZgorKysrIGIvZ3J1
Yi1jb3JlL01ha2VmaWxlLmdjcnkuZGVmCitAQCAtMTcsNiArMTcsNyBAQCBtb2R1bGUgPSB7Cisg
bW9kdWxlID0geworICAgbmFtZSA9IGdjcnlfYmxha2UyOworICAgY29tbW9uID0gbGliL2xpYmdj
cnlwdC1ncnViL2NpcGhlci9ibGFrZTIuYzsKKysKKyAgIGNmbGFncyA9ICckKENGTEFHU19HQ1JZ
KSc7CisgICBjcHBmbGFncyA9ICckKENQUEZMQUdTX0dDUlkpJzsKKyB9OworQEAgLTE3Miw4ICsx
NzMsMTMgQEAgbW9kdWxlID0geworIG1vZHVsZSA9IHsKKyAgIG5hbWUgPSBnY3J5X3NoYTI1NjsK
KyAgIGNvbW1vbiA9IGxpYi9saWJnY3J5cHQtZ3J1Yi9jaXBoZXIvc2hhMjU2LmM7CisrICB4ODZf
NjRfZWZpID0gbGliL2xpYmdjcnlwdC1ncnViL2NpcGhlci9zaGEyNTYtc3NzZTMtYW1kNjQuUzsK
KysgIHg4Nl82NF9lZmkgPSBsaWIvbGliZ2NyeXB0LWdydWIvY2lwaGVyL3NoYTI1Ni1hdngtYW1k
NjQuUzsKKysgIHg4Nl82NF9lZmkgPSBsaWIvbGliZ2NyeXB0LWdydWIvY2lwaGVyL3NoYTI1Ni1h
dngyLWJtaTItYW1kNjQuUzsKKysgIHg4Nl82NF9lZmkgPSBsaWIvbGliZ2NyeXB0LWdydWIvY2lw
aGVyL3NoYTI1Ni1pbnRlbC1zaGFleHQuYzsKKysKKyAgIGNmbGFncyA9ICckKENGTEFHU19HQ1JZ
KSAtV25vLWNhc3QtYWxpZ24nOworLSAgY3BwZmxhZ3MgPSAnJChDUFBGTEFHU19HQ1JZKSc7Cisr
ICBjcHBmbGFncyA9ICckKENQUEZMQUdTX0dDUlkpIC1EVVNFX1NIQTI1NiAkKENQUEZMQUdTX0dD
UllfQVNNKSc7CisgfTsKKyAKKyBtb2R1bGUgPSB7CistLSAKKzIuNTEuMAorCi0tIAoyLjUxLjAK
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
