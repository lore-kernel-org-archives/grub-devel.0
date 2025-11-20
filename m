Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1DACCCFA441
	for <grub-devel@archiver.kernel.org>; Thu, 20 Nov 2025 18:57:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vM9qE-0001Ap-Qx; Thu, 20 Nov 2025 13:57:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vM9qD-0001AD-2E
 for grub-devel@gnu.org; Thu, 20 Nov 2025 13:57:13 -0500
Received: from mail-qk1-x72a.google.com ([2607:f8b0:4864:20::72a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vM9qB-0002qR-I6
 for grub-devel@gnu.org; Thu, 20 Nov 2025 13:57:12 -0500
Received: by mail-qk1-x72a.google.com with SMTP id
 af79cd13be357-8b25ed53fcbso163874585a.0
 for <grub-devel@gnu.org>; Thu, 20 Nov 2025 10:57:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1763665030;
 x=1764269830; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=eRsPakF1ndbaCa0mA7qBmQO1jzxD3WFx1yKWPypaekc=;
 b=nqkoY8tu4J703lJx/1ROhrMxaDT5bVl7Li7IQQ7T/fSqV8IsZajAC8h5/KD381a+TH
 70RJKxVrWFuurjyRUEJI/JRyf3tgam+5BTR/1ce0+TF1nP4/InnCcyk5ZfzTlQzpGHyO
 UiQu3j+605KZinzrKii740V8joOzCfYp0lyx3eGH5DXVu6EiBJMOB94MqjtwPZeHjrLk
 g7ic2ZOmoL8OYEtH/d2tZRBO+Mupyh++ubT/vf4Ew7OvCuVu+/E8JKMSBY0gLx7wL7sK
 JO5rv8lu4UNY+uspI2l/y2ijH24d3SqWQYg+S3+lLzvXSiKOCa+JY2yDvdSelvUderIS
 kbsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763665030; x=1764269830;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=eRsPakF1ndbaCa0mA7qBmQO1jzxD3WFx1yKWPypaekc=;
 b=l2J1gUHI9fVI3rIBt7BHIQ+Vao2mkzUTd/MnfInlgheG3WezM+9GBJ50huXRvKQ/FP
 H23of6TBJPUVBtEB2/QTTxTedqbNp9OtMgTzUw/qWGwHecYFehP9UjrbvLQGKa+SvvkG
 edBvWp3wbbJ0BMKXd7KNvUbwxZ0SECitYKAnVqJhMPp3rv7uUG4N2P4mUyBhGhQFY/w3
 NcWKDhBg0RYhEPHh0UyLx0cAofB+NFvhSOg0XXcDOsSb2qV//k2y/4vvaCKacE/aerf8
 XbOf9gBOXYPoNrcV3Sj6pACoYukJeB0lrvYQAVDr8pzvfdltwJD2QOATmDnQooXp9O9+
 IINw==
X-Gm-Message-State: AOJu0Yzs42bf7ZhazxAiu+oDqgrelSfMIKx7jshWfgz6JuXa0Uu3Lf9O
 PbQaL5k5+2/ofDz7j9wZX7kInm/3UfQx3i49Ut/muICR5DLwLjjUGHgMPFnooAgIFrliiqDtutZ
 2t6A=
X-Gm-Gg: ASbGnctgZL9ObJCYgGZGsJ9sAAwmBsk2F/YrMJa2+Td7QBagzQT0xChg9MEPs7fLY34
 wjAGhi9K+LchY1rnP4jwtase1QrolmcJjM1/MaO1SmWSSbrTQBTKKDE1iIzf6XfLJYHm+EjpY3l
 CkK1V0LH4ONh2KrvimpzuUuYi+bGvlwpmANXBH9lHlPkN1GkUhcMQhuRWdIgfAiz+AX11xiAtH+
 a3TGTkEaq3Qwwo/bstX2SZNDPlKpw1Z1Mbvb/jPBUlN1pvzyDZuADN/D37Tg/WDMIY6aW6+rpB8
 8CfPoHGjDL+OwK7PFpnTjy2ou5xUsdovYbAewBwq2EVrqPrhVjy0lsQYx+bJ7wVR1227dEj6EXM
 yM4gcnUe64YJzjYhHCABHy0auZD6SB/pQ9esIorNlctMtSVtVynIWaHh99DuycKByjs9BaoBRo+
 6uegYn0rnhjocrJmpht+N4ZKXrZO1ioSZ0Grs=
X-Google-Smtp-Source: AGHT+IEfqcdCRAw8jzbBvgjMQNKus4NloplaQHLz259GTSyBTWpaX7Ugk0cqU6UyIjXHY+6QPl+7PQ==
X-Received: by 2002:a05:620a:2682:b0:8b2:1f8d:f115 with SMTP id
 af79cd13be357-8b32747f4f4mr551039785a.65.1763665030169; 
 Thu, 20 Nov 2025 10:57:10 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-8b3294336besm206009085a.19.2025.11.20.10.57.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 20 Nov 2025 10:57:09 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Mike Gilbert <floppym@gentoo.org>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v4 1/4] bootstrap: Run linguas.sh in bootstrap epilogue
Date: Thu, 20 Nov 2025 12:56:45 -0600
Message-Id: <20d27aed572a7ac127d0b4be4130ac7d47433f1f.1763664648.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1763664648.git.development@efficientek.com>
References: <cover.1763664648.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::72a;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72a.google.com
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

SGVyZXRvZm9yZSwgbGluZ3Vhcy5zaCBoYWQgdG8gYmUgcnVuIGJ5IHRoZSB1c2VyIGFuZCBhIGNv
bW1vbiBtaXN0YWtlCm1hZGUgd2hlbiBidWlsZGluZyBHUlVCIHdhcyB0byBub3QgcnVuIHRoZSBj
b21tYW5kLiBCeSBhZGRpbmcgaXQgdG8KdGhlIGJvb3RzdHJhcCBlcGlsb2d1ZSBpdCB3aWxsIGJ5
IGRlZmF1bHQgZ2V0IHJ1biBhdCB0aGUgZW5kIG9mIHRoZQpib290c3RyYXAgc2NyaXB0LiBUaGUg
dXNlciBubyBsb25nZXIgbmVlZHMgdG8gcmVtZW1iZXIgdG8gcnVuIGl0LgpJZiB0aGUgLS1za2lw
LXBvIG9wdGlvbiBpcyBwYXNzZWQgdG8gYm9vdHN0cmFwLCBkbyBub3QgcnVuIGxpbmd1YXMuc2gu
ClRoaXMgYWxsb3dzIGZvciBib290c3RyYXAgdG8gYmUgcnVuIHdpdGhvdXQgdXBkYXRpbmcgdGhl
IHRyYW5zbGF0aW9ucywKd2hpY2ggbWlnaHQgYmUgZGVzaXJlZCBpbiB0aGUgZnV0dXJlIGlmIHdl
IHRyYWNrIHBvIGZpbGVzIHNvIHRoYXQKdHJhbnNsYXRpb25zIGNhbiBiZSB1c2VkIGFzIHRoZXkg
d2VyZSBhdCB0aW1lIG9mIHJlbGVhc2UuCgpVcGRhdGUgSU5TVEFMTCBmaWxlIHRvIHJlZmxlY3Qg
dGhhdCBpdCBpcyBubyBsb25nZXIgbmVjZXNzYXJ5IHRvIHJ1bgpsaW5ndWFzLnNoLiBBbHNvLCBm
aXggYSBsaXN0IG51bWJlcmluZyBlcnJvci4KCkZpeGVzOiA5ZjczZWJkNDliZSAoKiBJTlNUQUxM
OiBEb2N1bWVudCBsaW5ndWFzLnNoLikKU2lnbmVkLW9mZi1ieTogR2xlbm4gV2FzaGJ1cm4gPGRl
dmVsb3BtZW50QGVmZmljaWVudGVrLmNvbT4KLS0tCiBJTlNUQUxMICAgICAgICB8IDE3ICsrKysr
KystLS0tLS0tLS0tCiBib290c3RyYXAuY29uZiB8ICA4ICsrKysrKystCiAyIGZpbGVzIGNoYW5n
ZWQsIDE0IGluc2VydGlvbnMoKyksIDExIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL0lOU1RB
TEwgYi9JTlNUQUxMCmluZGV4IDIyYjY4Y2I2Yzc2Ni4uZjQ5YmZkZDJkMGM1IDEwMDY0NAotLS0g
YS9JTlNUQUxMCisrKyBiL0lOU1RBTEwKQEAgLTE0MCwxNSArMTQwLDEyIEBAIFRoZSBzaW1wbGVz
dCB3YXkgdG8gY29tcGlsZSB0aGlzIHBhY2thZ2UgaXM6CiAKICAgMS4gYGNkJyB0byB0aGUgZGly
ZWN0b3J5IGNvbnRhaW5pbmcgdGhlIHBhY2thZ2UncyBzb3VyY2UgY29kZS4KIAotICAyLiBTa2lw
IHRoaXMgYW5kIGZvbGxvd2luZyBzdGVwIGlmIHlvdSB1c2UgcmVsZWFzZSB0YXJiYWxsIGFuZCBw
cm9jZWVkIHRvCi0gICAgIHN0ZXAgNC4gSWYgeW91IHdhbnQgdHJhbnNsYXRpb25zIHR5cGUgYC4v
bGluZ3Vhcy5zaCcuCi0gIAotICAzLiBUeXBlIGAuL2Jvb3RzdHJhcCcuCisgIDIuIFR5cGUgYC4v
Ym9vdHN0cmFwJy4KIAogICAgICBUaGUgYXV0b2dlbi5zaCAoY2FsbGVkIGJ5IGJvb3RzdHJhcCkg
dXNlcyBweXRob24uIEJ5IGRlZmF1bHQgYXV0b2RldGVjdAogICAgICBpdCwgYnV0IGl0IGNhbiBi
ZSBvdmVycmlkZGVuIGJ5IHNldHRpbmcgdGhlIFBZVEhPTiB2YXJpYWJsZS4KIAotICA0LiBUeXBl
IGAuL2NvbmZpZ3VyZScgdG8gY29uZmlndXJlIHRoZSBwYWNrYWdlIGZvciB5b3VyIHN5c3RlbS4K
KyAgMy4gVHlwZSBgLi9jb25maWd1cmUnIHRvIGNvbmZpZ3VyZSB0aGUgcGFja2FnZSBmb3IgeW91
ciBzeXN0ZW0uCiAgICAgIElmIHlvdSdyZSB1c2luZyBgY3NoJyBvbiBhbiBvbGQgdmVyc2lvbiBv
ZiBTeXN0ZW0gViwgeW91IG1pZ2h0CiAgICAgIG5lZWQgdG8gdHlwZSBgc2ggLi9jb25maWd1cmUn
IGluc3RlYWQgdG8gcHJldmVudCBgY3NoJyBmcm9tIHRyeWluZwogICAgICB0byBleGVjdXRlIGBj
b25maWd1cmUnIGl0c2VsZi4KQEAgLTE1NiwxOSArMTUzLDE5IEBAIFRoZSBzaW1wbGVzdCB3YXkg
dG8gY29tcGlsZSB0aGlzIHBhY2thZ2UgaXM6CiAgICAgIFJ1bm5pbmcgYGNvbmZpZ3VyZScgdGFr
ZXMgYXdoaWxlLiAgV2hpbGUgcnVubmluZywgaXQgcHJpbnRzIHNvbWUKICAgICAgbWVzc2FnZXMg
dGVsbGluZyB3aGljaCBmZWF0dXJlcyBpdCBpcyBjaGVja2luZyBmb3IuCiAKLSAgNi4gVHlwZSBg
bWFrZScgdG8gY29tcGlsZSB0aGUgcGFja2FnZS4KKyAgNC4gVHlwZSBgbWFrZScgdG8gY29tcGls
ZSB0aGUgcGFja2FnZS4KIAotICA3LiBPcHRpb25hbGx5LCB0eXBlIGBtYWtlIGNoZWNrJyB0byBy
dW4gYW55IHNlbGYtdGVzdHMgdGhhdCBjb21lIHdpdGgKKyAgNS4gT3B0aW9uYWxseSwgdHlwZSBg
bWFrZSBjaGVjaycgdG8gcnVuIGFueSBzZWxmLXRlc3RzIHRoYXQgY29tZSB3aXRoCiAgICAgIHRo
ZSBwYWNrYWdlLiBOb3RlIHRoYXQgbWFueSBvZiB0aGUgdGVzdHMgcmVxdWlyZSByb290IHByaXZp
bGVnZXMgaW4KICAgICAgb3JkZXIgdG8gcnVuLgogCi0gIDguIFR5cGUgYG1ha2UgaW5zdGFsbCcg
dG8gaW5zdGFsbCB0aGUgcHJvZ3JhbXMgYW5kIGFueSBkYXRhIGZpbGVzIGFuZAorICA2LiBUeXBl
IGBtYWtlIGluc3RhbGwnIHRvIGluc3RhbGwgdGhlIHByb2dyYW1zIGFuZCBhbnkgZGF0YSBmaWxl
cyBhbmQKICAgICAgZG9jdW1lbnRhdGlvbi4KIAotICA5LiBUeXBlIGBtYWtlIGh0bWwnIG9yIGBt
YWtlIHBkZicgdG8gZ2VuZXJhdGUgdGhlIGh0bWwgb3IgcGRmCisgIDcuIFR5cGUgYG1ha2UgaHRt
bCcgb3IgYG1ha2UgcGRmJyB0byBnZW5lcmF0ZSB0aGUgaHRtbCBvciBwZGYKICAgICAgZG9jdW1l
bnRhdGlvbi4gIE5vdGUsIHRoZXNlIGFyZSBub3QgYnVpbHQgYnkgZGVmYXVsdC4KIAotIDEwLiBZ
b3UgY2FuIHJlbW92ZSB0aGUgcHJvZ3JhbSBiaW5hcmllcyBhbmQgb2JqZWN0IGZpbGVzIGZyb20g
dGhlCisgIDguIFlvdSBjYW4gcmVtb3ZlIHRoZSBwcm9ncmFtIGJpbmFyaWVzIGFuZCBvYmplY3Qg
ZmlsZXMgZnJvbSB0aGUKICAgICAgc291cmNlIGNvZGUgZGlyZWN0b3J5IGJ5IHR5cGluZyBgbWFr
ZSBjbGVhbicuICBUbyBhbHNvIHJlbW92ZSB0aGUKICAgICAgZmlsZXMgdGhhdCBgY29uZmlndXJl
JyBjcmVhdGVkIChzbyB5b3UgY2FuIGNvbXBpbGUgdGhlIHBhY2thZ2UgZm9yCiAgICAgIGEgZGlm
ZmVyZW50IGtpbmQgb2YgY29tcHV0ZXIpLCB0eXBlIGBtYWtlIGRpc3RjbGVhbicuICBUaGVyZSBp
cwpkaWZmIC0tZ2l0IGEvYm9vdHN0cmFwLmNvbmYgYi9ib290c3RyYXAuY29uZgppbmRleCA4ZWZm
MzViNDVkNWQuLmU4OTQ2NjZmZDI1MiAxMDA2NDQKLS0tIGEvYm9vdHN0cmFwLmNvbmYKKysrIGIv
Ym9vdHN0cmFwLmNvbmYKQEAgLTYzLDcgKzYzLDcgQEAgY2hlY2tvdXRfb25seV9maWxlPQogY29w
eT10cnVlCiB2Y19pZ25vcmU9CiAKLVNLSVBfUE89dAorU0tJUF9QTz1uCiAKICMgQnVpbGQgcHJl
cmVxdWlzaXRlcwogYnVpbGRyZXE9IlwKQEAgLTEwOCw0ICsxMDgsMTAgQEAgYm9vdHN0cmFwX3Bv
c3RfaW1wb3J0X2hvb2sgKCkgewogCiBib290c3RyYXBfZXBpbG9ndWUgKCkgewogICBtdiBJTlNU
QUxMLmdydWIgSU5TVEFMTAorCisgICMgVXBkYXRlIHRyYW5zbGF0aW9uIGZpbGVzIGFuZCBjcmVh
dGUgTElOR1VBUyBmaWxlIHVzZWQgdG8gZGV0ZXJtaW5lCisgICMgdGhlIHNldCBvZiBsYW5ndWFn
ZXMgdXNlZCB0byB0cmFuc2xhdGUuCisgIGlmIFsgIngkU0tJUF9QTyIgPSAieG4iIF07IHRoZW4K
KyAgICAuL2xpbmd1YXMuc2gKKyAgZmkKIH0KLS0gCjIuMzQuMQoKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
