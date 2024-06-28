Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3DFB9C2BBCA
	for <grub-devel@archiver.kernel.org>; Fri, 28 Jun 2024 08:21:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sN6pd-0004yK-LZ; Fri, 28 Jun 2024 04:19:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sN6pb-0004xk-HR
 for grub-devel@gnu.org; Fri, 28 Jun 2024 04:19:43 -0400
Received: from mail-lj1-x233.google.com ([2a00:1450:4864:20::233])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sN6pY-0000GH-PX
 for grub-devel@gnu.org; Fri, 28 Jun 2024 04:19:43 -0400
Received: by mail-lj1-x233.google.com with SMTP id
 38308e7fff4ca-2ebeefb9a7fso3633081fa.0
 for <grub-devel@gnu.org>; Fri, 28 Jun 2024 01:19:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1719562779; x=1720167579; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=A2pVfIU6gm+xzDevhf+I2/GucuMD0NpJAI11LjK6FKQ=;
 b=bE5/1MQJFGshRPWBSRYPfcWeDBdDT4HsonBogcmKuuk31F38iwtaP4bxRXG9EWJjLQ
 yrtKyIfuqhWB9wSC2q1GdQY0bTpLXSn/mJUubPLk0mEdkLxLb913RK5mK0VVr61+hauB
 Boij9FD/IjTAxT0upZ7JDb6gheigcQpFKxu3ptTKcPeIgIh1tpdWXxnsO7frfTcqXt6P
 Gac9kvUR3t3Wt4OQo5szW86FtM0mySamtGpf0xAqxHxuHDisFEL0fS/aeG/BwSbBm1qR
 PTtaBnfdayqHFqqcc/mD5T0atmX11C1VLq4MeOQdvk4MApLZ/NGnDTxjBpbEzvW1W4aj
 xOUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1719562779; x=1720167579;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=A2pVfIU6gm+xzDevhf+I2/GucuMD0NpJAI11LjK6FKQ=;
 b=QioIVtk4DoNK3xU2UH0FeKMvzPc5J9zU495EvS0kmWf4zXACokO9ZCUCxO0MkcXtK7
 StYgoPpKBeAta7Cv37shx9DHOtVZaXODSZqK/6JuVKynilc9RUgvzgf0mVPb7uNBtZ0x
 hMtF0tyJwWjKRLOeauRbNh54Y8TNqY6+eu5gzJx5EeFqi/arWkc/hK3JUw3pTZdlQc73
 NH07kR/+sbF4kXcN/43Z69gzgsE3+kEwr8eL0nO8ddqFlNGVbf6zSgxVIS+lr2f3J43O
 rAwiQoNqOOkD61bMVoI/GWfmY2kMb+z1ecPHyimjQPKeGZ/yFD+40uK3w02xWZAGOCyk
 bn9g==
X-Gm-Message-State: AOJu0YyS2Im5bzFPz8EkjDjqPiGSsLWmWRUJZbn2koiw4tMtR3tW/VB6
 zPbhepxx24FOTZ75bEotiUPaC5uqeOEuSIboFHW+kCyWT7qpfJc6wQVSF8pWsidI5s5iNi1nt+G
 U
X-Google-Smtp-Source: AGHT+IGNlJvcEVhceoZM9ODL4fFIP0ME0IvcOdO4aKUXLClO+EzseP1Z6dew0PHszF2+DfhtcFsvxg==
X-Received: by 2002:a2e:98c8:0:b0:2ec:4c43:bef7 with SMTP id
 38308e7fff4ca-2ec57979e8emr98408621fa.13.1719562778727; 
 Fri, 28 Jun 2024 01:19:38 -0700 (PDT)
Received: from localhost (111-240-133-1.dynamic-ip.hinet.net. [111.240.133.1])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-1fac15691ebsm9605095ad.213.2024.06.28.01.19.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 28 Jun 2024 01:19:38 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v18 09/25] libtasn1: compile into asn1 module
Date: Fri, 28 Jun 2024 16:18:52 +0800
Message-Id: <20240628081908.32502-10-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240628081908.32502-1-glin@suse.com>
References: <20240628081908.32502-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::233;
 envelope-from=glin@suse.com; helo=mail-lj1-x233.google.com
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
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+CgpDcmVhdGUgYSB3cmFwcGVyIGZp
bGUgdGhhdCBzcGVjaWZpZXMgdGhlIG1vZHVsZSBsaWNlbnNlLgpTZXQgdXAgdGhlIG1ha2VmaWxl
IHNvIGl0IGlzIGJ1aWx0LgoKU2lnbmVkLW9mZi1ieTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVu
cy5uZXQ+ClNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgpSZXZpZXdlZC1i
eTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KLS0tCiBhdXRvZ2VuLnNo
ICAgICAgICAgICAgICAgICAgICAgICAgIHwgMTggKysrKysrKysrKysrKysrKysrCiBncnViLWNv
cmUvTWFrZWZpbGUuY29yZS5kZWYgICAgICAgIHwgMTUgKysrKysrKysrKysrKysrCiBncnViLWNv
cmUvbGliL2xpYnRhc24xX3dyYXAvd3JhcC5jIHwgMjcgKysrKysrKysrKysrKysrKysrKysrKysr
KysrCiAzIGZpbGVzIGNoYW5nZWQsIDYwIGluc2VydGlvbnMoKykKIGNyZWF0ZSBtb2RlIDEwMDY0
NCBncnViLWNvcmUvbGliL2xpYnRhc24xX3dyYXAvd3JhcC5jCgpkaWZmIC0tZ2l0IGEvYXV0b2dl
bi5zaCBiL2F1dG9nZW4uc2gKaW5kZXggMTk1ZGFhNTQxLi4zY2NjZDc2YzAgMTAwNzU1Ci0tLSBh
L2F1dG9nZW4uc2gKKysrIGIvYXV0b2dlbi5zaApAQCAtNTEsNiArNTEsMjQgQEAgZm9yIHggaW4g
bXBpLWFzbS1kZWZzLmggbXBpaC1hZGQxLmMgbXBpaC1zdWIxLmMgbXBpaC1tdWwxLmMgbXBpaC1t
dWwyLmMgbXBpaC1tdWwKICAgICBjcCBncnViLWNvcmUvbGliL2xpYmdjcnlwdC1ncnViL21waS9n
ZW5lcmljLyIkeCIgZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtZ3J1Yi9tcGkvIiR4IgogZG9uZQog
CitlY2hvICJJbXBvcnRpbmcgbGlidGFzbjEuLi4iCitpZiBbIC1kIGdydWItY29yZS9saWIvbGli
dGFzbjEtZ3J1YiBdOyB0aGVuCisgIHJtIC1yZiBncnViLWNvcmUvbGliL2xpYnRhc24xLWdydWIK
K2ZpCisKK21rZGlyIC1wIGdydWItY29yZS9saWIvbGlidGFzbjEtZ3J1Yi9saWIKK2NwIGdydWIt
Y29yZS9saWIvbGlidGFzbjEvbGliLyouW2NoXSBncnViLWNvcmUvbGliL2xpYnRhc24xLWdydWIv
bGliCitjcCBncnViLWNvcmUvbGliL2xpYnRhc24xL2xpYnRhc24xLmggZ3J1Yi1jb3JlL2xpYi9s
aWJ0YXNuMS1ncnViLworCitmb3IgcGF0Y2ggaW4gXAorCTAwMDEtbGlidGFzbjEtZGlzYWJsZS1j
b2RlLW5vdC1uZWVkZWQtaW4tZ3J1Yi5wYXRjaCBcCisJMDAwMi1saWJ0YXNuMS11c2UtYm91bmQt
Y2hlY2tlZC1fYXNuMV9zdHJfY2F0LnBhdGNoIFwKKwkwMDAzLWxpYnRhc24xLWFkanVzdC10aGUt
aGVhZGVyLXBhdGhzLWluLWxpYnRhc24xLmgucGF0Y2ggXAorCTAwMDQtbGlidGFzbjEtVXNlLWdy
dWJfZGl2bW9kNjQtZm9yLWRpdmlzaW9uLnBhdGNoIFwKKwkwMDA1LWxpYnRhc24xLWZpeC10aGUt
cG90ZW50aWFsLWJ1ZmZlci1vdmVycnVuLnBhdGNoIDsgZG8KKyAgcGF0Y2ggLXAxIC1pIGdydWIt
Y29yZS9saWIvbGlidGFzbjEtcGF0Y2hlcy8kcGF0Y2gKK2RvbmUKKwogZWNobyAiR2VuZXJhdGlu
ZyBBdXRvbWFrZSBpbnB1dC4uLiIKIAogIyBBdXRvbWFrZSBkb2Vzbid0IGxpa2UgaW5jbHVkaW5n
IGZpbGVzIGZyb20gYSBwYXRoIG91dHNpZGUgdGhlIHByb2plY3QuCmRpZmYgLS1naXQgYS9ncnVi
LWNvcmUvTWFrZWZpbGUuY29yZS5kZWYgYi9ncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYKaW5k
ZXggNzA1ZDczZmFiLi4wMWEwNWM5YjMgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9NYWtlZmlsZS5j
b3JlLmRlZgorKysgYi9ncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYKQEAgLTI2MDYsMyArMjYw
NiwxOCBAQCBtb2R1bGUgPSB7CiAgIGVuYWJsZSA9IGVmaTsKICAgZGVwZW5kcyA9IHBhcnRfZ3B0
OwogfTsKKworbW9kdWxlID0geworICBuYW1lID0gYXNuMTsKKyAgY29tbW9uID0gbGliL2xpYnRh
c24xLWdydWIvbGliL2RlY29kaW5nLmM7CisgIGNvbW1vbiA9IGxpYi9saWJ0YXNuMS1ncnViL2xp
Yi9jb2RpbmcuYzsKKyAgY29tbW9uID0gbGliL2xpYnRhc24xLWdydWIvbGliL2VsZW1lbnQuYzsK
KyAgY29tbW9uID0gbGliL2xpYnRhc24xLWdydWIvbGliL3N0cnVjdHVyZS5jOworICBjb21tb24g
PSBsaWIvbGlidGFzbjEtZ3J1Yi9saWIvcGFyc2VyX2F1eC5jOworICBjb21tb24gPSBsaWIvbGli
dGFzbjEtZ3J1Yi9saWIvZ3N0ci5jOworICBjb21tb24gPSBsaWIvbGlidGFzbjEtZ3J1Yi9saWIv
ZXJyb3JzLmM7CisgIGNvbW1vbiA9IGxpYi9saWJ0YXNuMV93cmFwL3dyYXAuYzsKKyAgY2ZsYWdz
ID0gJyQoQ0ZMQUdTX1BPU0lYKSAkKENGTEFHU19HTlVMSUIpJzsKKyAgLyogLVduby10eXBlLWxp
bWl0cyBjb21lcyBmcm9tIGNvbmZpZ3VyZS5hYyBvZiBsaWJ0YXNuMSAqLworICBjcHBmbGFncyA9
ICckKENQUEZMQUdTX1BPU0lYKSAkKENQUEZMQUdTX0dOVUxJQikgLUkkKHNyY2RpcikvbGliL2xp
YnRhc24xLWdydWIgLUkkKHNyY2RpcikvbGliL2xpYnRhc24xLWdydWIvbGliIC1Xbm8tdHlwZS1s
aW1pdHMnOworfTsKZGlmZiAtLWdpdCBhL2dydWItY29yZS9saWIvbGlidGFzbjFfd3JhcC93cmFw
LmMgYi9ncnViLWNvcmUvbGliL2xpYnRhc24xX3dyYXAvd3JhcC5jCm5ldyBmaWxlIG1vZGUgMTAw
NjQ0CmluZGV4IDAwMDAwMDAwMC4uMTU2ODg1ZDAyCi0tLSAvZGV2L251bGwKKysrIGIvZ3J1Yi1j
b3JlL2xpYi9saWJ0YXNuMV93cmFwL3dyYXAuYwpAQCAtMCwwICsxLDI3IEBACisvKgorICogIEdS
VUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKKyAqICBDb3B5cmlnaHQgKEMpIDIwMjQg
RnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDIwIElC
TSBDb3Jwb3JhdGlvbgorICoKKyAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVk
aXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKKyAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhl
IEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQorICogIHRoZSBGcmVl
IFNvZnR3YXJlIEZvdW5kYXRpb24sIGVpdGhlciB2ZXJzaW9uIDMgb2YgdGhlIExpY2Vuc2UsIG9y
CisgKiAgKGF0IHlvdXIgb3B0aW9uKSBhbnkgbGF0ZXIgdmVyc2lvbi4KKyAqCisgKiAgR1JVQiBp
cyBkaXN0cmlidXRlZCBpbiB0aGUgaG9wZSB0aGF0IGl0IHdpbGwgYmUgdXNlZnVsLAorICogIGJ1
dCBXSVRIT1VUIEFOWSBXQVJSQU5UWTsgd2l0aG91dCBldmVuIHRoZSBpbXBsaWVkIHdhcnJhbnR5
IG9mCisgKiAgTUVSQ0hBTlRBQklMSVRZIG9yIEZJVE5FU1MgRk9SIEEgUEFSVElDVUxBUiBQVVJQ
T1NFLiAgU2VlIHRoZQorICogIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGZvciBtb3JlIGRl
dGFpbHMuCisgKgorICogIFlvdSBzaG91bGQgaGF2ZSByZWNlaXZlZCBhIGNvcHkgb2YgdGhlIEdO
VSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlCisgKiAgYWxvbmcgd2l0aCBHUlVCLiAgSWYgbm90LCBz
ZWUgPGh0dHA6Ly93d3cuZ251Lm9yZy9saWNlbnNlcy8+LgorICovCisKKyNpbmNsdWRlIDxncnVi
L2RsLmg+CisKKy8qCisgKiBsaWJ0YXNuMSBpcyBwcm92aWRlZCB1bmRlciBMR1BMMi4xKywgd2hp
Y2ggaXMgY29tcGF0aWJsZQorICogd2l0aCBHUEwzKy4gQXMgR1JVQiBhcyBhIHdob2xlIGlzIHVu
ZGVyIEdQTDMrLCB0aGlzIG1vZHVsZQorICogaXMgdGhlcmVmb3JlIHVuZGVyIEdQTDMrIGFsc28u
CisgKi8KK0dSVUJfTU9EX0xJQ0VOU0UgKCJHUEx2MysiKTsKLS0gCjIuMzUuMwoKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCg==
