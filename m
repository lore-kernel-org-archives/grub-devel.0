Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 16DB2CF8574
	for <grub-devel@archiver.kernel.org>; Thu,  3 Oct 2024 10:23:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1swIzd-0003DL-7U; Thu, 03 Oct 2024 06:23:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1swIzb-0003Cf-Cx
 for grub-devel@gnu.org; Thu, 03 Oct 2024 06:23:31 -0400
Received: from mail-ed1-x52e.google.com ([2a00:1450:4864:20::52e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1swIzZ-0002qc-Tl
 for grub-devel@gnu.org; Thu, 03 Oct 2024 06:23:31 -0400
Received: by mail-ed1-x52e.google.com with SMTP id
 4fb4d7f45d1cf-5c40aea5c40so1800796a12.0
 for <grub-devel@gnu.org>; Thu, 03 Oct 2024 03:23:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1727951008; x=1728555808; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to;
 bh=shDseyhLMTWavWT9JNamFNh/5INNOXQUs+blPAPkPLM=;
 b=c9qZQKW2ae//9PiCMr7oKSBiHWR9LLpFg4HSZzihAfFdjd97y30utQR3TB9VLQ9XA+
 sahGijd7RpPE9o+PCLaJ36lP5EtGOlyp/m6WnOlW1xnu/FQZL95tkNp56zM+uob0rByH
 Vm1ZLOFIcAl0gmKc9xss0nIyHh88sJBK/YMLVZZ+ZTOp2KFmTJFJG012a1g+ST+g1igP
 lmNlEsGUhU/tHz445xhpusgFcL0JOytGTOEY4TqeTK+DpN7weLB0cvmYkzGWAPsnR5oD
 2A8OjYLtOgqVMCf6lBAFfsWrYsim09UKTHohxL3k2TfHiCmnGA1R74lsXvT0oRgeDNlB
 MwVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1727951008; x=1728555808;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=shDseyhLMTWavWT9JNamFNh/5INNOXQUs+blPAPkPLM=;
 b=ikm2Z26TuU2Wd8CLAvZ+XhiOW2rYm7PRAG6O0yiNqki4jlUPP1m9XcrJOuJe0t1pdC
 WF3tNs32IU/YipC5rdb0WW2wL/pzIFiHG/QvntYYiVErNpAA6XBurhU++fhMPqmLTEqo
 fqStJHvLcJ8E+kpJpxe9nUnCLK4rJh0NAhG01GpqqCaqwa/qzanM4X+rad46fY5s+MPy
 Ug693mMTbSwpwEAuLwPtNeDpE4n/QKeby5ecmhp6GQAKpdS8AkdehU/q58nbVea4HE2Q
 BJeepTpuT0g51nGrkIe8hxBRFkBBmISKGVLjGAWCnVXa6S205KJIwbcxW7UtklIMnTJX
 Gw0Q==
X-Gm-Message-State: AOJu0YzVg/A68YQdHDXjHQTrUH1umbyIuwtK/qnFUbXttngfu3KQmUEn
 Qhu/4otmf36Vjpo3JjtmLibuzWlFBNeHxWDN3L2ikkeGwQQ0viJ5dUr8m7vphxf9oaMpdZXESMw
 K
X-Google-Smtp-Source: AGHT+IG1xDAufqkZwLQV/OB8YT6poTrgYGUepMel7DtHkQcz84gTwDEfe5e+8T79By1wWCNOTC4t0A==
X-Received: by 2002:a5d:4a12:0:b0:374:bf6b:1021 with SMTP id
 ffacd0b85a97d-37d04a7b139mr1381648f8f.27.1727940204919; 
 Thu, 03 Oct 2024 00:23:24 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-9157-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:9157:7e57:58ff:fec7:948b])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-20bef706dd9sm3610785ad.277.2024.10.03.00.23.24
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Oct 2024 00:23:24 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH] tpm: Skip loopback image measurement
Date: Thu,  3 Oct 2024 15:23:22 +0800
Message-ID: <20241003072322.21975-1-mchang@suse.com>
X-Mailer: git-send-email 2.46.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::52e;
 envelope-from=mchang@suse.com; helo=mail-ed1-x52e.google.com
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhlIGxvb3BiYWNrIGltYWdlIGlzIGNvbmZpZ3VyZWQgdG8gZnVuY3Rpb24gYXMgYSBkaXNrIGJ5
IGJlaW5nIG1hcHBlZAphcyBhIGJsb2NrIGRldmljZS4gSW5zdGVhZCBvZiBtZWFzdXJpbmcgdGhl
IGVudGlyZSBibG9jayBkZXZpY2UsIHdlCnNob3VsZCBmb2N1cyBvbiB0cmFja2luZyB0aGUgaW5k
aXZpZHVhbCBmaWxlcyBhY2Nlc3NlZCBmcm9tIGl0LiBGb3IKZXhhbXBsZSwgd2UgZG8gbm90IGRp
cmVjdGx5IG1lYXN1cmUgYmxvY2sgZGV2aWNlcyBsaWtlIGRpc2sgaGQwLCBidXQgdGhlCmZpbGVz
IG9wZW5lZCBmcm9tIGl0LgoKVGhpcyBtZXRob2QgaXMgaW1wb3J0YW50IHRvIGF2b2lkIHJ1bm5p
bmcgb3V0IG9mIG1lbW9yeSwgc2luY2UgbG9vcGJhY2sKaW1hZ2VzIGNhbiBiZSB2ZXJ5IGxhcmdl
LiBUcnlpbmcgdG8gcmVhZCBhbmQgbWVhc3VyZSB0aGUgd2hvbGUgaW1hZ2UgYXQKb25jZSBjb3Vs
ZCBjYXVzZSBvdXQgb2YgbWVtb3J5IGVycm9ycyBhbmQgZGlzcnVwdCB0aGUgYm9vdCBwcm9jZXNz
LgoKU2lnbmVkLU9mZi1ieTogTWljaGFlbCBDaGFuZyA8bWNoYW5nQHN1c2UuY29tPgotLS0KIGdy
dWItY29yZS9jb21tYW5kcy90cG0uYyB8IDEwICsrKysrKysrKysKIDEgZmlsZSBjaGFuZ2VkLCAx
MCBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL3RwbS5jIGIv
Z3J1Yi1jb3JlL2NvbW1hbmRzL3RwbS5jCmluZGV4IDMyNDQyM2VmOC4uMjM1MGQ2NjBkIDEwMDY0
NAotLS0gYS9ncnViLWNvcmUvY29tbWFuZHMvdHBtLmMKKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRz
L3RwbS5jCkBAIC0zNiw2ICszNiwxNiBAQCBncnViX3RwbV92ZXJpZnlfaW5pdCAoZ3J1Yl9maWxl
X3QgaW8sCiB7CiAgICpjb250ZXh0ID0gaW8tPm5hbWU7CiAgICpmbGFncyB8PSBHUlVCX1ZFUklG
WV9GTEFHU19TSU5HTEVfQ0hVTks7CisKKyAgLyoKKyAgICogVGhlIGxvb3BiYWNrIGltYWdlIGlz
IG1hcHBlZCBhcyBhIGRpc2ssIGFsbG93aW5nIGl0IHRvIGZ1bmN0aW9uIGxpa2UgYQorICAgKiBi
bG9jayBkZXZpY2UuIEhvd2V2ZXIsIHdlIG1lYXN1cmUgdGhlIGZpbGVzIHJlYWQgZnJvbSB0aGUg
YmxvY2sgZGV2aWNlLAorICAgKiBub3QgdGhlIGRldmljZSBpdHNlbGYuIEZvciBleGFtcGxlLCB3
ZSBkb24ndCBtZWFzdXJlIGJsb2NrIGRldmljZXMgbGlrZQorICAgKiBkaXNrIGhkMCBkaXJlY3Rs
eS4gVGhpcyBwcm9jZXNzIGlzIGNydWNpYWwgdG8gcHJldmVudCBvdXQtb2YtbWVtb3J5CisgICAq
IGVycm9ycywgYXMgbG9vcGJhY2sgaW1hZ2VzIGFyZSBpbmhlcmVudGx5IGxhcmdlLgorICAgKi8K
KyAgaWYgKCh0eXBlICYgR1JVQl9GSUxFX1RZUEVfTUFTSykgPT0gR1JVQl9GSUxFX1RZUEVfTE9P
UEJBQ0spCisgICAgKmZsYWdzID0gR1JVQl9WRVJJRllfRkxBR1NfU0tJUF9WRVJJRklDQVRJT047
CiAgIHJldHVybiBHUlVCX0VSUl9OT05FOwogfQogCi0tIAoyLjQ2LjEKCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
