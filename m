Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5E38BCAC5B5
	for <grub-devel@archiver.kernel.org>; Sun, 28 Sep 2025 14:31:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v2sQ6-0003tt-AP; Sun, 28 Sep 2025 10:30:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1v2sQ3-0003kq-2C
 for grub-devel@gnu.org; Sun, 28 Sep 2025 10:30:31 -0400
Received: from mail-io1-xd29.google.com ([2607:f8b0:4864:20::d29])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1v2sPu-00088n-TB
 for grub-devel@gnu.org; Sun, 28 Sep 2025 10:30:29 -0400
Received: by mail-io1-xd29.google.com with SMTP id
 ca18e2360f4ac-8c3414ad279so127372539f.2
 for <grub-devel@gnu.org>; Sun, 28 Sep 2025 07:30:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1759069812; x=1759674612; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=/UE3T5Kn/KF25jXGrOnAyPqy02nwioXs8L9BahLx4HY=;
 b=VFH3cSpWE1VwSmnh69Aw7R9KcYUQTpZI1EO66W1Z2ntyCiRrYC8e/LZS/6LKR6GXZW
 VFQPXgMTsPmV+SxpmBYzB3QO04iUSArePePmIfk6hbppmR4mvkGGDGM444zy931NZg8B
 D7Tj1H/aZw1bxE14moNYedWzEs9IED6zpE5vzpV9O2nqNtnIvnihUzD+XrN9q7F5gbsF
 5P8luGEmCtT3yLF1kMVzb7gVDLlN+EuxMWznJuSr90BxAKQr/IhR3TrIh1OG3UmTU27o
 5HLaL456GKoeR8dGml5sXYYDHiTJI1ZZPM1j9YEPV/vI228rwXrYknV0Aqvq21cyTDZB
 qRCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1759069812; x=1759674612;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=/UE3T5Kn/KF25jXGrOnAyPqy02nwioXs8L9BahLx4HY=;
 b=BCKc6HNIGxstuId5lUt9wjXOlS0opo+zWtuUHWhm6Ad77tWg5+9jrrRazIkyztkats
 Rt7+zxH946ukBVICOzSm5MebB+J6F9GCNVa+HV2Flp+KBNGm/lp3u49V8mmpVN8GRDrp
 PTfEfTFl4I4o/v094/CxD65adF9GxRmYBAUYAwCxvurjYfV32t1htMKHGgHBGB6p3iRg
 sA8a1UoIxTfBo9auWmb0Kc3yBVap2iqYb8usde2GhjC626j9kVHcHfwwf2VgXaOHWEYf
 LqhDtOHy+WkGP2wKCmeL0tWDKa/IJIXJIpO8O/yLzIGtHGj55l8gq9OPKE1rU4WNQOGm
 DV1g==
X-Gm-Message-State: AOJu0YzIqg291bWeVpIetzNZeBWeze+4SZDr/a+F7fwWv8mLd/ev/7A3
 32xuENYeNXL88D94y0uw7p9YepOHm90u87WOOTFkBs60+Fg4M+BqjDBk+ZnQhGL3
X-Gm-Gg: ASbGncvisACdjpJs5Y+kgKZXs76ixOF1EgZ4Pcp9BNM92XEni3cTHnNIG332PPr9u0R
 NEwiBFWdt3dLLBgJad0YiUFVGWnQq3gFph8IBShAN/WobAKqegDEgi6fnEWwKPVLCFt5/r4uGth
 abjhV7c2yggjTCzNA8fknq4qNiv/YCltLe7Vtmid783kxy11dBrFezSwGIdrz9Ewsid7TNN9YdS
 mSINtfCeqeeVRRF7TXOvm7uHYgWO86rX/UpmACosyUeu+nrt1TkP/lxne7NIfMYR6Pm3e9yE8Uo
 jgAGMgc8MqaM0ti/1k9nsR7A87mTlKx33NoiXzH3CyznkKzaGq4amANZdtI1YVY1lTxcwpwIVWS
 N8Zj6w47MO5nBg/oZp73AhTNXBtXZhXAHxG8iyb1Lc35cid0cL5+h7B+7cjqHwIY7ELeiA0kYaA
 V/zjOLqqsi+O3ztQ==
X-Google-Smtp-Source: AGHT+IFDdK9Znc9/Bc9yGb83dr2kYInltA766BbPdK4xmemvHGL09Cfdq4ngYpCiMNDWJptSQmP1zg==
X-Received: by 2002:a05:6602:3f8a:b0:887:6854:b073 with SMTP id
 ca18e2360f4ac-9014f069415mr2265891939f.4.1759069812142; 
 Sun, 28 Sep 2025 07:30:12 -0700 (PDT)
Received: from aldkeid3.home.local (204-144-198-4.cgn.imoncommunications.net.
 [204.144.198.4]) by smtp.gmail.com with ESMTPSA id
 8926c6da1cb9f-56a6b15044dsm3880897173.83.2025.09.28.07.30.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 28 Sep 2025 07:30:10 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, safinaskar@zohomail.com, benh@debian.org,
 bluca@debian.org, kibi@debian.org, Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH 1/1] build: Disable building video_bochs for EFI x86 platforms
Date: Sun, 28 Sep 2025 09:29:49 -0500
Message-ID: <20250928142949.142548-2-adhamilt@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20250928142949.142548-1-adhamilt@gmail.com>
References: <20250928142949.142548-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::d29;
 envelope-from=adhamilt@gmail.com; helo=mail-io1-xd29.google.com
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, FREEMAIL_FROM=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

RGlzYWJsZSBidWlsZGluZyB2aWRlb19ib2NocyBmb3IgRUZJIHg4NiBwbGF0Zm9ybXMuIEZvciBF
RkkgcGxhdGZvcm1zCmVmaV9nb3Agb3IgZWZpX3VnYSBzaG91bGQgcHJvdmlkZSB0aGUgdmlkZW8g
c3VwcG9ydC4gQ3VycmVudGx5LAppbiBFRkkgcGxhdGZvcm1zIHRoZXJlIGlzIGEgcmlzayB0aGF0
IGJvdGggdGhlIGJvY2hzIGRldmljZXMgaXMKcHJlc2VudCBhbmQgdGhlIEVGSSB2aWRlbyBpbnRl
cmZhY2UgLSB3aGljaCBjYW4gY2F1c2UgdW5leHBlY3RlZAp2aWRlbyBjb3JydXB0aW9uIHdoZW4g
YSBtaXggb2YgdGhlIHR3byBpbnRlcmZhY2VzIGFyZSB1c2VkLiBUaGlzCmNhbiBoYXBwZW4gd2hl
biBhbGxfdmlkZW8gaXMgbG9hZGVkIGZvciBzaW1wbGljaXR5IGluIGEgR1JVQiBjb25maWcuCgpG
aXhlczogaHR0cHM6Ly9zYXZhbm5haC5nbnUub3JnL2J1Z3MvaW5kZXgucGhwPzY2MjAwCgpTaWdu
ZWQtb2ZmLWJ5OiBBbmRyZXcgSGFtaWx0b24gPGFkaGFtaWx0QGdtYWlsLmNvbT4KLS0tCiBncnVi
LWNvcmUvTWFrZWZpbGUuY29yZS5kZWYgfCA2ICsrKysrLQogMSBmaWxlIGNoYW5nZWQsIDUgaW5z
ZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9NYWtlZmls
ZS5jb3JlLmRlZiBiL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgppbmRleCAwZmNmNjdmOWQu
LjBjYWFlYzlkZCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCisrKyBi
L2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgpAQCAtMjE2OSw3ICsyMTY5LDExIEBAIG1vZHVs
ZSA9IHsKIG1vZHVsZSA9IHsKICAgbmFtZSA9IHZpZGVvX2JvY2hzOwogICB4ODYgPSB2aWRlby9i
b2Nocy5jOwotICBlbmFibGUgPSB4ODY7CisgIGVuYWJsZSA9IGkzODZfcGM7CisgIGVuYWJsZSA9
IGkzODZfcWVtdTsKKyAgZW5hYmxlID0gaTM4Nl9jb3JlYm9vdDsKKyAgZW5hYmxlID0gaTM4Nl9t
dWx0aWJvb3Q7CisgIGVuYWJsZSA9IGkzODZfaWVlZTEyNzU7CiB9OwogCiBtb2R1bGUgPSB7Ci0t
IAoyLjQ3LjMKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
