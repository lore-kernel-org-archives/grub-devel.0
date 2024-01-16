Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E9E3CC4706C
	for <grub-devel@archiver.kernel.org>; Tue, 16 Jan 2024 09:22:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rPfdU-0005CG-Tz; Tue, 16 Jan 2024 04:21:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rPfdM-0005Bo-F7
 for grub-devel@gnu.org; Tue, 16 Jan 2024 04:21:26 -0500
Received: from mail-lf1-x136.google.com ([2a00:1450:4864:20::136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rPfdJ-0007H5-HJ
 for grub-devel@gnu.org; Tue, 16 Jan 2024 04:21:23 -0500
Received: by mail-lf1-x136.google.com with SMTP id
 2adb3069b0e04-50e72e3d435so9208043e87.2
 for <grub-devel@gnu.org>; Tue, 16 Jan 2024 01:21:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1705396879; x=1706001679; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=biTI3p2nEG/Rh+Qo4jeKl4SUtwNUoRUYjDIsOS8wSmk=;
 b=KJsOm8ANfXXjLtQg59EvvIAiUHDLeepi5L0exJSPR4Af1FIsg4siPJIgVsEf/vA5LJ
 O06HFY/TNGUdli8uy2v0FK6V1HdCugg7LNLMzARkA0aLE+DvJtqyU9pWzmI+kkGiKxke
 WMTmSI3S9XC1yIUlxFwR9KuHeo0lpfbAoMptjdc5TEq/RhXofggp6l0B6ho5poqX7sFI
 MHZ5fTCeHES8w8kCk+8veBQngyp8H7qK6Su/Rs4fSXAniUKMuGY24Ge4UIHLZx0omExq
 mkmrJ1DLMwL60S6C8/7Xx+vHYTPoJr2kJhxUhJwsyoKHXzvLcfuFJwSVxAq3Giqrm6Sn
 /e+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1705396879; x=1706001679;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=biTI3p2nEG/Rh+Qo4jeKl4SUtwNUoRUYjDIsOS8wSmk=;
 b=UuNa4KSgQLyzre/onfBPglX3o7LEMSeDoGT6d34SMFLZTap4He6E6s3FuCHRIVJZ5N
 yra2F0KMR3aLlSBwJc52cjn1qd5IyCwqz8Av65FLdvydBNSXMpwEoRFLRsPThiogs14F
 tzGDIyZUzUFHREIrW40HRPdbEn6Q4RcL5FWMWh5qczjlBCv22ob21kgIm/AI9GgP8cmg
 KNcE4DGsbhK6MVSomv4rxbCHMBFtbqDeEy7OeMCnX9zSuezYf9J5layBrTlhp6M5sVsf
 QZMMxKWBSPBP16U9tIgSOKULzwPEMC7z/4PcIoJdLe71EH26K2bGcDV/wQLpVsi5SJgI
 DCiQ==
X-Gm-Message-State: AOJu0Yx6a58eDGFABcDpF4x070bNgb6tIUAPv5A34q6k+grAF1jcqZZ6
 /fPh8L35JOHEE0VUxzD3ZTIMexJrFemdF6RNIGVl/0By4fY=
X-Google-Smtp-Source: AGHT+IEiolWn94yQx2LZMNOD/1kULxvDmhGOliWnwYQnHKGnBR62HeJhr62bl1DdSVNLzumTBLFsMg==
X-Received: by 2002:a19:ca45:0:b0:50e:8ccc:6dec with SMTP id
 h5-20020a19ca45000000b0050e8ccc6decmr1833397lfj.126.1705396879499; 
 Tue, 16 Jan 2024 01:21:19 -0800 (PST)
Received: from localhost (111-240-149-174.dynamic-ip.hinet.net.
 [111.240.149.174]) by smtp.gmail.com with ESMTPSA id
 f16-20020a056a001ad000b006da04f1b884sm8826063pfv.105.2024.01.16.01.21.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 16 Jan 2024 01:21:19 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v8 05/22] libtasn1: compile into asn1 module
Date: Tue, 16 Jan 2024 17:20:43 +0800
Message-Id: <20240116092100.1221-6-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240116092100.1221-1-glin@suse.com>
References: <20240116092100.1221-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::136;
 envelope-from=glin@suse.com; helo=mail-lf1-x136.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+CgpDcmVhdGUgYSB3cmFwcGVyIGZp
bGUgdGhhdCBzcGVjaWZpZXMgdGhlIG1vZHVsZSBsaWNlbnNlLgpTZXQgdXAgdGhlIG1ha2VmaWxl
IHNvIGl0IGlzIGJ1aWx0LgoKU2lnbmVkLW9mZi1ieTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVu
cy5uZXQ+ClNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgotLS0KIGdydWIt
Y29yZS9NYWtlZmlsZS5jb3JlLmRlZiAgICAgICAgfCAxNSArKysrKysrKysrKysrKysKIGdydWIt
Y29yZS9saWIvbGlidGFzbjFfd3JhcC93cmFwLmMgfCAyNiArKysrKysrKysrKysrKysrKysrKysr
KysrKwogMiBmaWxlcyBjaGFuZ2VkLCA0MSBpbnNlcnRpb25zKCspCiBjcmVhdGUgbW9kZSAxMDA2
NDQgZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMV93cmFwL3dyYXAuYwoKZGlmZiAtLWdpdCBhL2dydWIt
Y29yZS9NYWtlZmlsZS5jb3JlLmRlZiBiL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgppbmRl
eCAxNTcxNDIxZDcuLmIxMjk0ZTBmNyAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL01ha2VmaWxlLmNv
cmUuZGVmCisrKyBiL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgpAQCAtMjU5NSwzICsyNTk1
LDE4IEBAIG1vZHVsZSA9IHsKICAgZWZpID0gY29tbWFuZHMvYmxpLmM7CiAgIGVuYWJsZSA9IGVm
aTsKIH07CisKK21vZHVsZSA9IHsKKyAgbmFtZSA9IGFzbjE7CisgIGNvbW1vbiA9IGxpYi9saWJ0
YXNuMS9saWIvZGVjb2RpbmcuYzsKKyAgY29tbW9uID0gbGliL2xpYnRhc24xL2xpYi9jb2Rpbmcu
YzsKKyAgY29tbW9uID0gbGliL2xpYnRhc24xL2xpYi9lbGVtZW50LmM7CisgIGNvbW1vbiA9IGxp
Yi9saWJ0YXNuMS9saWIvc3RydWN0dXJlLmM7CisgIGNvbW1vbiA9IGxpYi9saWJ0YXNuMS9saWIv
cGFyc2VyX2F1eC5jOworICBjb21tb24gPSBsaWIvbGlidGFzbjEvbGliL2dzdHIuYzsKKyAgY29t
bW9uID0gbGliL2xpYnRhc24xL2xpYi9lcnJvcnMuYzsKKyAgY29tbW9uID0gbGliL2xpYnRhc24x
X3dyYXAvd3JhcC5jOworICBjZmxhZ3MgPSAnJChDRkxBR1NfUE9TSVgpICQoQ0ZMQUdTX0dOVUxJ
QiknOworICAvLyAtV25vLXR5cGUtbGltaXRzIGNvbWVzIGZyb20gbGlidGFzbjEncyBjb25maWd1
cmUuYWMKKyAgY3BwZmxhZ3MgPSAnJChDUFBGTEFHU19QT1NJWCkgJChDUFBGTEFHU19HTlVMSUIp
IC1JJChzcmNkaXIpL2xpYi9saWJ0YXNuMS9saWIgLVduby10eXBlLWxpbWl0cyc7Cit9OwpkaWZm
IC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMV93cmFwL3dyYXAuYyBiL2dydWItY29yZS9s
aWIvbGlidGFzbjFfd3JhcC93cmFwLmMKbmV3IGZpbGUgbW9kZSAxMDA2NDQKaW5kZXggMDAwMDAw
MDAwLi42MjJiYTk0MmUKLS0tIC9kZXYvbnVsbAorKysgYi9ncnViLWNvcmUvbGliL2xpYnRhc24x
X3dyYXAvd3JhcC5jCkBAIC0wLDAgKzEsMjYgQEAKKy8qCisgKiAgR1JVQiAgLS0gIEdSYW5kIFVu
aWZpZWQgQm9vdGxvYWRlcgorICogIENvcHlyaWdodCAoQykgMjAyMCBJQk0gQ29ycG9yYXRpb24K
KyAqCisgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBh
bmQvb3IgbW9kaWZ5CisgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQ
dWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKKyAqICB0aGUgRnJlZSBTb2Z0d2FyZSBGb3Vu
ZGF0aW9uLCBlaXRoZXIgdmVyc2lvbiAzIG9mIHRoZSBMaWNlbnNlLCBvcgorICogIChhdCB5b3Vy
IG9wdGlvbikgYW55IGxhdGVyIHZlcnNpb24uCisgKgorICogIEdSVUIgaXMgZGlzdHJpYnV0ZWQg
aW4gdGhlIGhvcGUgdGhhdCBpdCB3aWxsIGJlIHVzZWZ1bCwKKyAqICBidXQgV0lUSE9VVCBBTlkg
V0FSUkFOVFk7IHdpdGhvdXQgZXZlbiB0aGUgaW1wbGllZCB3YXJyYW50eSBvZgorICogIE1FUkNI
QU5UQUJJTElUWSBvciBGSVRORVNTIEZPUiBBIFBBUlRJQ1VMQVIgUFVSUE9TRS4gIFNlZSB0aGUK
KyAqICBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBmb3IgbW9yZSBkZXRhaWxzLgorICoKKyAq
ICBZb3Ugc2hvdWxkIGhhdmUgcmVjZWl2ZWQgYSBjb3B5IG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJs
aWMgTGljZW5zZQorICogIGFsb25nIHdpdGggR1JVQi4gIElmIG5vdCwgc2VlIDxodHRwOi8vd3d3
LmdudS5vcmcvbGljZW5zZXMvPi4KKyAqLworCisjaW5jbHVkZSA8Z3J1Yi9kbC5oPgorCisvKgor
ICogbGlidGFzbjEgaXMgcHJvdmlkZWQgdW5kZXIgTEdQTDIuMSssIHdoaWNoIGlzIGNvbXBhdGli
bGUKKyAqIHdpdGggR1BMMysuIEFzIEdydWIgYXMgYSB3aG9sZSBpcyB1bmRlciBHUEwzKywgdGhp
cyBtb2R1bGUKKyAqIGlzIHRoZXJlZm9yZSB1bmRlciBHUEwzKyBhbHNvLgorICovCitHUlVCX01P
RF9MSUNFTlNFICgiR1BMdjMrIik7Ci0tIAoyLjM1LjMKCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
