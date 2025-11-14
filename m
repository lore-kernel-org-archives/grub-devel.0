Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 99DBCCD98C3
	for <grub-devel@archiver.kernel.org>; Fri, 14 Nov 2025 01:09:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vJiIz-0002Ut-3U; Thu, 13 Nov 2025 20:08:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vJiIq-0002MP-2b
 for grub-devel@gnu.org; Thu, 13 Nov 2025 20:08:42 -0500
Received: from mail-il1-x135.google.com ([2607:f8b0:4864:20::135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vJiIm-0007Il-Hv
 for grub-devel@gnu.org; Thu, 13 Nov 2025 20:08:39 -0500
Received: by mail-il1-x135.google.com with SMTP id
 e9e14a558f8ab-4332ae0635fso11991525ab.2
 for <grub-devel@gnu.org>; Thu, 13 Nov 2025 17:08:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1763082510; x=1763687310; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=jhfohJEyVoqz7NXwUYG6FJY9wlR7kZwOnAJpskAxrkU=;
 b=ewHeXjTfa5SNIYxbMmHlh6Hw7Ertu5Zk4NhDb53PDvE0uTyUmRz2cRuK31OmTicCAJ
 P0I7TqcrbrXbcjzkjNSB2e2CDAeTVY/8qF2TgaHCmKgkAEW6V/vfuptcZLYChOYrUdTe
 4A2BouvCjzkyGtaK9K+n81VsmW1tFTrkgDS1KyAIsfQitEF+P6hd4gRA3qRZQu1SO+vE
 A8Y8vE7iUDKNNrnz7LUQAbhQc93wo2FURzaea/RSeAflzIF1YxvROctV6PBUGwNKoT/Q
 iujSzXuYQR3o3wlE309smg+vjBD+ewcdpAMRO2ff8poE9RHCUtvlfJDukU/6pHmBF54F
 AiBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763082510; x=1763687310;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=jhfohJEyVoqz7NXwUYG6FJY9wlR7kZwOnAJpskAxrkU=;
 b=hVa2FI4obDLOqIAdIefumJ2KMgIUHxiYyEMuJcqxRBg+bFbR3efJkSl4PGwdt67px9
 sxEcBn+0BcM+A18uNu9AUoLPIGfP/VwjNRAgIfWMV685cIL9bXj0FCtQnEE8wiM6qMQ5
 Zz+b/NAZO52+N6Ed9SKiZkyIHq0/ZTUZLfEhKCq8yw6u16M3RILG4Z2pGhZcrPS0u6ap
 lIygtCeR57Yqz7GNmFI2Jfx2kqSah0Fxj2Eoe8K1eoncw/dvOvd9xZLl3FHaRERULyvn
 6ZXPhNcZnnqswHiTNcys3PXoc9XRCtHXxRPMvJ6IJ0LbhjYGrUPfOuZXt9UE9i+Ebmn7
 rSBQ==
X-Gm-Message-State: AOJu0YwPpphwBPhtRSxC46M+/Y2CMe+1724oEjpASRKq6iO9zol3tBQM
 xq5L2s+6+QsmBMubjoWkWqPWppIDeGKKiZnqEIGFe04cla1ZMyV3FJrj9EudeSLN
X-Gm-Gg: ASbGnct7cv59Ft2kuQHRm3M5OPK4j9KdlknbWpndWoRNBgEzB95jEe3U/xZZQ3v14Dr
 sNJMUEm95EPEXRabMBIp0qDiH8XJe+5ZYWtFmDsz5Stf69z2A1XaDOQKbF+W40GApYkCt9VDl4x
 tbdGmVDzl17ORRjLiAAM2seZnj6oZZg5mFmSahf2wQaSmf3oc/h7AhiI62VIMBgH1JeRI4vnpwu
 kk631M6kkqM1eOH6eAxTyRaokN0FVy7Q+GiC1AXj2dzWvViBTp2c1LlKAr423aoxVLi4CkQ+Wpn
 ba7nmGZdXi8+ML7GQiyaRGpU+tpN8HN4YbuwRwnkHVvk+aA27rhutEgoXP48wvBg3Jiu0hZ8ZPl
 bBSJ1zrABE+FGHMCDT7WF+0g3K2O/npKxIcvW62B1MOPdoEERKB3axt8i9i6oD1GVfvchx16kOL
 rAnkxA3PNOx4VGZu0XfGEI6nWpjjnztR4YLncEc7ZmSNfk+tg1CXQxcjlF+WsXxA==
X-Google-Smtp-Source: AGHT+IGlJ9GIEjtD9XY1nJ+coc1E0+ec2CGinmj6GyqqUn25DzHW8anNkW/jTjo0xWp2eaupvOjTVw==
X-Received: by 2002:a05:6e02:1546:b0:433:6f74:58e1 with SMTP id
 e9e14a558f8ab-4348c867bfemr30586405ab.11.1763082510420; 
 Thu, 13 Nov 2025 17:08:30 -0800 (PST)
Received: from hp-eb845-g8.home.local
 (204-144-198-199.cgn.imoncommunications.net. [204.144.198.199])
 by smtp.gmail.com with ESMTPSA id
 8926c6da1cb9f-5b7bd364f83sm1302535173.64.2025.11.13.17.08.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 13 Nov 2025 17:08:30 -0800 (PST)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, lsandova@redhat.com, development@efficientek.com,
 Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v6 1/3] tests: Split ZFS ZSTD Test Into New File
Date: Thu, 13 Nov 2025 19:08:04 -0600
Message-ID: <20251114010808.105002-2-adhamilt@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20251114010808.105002-1-adhamilt@gmail.com>
References: <20251114010808.105002-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::135;
 envelope-from=adhamilt@gmail.com; helo=mail-il1-x135.google.com
X-Spam_score_int: 12
X-Spam_score: 1.2
X-Spam_bar: +
X-Spam_report: (1.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

U3BsaXQgWkZTIFpTVEQgdGVzdCBpbnRvIGl0cyBvd24gdGVzdCBzY3JpcHQuIEFkZCBhIGNoZWNr
CnRvIHRoZSBuZXcgdGVzdCBzY3JpcHQgdG8gc2VlIGlmIHRoZSB6ZnMgdXRpbGl0eSBpbnN0YWxs
ZWQKb24gdGhlIGhvc3Qgc3VwcG9ydHMgInpzdGQiIGNvbXByZXNzaW9uIGJlZm9yZSBydW5uaW5n
IHRoZQp0ZXN0IGFuZCBmYWlsIHRoZSB0ZXN0IGlmIG5vdC4gSXQgc2VlbXMgYXQgbGVhc3Qgc29t
ZQp6ZnMtZnVzZSBiaW5hcmllcyBkbyBub3Qgc3VwcG9ydCB6c3RkIGNvbXByZXNzaW9uIGFuZCB0
aGUgY3VycmVudAp0ZXN0IHdpbGwgZmFpbCBpbiB0aGF0IGNhc2UuIFNwbGl0dGluZyBpbnRvIGEg
bmV3IGZpbGUgd2lsbCBhdm9pZAptYXNraW5nIG90aGVyIHRlc3QgZmFpbHVyZXMgZHVlIHRvIG1p
c3NpbmcgenN0ZCBzdXBwb3J0LgoKU2lnbmVkLW9mZi1ieTogQW5kcmV3IEhhbWlsdG9uIDxhZGhh
bWlsdEBnbWFpbC5jb20+ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBv
cmFjbGUuY29tPgotLS0KIC5naXRpZ25vcmUgICAgICAgICAgICAgfCAgMSArCiBNYWtlZmlsZS51
dGlsLmRlZiAgICAgIHwgIDYgKysrKysrCiB0ZXN0cy96ZnNfdGVzdC5pbiAgICAgIHwgIDEgLQog
dGVzdHMvemZzX3pzdGRfdGVzdC5pbiB8IDMwICsrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KwogNCBmaWxlcyBjaGFuZ2VkLCAzNyBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCiBjcmVh
dGUgbW9kZSAxMDA2NDQgdGVzdHMvemZzX3pzdGRfdGVzdC5pbgoKZGlmZiAtLWdpdCBhLy5naXRp
Z25vcmUgYi8uZ2l0aWdub3JlCmluZGV4IDUyNGYyZTZkMC4uNjdhZDJkMjZkIDEwMDY0NAotLS0g
YS8uZ2l0aWdub3JlCisrKyBiLy5naXRpZ25vcmUKQEAgLTI4MywzICsyODMsNCBAQCB3aWR0aHNw
ZWMuYmluCiAveGZzX3Rlc3QKIC94emNvbXByZXNzX3Rlc3QKIC96ZnNfdGVzdAorL3pmc196c3Rk
X3Rlc3QKZGlmZiAtLWdpdCBhL01ha2VmaWxlLnV0aWwuZGVmIGIvTWFrZWZpbGUudXRpbC5kZWYK
aW5kZXggOTE3MjBlNjI3Li43YjkxYzBiNjEgMTAwNjQ0Ci0tLSBhL01ha2VmaWxlLnV0aWwuZGVm
CisrKyBiL01ha2VmaWxlLnV0aWwuZGVmCkBAIC05MTQsNiArOTE0LDEyIEBAIHNjcmlwdCA9IHsK
ICAgY29tbW9uID0gdGVzdHMvemZzX3Rlc3QuaW47CiB9OwogCitzY3JpcHQgPSB7CisgIHRlc3Rj
YXNlID0gbmF0aXZlOworICBuYW1lID0gemZzX3pzdGRfdGVzdDsKKyAgY29tbW9uID0gdGVzdHMv
emZzX3pzdGRfdGVzdC5pbjsKK307CisKIHNjcmlwdCA9IHsKICAgdGVzdGNhc2UgPSBuYXRpdmU7
CiAgIG5hbWUgPSBjcGlvX3Rlc3Q7CmRpZmYgLS1naXQgYS90ZXN0cy96ZnNfdGVzdC5pbiBiL3Rl
c3RzL3pmc190ZXN0LmluCmluZGV4IGUxY2I3NjZhNS4uY2Q1NDdiNGQyIDEwMDY0NAotLS0gYS90
ZXN0cy96ZnNfdGVzdC5pbgorKysgYi90ZXN0cy96ZnNfdGVzdC5pbgpAQCAtMTksNyArMTksNiBA
QCBmaQogIkBidWlsZGRpckAvZ3J1Yi1mcy10ZXN0ZXIiIHpmc19sempiCiAiQGJ1aWxkZGlyQC9n
cnViLWZzLXRlc3RlciIgemZzX2d6aXAKICJAYnVpbGRkaXJAL2dydWItZnMtdGVzdGVyIiB6ZnNf
emxlCi0iQGJ1aWxkZGlyQC9ncnViLWZzLXRlc3RlciIgemZzX3pzdGQKICJAYnVpbGRkaXJAL2dy
dWItZnMtdGVzdGVyIiB6ZnNfcmFpZHozCiAiQGJ1aWxkZGlyQC9ncnViLWZzLXRlc3RlciIgemZz
X3JhaWR6MgogIkBidWlsZGRpckAvZ3J1Yi1mcy10ZXN0ZXIiIHpmc19yYWlkegpkaWZmIC0tZ2l0
IGEvdGVzdHMvemZzX3pzdGRfdGVzdC5pbiBiL3Rlc3RzL3pmc196c3RkX3Rlc3QuaW4KbmV3IGZp
bGUgbW9kZSAxMDA2NDQKaW5kZXggMDAwMDAwMDAwLi5kNTY1NGQ3NjAKLS0tIC9kZXYvbnVsbAor
KysgYi90ZXN0cy96ZnNfenN0ZF90ZXN0LmluCkBAIC0wLDAgKzEsMzAgQEAKKyMhQEJVSUxEX1NI
RUJBTkdACisKK3NldCAtZQorCitpZiBbICJ4JEVVSUQiID0gIngiIF0gOyB0aGVuCisgIEVVSUQ9
YGlkIC11YAorZmkKKworaWYgWyAiJEVVSUQiICE9IDAgXSA7IHRoZW4KKyAgIGV4aXQgOTkKK2Zp
CisKK2lmICEgd2hpY2ggenBvb2wgPi9kZXYvbnVsbCAyPiYxOyB0aGVuCisgICBlY2hvICJ6cG9v
bCBub3QgaW5zdGFsbGVkOyBjYW5ub3QgdGVzdCB6ZnMuIgorICAgZXhpdCA5OQorZmkKKworaWYg
ISB3aGljaCB6ZnMgPi9kZXYvbnVsbCAyPiYxOyB0aGVuCisgICBlY2hvICJ6ZnMgbm90IGluc3Rh
bGxlZDsgY2Fubm90IHRlc3QgemZzLiIKKyAgIGV4aXQgOTkKK2ZpCisKKyMgSWYgWkZTIFpTVEQg
Y29tcHJlc3Npb24gaXMgbm90IHN1cHBvcnRlZCAoYXMgaXMgdGhlIGNhc2Ugd2l0aCB6ZnMtZnVz
ZQorIyBmb3IgZXhhbXBsZSBhdCB0aGUgdGltZSBvZiB3cml0aW5nKSB0aGVuIGZhaWwgZWFybHkg
dGhlIFpTVEQgY29tcHJlc3Npb24gdGVzdGluZy4KK2lmICEgemZzIGdldCAyPiYxIHwgZ3JlcCAt
RiAiY29tcHJlc3Npb24iIHwgZ3JlcCAtRiAienN0ZCI7IHRoZW4KKyAgIGVjaG8gInpmcyB6c3Rk
IGNvbXByZXNzaW9uIG5vdCBzdXBwb3J0ZWQ7IGNhbm5vdCB0ZXN0IHpmcyB6c3RkLiIKKyAgIGV4
aXQgOTkKK2ZpCisKKyJAYnVpbGRkaXJAL2dydWItZnMtdGVzdGVyIiB6ZnNfenN0ZAotLSAKMi40
My4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
