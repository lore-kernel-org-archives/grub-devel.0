Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8D962C10F1A
	for <grub-devel@archiver.kernel.org>; Sun, 12 May 2024 14:32:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s6AFc-0005zB-Gb; Sun, 12 May 2024 10:32:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1s6AFb-0005yv-9e
 for grub-devel@gnu.org; Sun, 12 May 2024 10:32:31 -0400
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1s6AFZ-0007DS-O5
 for grub-devel@gnu.org; Sun, 12 May 2024 10:32:30 -0400
Received: by mail-pf1-x434.google.com with SMTP id
 d2e1a72fcca58-6f44ed6e82fso3199441b3a.3
 for <grub-devel@gnu.org>; Sun, 12 May 2024 07:32:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=axtens.net; s=google; t=1715524347; x=1716129147; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=4Fm+xQPqX2iR8zr3kN7A5THKFzoTjcqPQMMIjBtMJrM=;
 b=PXX9nCv+xgdKy5MSDzyTCjCr0EkaQtnOBOm+BxZuLXWhO6u3WRlByyfn5pZpDDfnW2
 8hsMpNvQT3mi3ocFIW56gM8ev5Zclvynt6gjR6ubIu5qX7dy0yQ4fHCDuOMGqrzhoxM0
 EQiEg8fqV5ClMiDh3h8nTuxUfs+1NhII7MOmE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1715524347; x=1716129147;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=4Fm+xQPqX2iR8zr3kN7A5THKFzoTjcqPQMMIjBtMJrM=;
 b=u0RESbeCtdV+LQWtP7XvHZzgdV9epGLLHvo8X+pfknxosfZ29QVF6FFq+8Gx8oA4nt
 8rcgM5fIBYNs8GWeyUR0hf58gqWo4Kb9ygGcTGzjdpBVSxyY/m63Ai29/mvGcruLtS3/
 ZyqEj9F1iynYoQ9GWJTVXKWFxWrIX7Pf06ukSM2lNtkhRe1nc/Z4qFpTF4eE1ucnYPTB
 DBUzU4eNS8xJCBEZ8W7a5JQCv5+QKmVrRcQFQUurb3sjEH2b/IHpmu1r1JBYB12MphOC
 a5Foniax+39+qDpupr8mPVDk3cCEtBcozNZjCemA8oimdDnIMV/KsQbcCNUmZrjDwRQy
 fdfA==
X-Gm-Message-State: AOJu0Yx8fJXRRPMusxrwZdTSytW2Kk5PYWpr6WUpSzR1BDRpPViu9vzT
 XOFyGUQwBRGouzb+Gf2GVNAXaSYOsoy5zCE9rTLZBehararBvNR9MAZj4GyGgEWKVYh8JGUZ6lL
 lXx4=
X-Google-Smtp-Source: AGHT+IH/qH3r0yc674Kfl5coVxGPX2RQh4BZ1Dbp5A1+zf9edn13hoi4ExparE3zA21QYKSsT1o4Xw==
X-Received: by 2002:a05:6a20:7fa6:b0:1af:baf9:fef6 with SMTP id
 adf61e73a8af0-1afde0cd696mr10174494637.16.1715524346959; 
 Sun, 12 May 2024 07:32:26 -0700 (PDT)
Received: from localhost.localdomain
 ([2001:4479:e003:4301:a5ea:73b2:5d0a:9dab])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-6340ca9019esm5378612a12.50.2024.05.12.07.32.24
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sun, 12 May 2024 07:32:26 -0700 (PDT)
From: Daniel Axtens <dja@axtens.net>
To: grub-devel@gnu.org
Cc: Daniel Axtens <dja@axtens.net>
Subject: [PATCH 0/2] Two small fixes to gzip
Date: Mon, 13 May 2024 00:32:07 +1000
Message-Id: <20240512143209.44357-1-dja@axtens.net>
X-Mailer: git-send-email 2.39.3 (Apple Git-145)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::434;
 envelope-from=dja@axtens.net; helo=mail-pf1-x434.google.com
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SSd2ZSBiZWVuIGZ1enppbmcgZ3ppcCBhIGJpdC4gU28gZmFyIG5vdGhpbmcgc3VwZXIgZXhjaXRp
bmcsIGJ1dCBpdCdzIGhlbHBmdWwKdG8gYWRkIHNvbWUgY29kZSB0byBiYWlsIGVhcmx5IG9uIEVP
RiAocGF0Y2ggMSkgYW5kIHRvIGF2b2lkIHNvbWUgdW5pbml0aWFsaXNlZApkYXRhIHdhcm5pbmdz
IGZyb20gdmFsZ3JpbmQgKHBhdGNoIDIpLiBJJ20gbm90IGF3YXJlIG9mIGFueSBzZWN1cml0eSBp
bXBsaWNhdGlvbnMKb2YgZWl0aGVyIGNoYW5nZSwgYW5kIHRoZSBnemlwIGNvbXByZXNzaW9uIHRl
c3Qgc3RpbGwgcGFzc2VzLgoKRGFuaWVsIEF4dGVucyAoMik6CiAgZ3ppbzogYWJvcnQgZWFybHkg
d2hlbiBnZXRfYnl0ZSByZWFkcyBub3RoaW5nCiAgZ3ppbzogUHJvcGVybHkgaW5pdCBhIHRhYmxl
CgogZ3J1Yi1jb3JlL2lvL2d6aW8uYyB8IDU1ICsrKysrKysrKysrKysrKysrKysrKysrKysrKyst
LS0tLS0tLS0tLS0tLS0tLQogMSBmaWxlIGNoYW5nZWQsIDM1IGluc2VydGlvbnMoKyksIDIwIGRl
bGV0aW9ucygtKQoKLS0gCjIuMzkuMyAoQXBwbGUgR2l0LTE0NSkKCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
