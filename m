Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D825AC61D90
	for <grub-devel@archiver.kernel.org>; Tue, 21 Nov 2023 17:10:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r5UGJ-000062-RI; Tue, 21 Nov 2023 12:10:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julian.klode@canonical.com>)
 id 1r5UGH-00005o-Qk
 for grub-devel@gnu.org; Tue, 21 Nov 2023 12:10:09 -0500
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julian.klode@canonical.com>)
 id 1r5UGF-000327-Lu
 for grub-devel@gnu.org; Tue, 21 Nov 2023 12:10:09 -0500
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 7796F3F213
 for <grub-devel@gnu.org>; Tue, 21 Nov 2023 17:10:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1700586603;
 bh=rgpJJ3iqLPEzvYZrnOXN7HVKzRjl9LRlw6Wq6b7gL7Y=;
 h=From:To:Cc:Subject:Date:Message-Id:MIME-Version;
 b=nVS8lS7qqWZCNFwRPr/zIh9+Ox0/1QSosGkO4Zh9KSh/MPC7hUi70sLkzgAXIqZnQ
 xMoTTYACWQSk3MNrrZ22Ug4tyvu50MFQl7DqRXvL3CjC/ryRrV0KRQNEW9P9Sd9Agk
 b68extQQWxGZE4gveSp+ZAAoM/srvXmfTFM03Zgfnzqap5sFBMX50CiY5fLE4QPzMC
 s/fgO2qyBVSfO5I5Un4RHUPHmWahIEUVhNDJfP9er5BhwsBKRxLWEpz/gK7OlntTOP
 wMI9NPaSygcqWy8h+rCzuad9Q1yPsK6ELJNStG2GGKLc4RGQ1PZZaZ0eJxvspSHRdV
 MOB7SyfU9oMWA==
Received: by mail-wm1-f71.google.com with SMTP id
 5b1f17b1804b1-40b29875913so5252875e9.0
 for <grub-devel@gnu.org>; Tue, 21 Nov 2023 09:10:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1700586602; x=1701191402;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=rgpJJ3iqLPEzvYZrnOXN7HVKzRjl9LRlw6Wq6b7gL7Y=;
 b=OAHrM767M6/1BjIfyUgKj6zSi7aWzosiFxKZwuQ5JdzLjexFT79rb5EmrZF3b6Sn8G
 M4nbkKUbx+da/14WiRVXfGyyQ2pu1TBrlsNivo3LjsQT/i7e5liZTQEMcYEk9bMAssFT
 4XkVkFojLU7Ku4Njo+vld9QJRwL/eUg71s2uTaUDH2IEt7EbdzaZnvcAVzCKPbCF1jRJ
 HmG9EsIL0zuF8ovgnYyaIkN5SvYhdc4TNKVJ2ZxiI4QICj63PDrYjOQmv5NfSfHEJRiE
 BEFdFugtweqp4xygFHEr3RIJT1Xh53qL46lyFA4o65Bl7Vu24gSQp3lZoS/Y/v68Oz7Q
 UowQ==
X-Gm-Message-State: AOJu0Yyr19MoJyYeVaLvBGJA9RYKT+aRwIQyqlWLrFtVf9q1ZhsgiXgu
 63EN3tICusIC5yfp8wbFdWIfSfXDIVOtFUrHGDR6TEjzn2IWRN2d9KozD5VtwWsg+kXFeEkG+H9
 /l70yXsxdB6tVMcBXowvUJ3HxiF4nFblJDikI
X-Received: by 2002:a5d:64ec:0:b0:332:c9e7:3d16 with SMTP id
 g12-20020a5d64ec000000b00332c9e73d16mr4233912wri.54.1700586602164; 
 Tue, 21 Nov 2023 09:10:02 -0800 (PST)
X-Google-Smtp-Source: AGHT+IGEjbWNGFihaSoNElUzV5TZqToxR/nlEEvrBUDHLgSgLHA3fjta710enuqOF+4BeDbeejUx9w==
X-Received: by 2002:a5d:64ec:0:b0:332:c9e7:3d16 with SMTP id
 g12-20020a5d64ec000000b00332c9e73d16mr4233897wri.54.1700586601842; 
 Tue, 21 Nov 2023 09:10:01 -0800 (PST)
Received: from jak-t14-g3.. ([2a02:908:2812:7d20::ca91])
 by smtp.gmail.com with ESMTPSA id
 s5-20020a5d6a85000000b0032d9f32b96csm14997350wru.62.2023.11.21.09.10.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 21 Nov 2023 09:10:01 -0800 (PST)
From: Julian Andres Klode <julian.klode@canonical.com>
To: grub-devel@gnu.org
Cc: Julian Andres Klode <julian.klode@canonical.com>,
 Peter Jones <pjones@redhat.com>, Michael Chang <mchang@suse.com>
Subject: [PATCH v2] efi: Set shim_lock_enabled even if validation is disabled
Date: Tue, 21 Nov 2023 18:09:59 +0100
Message-Id: <20231121170959.520297-1-julian.klode@canonical.com>
X-Mailer: git-send-email 2.40.1
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=julian.klode@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

SWYgdmFsaWRhdGlvbiBoYXMgYmVlbiBkaXNhYmxlZCB2aWEgTW9rU2JTdGF0ZSwgc2VjdXJlIGJv
b3Qgb24gdGhlCmZpcm13YXJlIGlzIHN0aWxsIGVuYWJsZWQsIGFuZCB0aGUga2VybmVsIGZhaWxz
IHRvIGJvb3QuCgpUaGlzIGlzIGEgYml0IGhhY2t5LCBiZWNhdXNlIHNoaW1fbG9jayBpcyBub3Qg
KmZ1bGx5KiBlbmFibGVkLCBidXQKaXQgdHJpZ2dlcnMgdGhlIHJpZ2h0IGNvZGUgcGF0aHMuCgpV
bHRpbWF0ZWx5LCBhbGwgdGhpcyB3aWxsIGJlIHJlc29sdmVkIGJ5IHNoaW0gZ2FpbmluZyBpdCdz
IG93biBpbWFnZQpsb2FkaW5nIGFuZCBzdGFydGluZyBwcm90b2NvbCwgc28gdGhpcyBpcyBtb3Jl
IGEgdGVtcG9yYXJ5IHdvcmthcm91bmQuCgpGaXhlczogNjQyNWMxMmNkIChlZmk6IEZhbGxiYWNr
IHRvIGxlZ2FjeSBtb2RlIGlmIHNoaW0gaXMgbG9hZGVkIG9uIHg4NiBhcmNocykKCkNjOiBQZXRl
ciBKb25lcyA8cGpvbmVzQHJlZGhhdC5jb20+CkNjOiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3Vz
ZS5jb20+ClNpZ25lZC1vZmYtYnk6IEp1bGlhbiBBbmRyZXMgS2xvZGUgPGp1bGlhbi5rbG9kZUBj
YW5vbmljYWwuY29tPgotLS0KIGdydWItY29yZS9rZXJuL2VmaS9zYi5jIHwgOCArKysrKysrKwog
MSBmaWxlIGNoYW5nZWQsIDggaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9r
ZXJuL2VmaS9zYi5jIGIvZ3J1Yi1jb3JlL2tlcm4vZWZpL3NiLmMKaW5kZXggNjA1NTBhNmRhLi44
ZDNlNDEzNjAgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9rZXJuL2VmaS9zYi5jCisrKyBiL2dydWIt
Y29yZS9rZXJuL2VmaS9zYi5jCkBAIC05NSw2ICs5NSwxNCBAQCBncnViX2VmaV9nZXRfc2VjdXJl
Ym9vdCAodm9pZCkKICAgaWYgKCEoYXR0ciAmIEdSVUJfRUZJX1ZBUklBQkxFX1JVTlRJTUVfQUND
RVNTKSAmJiAqbW9rc2JzdGF0ZSA9PSAxKQogICAgIHsKICAgICAgIHNlY3VyZWJvb3QgPSBHUlVC
X0VGSV9TRUNVUkVCT09UX01PREVfRElTQUJMRUQ7CisgICAgICAvKgorICAgICAgICogVE9ETzog
UmVwbGFjZSB0aGlzIGFsbCB3aXRoIHNoaW0ncyBMb2FkSW1hZ2UgcHJvdG9jb2wsIGRlbGVnYXRp
bmcgcG9saWN5IHRvIGl0LgorICAgICAgICoKKyAgICAgICAqIFdlIG5lZWQgdG8gc2V0IHNoaW1f
bG9ja19lbmFibGVkIGhlcmUgYmVjYXVzZSB3ZSBkaXNhYmxlZCBzZWN1cmUgYm9vdAorICAgICAg
ICogdmFsaWRhdGlvbiAqaW5zaWRlKiBzaGltIGJ1dCBub3QgaW4gdGhlIGZpcm13YXJlLCBzbyB3
ZSBzZXQgdGhpcyB2YXJpYWJsZQorICAgICAgICogaGVyZSB0byB0cmlnZ2VyIHRoYXQgY29kZSBw
YXRoLCB3aGVyZWFzIHRoZSBhY3R1YWwgdmVyaWZpZXIgaXMgbm90IGVuYWJsZWQuCisgICAgICAg
Ki8KKyAgICAgIHNoaW1fbG9ja19lbmFibGVkID0gdHJ1ZTsKICAgICAgIGdvdG8gb3V0OwogICAg
IH0KIAotLSAKMi40MC4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
