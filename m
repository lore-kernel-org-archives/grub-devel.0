Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8917CCD4F48
	for <grub-devel@archiver.kernel.org>; Thu, 13 Nov 2025 03:11:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vJNk8-00062M-E2; Wed, 12 Nov 2025 22:11:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vJNk5-00060Z-BB
 for grub-devel@gnu.org; Wed, 12 Nov 2025 22:11:25 -0500
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vJNk2-0003Kc-SS
 for grub-devel@gnu.org; Wed, 12 Nov 2025 22:11:24 -0500
Received: by mail-ej1-x630.google.com with SMTP id
 a640c23a62f3a-b72db05e50fso51220466b.0
 for <grub-devel@gnu.org>; Wed, 12 Nov 2025 19:11:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1763003480;
 x=1763608280; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=yaW/V0Oj8HrH12lx/FIwjbP5VUXLvp8rzF5Zf8bLcWs=;
 b=0HY+4n+EQ8rSc0OLNsX3Z8gDh/M/mxTCe1UxTFgpgcicM3O4NxXL91sA5nI+ftSEKP
 88a6oDEOYecuwZODMwIrppKvMQqdP9VZaKismNQCH6t02rDujACDIF/kCMilvy0yQd6Q
 usW6cLslCCiAbU/v6l1WvvTOskN8LF/NimMQbr0JS9giHQMfiBGvrtGvqf2K8dRL5pxg
 IVAeZv0WvOGorByvGapTk8Kcgg1slTvdqc/XJ7ke1EANkCDLBz6TaaFiBECyGBmyZ+Hj
 HzGoqHp1h/hvWwOBm6aMae9A/3ocKalAYG1P7GSyUsMF1pypD2GdrnEagc//vwvt62Ci
 SflA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763003480; x=1763608280;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=yaW/V0Oj8HrH12lx/FIwjbP5VUXLvp8rzF5Zf8bLcWs=;
 b=OPg71kMOJdqTSuSG+6Qt//bmLY7USBTIeDrZkGNJxnMk8bcL9KfGKjfgbWS+BDTnmi
 sNtfwxzgnoAo4W3VvknBdgHjGtSN8cZjJlU7p+WecbIvYtrEjAjmGVB8WbNrqG67O3PK
 lxBv5qab6szjVRqJjHpC+y2P2RPjR7ABh+kHzJfC9duGB2YCfxBPIkCITb3b9/w3icOk
 ond/fXEN5IG+AQPq/NltPucYu+rtO7NMF0tUnqNFzgeiSos8VIDI0Wm4AiPp6tFTkLFz
 O4aRvQ3xRl24VbmW4FahOFswSpD3+dvjDQCEpVsvfDQTrlvMWfeEXKlBINPjxI+WEqWw
 pKRw==
X-Gm-Message-State: AOJu0Yy5mTnWkYLZALPKdRUx+PudmuNkGI6ToSm97JnuZXcmKgyvBoKM
 CdWVMShFt4owrBQI9nCGxsYpTIUYsLeNBWYbfJUUKa7e36iAaooKp4OmafxFky0wTgGrZOTyZ2C
 RO3o=
X-Gm-Gg: ASbGncsH3Ncha/OuPqabo2UFYHGVF2/cL+9YNXssDR4mWyNM0YflpxD3fiqQFJ1V+3J
 Erss4db9B9TxNEtrtjdyElOkiFo+CA5y4oOcPDwW+sA+IhUAo1ag/mASrldjV6thhm+66VihP5+
 jqdqiyAPbrUVQTrc7BnznzC4mGL2O4h3VGsodlRonlYnUDzepKsB7AnpoenMKvUUS2eSPvoqX2t
 Ohv17454l/75Jrae/HCYiNhX4yVFN41iH+PNActYfOdg8aAPuEtQ/yq83+3+BFT7YZrPOUhyaX1
 I4W5HOA5pXftnAjuSt9eBx4JhvIFqklGHMswSkLYdb3aU21GhD2/Q0fvmwfMNgYCMANyriKiRsK
 5rM9WtjbFVw/lQ2o4iWixS4Eo3wzGHd+6hdjcqXGKa0FgnuNSttk42vxuAyzo++KB17yfkeXDyg
 dYYt+/6DUieFc10fAn1mNLvrNow5fOpZE9RyY=
X-Google-Smtp-Source: AGHT+IElsXjPYokIqy6LZCXRRnpNcuUhLEcH4Nc08MKMc/8Yc3FQF6sJjlQtQtkc0m0+E2lWB3TsgA==
X-Received: by 2002:a17:906:eec4:b0:b72:5983:db25 with SMTP id
 a640c23a62f3a-b7331aac664mr598877066b.32.1763003480419; 
 Wed, 12 Nov 2025 19:11:20 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-b734fd80a11sm62644166b.39.2025.11.12.19.11.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 12 Nov 2025 19:11:19 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Leo Sandoval <lsandova@redhat.com>,
 Andrew Hamilton <adhamilt@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v3 0/4] EROFS test fixes and improvements
Date: Wed, 12 Nov 2025 21:10:38 -0600
Message-Id: <cover.1763003164.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::630;
 envelope-from=development@efficientek.com; helo=mail-ej1-x630.google.com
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

djM6CiAqIFVwZGF0ZSBwYXRjaCAjMSB0byBpbmNsdWRlIERhbmllbCdzIHN1Z2dlc3Rpb25zCnYy
OgogKiBUaGUgZmlyc3QgcGF0Y2ggd2FzIGZyb20gdGhlIHdyb25nIGJyYW5jaCBhbmQgbmVlZGVk
IHRvIGJlIG1vZGlmaWVkLgoKR2xlbm4KCkdsZW5uIFdhc2hidXJuICg0KToKICB0ZXN0cy9lcm9m
c190ZXN0OiBGaXggbWtmcy5lcm9mcyB2ZXJzaW9uIHRlc3QgdG8gbm90IHVzZSBwcm9jZXNzCiAg
ICBzdWJzdGl0dXRpb24gYmFzaGlzbQogIHRlc3RzL2Vyb2ZzX3Rlc3Q6IFJlbW92ZSByb290IGNo
ZWNrCiAgdGVzdHMvZXJvZnNfdGVzdDogRGlzYWJsZSBmaWxldGltZSBjaGVjayBmb3IgZXJvZnNf
Y29tcGFjdAogIHRlc3RzL2Vyb2ZzX3Rlc3Q6IEltcHJvdmUgYWNjdXJhY3kgb2YgRlNUSU1FIGNo
ZWNrCgogdGVzdHMvZXJvZnNfdGVzdC5pbiAgICAgICAgICB8ICA4IC0tLS0tLS0tCiB0ZXN0cy91
dGlsL2dydWItZnMtdGVzdGVyLmluIHwgMTcgKysrKysrKysrKysrKystLS0KIDIgZmlsZXMgY2hh
bmdlZCwgMTQgaW5zZXJ0aW9ucygrKSwgMTEgZGVsZXRpb25zKC0pCgpSYW5nZS1kaWZmIGFnYWlu
c3QgdjI6CjE6ICBlYjYxYTczOTQyZjUgISAxOiAgMTEyNmNmODdjYzE3IHRlc3RzL2Vyb2ZzX3Rl
c3Q6IEZpeCBta2ZzLmVyb2ZzIHZlcnNpb24gdGVzdCB0byBub3QgdXNlIHByb2Nlc3Mgc3Vic3Rp
dHV0aW9uIGJhc2hpc20KICAgIEBAIHRlc3RzL3V0aWwvZ3J1Yi1mcy10ZXN0ZXIuaW46IGZvciBM
T0dTRUNTSVpFIGluICQocmFuZ2UgIiRNSU5MT0dTRUNTSVpFIiAiJE1BWExPCiAgICAgIAkJICAg
IE5PRlNMQUJFTD15OzsKICAgICAgCQl4ImVyb2ZzXyIqKQogICAgIC0JCSAgICBNS0ZTX0VST0ZT
X1ZFUlNJT049JChta2ZzLmVyb2ZzIC1WIDI+L2Rldi9udWxsIHwgdHIgJyAnICdcbicgfCBncmVw
ICdeWzAtOV0nKQogICAgLS0JCSAgICAjIGNoZWNrIGlmIHRoZSB2ZXJzaW9uIGlzIGF0IGxlYXN0
IDEuNgogICAgKysJCSAgICBNS0ZTX0VST0ZTX1ZFUlNJT049JChta2ZzLmVyb2ZzIDI+L2Rldi9u
dWxsIHwgaGVhZCAtbiAxIHwgKHJlYWQgXyBWOyBlY2hvICRWKSkKICAgICsgCQkgICAgIyBjaGVj
ayBpZiB0aGUgdmVyc2lvbiBpcyBhdCBsZWFzdCAxLjYKICAgICAtCQkgICAgaWYgWyAkKHNvcnQg
LVYgPChlY2hvICIkTUtGU19FUk9GU19WRVJTSU9OIikgPChlY2hvICIxLjYiKSB8IGhlYWQgLW4g
MSkgIT0gIjEuNiIgXTsgdGhlbgogICAgLSsJCSAgICBWRVI9JChta2ZzLmVyb2ZzIDI+L2Rldi9u
dWxsIHwgaGVhZCAtbjEgfCAocmVhZCBfIFY7IGVjaG8gJFYpKQogICAgLSsJCSAgICBpZiBbICIk
KGVjaG8gLWUgIiR7VkVSfVxuMS42IiB8IHNvcnQgLVYgfCBoZWFkIC1uMSkiICE9ICIxLjYiIF07
IHRoZW4KICAgICsrCQkgICAgaWYgWyAiJChlY2hvIC1lICIke01LRlNfRVJPRlNfVkVSU0lPTn1c
bjEuNiIgfCBzb3J0IC1WIHwgaGVhZCAtbiAxKSIgIT0gIjEuNiIgXTsgdGhlbgogICAgICAJCQlO
T0ZTTEFCRUw9eQogICAgIC0JCSAgICBmaQogICAgICsJCQl1bnNldCBGU0xBQkVMCjI6ICBhMWQ4
YjZkM2I2ZmEgPSAyOiAgNzQyZTFlNmFiZTQ5IHRlc3RzL2Vyb2ZzX3Rlc3Q6IFJlbW92ZSByb290
IGNoZWNrCjM6ICA3ODgzYTlmM2IyM2MgPSAzOiAgYWZiYzU1MzJiNjYxIHRlc3RzL2Vyb2ZzX3Rl
c3Q6IERpc2FibGUgZmlsZXRpbWUgY2hlY2sgZm9yIGVyb2ZzX2NvbXBhY3QKNDogIDliODJmYzRl
ZDY1ZSA9IDQ6ICA0NmRkMTg0OTlhODEgdGVzdHMvZXJvZnNfdGVzdDogSW1wcm92ZSBhY2N1cmFj
eSBvZiBGU1RJTUUgY2hlY2sKLS0gCjIuMzQuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
