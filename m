Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 41A64C83F17
	for <grub-devel@archiver.kernel.org>; Fri, 18 Jul 2025 08:40:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ucgcc-0006rN-2Q; Fri, 18 Jul 2025 04:39:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1ucgcN-0006gn-6W
 for grub-devel@gnu.org; Fri, 18 Jul 2025 04:38:59 -0400
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1ucgcL-0000rN-C6
 for grub-devel@gnu.org; Fri, 18 Jul 2025 04:38:58 -0400
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-3b5e6bfb427so1029898f8f.2
 for <grub-devel@gnu.org>; Fri, 18 Jul 2025 01:38:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1752827936; x=1753432736; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to; bh=12OUcNnNtx2UiF14LLj6sqvOiRqOumXyU//ld9a6X1g=;
 b=ANvHU9fz7XOLNliQZ94Ryt548Vu/LPBDaunBoGAdvCK0wpW8SQGPKbw/3EdE0+WDG1
 v7X9xgltKY52s23P7gzPoMExpdouofgcctqgzgKZBJbz9Q0zH+olMvcmp8PUvn3Zt6Uj
 YNZ9nJw8CgcmP/uYZyg+PPV1gvtinEZIT6JGWIXX7VhRITzC0JWIpep0Dcmn786i01jU
 Eio8a+p5gz262Alb5QsoOB/85xAgAjjPKCmxN3Jk20S6J0Rd9cga+1y+fhyDJTWWDDYN
 IdZGQ+U6ScWtorgWNkz7tx/G3YL7WCVQKOoj6ekx9+q14FRC0UszvWOlZRkqTu5l5HGX
 AbMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1752827936; x=1753432736;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=12OUcNnNtx2UiF14LLj6sqvOiRqOumXyU//ld9a6X1g=;
 b=kmOdO9nTtYUKQM0zT/6uy1yqEmSGW/Sp5gA8nVvwyK+lWg9hc1f2PNfDZrRH6liYH3
 Y8E8az9jshxecdgR9XrZen6mo5pr0sGuYm7zVMDZYV0DoorIpb0VLyM+9MlYD36jfT19
 RaHUGFz/kXx5kpBWLilGz3GeD4smExVXirl/W4AuCSJVB2n2T4qqRmN5bQkDlItn2Bie
 EQW9WitdFxQeF0ymeV+teuXtxEIjBlcomD5nT47Mf/BnoMRoL/cIGMnGQ/zUUpl850uA
 IsyY9clEouPwFF6Cr69sdJL9YRFlk29MrpPkh1ozffHW7SDrA3f8/6V9+PfTAEVUHQRZ
 Tj5w==
X-Gm-Message-State: AOJu0YzsEFaK4y32wOnEGNOn5x929eq/bAYSfyOwv12Ucep94RcrAp7q
 bvaHn7G4CKE+dBUI0HPmwSxNjJjvdDKYdqrN5DBKqJ5IC8gJZ8xo7BjwXVWobbCPjh0oT81zPcd
 SfIAV
X-Gm-Gg: ASbGncsn1gq/rugY9JRfbvMb9i3sHw0IdaqMVllYqEvJSJKPY2buPaBtQq52//Ih1i1
 y9F7T7/Svql5rEo8LKMhAa6KceEuMO3jm+rzs4MwiNUwxAdTSQloiVvFouRIVo1Fp0/TKFDpVuu
 fNvBJywaX5UF7NAz6oPw8SQ6j240tlJfn9yBFOUUNqCz2PS5ZywWePFhdDnvkbtX2NtrJb/uwRS
 jvyiFuglzGyezuMGDgk7SEmBpRMBgvLXi5yla/PAfJWf/ax5evJ0oWAYPFyQ8uunFieYINZkUHQ
 tie8PiXp8hvj1pT4fUb/FVcr1MUsxgfCzMlG3Jwzi2Shnjr0iEWJBXfRMBw5u2V9/hbL11Jo9ZT
 bToHm1OOc7lBV/DNOge1LRcQ5TNssNrVIcMT29R949I5z/nIcxg==
X-Google-Smtp-Source: AGHT+IEofEtOypsZ+17/vw9nEemncosY0wlQRPo6KfGjhC+4ePjK1o2jzlMWHK9PRWu4+zSSHJ8jCw==
X-Received: by 2002:a05:6000:220d:b0:3b6:de9:8079 with SMTP id
 ffacd0b85a97d-3b61abe204emr1672811f8f.0.1752827935732; 
 Fri, 18 Jul 2025 01:38:55 -0700 (PDT)
Received: from localhost (111-240-134-99.dynamic-ip.hinet.net.
 [111.240.134.99]) by smtp.gmail.com with UTF8SMTPSA id
 d2e1a72fcca58-759c89d0184sm800072b3a.50.2025.07.18.01.38.55
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Jul 2025 01:38:55 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [RFC PATCH 4/6] Build blake2 and sha256 with x86_64 optimization
 assembly code
Date: Fri, 18 Jul 2025 16:38:39 +0800
Message-ID: <20250718083841.9275-5-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250718083841.9275-1-glin@suse.com>
References: <20250718083841.9275-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::431;
 envelope-from=glin@suse.com; helo=mail-wr1-x431.google.com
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
Cc: Gary Lin <glin@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QSB0ZW50YXRpdmUgY2hhbmdlIHRvIGJ1aWxkIGJsYWtlMiBhbmQgc2hhMjU2IHdpdGggeDg2XzY0
IG9wdGltaXphdGlvbgpjb2RlIGZyb20gbGliZ2NyeXB0CgpTaWduZWQtb2ZmLWJ5OiBHYXJ5IExp
biA8Z2xpbkBzdXNlLmNvbT4KLS0tCiAuLi4vMDlfYnVpbGRfeDg2XzY0X29wdF9jb2RlLnBhdGNo
ICAgICAgICAgICAgfCA4MCArKysrKysrKysrKysrKysrKysrCiAxIGZpbGUgY2hhbmdlZCwgODAg
aW5zZXJ0aW9ucygrKQogY3JlYXRlIG1vZGUgMTAwNjQ0IGdydWItY29yZS9saWIvbGliZ2NyeXB0
LXBhdGNoZXMvMDlfYnVpbGRfeDg2XzY0X29wdF9jb2RlLnBhdGNoCgpkaWZmIC0tZ2l0IGEvZ3J1
Yi1jb3JlL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8wOV9idWlsZF94ODZfNjRfb3B0X2NvZGUucGF0
Y2ggYi9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC1wYXRjaGVzLzA5X2J1aWxkX3g4Nl82NF9vcHRf
Y29kZS5wYXRjaApuZXcgZmlsZSBtb2RlIDEwMDY0NAppbmRleCAwMDAwMDAwMDAuLjdhZjc1MmQw
MwotLS0gL2Rldi9udWxsCisrKyBiL2dydWItY29yZS9saWIvbGliZ2NyeXB0LXBhdGNoZXMvMDlf
YnVpbGRfeDg2XzY0X29wdF9jb2RlLnBhdGNoCkBAIC0wLDAgKzEsODAgQEAKK0Zyb20gNDk3OTIy
OGMwMmYxYTkzOTk5NjQ1YjY4NWY5OWY0NjEyZWRkNjQ0OSBNb24gU2VwIDE3IDAwOjAwOjAwIDIw
MDEKK0Zyb206IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgorRGF0ZTogRnJpLCAxOCBKdWwgMjAy
NSAxNToyMzoyNSArMDgwMAorU3ViamVjdDogW1BBVENIIDIvMl0gQnVpbGQgYmxha2UyIGFuZCBz
aGEyNTYgd2l0aCB4ODZfNjQgb3B0aW1pemF0aW9uIGFzc2VtYmx5CisgY29kZQorCitBIHRlbnRh
dGl2ZSBjaGFuZ2UgdG8gYnVpbGQgYmxha2UyIGFuZCBzaGEyNTYgd2l0aCB4ODZfNjQgb3B0aW1p
emF0aW9uCitjb2RlIGZyb20gbGliZ2NyeXB0CisKK1NpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxn
bGluQHN1c2UuY29tPgorLS0tCisgZ3J1Yi1jb3JlL01ha2VmaWxlLmdjcnkuZGVmIHwgMzkgKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKystLQorIDEgZmlsZSBjaGFuZ2VkLCAzNyBp
bnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQorCitkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL01h
a2VmaWxlLmdjcnkuZGVmIGIvZ3J1Yi1jb3JlL01ha2VmaWxlLmdjcnkuZGVmCitpbmRleCA2ZDli
N2NiMjQuLmYyODg1Y2FlMyAxMDA2NDQKKy0tLSBhL2dydWItY29yZS9NYWtlZmlsZS5nY3J5LmRl
ZgorKysrIGIvZ3J1Yi1jb3JlL01ha2VmaWxlLmdjcnkuZGVmCitAQCAtMTcsOCArMTcsMjAgQEAg
bW9kdWxlID0geworIG1vZHVsZSA9IHsKKyAgIG5hbWUgPSBnY3J5X2JsYWtlMjsKKyAgIGNvbW1v
biA9IGxpYi9saWJnY3J5cHQtZ3J1Yi9jaXBoZXIvYmxha2UyLmM7CisrICB4ODZfNjQgPSBsaWIv
bGliZ2NyeXB0LWdydWIvY2lwaGVyL2JsYWtlMmItYW1kNjQtYXZ4Mi5TOworKyAgeDg2XzY0ID0g
bGliL2xpYmdjcnlwdC1ncnViL2NpcGhlci9ibGFrZTJiLWFtZDY0LWF2eDUxMi5TOworKyAgeDg2
XzY0ID0gbGliL2xpYmdjcnlwdC1ncnViL2NpcGhlci9ibGFrZTJzLWFtZDY0LWF2eC5TOworKyAg
eDg2XzY0ID0gbGliL2xpYmdjcnlwdC1ncnViL2NpcGhlci9ibGFrZTJzLWFtZDY0LWF2eDUxMi5T
OworKworKyAgZW11ID0gbGliL2xpYmdjcnlwdC1ncnViL2NpcGhlci9ibGFrZTJiLWFtZDY0LWF2
eDIuUzsKKysgIGVtdSA9IGxpYi9saWJnY3J5cHQtZ3J1Yi9jaXBoZXIvYmxha2UyYi1hbWQ2NC1h
dng1MTIuUzsKKysgIGVtdSA9IGxpYi9saWJnY3J5cHQtZ3J1Yi9jaXBoZXIvYmxha2Uycy1hbWQ2
NC1hdnguUzsKKysgIGVtdSA9IGxpYi9saWJnY3J5cHQtZ3J1Yi9jaXBoZXIvYmxha2Uycy1hbWQ2
NC1hdng1MTIuUzsKKysKKyAgIGNmbGFncyA9ICckKENGTEFHU19HQ1JZKSc7CistICBjcHBmbGFn
cyA9ICckKENQUEZMQUdTX0dDUlkpJzsKKysgIGNwcGZsYWdzID0gJyQoQ1BQRkxBR1NfR0NSWSkg
JChDUFBGTEFHU19HQ1JZX0FTTSknOworKworKyAgZW11X2NvbmRpdGlvbiA9IENPTkRfZW11X2h3
X2FzbTsKKyB9OworIAorIG1vZHVsZSA9IHsKK0BAIC0xNjUsOCArMTc3LDIwIEBAIG1vZHVsZSA9
IHsKKyBtb2R1bGUgPSB7CisgICBuYW1lID0gZ2NyeV9zaGEyNTY7CisgICBjb21tb24gPSBsaWIv
bGliZ2NyeXB0LWdydWIvY2lwaGVyL3NoYTI1Ni5jOworKyAgeDg2XzY0ID0gbGliL2xpYmdjcnlw
dC1ncnViL2NpcGhlci9zaGEyNTYtc3NzZTMtYW1kNjQuUzsKKysgIHg4Nl82NCA9IGxpYi9saWJn
Y3J5cHQtZ3J1Yi9jaXBoZXIvc2hhMjU2LWF2eC1hbWQ2NC5TOworKyAgeDg2XzY0ID0gbGliL2xp
YmdjcnlwdC1ncnViL2NpcGhlci9zaGEyNTYtYXZ4Mi1ibWkyLWFtZDY0LlM7CisrICB4ODZfNjQg
PSBsaWIvbGliZ2NyeXB0LWdydWIvY2lwaGVyL3NoYTI1Ni1pbnRlbC1zaGFleHQuYzsKKysKKysg
IGVtdSA9IGxpYi9saWJnY3J5cHQtZ3J1Yi9jaXBoZXIvc2hhMjU2LXNzc2UzLWFtZDY0LlM7Cisr
ICBlbXUgPSBsaWIvbGliZ2NyeXB0LWdydWIvY2lwaGVyL3NoYTI1Ni1hdngtYW1kNjQuUzsKKysg
IGVtdSA9IGxpYi9saWJnY3J5cHQtZ3J1Yi9jaXBoZXIvc2hhMjU2LWF2eDItYm1pMi1hbWQ2NC5T
OworKyAgZW11ID0gbGliL2xpYmdjcnlwdC1ncnViL2NpcGhlci9zaGEyNTYtaW50ZWwtc2hhZXh0
LmM7CisrCisgICBjZmxhZ3MgPSAnJChDRkxBR1NfR0NSWSkgLVduby1jYXN0LWFsaWduJzsKKy0g
IGNwcGZsYWdzID0gJyQoQ1BQRkxBR1NfR0NSWSknOworKyAgY3BwZmxhZ3MgPSAnJChDUFBGTEFH
U19HQ1JZKSAtRFVTRV9TSEEyNTYgJChDUFBGTEFHU19HQ1JZX0FTTSknOworKworKyAgZW11X2Nv
bmRpdGlvbiA9IENPTkRfZW11X2h3X2FzbTsKKyB9OworIAorIG1vZHVsZSA9IHsKK0BAIC0yMTks
MyArMjQzLDE0IEBAIG1vZHVsZSA9IHsKKyAgIGNwcGZsYWdzID0gJyQoQ1BQRkxBR1NfR0NSWSkn
OworIH07CisgCisrbW9kdWxlID0geworKyAgbmFtZSA9IGdjcnlfaHdmZWF0dXJlczsKKysgIGNv
bW1vbiA9IGxpYi9saWJnY3J5cHQtZ3J1Yi9zcmMvaHdmZWF0dXJlcy5jOworKyAgeDg2XzY0ID0g
bGliL2xpYmdjcnlwdC1ncnViL3NyYy9od2YteDg2LmM7CisrICBlbXUgPSBsaWIvbGliZ2NyeXB0
LWdydWIvc3JjL2h3Zi14ODYuYzsKKysKKysgIGNmbGFncyA9ICckKENGTEFHU19HQ1JZKSc7Cisr
ICBjcHBmbGFncyA9ICckKENQUEZMQUdTX0dDUlkpICQoQ1BQRkxBR1NfR0NSWV9BU00pJzsKKysK
KysgIGVtdV9jb25kaXRpb24gPSBDT05EX2VtdV9od19hc207CisrfTsKKy0tIAorMi40My4wCisK
LS0gCjIuNDMuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xp
c3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
