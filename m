Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A3221C04FF6
	for <grub-devel@archiver.kernel.org>; Fri, 12 Apr 2024 08:42:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rvCT2-0006ps-TE; Fri, 12 Apr 2024 04:41:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rvCSt-0006jq-SD
 for grub-devel@gnu.org; Fri, 12 Apr 2024 04:40:55 -0400
Received: from mail-lj1-x229.google.com ([2a00:1450:4864:20::229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rvCSR-0002oB-Lq
 for grub-devel@gnu.org; Fri, 12 Apr 2024 04:40:55 -0400
Received: by mail-lj1-x229.google.com with SMTP id
 38308e7fff4ca-2d895138ce6so6904721fa.0
 for <grub-devel@gnu.org>; Fri, 12 Apr 2024 01:40:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1712911220; x=1713516020; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Nogf5odplOy4mQajNZXWlXqUgIryRbMg2850woYaF+w=;
 b=ZZ9p4GZK13SPgqGS4TYGaymdainPG+rDQ0ggukUS/pB+NFH7C6iko6QBPDmnMOPMRb
 Gkq8KthijIcOJD1Ak1skAI9IpYqYUrCrjiY5F5LZzAEFmWmUkLa/THohq+3GKZcftvC9
 +JPJ0kmaYVW6xiuv1+Rm6gpFKpu6c2eOGfP75XMKa42fr2Gsv7qNor9FiI02u4Hhmwic
 ZteC7x+YdzJddOUZr9gj3DdCUzyvcNfAZg3MVD4SGJWZC+LpC3MtBgEAbM0LGVUZHRZL
 J5vRdWtWHM3wUynONqs3VrUHSlguTHzH61lsIdO/CGI0ulQ+DycZEZKgXT6bpjSNihDf
 R6Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1712911220; x=1713516020;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Nogf5odplOy4mQajNZXWlXqUgIryRbMg2850woYaF+w=;
 b=T8uzJaAjqcjO0sQkkIzlCN5YCSXJptQ8+HsbUWrONGYCqa4g/plOk3YErE4PGVw6F6
 2+fYc/NMLav22A+BoedKZE5Xwt8RxrNAOQOgenoOmudTvqsXkoAk0a3l4ddBArLYIx+T
 LRVqpGaDi3LPt+1SLA37vCnpXMK5br5Fr6GzJD8KVJmpGnJyvIRLDL3pESodjM2RcaXP
 GhtBbwGCAcvaJmxCaI+7fLjWIfjWN4EhroWD1Bt87DHjvoO9GuOLO+MkH/BR1Wqws+f4
 kTh8j9kmURroPkrOWGqRNvXnHnq4Kz4LHaPkFbu0+n9fpCoAZOAQbjgwL62ztgMmpo3S
 1TeA==
X-Gm-Message-State: AOJu0YxYwf+SIU03DWSAf4YFNQvVqop5bCqKzMYtsGqGzWhCcLSRnmdC
 /1pK17/dwyGa661zuGuN1BhjxI27pwbNPEjTa92c3QKDjYHDMyiMBbzfymfTgEQ0Fgp6DUXn2Pa
 A
X-Google-Smtp-Source: AGHT+IHsioV721qHkEETDkqMKlgvDklVOJ6HIQwSS2XMDSpsB6aQ797mHK9pt5MHeu5VStZ967szUQ==
X-Received: by 2002:a05:651c:1502:b0:2d8:319b:7d34 with SMTP id
 e2-20020a05651c150200b002d8319b7d34mr1278850ljf.2.1712911220270; 
 Fri, 12 Apr 2024 01:40:20 -0700 (PDT)
Received: from localhost (111-240-138-204.dynamic-ip.hinet.net.
 [111.240.138.204]) by smtp.gmail.com with ESMTPSA id
 s6-20020a17090a2f0600b00299101c1341sm2596358pjd.18.2024.04.12.01.40.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 12 Apr 2024 01:40:19 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v11 06/20] libtasn1: compile into asn1 module
Date: Fri, 12 Apr 2024 16:39:46 +0800
Message-Id: <20240412084000.4864-7-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240412084000.4864-1-glin@suse.com>
References: <20240412084000.4864-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::229;
 envelope-from=glin@suse.com; helo=mail-lj1-x229.google.com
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
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+CgpDcmVhdGUgYSB3cmFwcGVyIGZp
bGUgdGhhdCBzcGVjaWZpZXMgdGhlIG1vZHVsZSBsaWNlbnNlLgpTZXQgdXAgdGhlIG1ha2VmaWxl
IHNvIGl0IGlzIGJ1aWx0LgoKU2lnbmVkLW9mZi1ieTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVu
cy5uZXQ+ClNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgpSZXZpZXdlZC1i
eTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0tLQogZ3J1Yi1jb3Jl
L01ha2VmaWxlLmNvcmUuZGVmICAgICAgICB8IDE1ICsrKysrKysrKysrKysrKwogZ3J1Yi1jb3Jl
L2xpYi9saWJ0YXNuMV93cmFwL3dyYXAuYyB8IDI2ICsrKysrKysrKysrKysrKysrKysrKysrKysr
CiAyIGZpbGVzIGNoYW5nZWQsIDQxIGluc2VydGlvbnMoKykKIGNyZWF0ZSBtb2RlIDEwMDY0NCBn
cnViLWNvcmUvbGliL2xpYnRhc24xX3dyYXAvd3JhcC5jCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3Jl
L01ha2VmaWxlLmNvcmUuZGVmIGIvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCmluZGV4IDE1
NzE0MjFkNy4uYjEyOTRlMGY3IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvTWFrZWZpbGUuY29yZS5k
ZWYKKysrIGIvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCkBAIC0yNTk1LDMgKzI1OTUsMTgg
QEAgbW9kdWxlID0gewogICBlZmkgPSBjb21tYW5kcy9ibGkuYzsKICAgZW5hYmxlID0gZWZpOwog
fTsKKworbW9kdWxlID0geworICBuYW1lID0gYXNuMTsKKyAgY29tbW9uID0gbGliL2xpYnRhc24x
L2xpYi9kZWNvZGluZy5jOworICBjb21tb24gPSBsaWIvbGlidGFzbjEvbGliL2NvZGluZy5jOwor
ICBjb21tb24gPSBsaWIvbGlidGFzbjEvbGliL2VsZW1lbnQuYzsKKyAgY29tbW9uID0gbGliL2xp
YnRhc24xL2xpYi9zdHJ1Y3R1cmUuYzsKKyAgY29tbW9uID0gbGliL2xpYnRhc24xL2xpYi9wYXJz
ZXJfYXV4LmM7CisgIGNvbW1vbiA9IGxpYi9saWJ0YXNuMS9saWIvZ3N0ci5jOworICBjb21tb24g
PSBsaWIvbGlidGFzbjEvbGliL2Vycm9ycy5jOworICBjb21tb24gPSBsaWIvbGlidGFzbjFfd3Jh
cC93cmFwLmM7CisgIGNmbGFncyA9ICckKENGTEFHU19QT1NJWCkgJChDRkxBR1NfR05VTElCKSc7
CisgIC8vIC1Xbm8tdHlwZS1saW1pdHMgY29tZXMgZnJvbSBsaWJ0YXNuMSdzIGNvbmZpZ3VyZS5h
YworICBjcHBmbGFncyA9ICckKENQUEZMQUdTX1BPU0lYKSAkKENQUEZMQUdTX0dOVUxJQikgLUkk
KHNyY2RpcikvbGliL2xpYnRhc24xL2xpYiAtV25vLXR5cGUtbGltaXRzJzsKK307CmRpZmYgLS1n
aXQgYS9ncnViLWNvcmUvbGliL2xpYnRhc24xX3dyYXAvd3JhcC5jIGIvZ3J1Yi1jb3JlL2xpYi9s
aWJ0YXNuMV93cmFwL3dyYXAuYwpuZXcgZmlsZSBtb2RlIDEwMDY0NAppbmRleCAwMDAwMDAwMDAu
LjYyMmJhOTQyZQotLS0gL2Rldi9udWxsCisrKyBiL2dydWItY29yZS9saWIvbGlidGFzbjFfd3Jh
cC93cmFwLmMKQEAgLTAsMCArMSwyNiBAQAorLyoKKyAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmll
ZCBCb290bG9hZGVyCisgKiAgQ29weXJpZ2h0IChDKSAyMDIwIElCTSBDb3Jwb3JhdGlvbgorICoK
KyAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9v
ciBtb2RpZnkKKyAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1Ymxp
YyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQorICogIHRoZSBGcmVlIFNvZnR3YXJlIEZvdW5kYXRp
b24sIGVpdGhlciB2ZXJzaW9uIDMgb2YgdGhlIExpY2Vuc2UsIG9yCisgKiAgKGF0IHlvdXIgb3B0
aW9uKSBhbnkgbGF0ZXIgdmVyc2lvbi4KKyAqCisgKiAgR1JVQiBpcyBkaXN0cmlidXRlZCBpbiB0
aGUgaG9wZSB0aGF0IGl0IHdpbGwgYmUgdXNlZnVsLAorICogIGJ1dCBXSVRIT1VUIEFOWSBXQVJS
QU5UWTsgd2l0aG91dCBldmVuIHRoZSBpbXBsaWVkIHdhcnJhbnR5IG9mCisgKiAgTUVSQ0hBTlRB
QklMSVRZIG9yIEZJVE5FU1MgRk9SIEEgUEFSVElDVUxBUiBQVVJQT1NFLiAgU2VlIHRoZQorICog
IEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGZvciBtb3JlIGRldGFpbHMuCisgKgorICogIFlv
dSBzaG91bGQgaGF2ZSByZWNlaXZlZCBhIGNvcHkgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBM
aWNlbnNlCisgKiAgYWxvbmcgd2l0aCBHUlVCLiAgSWYgbm90LCBzZWUgPGh0dHA6Ly93d3cuZ251
Lm9yZy9saWNlbnNlcy8+LgorICovCisKKyNpbmNsdWRlIDxncnViL2RsLmg+CisKKy8qCisgKiBs
aWJ0YXNuMSBpcyBwcm92aWRlZCB1bmRlciBMR1BMMi4xKywgd2hpY2ggaXMgY29tcGF0aWJsZQor
ICogd2l0aCBHUEwzKy4gQXMgR3J1YiBhcyBhIHdob2xlIGlzIHVuZGVyIEdQTDMrLCB0aGlzIG1v
ZHVsZQorICogaXMgdGhlcmVmb3JlIHVuZGVyIEdQTDMrIGFsc28uCisgKi8KK0dSVUJfTU9EX0xJ
Q0VOU0UgKCJHUEx2MysiKTsKLS0gCjIuMzUuMwoKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
