Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6C952CCF9F8
	for <grub-devel@archiver.kernel.org>; Mon, 10 Nov 2025 03:06:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vIIDY-0002m2-GG; Sun, 09 Nov 2025 22:05:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vIIDW-0002hy-MA
 for grub-devel@gnu.org; Sun, 09 Nov 2025 22:05:18 -0500
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vIIDU-0006TG-2E
 for grub-devel@gnu.org; Sun, 09 Nov 2025 22:05:17 -0500
Received: by mail-ej1-x629.google.com with SMTP id
 a640c23a62f3a-b3e7cc84b82so462804066b.0
 for <grub-devel@gnu.org>; Sun, 09 Nov 2025 19:05:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1762743913;
 x=1763348713; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=tqURQynQsPC/m/BzxKVa9iRNQrXJwdFqkT3Czmguz9g=;
 b=0ZrB90j579XfHsV5Wy7CN83lPeoBavR2w2uNyQyTpLa+X1dwbGOcAukrcWPJmw6VKS
 ZZAM4AOKK2TXbkvyx/TIpcqN/30LUdFcq2Qe4Qru2UndH+nD6QOQIr8lYXNLS8cdYNoh
 m+HgTdJ2GMntGpOCUzkJRXqezcP6oQriTGgXjoVG1AU0ky8fb8YFVVXw/ijlGuehIvGv
 e1VY4Z3HVDThSgK61jbO+YYDM6X1DgivP52EFAGPFZwWaIuy12i92cV2CDByo4klvrhh
 IYBj7GarUG8Y5Rer4URaobHDtPt9rMDlchMqn53Hoc7+aDSd3boJHK6dID+y0ieG103p
 QkVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762743913; x=1763348713;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=tqURQynQsPC/m/BzxKVa9iRNQrXJwdFqkT3Czmguz9g=;
 b=tLiG74JhkWEMeUk/UeZTmiOphonHj/jY7uzsDELj/GbXTjaNqbgoPdpxlqkznVRuN5
 QAe6Ed/9rY8TtmT5fLIQdeng8cbS0FHOW9mQEG6l3wit2Y22TYK6x3HVA2d1bzjWSc3w
 4H3JPyhTf+hh9keXBZ14I0ZtVVfEHUcfy19VMtgQZvTZgNetNrRtlW01lFnz8z7yPDhK
 mjnpHHqjuOtblqS3Jy+u7B/biDVavpgrYOnO0T75eDpqF2BdleAiFdugCrZBAas75n7y
 RHfwxVFYhQDrvWUk2OclMBNSESrGVQFPhwaJLWb0OGqTEODcfgwMeib4Es/i/v9Arlbw
 QthA==
X-Gm-Message-State: AOJu0YyoqTEb+Adzrp92P1kWJgf/lY3qluNjYXM8MZKTTntSVxbFF+UN
 hTgYWQthj7r2IIjaEXkKvJkCw/WwqxAcHZt2gh0jYMquFHOZoVLRX67Bdw8mLWH07CYQuqzj2gg
 jIEQ=
X-Gm-Gg: ASbGncv51DUPc3M2VFOqQ5PTLD7jJo9UzGPYZdKPDmZ9DdwZWb8dJoCspq/3Uxr4fiY
 O/8qRnuIxeiAiPyJqzdOR/+k1ha3hpIq0fTwLglGeSMYicBQn+YNdTLj/RDIdezmKMvw2qOjZND
 7/ZQ669jWUbtqyI0UuhmepAkTckiwlTwBHJii2qCMig/F4I6LN/OEyNDWh+pV+hY1iM1hyZJ8+q
 MA1hvMTjErbFPvoZI7MOs0cNQCTcrHmVrWE0QkQtl33Rx+M+FgEy5Dgj6R/HY/71poD1M5Mjj3t
 eKLpzTplXbl5LlJ3FCpAlWVwUfDnWk25JL6YFXjAsAdgoJ2/rsqx4g5GgaUS8I5UFbVDgW6ICEE
 NZ9RS2e8nEf8jSMhRNX7cfmGk77W2y/PK0LjrUgCBW7GpFMnOKGJ1IJw8btEAdxqLX7nzGWFOmL
 TI+gxEyro/JOI90yBieyU3OIaa
X-Google-Smtp-Source: AGHT+IGhlqrcxS5822GXVqszcaTe78i1YgbV7rSIgbSjJnvz44DWgOMeilFgNG6lQuUxlW8/BEaILw==
X-Received: by 2002:a17:907:9285:b0:b70:8897:269b with SMTP id
 a640c23a62f3a-b72e036c312mr595499666b.11.1762743913409; 
 Sun, 09 Nov 2025 19:05:13 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-b72bf723172sm950764766b.32.2025.11.09.19.05.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 09 Nov 2025 19:05:12 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH] bootstrap: Run linguas.sh in bootstrap epilogue
Date: Sun,  9 Nov 2025 21:04:46 -0600
Message-Id: <20251110030448.3826278-1-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::629;
 envelope-from=development@efficientek.com; helo=mail-ej1-x629.google.com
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
b21tYW5kLiBCeSBhZGRpbmcgaXQgdG8KdGhlIGJvb3RzdHJhcCBlcGlsb2d1ZSBpdCB3aWxsIGdl
dCBydW4gYXQgdGhlIGVuZCBvZiB0aGUgYm9vdHN0cmFwCnNjcmlwdC4gVGhlIHVzZXIgbm8gbG9u
Z2VyIG5lZWRzIHRvIHJlbWVtYmVyIHRvIHJ1biBpdC4KClVwZGF0ZSBJTlNUQUxMIGZpbGUgdG8g
cmVmbGVjdCB0aGF0IGl0IGlzIG5vIGxvbmdlciBuZWNlc3NhcnkgdG8gcnVuCmxpbmd1YXMuc2gu
IEFsc28sIGZpeCBhIGxpc3QgbnVtYmVyaW5nIGVycm9yLgoKRml4ZXM6IDlmNzNlYmQ0OWJlICgq
IElOU1RBTEw6IERvY3VtZW50IGxpbmd1YXMuc2guKQpTaWduZWQtb2ZmLWJ5OiBHbGVubiBXYXNo
YnVybiA8ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPgotLS0KIElOU1RBTEwgICAgICAgIHwg
MTcgKysrKysrKy0tLS0tLS0tLS0KIGJvb3RzdHJhcC5jb25mIHwgIDQgKysrKwogMiBmaWxlcyBj
aGFuZ2VkLCAxMSBpbnNlcnRpb25zKCspLCAxMCBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9J
TlNUQUxMIGIvSU5TVEFMTAppbmRleCA3MjQ1ODRjNTc1ZTIuLjJiNDBjYzU5MjI3YiAxMDA2NDQK
LS0tIGEvSU5TVEFMTAorKysgYi9JTlNUQUxMCkBAIC0xMzYsMTUgKzEzNiwxMiBAQCBUaGUgc2lt
cGxlc3Qgd2F5IHRvIGNvbXBpbGUgdGhpcyBwYWNrYWdlIGlzOgogCiAgIDEuIGBjZCcgdG8gdGhl
IGRpcmVjdG9yeSBjb250YWluaW5nIHRoZSBwYWNrYWdlJ3Mgc291cmNlIGNvZGUuCiAKLSAgMi4g
U2tpcCB0aGlzIGFuZCBmb2xsb3dpbmcgc3RlcCBpZiB5b3UgdXNlIHJlbGVhc2UgdGFyYmFsbCBh
bmQgcHJvY2VlZCB0bwotICAgICBzdGVwIDQuIElmIHlvdSB3YW50IHRyYW5zbGF0aW9ucyB0eXBl
IGAuL2xpbmd1YXMuc2gnLgotICAKLSAgMy4gVHlwZSBgLi9ib290c3RyYXAnLgorICAyLiBUeXBl
IGAuL2Jvb3RzdHJhcCcuCiAKICAgICAgVGhlIGF1dG9nZW4uc2ggKGNhbGxlZCBieSBib290c3Ry
YXApIHVzZXMgcHl0aG9uLiBCeSBkZWZhdWx0IGF1dG9kZXRlY3QKICAgICAgaXQsIGJ1dCBpdCBj
YW4gYmUgb3ZlcnJpZGRlbiBieSBzZXR0aW5nIHRoZSBQWVRIT04gdmFyaWFibGUuCiAKLSAgNC4g
VHlwZSBgLi9jb25maWd1cmUnIHRvIGNvbmZpZ3VyZSB0aGUgcGFja2FnZSBmb3IgeW91ciBzeXN0
ZW0uCisgIDMuIFR5cGUgYC4vY29uZmlndXJlJyB0byBjb25maWd1cmUgdGhlIHBhY2thZ2UgZm9y
IHlvdXIgc3lzdGVtLgogICAgICBJZiB5b3UncmUgdXNpbmcgYGNzaCcgb24gYW4gb2xkIHZlcnNp
b24gb2YgU3lzdGVtIFYsIHlvdSBtaWdodAogICAgICBuZWVkIHRvIHR5cGUgYHNoIC4vY29uZmln
dXJlJyBpbnN0ZWFkIHRvIHByZXZlbnQgYGNzaCcgZnJvbSB0cnlpbmcKICAgICAgdG8gZXhlY3V0
ZSBgY29uZmlndXJlJyBpdHNlbGYuCkBAIC0xNTIsMTkgKzE0OSwxOSBAQCBUaGUgc2ltcGxlc3Qg
d2F5IHRvIGNvbXBpbGUgdGhpcyBwYWNrYWdlIGlzOgogICAgICBSdW5uaW5nIGBjb25maWd1cmUn
IHRha2VzIGF3aGlsZS4gIFdoaWxlIHJ1bm5pbmcsIGl0IHByaW50cyBzb21lCiAgICAgIG1lc3Nh
Z2VzIHRlbGxpbmcgd2hpY2ggZmVhdHVyZXMgaXQgaXMgY2hlY2tpbmcgZm9yLgogCi0gIDYuIFR5
cGUgYG1ha2UnIHRvIGNvbXBpbGUgdGhlIHBhY2thZ2UuCisgIDQuIFR5cGUgYG1ha2UnIHRvIGNv
bXBpbGUgdGhlIHBhY2thZ2UuCiAKLSAgNy4gT3B0aW9uYWxseSwgdHlwZSBgbWFrZSBjaGVjaycg
dG8gcnVuIGFueSBzZWxmLXRlc3RzIHRoYXQgY29tZSB3aXRoCisgIDUuIE9wdGlvbmFsbHksIHR5
cGUgYG1ha2UgY2hlY2snIHRvIHJ1biBhbnkgc2VsZi10ZXN0cyB0aGF0IGNvbWUgd2l0aAogICAg
ICB0aGUgcGFja2FnZS4gTm90ZSB0aGF0IG1hbnkgb2YgdGhlIHRlc3RzIHJlcXVpcmUgcm9vdCBw
cml2aWxlZ2VzIGluCiAgICAgIG9yZGVyIHRvIHJ1bi4KIAotICA4LiBUeXBlIGBtYWtlIGluc3Rh
bGwnIHRvIGluc3RhbGwgdGhlIHByb2dyYW1zIGFuZCBhbnkgZGF0YSBmaWxlcyBhbmQKKyAgNi4g
VHlwZSBgbWFrZSBpbnN0YWxsJyB0byBpbnN0YWxsIHRoZSBwcm9ncmFtcyBhbmQgYW55IGRhdGEg
ZmlsZXMgYW5kCiAgICAgIGRvY3VtZW50YXRpb24uCiAKLSAgOS4gVHlwZSBgbWFrZSBodG1sJyBv
ciBgbWFrZSBwZGYnIHRvIGdlbmVyYXRlIHRoZSBodG1sIG9yIHBkZgorICA3LiBUeXBlIGBtYWtl
IGh0bWwnIG9yIGBtYWtlIHBkZicgdG8gZ2VuZXJhdGUgdGhlIGh0bWwgb3IgcGRmCiAgICAgIGRv
Y3VtZW50YXRpb24uICBOb3RlLCB0aGVzZSBhcmUgbm90IGJ1aWx0IGJ5IGRlZmF1bHQuCiAKLSAx
MC4gWW91IGNhbiByZW1vdmUgdGhlIHByb2dyYW0gYmluYXJpZXMgYW5kIG9iamVjdCBmaWxlcyBm
cm9tIHRoZQorICA4LiBZb3UgY2FuIHJlbW92ZSB0aGUgcHJvZ3JhbSBiaW5hcmllcyBhbmQgb2Jq
ZWN0IGZpbGVzIGZyb20gdGhlCiAgICAgIHNvdXJjZSBjb2RlIGRpcmVjdG9yeSBieSB0eXBpbmcg
YG1ha2UgY2xlYW4nLiAgVG8gYWxzbyByZW1vdmUgdGhlCiAgICAgIGZpbGVzIHRoYXQgYGNvbmZp
Z3VyZScgY3JlYXRlZCAoc28geW91IGNhbiBjb21waWxlIHRoZSBwYWNrYWdlIGZvcgogICAgICBh
IGRpZmZlcmVudCBraW5kIG9mIGNvbXB1dGVyKSwgdHlwZSBgbWFrZSBkaXN0Y2xlYW4nLiAgVGhl
cmUgaXMKZGlmZiAtLWdpdCBhL2Jvb3RzdHJhcC5jb25mIGIvYm9vdHN0cmFwLmNvbmYKaW5kZXgg
N2E3ODEzZDI4MjU0Li5jODU5MDVkMzVjMjAgMTAwNjQ0Ci0tLSBhL2Jvb3RzdHJhcC5jb25mCisr
KyBiL2Jvb3RzdHJhcC5jb25mCkBAIC0xMDAsNCArMTAwLDggQEAgYm9vdHN0cmFwX3Bvc3RfaW1w
b3J0X2hvb2sgKCkgewogCiBib290c3RyYXBfZXBpbG9ndWUgKCkgewogICBtdiBJTlNUQUxMLmdy
dWIgSU5TVEFMTAorCisgICMgVXBkYXRlIHRyYW5zbGF0aW9uIGZpbGVzIGFuZCBjcmVhdGUgTElO
R1VBUyBmaWxlIHVzZWQgdG8gZGV0ZXJtaW5lCisgICMgdGhlIHNldCBvZiBsYW5ndWFnZXMgdXNl
ZCB0byB0cmFuc2xhdGUuCisgIC4vbGluZ3Vhcy5zaAogfQotLSAKMi4zNC4xCgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
