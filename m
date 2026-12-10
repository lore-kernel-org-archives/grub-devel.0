Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50191606A31A
	for <grub-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:19:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mkr2swfs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1xbe1s-0007Dj-Ur; Thu, 10 Dec 2026 08:17:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anyashprasad.work@gmail.com>)
 id 1xbZmA-0004nb-EH
 for grub-devel@gnu.org; Thu, 10 Dec 2026 03:45:18 -0500
Received: from mail-ot1-x333.google.com ([2607:f8b0:4864:20::333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <anyashprasad.work@gmail.com>)
 id 1xbZm8-0002Vk-U5
 for grub-devel@gnu.org; Thu, 10 Dec 2026 03:45:18 -0500
Received: by mail-ot1-x333.google.com with SMTP id
 46e09a7af769-862ab66fbb5so243175a34.3
 for <grub-devel@gnu.org>; Thu, 10 Dec 2026 00:45:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796892316; cv=none;
 d=google.com; s=arc-20260327;
 b=slErxqBdpQO0wxK8bJmCFoGVVh9m/PdEsWnxHtabF1ztFi4QE39K9rm8Ap/bdtc6K3
 yjuqdnV6DbpI2qg4p3T/xFzHzADO2F5S6D+9kOv+uOOCnzE5YPkfAliC3b1+R3eRg6BR
 Nh/lypte4gCBavncjDlTWktvng/7iyeq8anUSgOrHooStu8sC/b/w1zIjBPt6d5Duo08
 ArtO6Oi8Zm1OiChmVoMc+eUl0S32Z9NjFqxGvWH3rlSQrinewD9WUg9PcRikXlD2r/K9
 HI0bMOvVZIPPQfuDuA4SMJjgkvV8c2CWih8cY5nhLKLp2rx9emVwbCiAzufaFc/sW/LZ
 1J5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
 bh=5OKruL6ovbtGNRUu9M7dQyzNMZtRIoool/YJZLTgkzI=;
 fh=X249dKTdZbEvvo71tf45CgQzUx7ufgmj0YGsOlNF5HY=;
 b=SpUvxBbSWQX3cglG/cVIbIDoSVicBmT7L15mlOf+h/hRuVPKKr4KWQylcpfklavGzX
 HK2s7KvShDNOOEmdXd2na3xVI+r6DFMtHaUCbqMWk6m1IN6clpVzmL95TiEhr9x0rsKx
 dvWGacDY95/kUJN1f6NAtDdW/ACARX+oyzqjlY6iRHTs/oAhTqyTSQz2PGkJTySE3bTS
 5yNmOorga0S5TWC5/Z+34sLFi+sS8uEudYnZu0qQifR+aO0aqUvxoI0VR4IEqbL3XqXu
 30vi+qbTBMuM1P8/0wt3/p2/2Z+et7XOad983NWbW/yDr/KKGQ0zaUcWVrOuw+WD9Mgm
 KIHA==; darn=gnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796892316; x=1797497116; darn=gnu.org;
 h=content-type:cc:to:subject:message-id:date:mime-version:from:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=5OKruL6ovbtGNRUu9M7dQyzNMZtRIoool/YJZLTgkzI=;
 b=mkr2swfsNQbn8WoE+TlZZWMoC5tJWR0B2/BorbZR8hveRf+lWZJLBJNJQXcZ9C2u27
 XoKtH/uUrMBcuNYqa5rp9EC9/N5Nsn9hvpAroLyflw9OAjVE0G4iZX/35nbN2j7zR0eL
 heWYNwIB3a4J3BTpPnmj55/+0MuRTcBdtt9sCipmQXMf3P+VIHtENBDXEe+h+mIJ0B0p
 xSRl5msusjslIs3UoO7X2GdVyStf1Z0rbLhAQz9snp1RSkFqjaetwv6N5sUfpaI6u2EM
 61/tU5S98aCejbutQjqRGUX+2yl+nZPygQ7REmBHwPRB3E6zyFRhET5qQi6yXf2Vj8Ez
 R6tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796892316; x=1797497116;
 h=content-type:cc:to:subject:message-id:date:mime-version:from
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=5OKruL6ovbtGNRUu9M7dQyzNMZtRIoool/YJZLTgkzI=;
 b=yhXqAMFBEWStU0iAW4qYUbanknSVEqii6eRbEb9fJsN6UMlaX5dz1FwYJf7Z0gJC7c
 kPx56bk2cl/LDn5ePIzt765WI56bAKGhtMMGYxqY2PZ1CyMzXRI+nlyjZfIsVXTDxfRA
 92K4VFfPQCsFFZx32MF8b8p9GY7UgzbYkXN7JOWEIFoiZtI73Sur92xaELCvoWT0uCNT
 ZNG+tXBp7/nUL4hIR/JcDGXk6CsK+QQyNfaGfx9ZFySWG7AAirsfr3QzY54F08ZMRFu0
 Uzfalfle5QkunRZSmDni6ZFuyjMW6UdFGRo5ASGK+lxWjeDfctqX5ZUmOQqqCLzK786J
 Vv2A==
X-Gm-Message-State: APuU4Z/tGGRNgJ5P0f/fTy2Vvh0RL2tNOqcc2z8Cs/PDJw2OVPBkf4GF
 qP66VpaZkh3thim4oSu8X5oXkYX8a8PgE2oEXig02LY/y843TT+8KuPmpVS/VYmpOnboNDnqBuP
 AkzgXjKZsgLJmspeNFKVtGSaoVNX24vR4crSK
X-Gm-Gg: AZFdTZfuydBpXhJBJzrH6mQHA5bteYZv9pixVuM8N9JPIfarhJu+7UHm0anOkg3GO93
 zpKtjNcIJMvgvIN8SOYxvdhyCr3Icwcsr1MyBZwhymBn63Ha0noeFcjgayEo7I1jHsWtuRX3hFt
 0tV+Wh6QZC6KD8GDebO+J1V7nzM08nJY/WfA63dOGFQf6NKKbIgFlxY1EqJlTPdIMzZvSUbGpBG
 JrNrJ21HiJKIfhal19Ko9HuxfMrphew/q4cV2hRVQMblFCvpDRZczswqIgeanT5727fDnMftifh
 o3AoVcjNaQhQZsxpVurmRukD9G+YUhS458xQEEUJiuOSltWFYvfim/ikugFC0eY7wRt9ap0cZ3Z
 CgTMJopgkkOKVovAJBCCXpWGwMGi6zmRv1THK
X-Received: by 2002:a9d:664d:0:b0:863:d804:ec11 with SMTP id
 46e09a7af769-86444199a46mr4006537a34.0.1796892315935; Thu, 10 Dec 2026
 00:45:15 -0800 (PST)
Received: from 511566560828 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 10 Dec 2026 00:45:15 -0800
From: anyashprasad.work@gmail.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 00:45:15 -0800
X-Gm-Features: Aa3M54rN0ck4jj-zJa-pDUvnhWryUFkOa_VlhdcqGRVpdwBdJMr1UW2YEY4CoIU
Message-ID: <CAPbPpgOQoegVZ2C88d+QEqQpf+_E1ZTn+Q0c3oZNPT6w3yn6iA@mail.gmail.com>
Subject: [PATCH 5/7] fs/affs: Fix double-free and UAF of orig_node in
 iterate_dir ()
To: grub-devel@gnu.org
Cc: lsandova@redhat.com
Received-SPF: pass client-ip=2607:f8b0:4864:20::333;
 envelope-from=anyashprasad.work@gmail.com; helo=mail-ot1-x333.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FORGED_GMAIL_RCVD=1,
 FREEMAIL_FROM=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Z3J1Yl9hZmZzX2l0ZXJhdGVfZGlyKCkgYWxsb2NhdGVkIG9uZSBvcmlnX25vZGUgYW5kIHBhc3Nl
ZCBpdCB0byB0aGUKaG9vayBmb3IgYm90aCAiLiIgYW5kICIuLiIsIHRoZW4gZnJlZWQgb3JpZ19u
b2RlIGFnYWluIG9uIGV4aXQuCkJlY2F1c2UgdGhlIGhvb2sgb3ducyAoYW5kIGZyZWVzKSB0aGUg
bm9kZSBpdCByZWNlaXZlcywgcGFzc2luZyB0aGUKc2FtZSBhbGxvY2F0aW9uIHR3aWNlIGNhdXNl
ZCBhIHVzZS1hZnRlci1mcmVlIHdoZW4gcG9wdWxhdGluZyAiLi4iIGFuZApkb3VibGUvdHJpcGxl
LWZyZWVzIG9uIHJldHVybi4KCkFsbG9jYXRlIGEgZnJlc2ggbm9kZSBmb3IgIi4uIiwgcmVtb3Zl
IG9yaWdfbm9kZSBhbmQgaXRzIHJlZHVuZGFudApncnViX2ZyZWUoKSBjYWxscywgYW5kIGRyb3Ag
dGhlIG5vdy1vYnNvbGV0ZSBjb21tZW50LgoKQXNzaXN0ZWQtYnk6IE11c2UgQUksIEdvb2dsZSBB
bnRpZ3Jhdml0eQpTaWduZWQtb2ZmLWJ5OiBBbnlhc2ggUHJhc2FkIDxhbnlhc2hwcmFzYWQud29y
a0BnbWFpbC5jb20+Ci0tLQogZ3J1Yi1jb3JlL2ZzL2FmZnMuYyB8IDEwICsrKysrLS0tLS0KIDEg
ZmlsZSBjaGFuZ2VkLCA1IGluc2VydGlvbnMoKyksIDUgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0
IGEvZ3J1Yi1jb3JlL2ZzL2FmZnMuYyBiL2dydWItY29yZS9mcy9hZmZzLmMKaW5kZXggNTIwYTAw
MS4uYmVmOTcwNSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2ZzL2FmZnMuYworKysgYi9ncnViLWNv
cmUvZnMvYWZmcy5jCkBAIC00MDUsMTIgKzQwNSwxMiBAQCBncnViX2FmZnNfaXRlcmF0ZV9kaXIg
KGdydWJfZnNoZWxwX25vZGVfdCBkaXIsCiB7CiAgIHVuc2lnbmVkIGludCBpOwogICBzdHJ1Y3Qg
Z3J1Yl9hZmZzX2ZpbGUgZmlsZTsKLSAgc3RydWN0IGdydWJfZnNoZWxwX25vZGUgKm5vZGUsICpv
cmlnX25vZGU7CisgIHN0cnVjdCBncnViX2ZzaGVscF9ub2RlICpub2RlOwogICBzdHJ1Y3QgZ3J1
Yl9hZmZzX2RhdGEgKmRhdGEgPSBkaXItPmRhdGE7CiAgIGdydWJfdWludDMyX3QgKmhhc2h0YWJs
ZTsKCiAgIC8qIENyZWF0ZSB0aGUgZGlyZWN0b3J5IGVudHJpZXMgZm9yIGAuJyBhbmQgYC4uJy4g
ICovCi0gIG5vZGUgPSBvcmlnX25vZGUgPSBncnViX3phbGxvYyAoc2l6ZW9mICgqbm9kZSkpOwor
ICBub2RlID0gZ3J1Yl96YWxsb2MgKHNpemVvZiAoKm5vZGUpKTsKICAgaWYgKCFub2RlKQogICAg
IHJldHVybiAxOwoKQEAgLTQxOSw2ICs0MTksOSBAQCBncnViX2FmZnNfaXRlcmF0ZV9kaXIgKGdy
dWJfZnNoZWxwX25vZGVfdCBkaXIsCiAgICAgcmV0dXJuIDE7CiAgIGlmIChkaXItPnBhcmVudCkK
ICAgICB7CisgICAgICBub2RlID0gZ3J1Yl96YWxsb2MgKHNpemVvZiAoKm5vZGUpKTsKKyAgICAg
IGlmICghbm9kZSkKKwlyZXR1cm4gMTsKICAgICAgICpub2RlID0gKmRpci0+cGFyZW50OwogICAg
ICAgaWYgKGhvb2sgKCIuLiIsIEdSVUJfRlNIRUxQX0RJUiwgbm9kZSwgaG9va19kYXRhKSkKIAly
ZXR1cm4gMTsKQEAgLTQ1OCw4ICs0NjEsNiBAQCBncnViX2FmZnNfaXRlcmF0ZV9kaXIgKGdydWJf
ZnNoZWxwX25vZGVfdCBkaXIsCgogCSAgaWYgKGdydWJfYWZmc19jcmVhdGVfbm9kZSAoZGlyLCBo
b29rLCBob29rX2RhdGEsICZub2RlLCBuZXh0LCAmZmlsZSkpCiAJICAgIHsKLQkgICAgICAvKiBO
b2RlIGhhcyBiZWVuIHJlcGxhY2VkIGluIGZ1bmN0aW9uLiAqLwotCSAgICAgIGdydWJfZnJlZSAo
b3JpZ19ub2RlKTsKIAkgICAgICBncnViX2ZyZWUgKGhhc2h0YWJsZSk7CiAJICAgICAgcmV0dXJu
IDE7CiAJICAgIH0KQEAgLTQ2OSw3ICs0NzAsNiBAQCBncnViX2FmZnNfaXRlcmF0ZV9kaXIgKGdy
dWJfZnNoZWxwX25vZGVfdCBkaXIsCiAgICAgfQoKICBmYWlsOgotICBncnViX2ZyZWUgKG9yaWdf
bm9kZSk7CiAgIGdydWJfZnJlZSAoaGFzaHRhYmxlKTsKICAgcmV0dXJuIDA7CiB9Ci0tIAoyLjU2
LjEKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
