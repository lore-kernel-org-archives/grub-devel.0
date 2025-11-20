Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 184EBCFA442
	for <grub-devel@archiver.kernel.org>; Thu, 20 Nov 2025 18:57:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vM9qI-0001Bc-76; Thu, 20 Nov 2025 13:57:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vM9qG-0001BA-MB
 for grub-devel@gnu.org; Thu, 20 Nov 2025 13:57:16 -0500
Received: from mail-qk1-x72c.google.com ([2607:f8b0:4864:20::72c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vM9qF-0002rD-80
 for grub-devel@gnu.org; Thu, 20 Nov 2025 13:57:16 -0500
Received: by mail-qk1-x72c.google.com with SMTP id
 af79cd13be357-8b28f983333so114704185a.3
 for <grub-devel@gnu.org>; Thu, 20 Nov 2025 10:57:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1763665033;
 x=1764269833; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=c4peqDD0idmrcbKtTY5/m5KM27eVvXtaKqhu/vNd/8o=;
 b=KUNfBoW6iz/W6OLKBovGNCdCIhprZTe0lCd+WATPg8fEdZvsoLL52wAlyq1iIN+hmZ
 GK5c8Uf1caF7N3Xv2j995ABp7Y2/jUWiig+xf9dzLJfavcMUs1NAZC2n4PIT0u2ytVy8
 wNVlbANtE+BTD9QhpezTrqSNRcGIAmCHG62hleM2HkqndtDbbCXAbuRi06PKPTx5nnvb
 F+ek7KGwnXqEsz90qq66zG90UzD08kmmtsDuSf/ONLhCZXpv9HkAPi3mvPm/wcwugVUp
 vgVbqImq0aCcoa24YZHFzCEROeaoPNK+HvinLX/R+UgWwI0C9Sh5UEA9OW6CAx2M6i6A
 hneg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763665033; x=1764269833;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=c4peqDD0idmrcbKtTY5/m5KM27eVvXtaKqhu/vNd/8o=;
 b=rm80djH68mukPBcl+n628zQ7qa8coQ04/huZRqS5b3lcc7u0iekzL31iWp24tMjJEs
 p4v1cIjp+Eqedk/AsuFTSpjSNK/n9YtbizcE8rbuhVeL5QKKLIIB02bCEo8gbjuU0xNR
 7rwYWSo3DqVS7senZ+ZdUv8eLYrmLs4B8zK0xCBT61qd/WDAYp03bMMwqkQR7YQEK+6J
 Qu4VN5InXdSOUdZBja0ALgtB2mgXwWxCMfpyDpQ1h0XJ+nmDEHejqgcyUEseA2FBlStZ
 vIyBV9me5/A0MP1uI4ZrEGqpwqhUeDjaCCJChEFgc3Y5c2yRZTMPz0TYYWiE2pHoFQth
 rBWw==
X-Gm-Message-State: AOJu0YzGrjgiTd5lK+V2H8gBIdY13AAzy54OMbbEVmi9AFW6hNhG0iHH
 RXqggIYmggMVsVX7h8T1yHdzehe2MoMYKWWl1RG4nlkWj0Mdo2D0HXahkafoMHUhc6HFhh0hMJx
 K2NQ=
X-Gm-Gg: ASbGnctqlKEdmSGFWcJvjlaYeSceyJiCNq95/MzIdn06ee22uGa3gDBKnHaPeTN18kr
 7278YqHFUhsyaFZkrXKPZBbdgGQvVTvlv3DAGES96rPk21E+l4Wye4H/eRK+Oz5wtk1Z6NA3tpx
 +0iB5PtWK7fptd+eVjySEkPWwBs1hiyoHc+tECslCHNyOLjCiIsib4ngRffcvmf7uJUAdD3LYQQ
 xvczHwpSWUYBPizWSM5lpKhMCuIl8b9JcXAGxxkHcwbuk1NFi3TPzcGVDwle880CRkLEE7U312w
 ngHzNwjPj9yAUXZp92xKhG7m83sCDNplfSKYdYkFLGRulyDJo8rSs51+TGFiqzs9XW48N67z8zM
 KDYK4E+syroUUSEH3r4urOPyaw7ueGNAPkxMEwuRIID98OT8W7v5ShAjgtRgcNBuPqJJwIug++F
 D7KsyEtyBunB/EBjjLuyoaoPB1oL4529OEyR11mGxE4zenog==
X-Google-Smtp-Source: AGHT+IEnKTr93QO+zf8zrvSQnEEJNsG6Tiiz0wyAqy4v4bhk2gSv5tX82sIAfNLZWb6OxGQzzqQvVQ==
X-Received: by 2002:a05:620a:2915:b0:8b2:6eba:c43f with SMTP id
 af79cd13be357-8b327488152mr580677185a.70.1763665033561; 
 Thu, 20 Nov 2025 10:57:13 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-8b3294336besm206009085a.19.2025.11.20.10.57.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 20 Nov 2025 10:57:13 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Mike Gilbert <floppym@gentoo.org>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v4 3/4] bootstrap: Condense and simplify LINGUAS generation
Date: Thu, 20 Nov 2025 12:56:47 -0600
Message-Id: <966d24067f9778890a621008bc67c1fa06a1a505.1763664648.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1763664648.git.development@efficientek.com>
References: <cover.1763664648.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::72c;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72c.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

UmVtb3ZlIHVubmVjZXNzYXJ5IHN1YnNoZWxscy4gTG9vcCBvdmVyIGF1dG9nZW5lcmF0ZWQgcG8g
ZmlsZXMgb25seSBvbmNlLgpVc2UgZXhpc3RpbmcgTElOR1VBUyBjcmVhdGVkIGJ5IGJvb3RzdHJh
cCBpbnN0ZWFkIG9mIGZpbmRpbmcgcG8gZmlsZXMKYWdhaW4uCgpBZGQgd2dldCBhcyBhIHNvZnQg
cmVxdWlyZW1lbnQgbm93IHRoYXQgd2UgYXJlIHVzaW5nIGJvb3RzdHJhcCdzIGNvZGUKZm9yIHVw
ZGF0aW5nIHRyYW5zbGF0aW9uIGZpbGVzLiBUaGlzIHNob3VsZCBvbmx5IGJlIG5lZWRlZCBpZiB1
cGRhdGVkCnRyYW5zbGF0aW9ucyBhcmUgZGVzaXJlZCwgd2hpY2ggaXMgdGhlIGRlZmF1bHQuIFRo
ZXJlIHNob3VsZCBiZSBvbGRlcgp0cmFuc2xhdGlvbiBmaWxlcyBhbHJlYWR5LCBhbmQgd2dldCBp
cyBub3QgbmVjZXNzYXJ5IGlmIHRob3NlIHdpbGwKc3VmZmljZS4KClNpZ25lZC1vZmYtYnk6IEds
ZW5uIFdhc2hidXJuIDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+Ci0tLQogSU5TVEFMTCAg
ICAgICAgfCAgMSArCiBib290c3RyYXAuY29uZiB8IDIzICsrKysrKysrKysrLS0tLS0tLS0tLS0t
CiAyIGZpbGVzIGNoYW5nZWQsIDEyIGluc2VydGlvbnMoKyksIDEyIGRlbGV0aW9ucygtKQoKZGlm
ZiAtLWdpdCBhL0lOU1RBTEwgYi9JTlNUQUxMCmluZGV4IGY0OWJmZGQyZDBjNS4uMDU2ZTM2ZTA2
ZGYzIDEwMDY0NAotLS0gYS9JTlNUQUxMCisrKyBiL0lOU1RBTEwKQEAgLTI1LDYgKzI1LDcgQEAg
Y29uZmlndXJpbmcgdGhlIEdSVUIuCiAqIEZsZXggMi41LjM1IG9yIGxhdGVyCiAqIHBrZy1jb25m
aWcKICogR05VIHBhdGNoCisqIHdnZXQgKGZvciBkb3dubG9hZGluZyB1cGRhdGVkIHRyYW5zbGF0
aW9ucykKICogT3RoZXIgc3RhbmRhcmQgR05VL1VuaXggdG9vbHMKICogYSBsaWJjIHdpdGggbGFy
Z2UgZmlsZSBzdXBwb3J0IChlLmcuIGdsaWJjIDIuMSBvciBsYXRlcikKIApkaWZmIC0tZ2l0IGEv
Ym9vdHN0cmFwLmNvbmYgYi9ib290c3RyYXAuY29uZgppbmRleCA3OWQ0MjQ4Yzg0YWEuLjQwZTBi
MGNmNDdiYiAxMDA2NDQKLS0tIGEvYm9vdHN0cmFwLmNvbmYKKysrIGIvYm9vdHN0cmFwLmNvbmYK
QEAgLTExMywxNyArMTEzLDE2IEBAIGJvb3RzdHJhcF9lcGlsb2d1ZSAoKSB7CiAgICAgIyBsYW5n
dWFnZXMuCiAgICAgYXV0b2dlbmVyYXRlZD0iZW5AcXVvdCBlbkBoZWJyZXcgZGVAaGVicmV3IGVu
QGN5cmlsbGljIGVuQGdyZWVrIGVuQGFyYWJpYyBlbkBwaWdsYXRpbiBkZV9DSCIKIAotICAgIGZv
ciB4IGluICRhdXRvZ2VuZXJhdGVkOyBkbwotICAgICAgcm0gLWYgInBvLyR4LnBvIjsKLSAgICBk
b25lCi0KLSAgICAoCi0gICAgICAoCi0gICAgICAgIGNkIHBvICYmIGxzICoucG98IGN1dCAtZC4g
LWYxCi0gICAgICAgIGZvciB4IGluICRhdXRvZ2VuZXJhdGVkOyBkbwotICAgICAgICAgICAgZWNo
byAiJHgiOwotICAgICAgICBkb25lCi0gICAgICApIHwgc29ydCB8IHVuaXEgfCB4YXJncwotICAg
ICkgPnBvL0xJTkdVQVMKKyAgICB7CisgICAgICAjIE5PVEU6IHhhcmdzIGhhcyBubyBQT1NJWCBj
b21wbGlhbnQgd2F5IHRvIGF2b2lkIHJ1bm5pbmcgdGhlIHByb2dyYW0KKyAgICAgICMgZ2l2ZW4g
YXMgYW4gYXJndW1lbnQgd2hlbiB0aGVyZSBhcmUgbm8gaW5wdXQgbGluZXMuIFNvIGVuc3VyZSB0
aGF0CisgICAgICAjIGJhc2VuYW1lIGlzIGFsd2F5cyBydW4gd2l0aCBhdCBsZWFzdCBvbmUgYXJn
dW1lbnQsIHRoZSBlbXB0eSBzdHJpbmcsCisgICAgICAjIGFuZCBpZ25vcmUgdGhlIGZpcnN0IGxp
bmUgb2Ygb3V0cHV0LgorICAgICAgbHMgcG8vKi5wbyB8IHhhcmdzIC1MIDEwMCBiYXNlbmFtZSAt
cyAucG8gLWEgIiIgfCB0YWlsIC1uICsyCisgICAgICBmb3IgeCBpbiAkYXV0b2dlbmVyYXRlZDsg
ZG8KKyAgICAgICAgcm0gLWYgInBvLyR4LnBvIgorICAgICAgICBlY2hvICIkeCIKKyAgICAgIGRv
bmUKKyAgICB9IHwgc29ydCB8IHVuaXEgfCB4YXJncyA+cG8vTElOR1VBUwogICBmaQogfQotLSAK
Mi4zNC4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
