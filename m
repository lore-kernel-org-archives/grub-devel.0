Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7A564C3DA6F
	for <grub-devel@archiver.kernel.org>; Thu, 24 Aug 2023 22:08:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qZIVA-0006p1-S5; Thu, 24 Aug 2023 18:08:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <esselfe16@gmail.com>)
 id 1qZIV9-0006oV-NG
 for grub-devel@gnu.org; Thu, 24 Aug 2023 18:08:27 -0400
Received: from mail-io1-xd32.google.com ([2607:f8b0:4864:20::d32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <esselfe16@gmail.com>)
 id 1qZIV7-0005Ek-Fq
 for grub-devel@gnu.org; Thu, 24 Aug 2023 18:08:27 -0400
Received: by mail-io1-xd32.google.com with SMTP id
 ca18e2360f4ac-77dcff76e35so3800039f.1
 for <grub-devel@gnu.org>; Thu, 24 Aug 2023 15:08:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1692914903; x=1693519703;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=Yh6gzRfTm5ekzaLv2atUPZVHtuA4eTLbnyssknw0c5o=;
 b=TGc9I0ibDjQ89ITw+pUG/ahLPV1g0bLrnnOnmrcOuzev74g1/jxONV0EiNoD0EjzNG
 Cgm6j6wsjuWiNPocmDqI45QysR9iS2BC9oSq/0oCIuTYpzuk9nzfv6Ob404el6a+VVHS
 7fFxhvVHOd6V0s2UL5eqwpA+Of0lPzehioP5d/XcN6/2t+hxxZhx5gcuWvEk/yB/G3Lb
 xYGmCy73jbfi1w1cIAZBLk0Vyb6T7lIq9p9o7GXIBujDPSdZgrcFbD4pxD8Oii+RbhkT
 doBdWipxHtTgVLK1r9eobJU8j70O6UO6TBzCcTtd71E7W4m657MBqN8JnYqNM5k5IEvX
 7Oog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692914903; x=1693519703;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=Yh6gzRfTm5ekzaLv2atUPZVHtuA4eTLbnyssknw0c5o=;
 b=eds7+ukjNe5Pp7ZSEvNDegy1/Dnf7gukIEAtY93BePowjbZhrlgvEBI1wOc7JwA7Ni
 qQARnHWxfhT9/ZpvaqqShvlPtxg5hVt1f9BA6GgPpEbbAbAss1AOVuQX1VseXyfAY7H/
 2/i0E77H5FQmVptuTBhrcf1M+1r9Ra7BaTuklbvPIsm3GgVGA+9FTJTWf34DF/QQOy1l
 uDR+ZyiGU/ue9lo3HI3L3a26p+fUZorOR7k770I6zcVNpNMm1wjKelsKPDsqrX5ZtymC
 qSWhHxvf0GudJy5US5L1Z06pJH5wEmkoaEzKPfoBIN+arv+28zA9Tr5v0RnwnSt46J2p
 dzHQ==
X-Gm-Message-State: AOJu0YwV7nS3NOkLrM5BV5qo/DOVoWnTIzoDDmQNM9NrmUapI9oHGp+h
 pFwDjlKo/DcVOZAJkHgs7L0rd7erx35H4pPUMGdgxAXb
X-Google-Smtp-Source: AGHT+IGwP/mUQEFerhkcokGERN9JsDVaLHUJIjWBd/QIA8vllhcZDrKlhDaO5frHUdQh+19eIiQhWSKrEw1AeGaoJmM=
X-Received: by 2002:a05:6602:3a17:b0:791:e6af:a72f with SMTP id
 by23-20020a0566023a1700b00791e6afa72fmr20586023iob.1.1692914903530; Thu, 24
 Aug 2023 15:08:23 -0700 (PDT)
MIME-Version: 1.0
From: =?UTF-8?Q?St=C3=A9phane_Fontaine?= <esselfe16@gmail.com>
Date: Thu, 24 Aug 2023 18:08:12 -0400
Message-ID: <CA+pKbR=+so3KVAMR+hr34v_f6XB8fEgeJrpLqkNF3kY8++XDAQ@mail.gmail.com>
Subject: Re: [PATCH] fs/ext2: Ignore checksum seed incompat feature support
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary="00000000000075d7cb0603b27798"
Received-SPF: pass client-ip=2607:f8b0:4864:20::d32;
 envelope-from=esselfe16@gmail.com; helo=mail-io1-xd32.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--00000000000075d7cb0603b27798
Content-Type: text/plain; charset="UTF-8"

The patch had to be regenerated for grub 2.06

--00000000000075d7cb0603b27798
Content-Type: text/x-patch; charset="US-ASCII"; 
	name="grub2-ignore_ext4_checksum_seed_feature.patch"
Content-Disposition: attachment; 
	filename="grub2-ignore_ext4_checksum_seed_feature.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_llppt3a80>
X-Attachment-Id: f_llppt3a80

U3VnZ2VzdGVkLWJ5OiBFcmljIFNhbmRlZW4gPGVzYW5kZWVuQHJlZGhhdC5jb20+ClN1Z2dlc3Rl
ZC1ieTogTHVrYXMgQ3plcm5lciA8bGN6ZXJuZXJAcmVkaGF0LmNvbT4KU2lnbmVkLW9mZi1ieTog
SmF2aWVyIE1hcnRpbmV6IENhbmlsbGFzIDxqYXZpZXJtQHJlZGhhdC5jb20+ClJlZ2VuZXJhdGVk
LWJ5OiBTdGVwaGFuZSBGb250YWluZSA8ZXNzZWxmZTE2QGdtYWlsLmNvbT4KLS0tCgpkaWZmIC11
ciBncnViLTIuMDYtb3JpZy9ncnViLWNvcmUvZnMvZXh0Mi5jIGdydWItMi4wNi1uZXcvZ3J1Yi1j
b3JlL2ZzL2V4dDIuYwotLS0gZ3J1Yi0yLjA2LW9yaWcvZ3J1Yi1jb3JlL2ZzL2V4dDIuYwkyMDIx
LTA2LTAxIDExOjE2OjQ4LjAwMDAwMDAwMCAtMDQwMAorKysgZ3J1Yi0yLjA2LW5ldy9ncnViLWNv
cmUvZnMvZXh0Mi5jCTIwMjMtMDgtMjQgMTY6NTQ6MzEuODkwOTkxMjUzIC0wNDAwCkBAIC0xMDMs
NiArMTAzLDcgQEAKICNkZWZpbmUgRVhUNF9GRUFUVVJFX0lOQ09NUEFUXzY0QklUCQkweDAwODAK
ICNkZWZpbmUgRVhUNF9GRUFUVVJFX0lOQ09NUEFUX01NUAkJMHgwMTAwCiAjZGVmaW5lIEVYVDRf
RkVBVFVSRV9JTkNPTVBBVF9GTEVYX0JHCQkweDAyMDAKKyNkZWZpbmUgRVhUNF9GRUFUVVJFX0lO
Q09NUEFUX0NTVU1fU0VFRCAgICAgICAgMHgyMDAwCiAjZGVmaW5lIEVYVDRfRkVBVFVSRV9JTkNP
TVBBVF9FTkNSWVBUICAgICAgICAgIDB4MTAwMDAKIAogLyogVGhlIHNldCBvZiBiYWNrLWluY29t
cGF0aWJsZSBmZWF0dXJlcyB0aGlzIGRyaXZlciBET0VTIHN1cHBvcnQuIEFkZCAoT1IpCkBAIC0x
MTIsNiArMTEzLDcgQEAKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHwg
RVhUNF9GRUFUVVJFX0lOQ09NUEFUX0ZMRVhfQkcgXAogICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgfCBFWFQyX0ZFQVRVUkVfSU5DT01QQVRfTUVUQV9CRyBcCiAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICB8IEVYVDRfRkVBVFVSRV9JTkNPTVBBVF82
NEJJVCBcCisgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICB8IEVYVDRfRkVB
VFVSRV9JTkNPTVBBVF9DU1VNX1NFRUQgXAogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgfCBFWFQ0X0ZFQVRVUkVfSU5DT01QQVRfRU5DUllQVCkKIC8qIExpc3Qgb2YgcmF0
aW9uYWxlcyBmb3IgdGhlIGlnbm9yZWQgImluY29tcGF0aWJsZSIgZmVhdHVyZXM6CiAgKiBuZWVk
c19yZWNvdmVyeTogTm90IHJlYWxseSBiYWNrLWluY29tcGF0aWJsZSAtIHdhcyBhZGRlZCBhcyBz
dWNoIHRvIGZvcmJpZApAQCAtMTIzLDYgKzEyNSwxMiBAQAogICogbW1wOiAgICAgICAgICAgIE5v
dCByZWFsbHkgYmFjay1pbmNvbXBhdGlibGUgLSB3YXMgYWRkZWQgYXMgc3VjaCB0bwogICogICAg
ICAgICAgICAgICAgIGF2b2lkIG11bHRpcGxlIHJlYWQtd3JpdGUgbW91bnRzLiBTYWZlIHRvIGln
bm9yZSBmb3IgdGhpcwogICogICAgICAgICAgICAgICAgIFJPIGRyaXZlci4KKyAqIGNoZWNrc3Vt
IHNlZWQ6ICBOb3QgcmVhbGx5IGJhY2staW5jb21wYXRpYmxlIC0gd2FzIGFkZGVkIHRvIGFsbG93
IHRvb2xzCisgKiAgICAgICAgICAgICAgICAgc3VjaCBhcyB0dW5lMmZzIHRvIGNoYW5nZSB0aGUg
VVVJRCBvbiBhIG1vdW50ZWQgbWV0YWRhdGEKKyAqICAgICAgICAgICAgICAgICBjaGVja3N1bW1l
ZCBmaWxlc3lzdGVtLiBTYWZlIHRvIGlnbm9yZSBmb3Igbm93IHNpbmNlIHRoZQorICogICAgICAg
ICAgICAgICAgIGRyaXZlciBkb2Vzbid0IHN1cHBvcnQgY2hlY2tzdW0gdmVyaWZpY2F0aW9uLiBC
dXQgaXQgbXVzdAorICogICAgICAgICAgICAgICAgIGJlIHJlbW92ZWQgZnJvbSB0aGlzIGxpc3Qg
aWYgdGhhdCBzdXBwb3J0IGlzIGFkZGVkIGxhdGVyLgorICoKICAqLwogI2RlZmluZSBFWFQyX0RS
SVZFUl9JR05PUkVEX0lOQ09NUEFUICggRVhUM19GRUFUVVJFX0lOQ09NUEFUX1JFQ09WRVIgXAog
CQkJCSAgICAgfCBFWFQ0X0ZFQVRVUkVfSU5DT01QQVRfTU1QKQo=
--00000000000075d7cb0603b27798
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--00000000000075d7cb0603b27798--

