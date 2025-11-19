Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 49152CF58D3
	for <grub-devel@archiver.kernel.org>; Wed, 19 Nov 2025 19:50:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vLoBX-00079n-RT; Wed, 19 Nov 2025 14:49:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vLoBV-00078n-B5
 for grub-devel@gnu.org; Wed, 19 Nov 2025 14:49:45 -0500
Received: from mail-ed1-x534.google.com ([2a00:1450:4864:20::534])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vLoBT-0000FA-Ni
 for grub-devel@gnu.org; Wed, 19 Nov 2025 14:49:45 -0500
Received: by mail-ed1-x534.google.com with SMTP id
 4fb4d7f45d1cf-6419e6dab7fso78852a12.2
 for <grub-devel@gnu.org>; Wed, 19 Nov 2025 11:49:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1763581782;
 x=1764186582; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=eRsPakF1ndbaCa0mA7qBmQO1jzxD3WFx1yKWPypaekc=;
 b=lsiv4nov9YrF/kMrr90Q6s0yZQ2k3AEJB4mZowzZF948OuX8JnGZoFP6kxuXJr4LSi
 Eq6rm/MX6TLEO0xgSk3bzogqAkMEJ6sSl9guLDm35g9pcpS5EjqN2/uhxAx5eNP23sJf
 CXMYLQWh3d5NaKDfWw3tsIeyGugHjVKmZESnYue8KTFd4x3eFd5t84AhIXZ9Ch/Cv1c9
 DhftDZjEIhP558yfnzkAWS76LGp7sssc89zPCR56z8qsayKEubXdJqdQCI//uKHXgjwn
 M7hWBs5JLR5pKWl3LvI+sDml+v4tWBXjJF4BfLigPTBhVxC6T5cqq3mmwg6/3taYiHqh
 bOcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763581782; x=1764186582;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=eRsPakF1ndbaCa0mA7qBmQO1jzxD3WFx1yKWPypaekc=;
 b=vFAm02IhsinzfXOeypGtMqJN2B3or/pBEx8Bb8qfpNI+FXSFUFdPKFjevaxSoDta2f
 2DLzUQo6u9RNiAEUHyiibRQLJYk5knUynYxYUxVHbqBE04Q5Z0YXfNb+mEmbw+0awdBU
 nHju8QICMyqj2HbjJPQa1KyLN4wlsFXKe5nnM8T62Mgi1mIQ6AdQX2t6WlaeaYPhrXUc
 ZLcukJb067m9DadoSV3ZbCLnEfNv5zCyJupW9jfTTb3ZVE/0bCtmtCYMry5CDEngb7gp
 YLNX8vlZNlgeW09x06eaMX6URnBLo0wRyPTkh5vXUVfiaXtj4cbfu2fzVsr2pnqKrP9Q
 MwVg==
X-Gm-Message-State: AOJu0Yw2KGQSibVKQKeQN1RrMpaJFi9GDjzbDA++QsdbI3JaKKsVd5a+
 OHr9u1hqgBerDndxRd6e5IK+t37nQ2rTa7p3wsyPnaW2BTvFHFN535oaS2W9wLJWRAclaTEGlzt
 51/hcRg==
X-Gm-Gg: ASbGncv5AniycAuuDrVN/UMwBGpkHJ7qq9Zkea1POjO75NMRehGp8Jz5own8dTsJe6X
 6YYoHTdqrgIZ5d5SQWtjcsdXDhcENcr6V1thgaDkxcrXUaHr1mNKbOpfZg6Dwlc5fNkSV4aoDCH
 WGQfEhEOMI8vNBSdaQFmG4kVHKvhhimBvqbufLTsVFrmB/Zke+kmGIWF7D/jTnl9H826TbR4E8z
 qae7DWOBnemjURSrh8PyiTfIjlS7HGB46qvlxZLqKRPtEB7nq6Of4SvKYQ+eWXEN6D2V0URNhrQ
 VWClBuJq3gylixF5a3012Tl/rI6nAtIwhhqfbo0u57gZQZhnewzbX44jOoMA0zHVQUdMDzYO7fo
 7OD9hso+YsqyydbgUiQytvmPwqeGz8DM6FgYKOPx5+6cxjiO7nTav9oopoKJ4i/iOUC2i4A2Tu7
 U6dDMq57rv1NqGMWpyccvv3a0fY9qNjKVXreDN5FjmG7IIQJdZnvUmt3nh
X-Google-Smtp-Source: AGHT+IFGADsI/j56d9UQi+DNy8nVP48sTNZXx67rjY2joWZuSWISF6F5al4IcfO2V62C2ue1Mo2jxA==
X-Received: by 2002:a05:6402:2709:b0:640:b247:fede with SMTP id
 4fb4d7f45d1cf-645364464f2mr485887a12.29.1763581781631; 
 Wed, 19 Nov 2025 11:49:41 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.10])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-645363c56a4sm358343a12.15.2025.11.19.11.49.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 19 Nov 2025 11:49:41 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Mike Gilbert <floppym@gentoo.org>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v3 1/4] bootstrap: Run linguas.sh in bootstrap epilogue
Date: Wed, 19 Nov 2025 13:49:18 -0600
Message-Id: <20d27aed572a7ac127d0b4be4130ac7d47433f1f.1763581254.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1763581254.git.development@efficientek.com>
References: <cover.1763581254.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::534;
 envelope-from=development@efficientek.com; helo=mail-ed1-x534.google.com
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
