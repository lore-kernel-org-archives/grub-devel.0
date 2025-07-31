Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2A5A0C87FCA
	for <grub-devel@archiver.kernel.org>; Thu, 31 Jul 2025 04:17:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uhKhE-0004Na-1r; Thu, 31 Jul 2025 00:15:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uhIte-0007Tc-9y
 for grub-devel@gnu.org; Wed, 30 Jul 2025 22:19:54 -0400
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uhItc-0007I3-EE
 for grub-devel@gnu.org; Wed, 30 Jul 2025 22:19:53 -0400
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-3a54700a46eso211762f8f.1
 for <grub-devel@gnu.org>; Wed, 30 Jul 2025 19:19:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1753928390; x=1754533190; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=AeL7qj2EmOjXyG61ioDHhPW+mE8iuStZbsaFaGKHkSQ=;
 b=QIAUuK3BPwr5uF7Iwfy430o2eH3SoL0Y60L+ZnQ7Rq0/ximOgsB/cNtxeFziDgbdoi
 JzXacw5uUZCUr92UINY74lu29XwNx6N5dUMHiZOJxosGKVQgFldIk9l8QH8mCNdT/cTV
 OJTi8pbqjRowNwvj0any0eHgs4miCuVRCko18rdk+CAiiUzyenu+F6pNcUnMSQ1wmbgY
 /GwQMpcvgHU8kOsVuBnC8sj+xrJhN2dSuH3Vh031+hPMnnwVFLcZJiaERhgvXKzQB/AN
 /BJWuvM1eEf53ecx+Lk7BrYDLHTQEnSK2QtXrEgWqJxvgKuC5opuipx4f/sCylRdvGoB
 3ZhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1753928390; x=1754533190;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=AeL7qj2EmOjXyG61ioDHhPW+mE8iuStZbsaFaGKHkSQ=;
 b=cK8kXrJNxN1KnHSmmLDTOXzbKJNeUfnZZMGPLe9/OghrFcQ1LGVZKDOwfAuwY6A6L1
 n1AdSl/L0NwRDpZahrLhZiVvq5FEzrxcEgILSLMSQ2dVU/DMqhuoNoRSshfpINL/0OBr
 0Af61PCv+ePK7Qx+CdNNpP5Lr3qanoRxwSgeXmCQlo/yOL5cGXOvyMJ1mM54slO7qClf
 dQLJqolRkwFKcZdoJjy4ZsPd6097zf07LItys8No9tWylFkHryxyikP6pTwXjPoienzL
 TkKsrrABY1D/uDmjbEzhNcP3DIDLh6I2Rq7Gi0fsRb1WNJY6SjODyX2TJguFhZsUKWDZ
 xtpA==
X-Gm-Message-State: AOJu0YzR5EAbaXqdZL/h845QLGrzgdP0R+f5XF3FbGutfFBlYMNLzMfD
 9thVG+LZaXVr5ld/Cc6wUR2kIFH/AtoJIEH03q5DeSPc0bKNj8sBDD5t/E72v0wrgBh0sa/33Gc
 Z5EP0
X-Gm-Gg: ASbGncvCsWje884LCRHMIXSmDuwWV2+o5QtTfdTC+5+d9hmtwZmh8Tc8mAyrp90/oh7
 F81Fb7kGAHvdgw0BIGVaylTZbEh5NiLspVf2pbKS7Bk8bi4x2eI22A4VbD3NVkYDf1LkTS7Qh3T
 9ujd76p5ErEWuPMibfqngv8n2TD7rGNqgx6N5N8Gio9E9OF5UqbSaaKeYT+yTAZW8MHVcmwNOyn
 ygRZ/eZoJcWfVq+U31kwhIMJNixfCUttU1L/wN44TVJzngpN3X9JfhaehCqydRJ/vW/MoDB1BT7
 OMf1jL+W4y0E2eD1XETWZAhOO/M//3ia+RPNG2O2Q3HuRRv+9tbYecFYuRx9QqyQNV5KIE77BGO
 CbHcXvZxomXDYaHSgE1be25aVo6AF+g3LW5YqlXQdiGuaMcE4dQ==
X-Google-Smtp-Source: AGHT+IGeia1l//vkS9kFfOp7c8i4A5iBjPAZuKy0uB8X5GYlIfOTebckN12wsiXNR/TtvKNFKRcKMg==
X-Received: by 2002:a05:6000:310c:b0:3a5:2ec5:35ba with SMTP id
 ffacd0b85a97d-3b794fe99b0mr3845092f8f.30.1753928390589; 
 Wed, 30 Jul 2025 19:19:50 -0700 (PDT)
Received: from localhost (111-240-141-18.dynamic-ip.hinet.net.
 [111.240.141.18]) by smtp.gmail.com with UTF8SMTPSA id
 98e67ed59e1d1-31f63f36327sm3190289a91.36.2025.07.30.19.19.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Jul 2025 19:19:50 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 6/7] tests/util/grub-fs-tester: Use Argon2id for LUKS2 test
Date: Thu, 31 Jul 2025 10:19:22 +0800
Message-ID: <20250731021923.23144-7-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250731021923.23144-1-glin@suse.com>
References: <20250731021923.23144-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::433;
 envelope-from=glin@suse.com; helo=mail-wr1-x433.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 31 Jul 2025 00:14:58 -0400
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
 Glenn Washburn <development@efficientek.com>, Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

R2l2ZW4gdGhhdCB0aGUgTFVLUzEgdGVzdCBhbHJlYWR5IGNvdmVycyBQQktERjIsIHRoZSBkZWZh
dWx0IEtERiBmb3IgdGhlCkxVS1MyIHRlc3QgaGFzIGJlZW4gc3dpdGNoZWQgdG8gQXJnb24yaWQg
dG8gZW5zdXJlIGJvdGggYWxnb3JpdGhtcyBhcmUKdmFsaWRhdGVkLgoKU2lnbmVkLW9mZi1ieTog
R2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+Ci0tLQogdGVzdHMvdXRpbC9ncnViLWZzLXRlc3Rlci5p
biB8IDEwICsrKysrKysrLS0KIDEgZmlsZSBjaGFuZ2VkLCA4IGluc2VydGlvbnMoKyksIDIgZGVs
ZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvdGVzdHMvdXRpbC9ncnViLWZzLXRlc3Rlci5pbiBiL3Rl
c3RzL3V0aWwvZ3J1Yi1mcy10ZXN0ZXIuaW4KaW5kZXggY2FjNThkYWZhLi4xMjZmMTlhN2UgMTAw
NjQ0Ci0tLSBhL3Rlc3RzL3V0aWwvZ3J1Yi1mcy10ZXN0ZXIuaW4KKysrIGIvdGVzdHMvdXRpbC9n
cnViLWZzLXRlc3Rlci5pbgpAQCAtODYwLDggKzg2MCwxNCBAQCBmb3IgTE9HU0VDU0laRSBpbiAk
KHJhbmdlICIkTUlOTE9HU0VDU0laRSIgIiRNQVhMT0dTRUNTSVpFIiAxKTsgZG8KIAkJICAgIE1P
VU5UREVWSUNFPSIvZGV2L21hcHBlci9ncnViX3Rlc3QtdGVzdHZvbCIKIAkJICAgIE1PVU5URlM9
ZXh0MgogCQkgICAgIm1rZnMuZXh0MiIgLUwgIiRGU0xBQkVMIiAtcSAiJHtNT1VOVERFVklDRX0i
ICA7OwotCQl4Imx1a3MiKikKLQkJICAgIGVjaG8gLW4gIiRQQVNTIiB8IGNyeXB0c2V0dXAgbHVr
c0Zvcm1hdCAtLXR5cGUgIiRmcyIgLS1zZWN0b3Itc2l6ZSAkU0VDU0laRSAtLXBia2RmIHBia2Rm
MiAtLWZvcmNlLXBhc3N3b3JkIC0tZGlzYWJsZS1sb2NrcyAkTE9ERVZJQ0UKKwkJeGx1a3MxKQor
CQkgICAgZWNobyAtbiAiJFBBU1MiIHwgY3J5cHRzZXR1cCBsdWtzRm9ybWF0IC0tdHlwZSBsdWtz
MSAtLXNlY3Rvci1zaXplICRTRUNTSVpFIC0tcGJrZGYgcGJrZGYyIC0tZm9yY2UtcGFzc3dvcmQg
LS1kaXNhYmxlLWxvY2tzICRMT0RFVklDRQorCQkgICAgZWNobyAtbiAiJFBBU1MiIHwgY3J5cHRz
ZXR1cCBvcGVuIC0tZGlzYWJsZS1sb2NrcyAkTE9ERVZJQ0UgIiRETU5BTUUiCisJCSAgICBNT1VO
VERFVklDRT0iL2Rldi9tYXBwZXIvJHtETU5BTUV9IgorCQkgICAgTU9VTlRGUz1leHQyCisJCSAg
ICAibWtmcy5leHQyIiAtTCAiJEZTTEFCRUwiIC1xICIke01PVU5UREVWSUNFfSIgIDs7CisJCXhs
dWtzMikKKwkJICAgIGVjaG8gLW4gIiRQQVNTIiB8IGNyeXB0c2V0dXAgbHVrc0Zvcm1hdCAtLXR5
cGUgbHVrczIgLS1zZWN0b3Itc2l6ZSAkU0VDU0laRSAtLXBia2RmIGFyZ29uMmlkIC0tZm9yY2Ut
cGFzc3dvcmQgLS1kaXNhYmxlLWxvY2tzICRMT0RFVklDRQogCQkgICAgZWNobyAtbiAiJFBBU1Mi
IHwgY3J5cHRzZXR1cCBvcGVuIC0tZGlzYWJsZS1sb2NrcyAkTE9ERVZJQ0UgIiRETU5BTUUiCiAJ
CSAgICBNT1VOVERFVklDRT0iL2Rldi9tYXBwZXIvJHtETU5BTUV9IgogCQkgICAgTU9VTlRGUz1l
eHQyCi0tIAoyLjQzLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
