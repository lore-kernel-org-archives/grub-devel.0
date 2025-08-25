Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C0B17CA0EED
	for <grub-devel@archiver.kernel.org>; Mon, 25 Aug 2025 02:38:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uqN6M-0006E5-Kj; Sun, 24 Aug 2025 22:38:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uqN6L-0006DS-83
 for grub-devel@gnu.org; Sun, 24 Aug 2025 22:38:29 -0400
Received: from mail-il1-x12a.google.com ([2607:f8b0:4864:20::12a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uqN6J-0006Hf-Gn
 for grub-devel@gnu.org; Sun, 24 Aug 2025 22:38:28 -0400
Received: by mail-il1-x12a.google.com with SMTP id
 e9e14a558f8ab-3ea8b3a64a7so7939095ab.0
 for <grub-devel@gnu.org>; Sun, 24 Aug 2025 19:38:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1756089504; x=1756694304; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=tQuMYtaaM0SoYWAQx1TnmaNHeyl+JfYyrap/VlYb6BA=;
 b=ApRNNyK2x2LZWqsQieg3Eg+yJlDTTRHT++P3sFR2wvjc6XpGFmz36PugU0ihNEPPQS
 2UqPG8rm+dg8WuxXbKt6/uVuq0HHmuB1vQljotyXtWifMtZtjpfvJanFTosQmf0dH5HX
 mNmCfa6Lp/PNrMg91B5VXQZZcUguzKMx9+8c3gXIX4yF1/eXvgbEyLqEX1uGjAr8Bstw
 U9+AldABFWh0R0Lnsb67sK+4A0eoqZUkW9y1fKxkzzUCXhYg6k1xwNzCaofiBtKI5Z0U
 PF0CIQWiy4zDsuOzALWL18FBcSQDP79iWoLjiBk+4n8P9udrMS6FIgBknMWMU/320MJ3
 rcJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756089504; x=1756694304;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=tQuMYtaaM0SoYWAQx1TnmaNHeyl+JfYyrap/VlYb6BA=;
 b=d+h3k4kmy/CxIgMolsGYf5V8B/DH3gdBb7LJIBtAI9IozIM6HMuiMny5D0ipjM+1lI
 4ak/hq+cpq1YipFMEaD6UkcLJx4a7hwWj1y+knS3ai/GlcX1to6IY/xrG12Hbu+fow8O
 V2I20jmOIZrQdJWRIrMPrehRrEj7escp3A27T9WdayNLWdrLqcqglsGAGBeAvdnQ5PHV
 F8Fq3zZ5rIwl4sdU1O2svS9x3qCU1le7pkTXQb8vK9Dm/X0vkbHfw9iHciYBjadp1Zm6
 DRQaQhZ1R3mzvxhxO0wTrRmL4vCR99X6/QzdX+ta2T7w45l7jl6qy0EsOMdoGPT7FtGq
 iskg==
X-Gm-Message-State: AOJu0YzGndkujXwcKlujbcsN9sabg5LLcqimc84WWToOON5n1d4iyfhI
 Dsa4kk3gNMkAZqj3pnq4Z4IWweEG2b4FeA1cHAaUwAuxmvs+iM9PWwgWjH2i2k+b
X-Gm-Gg: ASbGncsB4ywbulZ2roEIf4pQaHIMClnzvfbyXFXK0LuRT0UGTOKhQ8SboQMCNJNfkUk
 M1sZeHiu9MZ1J2GB98snkKwPfFWZf0d/RQvpIHTB8LTyMKm100n7NcJnpAfdquoPrR1Kcpysy8f
 34EBlQQOyV/Qub9O04JyIxskco2pq8VTk0R8+MZiKkIm5N/5XPBhB1kwUqyfamv/7Bl+5yFN0YX
 rNhS7ZQFmCZWWzazAUCWGbXPCLSOal5HkLo1q3lw4otk0c5CGoFl95JbRjWThMXyfrx2vzJOjBx
 rH2RZfec0sG3o/jyqfekWGjTsjliySJZll7MJYiL9dWgbGT9BBdo3lX6f047R4UZXN2D58LxMxK
 K8gj3EaqMfMU7W6ZaT2TZqBEtY6KLa581AaqgMT2WM/bf1p6puMi/gIJ8skoyd1W3gpsDl+oIqZ
 cUE9btOnyEwg==
X-Google-Smtp-Source: AGHT+IGFkKXLonElxECkYUgXvANuXG3i+FhVAjr3Va3w3opd21IjK1jQjgux6WLvjNGDd8u/rwl2PQ==
X-Received: by 2002:a05:6e02:1947:b0:3ec:461f:fccb with SMTP id
 e9e14a558f8ab-3ec461fff1dmr31450975ab.8.1756089504247; 
 Sun, 24 Aug 2025 19:38:24 -0700 (PDT)
Received: from a9342.home.local (204-144-198-4.cgn.imoncommunications.net.
 [204.144.198.4]) by smtp.gmail.com with ESMTPSA id
 e9e14a558f8ab-3ea4bcb60a2sm42307605ab.6.2025.08.24.19.38.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 24 Aug 2025 19:38:23 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com,
	Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH 1/3] tests: Split ZFS ZSTD Test Into New File
Date: Sun, 24 Aug 2025 21:38:12 -0500
Message-Id: <20250825023814.128441-2-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20250825023814.128441-1-adhamilt@gmail.com>
References: <20250825023814.128441-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::12a;
 envelope-from=adhamilt@gmail.com; helo=mail-il1-x12a.google.com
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

U3BsaXQgWkZTIFpTVEQgdGVzdCBpbnRvIGl0cyBvd24gdGVzdCBzY3JpcHQuIEFkZCBhIGNoZWNr
CnRvIHRoZSBuZXcgdGVzdCBzY3JpcHQgdG8gc2VlIGlmIHRoZSB6ZnMgdXRpbGl0eSBpbnN0YWxs
ZWQKb24gdGhlIGhvc3Qgc3VwcG9ydHMgInpzdGQiIGNvbXByZXNzaW9uIGJlZm9yZSBydW5uaW5n
IHRoZQp0ZXN0IGFuZCBza2lwIHRoZSB0ZXN0IGlmIG5vdC4gSXQgc2VlbXMgYXQgbGVhc3Qgc29t
ZSB6ZnMtZnVzZQpiaW5hcmllcyBkbyBub3Qgc3VwcG9ydCB6c3RkIGNvbXByZXNzaW9uIGFuZCB0
aGUgY3VycmVudCB0ZXN0CndpbGwgZmFpbCBpbiB0aGF0IGNhc2UuIFNwbGl0dGluZyBpbnRvIGEg
bmV3IGZpbGUgd2lsbCBhdm9pZAptYXNraW5nIG90aGVyIHRlc3QgZmFpbHVyZXMgZHVlIHRvIG1p
c3NpbmcgenN0ZCBzdXBwb3J0LgoKU2lnbmVkLW9mZi1ieTogQW5kcmV3IEhhbWlsdG9uIDxhZGhh
bWlsdEBnbWFpbC5jb20+Ci0tLQogLmdpdGlnbm9yZSAgICAgICAgICAgICB8ICA3ICsrKysrKysK
IE1ha2VmaWxlLnV0aWwuZGVmICAgICAgfCAgNiArKysrKysKIHRlc3RzL3pmc190ZXN0LmluICAg
ICAgfCAgMSAtCiB0ZXN0cy96ZnNfenN0ZF90ZXN0LmluIHwgMzAgKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrCiA0IGZpbGVzIGNoYW5nZWQsIDQzIGluc2VydGlvbnMoKyksIDEgZGVsZXRp
b24oLSkKIGNyZWF0ZSBtb2RlIDEwMDY0NCB0ZXN0cy96ZnNfenN0ZF90ZXN0LmluCgpkaWZmIC0t
Z2l0IGEvLmdpdGlnbm9yZSBiLy5naXRpZ25vcmUKaW5kZXggNTI0ZjJlNmQwLi40NzgyMDIzNzgg
MTAwNjQ0Ci0tLSBhLy5naXRpZ25vcmUKKysrIGIvLmdpdGlnbm9yZQpAQCAtNjIsNiArNjIsNyBA
QCB3aWR0aHNwZWMuYmluCiAvMDBfaGVhZGVyCiAvMTBfKgogLzIwX2xpbnV4X3hlbgorLzI1X2Js
aQogLzMwX29zLXByb2JlcgogLzMwX3VlZmktZmlybXdhcmUKIC80MF9jdXN0b20KQEAgLTc0LDYg
Kzc1LDcgQEAgd2lkdGhzcGVjLmJpbgogL2FjbG9jYWwubTQKIC9haGNpX3Rlc3QKIC9hc2NpaS5o
CisvYXNuMV90ZXN0CiAvYXV0b200dGUuY2FjaGUvCiAvYnRyZnNfdGVzdAogL2J1aWxkLWF1eC8K
QEAgLTE4MCwxMSArMTgyLDEzIEBAIHdpZHRoc3BlYy5iaW4KIC9ncnViLXNjcmlwdC1jaGVjay5l
eGUKIC9ncnViLXNldC1kZWZhdWx0CiAvZ3J1Yi1zaGVsbAorL2dydWItc2hlbGwtbHVrcy10ZXN0
ZXIKIC9ncnViLXNoZWxsLXRlc3RlcgogL2dydWItc3BhcmM2NC1zZXR1cAogL2dydWItc3BhcmM2
NC1zZXR1cC5leGUKIC9ncnViLXN5c2xpbnV4MmNmZwogL2dydWItc3lzbGludXgyY2ZnLmV4ZQor
L2dydWJfY21kX2NyeXB0b21vdW50CiAvZ3J1Yl9jbWRfZGF0ZQogL2dydWJfY21kX2VjaG8KIC9n
cnViX2NtZF9yZWdleHAKQEAgLTI2Niw2ICsyNzAsNyBAQCB3aWR0aHNwZWMuYmluCiAvcHNlcmll
c190ZXN0CiAvcmVpc2VyZnNfdGVzdAogL3JvbWZzX3Rlc3QKKy9zZXJpYWxfdGVzdAogL3NxdWFz
aGZzX3Rlc3QKIC9zdGFtcC1oCiAvc3RhbXAtaC5pbgpAQCAtMjc2LDYgKzI4MSw3IEBAIHdpZHRo
c3BlYy5iaW4KIC90ZXN0X3Vuc2V0CiAvdGVzdHMvc3lzbGludXgvdWJ1bnR1MTAuMDRfZ3J1Yi5j
ZmcKIC90ZXhpbmZvLnRleAorL3RwbTJfa2V5X3Byb3RlY3Rvcl90ZXN0CiAvdWRmX3Rlc3QKIC91
aGNpX3Rlc3QKIC91dGlsL2Jhc2gtY29tcGxldGlvbi5kL2dydWIKQEAgLTI4MywzICsyODksNCBA
QCB3aWR0aHNwZWMuYmluCiAveGZzX3Rlc3QKIC94emNvbXByZXNzX3Rlc3QKIC96ZnNfdGVzdAor
L3pmc196c3RkX3Rlc3QKZGlmZiAtLWdpdCBhL01ha2VmaWxlLnV0aWwuZGVmIGIvTWFrZWZpbGUu
dXRpbC5kZWYKaW5kZXggMDM4MjUzYjM3Li43MDNlOGMwOGQgMTAwNjQ0Ci0tLSBhL01ha2VmaWxl
LnV0aWwuZGVmCisrKyBiL01ha2VmaWxlLnV0aWwuZGVmCkBAIC05MTEsNiArOTExLDEyIEBAIHNj
cmlwdCA9IHsKICAgY29tbW9uID0gdGVzdHMvemZzX3Rlc3QuaW47CiB9OwogCitzY3JpcHQgPSB7
CisgIHRlc3RjYXNlID0gbmF0aXZlOworICBuYW1lID0gemZzX3pzdGRfdGVzdDsKKyAgY29tbW9u
ID0gdGVzdHMvemZzX3pzdGRfdGVzdC5pbjsKK307CisKIHNjcmlwdCA9IHsKICAgdGVzdGNhc2Ug
PSBuYXRpdmU7CiAgIG5hbWUgPSBjcGlvX3Rlc3Q7CmRpZmYgLS1naXQgYS90ZXN0cy96ZnNfdGVz
dC5pbiBiL3Rlc3RzL3pmc190ZXN0LmluCmluZGV4IDBkMGE1N2Y3ZC4uNThjYzI1YjIyIDEwMDY0
NAotLS0gYS90ZXN0cy96ZnNfdGVzdC5pbgorKysgYi90ZXN0cy96ZnNfdGVzdC5pbgpAQCAtMTks
NyArMTksNiBAQCBmaQogIkBidWlsZGRpckAvZ3J1Yi1mcy10ZXN0ZXIiIHpmc19sempiCiAiQGJ1
aWxkZGlyQC9ncnViLWZzLXRlc3RlciIgemZzX2d6aXAKICJAYnVpbGRkaXJAL2dydWItZnMtdGVz
dGVyIiB6ZnNfemxlCi0iQGJ1aWxkZGlyQC9ncnViLWZzLXRlc3RlciIgemZzX3pzdGQKICJAYnVp
bGRkaXJAL2dydWItZnMtdGVzdGVyIiB6ZnNfcmFpZHozCiAiQGJ1aWxkZGlyQC9ncnViLWZzLXRl
c3RlciIgemZzX3JhaWR6MgogIkBidWlsZGRpckAvZ3J1Yi1mcy10ZXN0ZXIiIHpmc19yYWlkegpk
aWZmIC0tZ2l0IGEvdGVzdHMvemZzX3pzdGRfdGVzdC5pbiBiL3Rlc3RzL3pmc196c3RkX3Rlc3Qu
aW4KbmV3IGZpbGUgbW9kZSAxMDA2NDQKaW5kZXggMDAwMDAwMDAwLi4xYjhhMjAyMTIKLS0tIC9k
ZXYvbnVsbAorKysgYi90ZXN0cy96ZnNfenN0ZF90ZXN0LmluCkBAIC0wLDAgKzEsMzAgQEAKKyMh
QEJVSUxEX1NIRUJBTkdACisKK3NldCAtZQorCitpZiBbICJ4JEVVSUQiID0gIngiIF0gOyB0aGVu
CisgIEVVSUQ9YGlkIC11YAorZmkKKworaWYgWyAiJEVVSUQiICE9IDAgXSA7IHRoZW4KKyAgIGV4
aXQgOTkKK2ZpCisKK2lmICEgd2hpY2ggenBvb2wgPi9kZXYvbnVsbCAyPiYxOyB0aGVuCisgICBl
Y2hvICJ6cG9vbCBub3QgaW5zdGFsbGVkOyBjYW5ub3QgdGVzdCB6ZnMuIgorICAgZXhpdCA5OQor
ZmkKKworaWYgISB3aGljaCB6ZnMgPi9kZXYvbnVsbCAyPiYxOyB0aGVuCisgICBlY2hvICJ6ZnMg
bm90IGluc3RhbGxlZDsgY2Fubm90IHRlc3QgemZzLiIKKyAgIGV4aXQgOTkKK2ZpCisKKyMgSWYg
T3BlblpGUyBpcyBub3QgaW5zdGFsbGVkIChvbmx5IHpmcy1mdXNlIGZvciBleGFtcGxlKSB0aGVu
CisjIHNraXAgWlNURCBjb21wcmVzc2lvbiB0ZXN0aW5nLgoraWYgISB6ZnMgZ2V0IDI+JjEgfCBn
cmVwIC1GICJjb21wcmVzc2lvbiIgfCBncmVwIC1GICJ6c3RkIjsgdGhlbgorICAgZWNobyAiemZz
IHpzdGQgY29tcHJlc3Npb24gbm90IHN1cHBvcnRlZDsgY2Fubm90IHRlc3QgemZzIHpzdGQuIgor
ICAgZXhpdCA3NworZmkKKworIkBidWlsZGRpckAvZ3J1Yi1mcy10ZXN0ZXIiIHpmc196c3RkCi0t
IAoyLjM5LjUKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
