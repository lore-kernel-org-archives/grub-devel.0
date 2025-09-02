Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CFACBCA0FFE
	for <grub-devel@archiver.kernel.org>; Tue,  2 Sep 2025 07:19:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1utLHy-0001cU-3Z; Tue, 02 Sep 2025 03:18:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1utLHw-0001cD-CR
 for grub-devel@gnu.org; Tue, 02 Sep 2025 03:18:44 -0400
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1utLHu-0005T2-DB
 for grub-devel@gnu.org; Tue, 02 Sep 2025 03:18:44 -0400
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-3d3ff4a4d6fso1595319f8f.0
 for <grub-devel@gnu.org>; Tue, 02 Sep 2025 00:18:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1756797520; x=1757402320; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=vEsHrmTrQvpLkgWbE4/RT/QpJPhVLMCqUgC17p68GP8=;
 b=UdK86jkl3fQbBSE1Kajn01AbxrsaRBQE0rrwCa8ndgE1KMsYQ5xDnP1C7I2W2tY09H
 MapbWdCIaWqQa/Marf9tir8Aly2Bj9qx/4oI6+3YpeIZAYbINFGFCYgAMHMTtMG4ABFq
 /04qvo4Zjfdv4zYjG4Xsw8ZjKRo7Iu8SGQTNosK/0IYK3GeoiehMOIJICwnVV88npv16
 +A7sSTtuVSsM/0tXWgh3qen5YNXK75WWiVg8dQf3JwnBRFdGLLTnSGeOC12NJo1hKCNn
 lf5LT4sgkn03Ck7TcaErOEcbGn+a0o7ilTX0X1HJUwvWYUSIFsv6eEzTneph8fPlT/X4
 z20A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756797520; x=1757402320;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=vEsHrmTrQvpLkgWbE4/RT/QpJPhVLMCqUgC17p68GP8=;
 b=dsElNJjoWDySFH7jSwWi61zSF0XqdIUSKmljxpqMW0/xelWdSmwG90ryaZm8YJnWoY
 GFBAO3dkZzGI4pte/QsDaQolzrxhmk+xJJuNCQVN8VHROoqdHw7KEfBNttCuoFJXjk10
 PzOgGWjK9sjlvWdK7pDVLOR9NqcH4DvPkeRlT8CoyN9Z8G7Xyh//vkLLwuHsiDuFCKgE
 IxbxI1YJroQKNMRHYD98wnQm3phRMcbcThk99M76tgoameuzl5BukQh+twiMRYeqdOsy
 b+RxG5vNYqM8DT7AkiYQSonulVP+D5OKAPJpMuvtpLq560tNg6a6IZf52FALOtRLfTER
 e7RQ==
X-Gm-Message-State: AOJu0YxWYLBBG/0EHZpDdYjAQjJ61yYanQy+KDLEyCENCKsC4p7PNodS
 jm3sWZTU5rPiMgEV19BpTVVswMQCmvj6muEJ3Awxgn3hpK4RrDq/vmigGE+Jek3qkIoLwGrlnFf
 /v5gr
X-Gm-Gg: ASbGncsezqVHXbGKyFInZl20QD4YA7KJ27oSAPJNzYHQFBlag09/Lg6wU//LyNAxLFp
 fWcF9ZRvWWaHR9QvLU62m2+JOdzDTSHZgTwhL/z742cKCNdSbUnsrFkJi711TqeoBndcJFmY73n
 HpNj7s+ZiW72xBCWLDiYawHOFbFkEwIAXCCdEohTOYu7y6ze8Gx0tETU5X4d8Enq2PIfXgtjSiX
 EixFo73GQl2713bLpPB+1j0hxrDCTeGqpVUPYaaX6CuGDSCO5VTAK7Hn2kHK8iE5iy87VjLU9Xz
 RuqbnKXUdFwolmoSS9et7DIOUrLycX01Ircpm2CxqQ6pmgjyC7D3vSPTqzNQXybbsdNaYjCL9lx
 VZlGuL0oUOWzBFmEz47NN6vyFwEdwqBOpt8HnC64zmTLIsP36tPTD+m/SUI27BY8=
X-Google-Smtp-Source: AGHT+IHdiq7yxi/1YzyPeUth28WlTERB+bVO8ROfN9KDTWuMsj1a65vNaRiP3S9THqc+xzutmhjndA==
X-Received: by 2002:a05:6000:2f84:b0:3d0:9781:6e68 with SMTP id
 ffacd0b85a97d-3d1dea8d2cfmr6764248f8f.41.1756797520555; 
 Tue, 02 Sep 2025 00:18:40 -0700 (PDT)
Received: from localhost (111-240-149-209.dynamic-ip.hinet.net.
 [111.240.149.209]) by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-2490372734asm124119925ad.42.2025.09.02.00.18.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 02 Sep 2025 00:18:40 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v4 11/13] tests/util/grub-fs-tester: Use Argon2id for LUKS2
 test
Date: Tue,  2 Sep 2025 15:18:03 +0800
Message-ID: <20250902071805.2584-12-glin@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20250902071805.2584-1-glin@suse.com>
References: <20250902071805.2584-1-glin@suse.com>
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
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>, Michael Chang <mchang@suse.com>,
 Waldemar Brodkorb <wbx@openadk.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

R2l2ZW4gdGhhdCB0aGUgTFVLUzEgdGVzdCBhbHJlYWR5IGNvdmVycyBQQktERjIsIHRoZSBkZWZh
dWx0IEtERiBmb3IgdGhlCkxVS1MyIHRlc3QgaGFzIGJlZW4gc3dpdGNoZWQgdG8gQXJnb24yaWQg
dG8gZW5zdXJlIGJvdGggYWxnb3JpdGhtcyBhcmUKdmFsaWRhdGVkLgoKU2lnbmVkLW9mZi1ieTog
R2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+ClRlc3RlZC1CeTogV2FsZGVtYXIgQnJvZGtvcmIgPHdi
eEBvcGVuYWRrLm9yZz4KUmV2aWV3ZWQtYnk6IFZsYWRpbWlyIFNlcmJpbmVua288cGhjb2RlckBn
bWFpbC5jb20+Ci0tLQogdGVzdHMvdXRpbC9ncnViLWZzLXRlc3Rlci5pbiB8IDEwICsrKysrKysr
LS0KIDEgZmlsZSBjaGFuZ2VkLCA4IGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCgpkaWZm
IC0tZ2l0IGEvdGVzdHMvdXRpbC9ncnViLWZzLXRlc3Rlci5pbiBiL3Rlc3RzL3V0aWwvZ3J1Yi1m
cy10ZXN0ZXIuaW4KaW5kZXggY2FjNThkYWZhLi4xMjZmMTlhN2UgMTAwNjQ0Ci0tLSBhL3Rlc3Rz
L3V0aWwvZ3J1Yi1mcy10ZXN0ZXIuaW4KKysrIGIvdGVzdHMvdXRpbC9ncnViLWZzLXRlc3Rlci5p
bgpAQCAtODYwLDggKzg2MCwxNCBAQCBmb3IgTE9HU0VDU0laRSBpbiAkKHJhbmdlICIkTUlOTE9H
U0VDU0laRSIgIiRNQVhMT0dTRUNTSVpFIiAxKTsgZG8KIAkJICAgIE1PVU5UREVWSUNFPSIvZGV2
L21hcHBlci9ncnViX3Rlc3QtdGVzdHZvbCIKIAkJICAgIE1PVU5URlM9ZXh0MgogCQkgICAgIm1r
ZnMuZXh0MiIgLUwgIiRGU0xBQkVMIiAtcSAiJHtNT1VOVERFVklDRX0iICA7OwotCQl4Imx1a3Mi
KikKLQkJICAgIGVjaG8gLW4gIiRQQVNTIiB8IGNyeXB0c2V0dXAgbHVrc0Zvcm1hdCAtLXR5cGUg
IiRmcyIgLS1zZWN0b3Itc2l6ZSAkU0VDU0laRSAtLXBia2RmIHBia2RmMiAtLWZvcmNlLXBhc3N3
b3JkIC0tZGlzYWJsZS1sb2NrcyAkTE9ERVZJQ0UKKwkJeGx1a3MxKQorCQkgICAgZWNobyAtbiAi
JFBBU1MiIHwgY3J5cHRzZXR1cCBsdWtzRm9ybWF0IC0tdHlwZSBsdWtzMSAtLXNlY3Rvci1zaXpl
ICRTRUNTSVpFIC0tcGJrZGYgcGJrZGYyIC0tZm9yY2UtcGFzc3dvcmQgLS1kaXNhYmxlLWxvY2tz
ICRMT0RFVklDRQorCQkgICAgZWNobyAtbiAiJFBBU1MiIHwgY3J5cHRzZXR1cCBvcGVuIC0tZGlz
YWJsZS1sb2NrcyAkTE9ERVZJQ0UgIiRETU5BTUUiCisJCSAgICBNT1VOVERFVklDRT0iL2Rldi9t
YXBwZXIvJHtETU5BTUV9IgorCQkgICAgTU9VTlRGUz1leHQyCisJCSAgICAibWtmcy5leHQyIiAt
TCAiJEZTTEFCRUwiIC1xICIke01PVU5UREVWSUNFfSIgIDs7CisJCXhsdWtzMikKKwkJICAgIGVj
aG8gLW4gIiRQQVNTIiB8IGNyeXB0c2V0dXAgbHVrc0Zvcm1hdCAtLXR5cGUgbHVrczIgLS1zZWN0
b3Itc2l6ZSAkU0VDU0laRSAtLXBia2RmIGFyZ29uMmlkIC0tZm9yY2UtcGFzc3dvcmQgLS1kaXNh
YmxlLWxvY2tzICRMT0RFVklDRQogCQkgICAgZWNobyAtbiAiJFBBU1MiIHwgY3J5cHRzZXR1cCBv
cGVuIC0tZGlzYWJsZS1sb2NrcyAkTE9ERVZJQ0UgIiRETU5BTUUiCiAJCSAgICBNT1VOVERFVklD
RT0iL2Rldi9tYXBwZXIvJHtETU5BTUV9IgogCQkgICAgTU9VTlRGUz1leHQyCi0tIAoyLjUxLjAK
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
