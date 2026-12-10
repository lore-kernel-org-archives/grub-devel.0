Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 782BC606A325
	for <grub-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:18:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jq2brzUr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1xbe1o-0007BU-It; Thu, 10 Dec 2026 08:17:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anyashprasad.work@gmail.com>)
 id 1xbZmD-0004qH-Jk
 for grub-devel@gnu.org; Thu, 10 Dec 2026 03:45:21 -0500
Received: from mail-ot1-x32d.google.com ([2607:f8b0:4864:20::32d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <anyashprasad.work@gmail.com>)
 id 1xbZmC-0002WS-3P
 for grub-devel@gnu.org; Thu, 10 Dec 2026 03:45:21 -0500
Received: by mail-ot1-x32d.google.com with SMTP id
 46e09a7af769-8643c9b8a28so251209a34.2
 for <grub-devel@gnu.org>; Thu, 10 Dec 2026 00:45:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796892319; cv=none;
 d=google.com; s=arc-20260327;
 b=aE1d8vMgfzpLXKe5/97foNtzi0vuUbJysHx6KGs1lpXw1M6OdHvqVCb7pfBNfTNkbB
 VFQQ81kYDmh7PNs3rWTgEv3Erb/yZwuRnlMnFHoLpHGKdC0uECMo/Cds4amcPK7M6I+S
 YCouM6NbEY1ymjIx7mfe6pxQaHjT9Cde2f4p+Sk1kMXhQLun1TUethF5Wi8LszIUIQSE
 Epca4HUoLNE4/KTCHTKq8gv8ruLPkPc2O6PDxJK5kmKiO1aYwX5VE3USLTdJGawkjjuj
 q+6seGkwxJLYA/QmpB1zjRrKo/5rzslTAsu2dMfb85rXQVFNC6VFNFh+kCMVPMKNSYCQ
 J66g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
 bh=DIVZ4yOaFvBklz0i9GN4wi1Yi1z+rUD8mHFHk62Vu38=;
 fh=X249dKTdZbEvvo71tf45CgQzUx7ufgmj0YGsOlNF5HY=;
 b=GhDjWvByWoZBlKzhngXIL+0ke61a2VWc/UB30mm8LUMSvRTn+R4t1DYmvKayOk8Srp
 0n4VNAHrEQqUshbBLDJD8eOiz6EMo31x5T9JB2O4uFLXVXH9FEMZEcFITiV8vxjUce1c
 FmGcB3QZgl+/LZ1mOJJ13UlNXx1IB57bvVeyLEoLLyNACEt6L31QL4NmyWdZtDRsvH3p
 Sm+zwhs0qedVoJRK/4tv1G8R+EwikHpT3mEaf4+0F3CgBGFMD4Z5fwJaHNoedhp2dnxe
 2soBmI7PKPTOnnRpjCx7QGKKiMcZUVi5vIE4kuzti/pNMt0vb1YeEhcDvijvDrPNUPHC
 JCYg==; darn=gnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796892319; x=1797497119; darn=gnu.org;
 h=content-type:cc:to:subject:message-id:date:mime-version:from:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=DIVZ4yOaFvBklz0i9GN4wi1Yi1z+rUD8mHFHk62Vu38=;
 b=Jq2brzUrI9IM0WBTLLbzpdDxughf+vasbYT9XMiEJvD9/wK15yneRn+ybp3FayqLJr
 VaBkkSGW/1TUCmB9Smk7FDZcNh/gwR2vt6PjMlYa4zzP8OerMihLdPgTqGb7uBIfV+uG
 u6U4427DyNvLaIXRRetFijc+g9qAra0CDJYZjheI4rCurYiThapKBP95yI3ir5B8sXLo
 3taH8p/dl0LPmm6uX3IyM893ex+F37FMPvbi6lf8lGiaqGmOO/L/DOWEB+jJtcZNrXRg
 BicfcE2CXB2uyYvl89MyybPSIdhhxPrqkBrL6ymeABlJ7thrhlcSCQP0gAJ17B7KlYJx
 bnVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796892319; x=1797497119;
 h=content-type:cc:to:subject:message-id:date:mime-version:from
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=DIVZ4yOaFvBklz0i9GN4wi1Yi1z+rUD8mHFHk62Vu38=;
 b=QaR4MWcBpjpCbOBCVbd2FlIegTpnV4PRkwMaI9815rF1LhrEd2pIt+GSgjSEGYxjWs
 oczw/Wk/afNhSZTWifgWu/2F3PNh8xPjoaO+L3CWgOpBTHqvQzNnV4JAAeo/UXSQ6RrT
 KFRQFH18ItBhrlSxS/C3mnobLz6ABYaY8TuqxWHn7yljzittaPhCSiuXmIqMWj86nCUs
 iOL86MZZj9WWGNnxkPHBKGpDIi+NoHdwAMvbFmqEoFHQ0Q0l2JciSm+tu3D/2l+x+g0p
 L5lIKuuEtekE5aFlpSkday1VUb3Y41N/leM9j4R6oHLHm+FSE6togihgYPLz33/WtYXA
 vGAg==
X-Gm-Message-State: APuU4Z+ZzKjsE4mXZCnC7tblQwvq0SFUxkIR4IeoPqkdthutfe3cJ2Ut
 1ewj0ILqpwkeQaN72Ncflw8m6KEpyhVoj8iksuG+z4lb0fs4tA5CllOd0l5M1EEGwS/C3gdxHnh
 Pg9mLUicJOwB6j6MYo5IQJ1w4AL+Hr+uqvE4K
X-Gm-Gg: AZFdTZdfhMaHyOAxQdcwjnHJ6OrP1+yMsHu4tdrrftovIaKhszWLK526DzZsjnfxk9H
 NJ57tUbWsL8WFfqF+bKr0XqPxaklhJWQX2ceKiGaXLLkFj/HzNiAQd95/KAvuo5CIowOKj8uBNu
 z67GMRFOgbGHoUQBJZO1osS2AGJxk8MP9RmkcOZ367alvbUIwKqZnti1THVzlQKYks1r0b0zcBv
 A6iBZkKreNItKEWtMQerVho9tuyvzl0YJX2+mXraWY2gEErBCHlsH73WJZgrS9cD3WYXcFtF4ZG
 t9+MCwocQlDN0WNF8mI7wR+EtcJySDZW5Vf1qThKwwOR+FH6MKrzBRONlBwBj6xyZQxHgtsJ9eZ
 0TX1KZxVqhwZU8Uwm+34OtKcxRi8+7COccWfa
X-Received: by 2002:a05:6830:6c08:b0:7e9:d593:896f with SMTP id
 46e09a7af769-86444321fd4mr5284177a34.1.1796892318863; Thu, 10 Dec 2026
 00:45:18 -0800 (PST)
Received: from 511566560828 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 10 Dec 2026 00:45:17 -0800
From: anyashprasad.work@gmail.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 00:45:17 -0800
X-Gm-Features: Aa3M54qt31izdGUNXQp5fP88tIEeeYo61WN14EF7XkFiVNsGwO4-XcGwcud4DQk
Message-ID: <CAPbPpgNq9rOed22NXuJmoEYJMsNqUk21JiAc=1Jx=bxGB-JfOQ@mail.gmail.com>
Subject: [PATCH 7/7] fs/f2fs: Bound directory-entry name copies to the dentry
 block
To: grub-devel@gnu.org
Cc: lsandova@redhat.com
Received-SPF: pass client-ip=2607:f8b0:4864:20::32d;
 envelope-from=anyashprasad.work@gmail.com; helo=mail-ot1-x32d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 10 Dec 2026 08:17:42 -0500
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Z3J1Yl9mMmZzX2NoZWNrX2RlbnRyaWVzKCkgY29waWVzIG5hbWVfbGVuIGJ5dGVzIGZyb20KY3R4
LT5maWxlbmFtZVtpXSwgYnV0IG9ubHkgY2hlY2tlZCB0aGF0IG5hbWVfbGVuIGlzIG5vbi16ZXJv
IGFuZCBiZWxvdwpGMkZTX05BTUVfTEVOLiBBIHNsb3QgaW5kZXggaSBuZWFyIGN0eC0+bWF4IGNv
bWJpbmVkIHdpdGggYSBtdWx0aS1zbG90Cm5hbWVfbGVuIHJlYWRzIHBhc3QgdGhlIGVuZCBvZiB0
aGUgZGVudHJ5IGJsb2NrIG9yIGlubGluZSBkZW50cnkKZmlsZW5hbWUgYXJyYXkuCgpDb21wdXRl
IHRoZSBzbG90IGNvdW50IG9uY2UsIHJlamVjdCBlbnRyaWVzIHdoZXJlIGkgKyBzbG90cyA+CmN0
eC0+bWF4LCBhbmQgcmV1c2Ugc2xvdHMgd2hlbiBhZHZhbmNpbmcgaS4KCkZpeGVzOiA3MWY5ZTRh
YzQgKCJmczogQWRkIEYyRlMgc3VwcG9ydCIpCgpBc3Npc3RlZC1ieTogTXVzZSBBSSwgR29vZ2xl
IEFudGlncmF2aXR5ClNpZ25lZC1vZmYtYnk6IEFueWFzaCBQcmFzYWQgPGFueWFzaHByYXNhZC53
b3JrQGdtYWlsLmNvbT4KLS0tCiBncnViLWNvcmUvZnMvZjJmcy5jIHwgMTEgKysrKysrKysrKy0K
IDEgZmlsZSBjaGFuZ2VkLCAxMCBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0t
Z2l0IGEvZ3J1Yi1jb3JlL2ZzL2YyZnMuYyBiL2dydWItY29yZS9mcy9mMmZzLmMKaW5kZXggMzk2
M2ZmYy4uODgwNmI1MyAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2ZzL2YyZnMuYworKysgYi9ncnVi
LWNvcmUvZnMvZjJmcy5jCkBAIC0xMDQzLDYgKzEwNDMsNyBAQCBncnViX2YyZnNfY2hlY2tfZGVu
dHJpZXMgKHN0cnVjdApncnViX2YyZnNfZGlyX2l0ZXJfY3R4ICpjdHgpCiAgICAgICBlbnVtIGdy
dWJfZnNoZWxwX2ZpbGV0eXBlIHR5cGUgPSBHUlVCX0ZTSEVMUF9VTktOT1dOOwogICAgICAgZW51
bSBGSUxFX1RZUEUgZnR5cGU7CiAgICAgICBpbnQgbmFtZV9sZW47CisgICAgICBpbnQgc2xvdHM7
CiAgICAgICBpbnQgcmV0OwogICAgICAgaW50IHN6OwoKQEAgLTEwNjMsNiArMTA2NCwxNCBAQCBn
cnViX2YyZnNfY2hlY2tfZGVudHJpZXMgKHN0cnVjdApncnViX2YyZnNfZGlyX2l0ZXJfY3R4ICpj
dHgpCiAgICAgICBpZiAobmFtZV9sZW4gPT0gMCB8fCBuYW1lX2xlbiA+PSBGMkZTX05BTUVfTEVO
KQogICAgICAgICByZXR1cm4gMDsKCisgICAgICAvKgorICAgICAgICogVGhlIG5hbWUgb2NjdXBp
ZXMgKG5hbWVfbGVuICsgRjJGU19TTE9UX0xFTiAtIDEpIC8gRjJGU19TTE9UX0xFTgorICAgICAg
ICogc2xvdHMgc3RhcnRpbmcgYXQgc2xvdCBpOyBlbnN1cmUgaXQgc3RheXMgd2l0aGluIGN0eC0+
bWF4IHNsb3RzLgorICAgICAgICovCisgICAgICBzbG90cyA9IChuYW1lX2xlbiArIEYyRlNfU0xP
VF9MRU4gLSAxKSAvIEYyRlNfU0xPVF9MRU47CisgICAgICBpZiAoaSArIHNsb3RzID4gY3R4LT5t
YXgpCisgICAgICAgIHJldHVybiAwOworCiAgICAgICBpZiAoZ3J1Yl9hZGQgKG5hbWVfbGVuLCAx
LCAmc3opKQogCXsKIAkgIGdydWJfZXJyb3IgKEdSVUJfRVJSX09VVF9PRl9SQU5HRSwgTl8oImRp
cmVjdG9yeSBlbnRyeSBuYW1lIGxlbmd0aApvdmVyZmxvdyIpKTsKQEAgLTEwOTgsNyArMTEwNyw3
IEBAIGdydWJfZjJmc19jaGVja19kZW50cmllcyAoc3RydWN0CmdydWJfZjJmc19kaXJfaXRlcl9j
dHggKmN0eCkKICAgICAgIGlmIChyZXQpCiAgICAgICAgIHJldHVybiAxOwoKLSAgICAgIGkgKz0g
KG5hbWVfbGVuICsgRjJGU19TTE9UX0xFTiAtIDEpIC8gRjJGU19TTE9UX0xFTjsKKyAgICAgIGkg
Kz0gc2xvdHM7CiAgICAgfQoKICAgICByZXR1cm4gMDsKLS0gCjIuNTYuMQoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
