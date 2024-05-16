Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AD0A1C25B74
	for <grub-devel@archiver.kernel.org>; Thu, 16 May 2024 18:58:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s7gIo-0008UU-6Y; Thu, 16 May 2024 14:58:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s7gIk-0008Te-HD
 for grub-devel@gnu.org; Thu, 16 May 2024 14:58:02 -0400
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s7gIi-0006y2-TQ
 for grub-devel@gnu.org; Thu, 16 May 2024 14:58:02 -0400
Received: by mail-ej1-x62a.google.com with SMTP id
 a640c23a62f3a-a5a5cce2ce6so332066866b.3
 for <grub-devel@gnu.org>; Thu, 16 May 2024 11:58:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1715885879; x=1716490679; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=HG7pBqXqDMPZkI9tFE1HMJ0y34XT/MOIeYoD63tcPlU=;
 b=VmKqyad/23GEbTV8TYOIhPKiye8nvP02h1R2POq9kUQbSCB9DFOwoD9yH5WVGx8ady
 Uv5t78SJbnWH/zOVzokuV3Is3PrvHhntuZi6d6BvPvGtuw8dipAnnlaIxmLTAJN/pZuH
 FZQZRGG4gl+6oOgme5T88cnljKc/iM7aI5PI7nUNN5f9QQP7Y3DNfNpYHZLo/K6fpUxa
 lkf8VyTgFqhzarNFJ6EJCap2aiC0ke3tezLhMR3Ku8KVUt1qTz6ilyfkL29NbhBg+2k3
 h4Jd4Wvj/ZGD7D/u9tIo3fRkD961hH5nKRGCpiZtPpNO/J242mPrZnJNPQtff3A981KG
 fPFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1715885879; x=1716490679;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=HG7pBqXqDMPZkI9tFE1HMJ0y34XT/MOIeYoD63tcPlU=;
 b=S7OPMKNLbzFADw6v2uybtrKlTm4HI1sV5VLMeMW+yptKdn/M+tC+McWXMxiW5ckGFt
 AOKPvXSFXk9S6xKkBRXEUsXIrL2iLr2Onc3NxOGVnv+TjcfhhXEnilteNvJLuiVwOT2x
 LUVgjk51J7W1j2XBi7boHzL/j72PRC8JUb8tekQUUbVc/UhWFgYSVbYqJuVawJnTClbD
 fs5dZ/obBeboRixtRGLs0H+byL2bhmz7FeSneo1aCZcQO8+hhBoa65+Q29w3xpvqebDW
 INtf3Qrn54tna8lcfsi4ehLFFELvn7UGJRmfIYUTXopPapPzs+QUGnLlJLZ93tFEMv3J
 agIg==
X-Gm-Message-State: AOJu0Yw3NS3km/Ishm5oLbHyUxQmgl3sL3sA/QxTA1yomSLA7IpfSm8N
 U/eXVuSpQu1JD2Ist3B+I4yMPoO7Js5q7qikPt8QSX2ZrfUIcR8Un94WDZkt
X-Google-Smtp-Source: AGHT+IECXPL5GffqWIGj7QD3k7lr5NsNIP0eJoj4VwxDA8KQ8JRNzywuMMhzOq3B8c/Z2A/5sDISeQ==
X-Received: by 2002:a17:906:1914:b0:a5a:3af7:9d37 with SMTP id
 a640c23a62f3a-a5a3af79e69mr1100605366b.60.1715885879135; 
 Thu, 16 May 2024 11:57:59 -0700 (PDT)
Received: from localhost ([5.253.206.60]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-a5a179c81bfsm1010499066b.129.2024.05.16.11.57.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 16 May 2024 11:57:58 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH 2/2] Support qcow in grub-fstest
Date: Thu, 16 May 2024 21:57:48 +0300
Message-Id: <20240516185748.3051-2-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240516185748.3051-1-phcoder@gmail.com>
References: <20240516185748.3051-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::62a;
 envelope-from=phcoder@gmail.com; helo=mail-ej1-x62a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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

U2lnbmVkLW9mZi1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0t
LQogdXRpbC9ncnViLWZzdGVzdC5jIHwgMTEgKysrKysrKysrLS0KIDEgZmlsZSBjaGFuZ2VkLCA5
IGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvdXRpbC9ncnViLWZz
dGVzdC5jIGIvdXRpbC9ncnViLWZzdGVzdC5jCmluZGV4IDdmZjkwMzdiOC4uM2M0ZmEyNmM2IDEw
MDY0NAotLS0gYS91dGlsL2dydWItZnN0ZXN0LmMKKysrIGIvdXRpbC9ncnViLWZzdGVzdC5jCkBA
IC0zODMsMTIgKzM4MywxNCBAQCBzdGF0aWMgaW50IGNtZCA9IDA7CiBzdGF0aWMgY2hhciAqZGVi
dWdfc3RyID0gTlVMTDsKIHN0YXRpYyBjaGFyICoqYXJncyA9IE5VTEw7CiBzdGF0aWMgaW50IG1v
dW50X2NyeXB0ID0gMDsKK3N0YXRpYyBpbnQgbW91bnRfcWNvdyA9IDA7CiAKIHN0YXRpYyB2b2lk
CiBmc3Rlc3QgKGludCBuKQogewogICBjaGFyICpob3N0X2ZpbGU7CiAgIGNoYXIgKmxvb3BfbmFt
ZTsKKyAgY29uc3QgY2hhciAqbG9vcGJhY2tfY21kID0gbW91bnRfcWNvdyA/ICJxY293IiA6ICJs
b29wYmFjayI7CiAgIGludCBpOwogCiAgIGZvciAoaSA9IDA7IGkgPCBudW1fZGlza3M7IGkrKykK
QEAgLTQwNSw4ICs0MDcsOCBAQCBmc3Rlc3QgKGludCBuKQogICAgICAgYXJndlswXSA9IGxvb3Bf
bmFtZTsKICAgICAgIGFyZ3ZbMV0gPSBob3N0X2ZpbGU7CiAKLSAgICAgIGlmIChleGVjdXRlX2Nv
bW1hbmQgKCJsb29wYmFjayIsIDIsIGFyZ3YpKQotICAgICAgICBncnViX3V0aWxfZXJyb3IgKF8o
ImBsb29wYmFjaycgY29tbWFuZCBmYWlsczogJXMiKSwgZ3J1Yl9lcnJtc2cpOworICAgICAgaWYg
KGV4ZWN1dGVfY29tbWFuZCAobG9vcGJhY2tfY21kLCAyLCBhcmd2KSkKKyAgICAgICAgZ3J1Yl91
dGlsX2Vycm9yIChfKCJgJXMnIGNvbW1hbmQgZmFpbHM6ICVzIiksIGxvb3BiYWNrX2NtZCwgZ3J1
Yl9lcnJtc2cpOwogCiAgICAgICBncnViX2ZyZWUgKGxvb3BfbmFtZSk7CiAgICAgICBncnViX2Zy
ZWUgKGhvc3RfZmlsZSk7CkBAIC01MzAsNiArNTMyLDcgQEAgc3RhdGljIHN0cnVjdCBhcmdwX29w
dGlvbiBvcHRpb25zW10gPSB7CiAgIHsiZGlza2NvdW50IiwgJ2MnLCBOXygiTlVNIiksICAgICAg
ICAgICAwLCBOXygiU3BlY2lmeSB0aGUgbnVtYmVyIG9mIGlucHV0IGZpbGVzLiIpLCAgICAgICAg
ICAgICAgICAgICAyfSwKICAgeyJkZWJ1ZyIsICAgICAnZCcsIE5fKCJTVFJJTkciKSwgICAgICAg
ICAgIDAsIE5fKCJTZXQgZGVidWcgZW52aXJvbm1lbnQgdmFyaWFibGUuIiksICAyfSwKICAgeyJj
cnlwdG8iLCAgICdDJywgTlVMTCwgMCwgTl8oIk1vdW50IGNyeXB0byBkZXZpY2VzLiIpLCAyfSwK
KyAgeyJxY293IiwgICAgICAncScsIE5VTEwsIDAsIE5fKCJNb3VudCBxY293IGltYWdlcy4iKSwg
Mn0sCiAgIHsiemZzLWtleSIsICAgICAgJ0snLAogICAgLyogVFJBTlNMQVRPUlM6ICJwcm9tcHQi
IGlzIGEga2V5d29yZC4gICovCiAgICBOXygiRklMRXxwcm9tcHQiKSwgMCwgTl8oIkxvYWQgemZz
IGNyeXB0byBrZXkuIiksICAgICAgICAgICAgICAgICAyfSwKQEAgLTU5Nyw2ICs2MDAsMTAgQEAg
YXJncF9wYXJzZXIgKGludCBrZXksIGNoYXIgKmFyZywgc3RydWN0IGFyZ3Bfc3RhdGUgKnN0YXRl
KQogICAgICAgbW91bnRfY3J5cHQgPSAxOwogICAgICAgcmV0dXJuIDA7CiAKKyAgICBjYXNlICdx
JzoKKyAgICAgIG1vdW50X3Fjb3cgPSAxOworICAgICAgcmV0dXJuIDA7CisKICAgICBjYXNlICdz
JzoKICAgICAgIHNraXAgPSBncnViX3N0cnRvdWwgKGFyZywgJnAsIDApOwogICAgICAgaWYgKCpw
ID09ICdzJykKLS0gCjIuMzkuMgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
