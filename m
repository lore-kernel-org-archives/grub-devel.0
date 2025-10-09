Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7C63CCCA470
	for <grub-devel@archiver.kernel.org>; Thu,  9 Oct 2025 07:21:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v6kwZ-00083i-KK; Thu, 09 Oct 2025 03:20:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v6kw2-0007pM-5e
 for grub-devel@gnu.org; Thu, 09 Oct 2025 03:19:35 -0400
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v6kvv-0000N5-IM
 for grub-devel@gnu.org; Thu, 09 Oct 2025 03:19:33 -0400
Received: by mail-ej1-x62e.google.com with SMTP id
 a640c23a62f3a-b3ee18913c0so91008266b.3
 for <grub-devel@gnu.org>; Thu, 09 Oct 2025 00:19:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1759994365; x=1760599165; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=ZiTMCO967CPvlPMKJvxRDJImN+3Diap9zNA/zf4/q5g=;
 b=PnFHbIoZN/RWyCJ0M1W9fr5RJuqn70sSHk3M0d07f30kxc1skXejm4z2Jhp+YgGsQI
 gbnuBBOQ1xcz+ccGovj2p+TJRA7b36A8jH5DRp79LYzZrhfUbg5ubR+gg6ndbHt5m53K
 VNbOiRh7aQpiDbgI0YjWsFodLNaEMEHsk/VViBMeNcpKU2HSKWZKO+ko+jvggHFSO+y8
 LNlkx+avKg91/v8g8MIEizKLbOp7ebvpQJKEqFMeGj2ZXJH/cio6ZpnV6qoCCY4WsqFx
 HnsrdpUkSNB2U9te4qxnjqv+fqpcRQeo++7PJyverP5KPdeAvI8hyT0Nv42iFr21n2Jv
 B4vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1759994365; x=1760599165;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=ZiTMCO967CPvlPMKJvxRDJImN+3Diap9zNA/zf4/q5g=;
 b=O4NnnE94cIiGaXtGiVDHRKsw3+XYCDlmujBhGGkwqgO/336KEG94fKt796IAuWVL+G
 5lwpA2zhvUHwr9nO7HUDtSgoMfpLexorGjOkeFsZh8BDkfng2XGIuU2Qb3tyDyawibmf
 xJD3sAENKBBsVxf7kyKJotd/Ro+g7rGptPqy2Rn6Af2nMZCZrq746w2lkExjPujBhhSR
 pnGekgELF4m4RhIeY5xBALiE/1wsfpUlA2qWIkGKA75f4bnNWgDD8CUWDVHoUU6h/K4C
 h2ezkTF/677++mSRg10Ii0VpFk5E8t0n0b30aFtZhhzCAPQzluwG8bmHlJ1VkNQWYzo7
 NrdA==
X-Gm-Message-State: AOJu0YzhjI4gSs+9f9vGUtfRUYhAKYpf94hE5p3cxn3q0ZDyVlPjhSN5
 3JL2ExsSKb25WK7kik0Au3i1G9qm2P6PXEkhLzoyqsO4yBp45riETR0zl9NSWkJG9hwBlzr1GZK
 kgkX5
X-Gm-Gg: ASbGncs6SL9cReYJACDG0avWU1VUotgeVsVuk/FppqdBAhlayXuGL7bJmtbqwY9zwJH
 35X9gdGCSzoHam+7lpLyTIBPY9/6kBhZQZECm+dcn8e8tdKbob5m5CO/+sHk0/jKiOO1z7Vgz+J
 ywZyhZF6HDZ6cx0ESAV3Zpe7x1M15oIDzS9vwuyT2vBjUKOx5wt/tdXpziNaBMdygYFT75Uf/45
 f1+02XNOSkDmg/8+h2LquGXsF9GKDtM+xSsPO6M6qWinVmIW6zD8t1aEEr9HOXUEKiHNKBPmAnf
 rOBRTVHL00cqmFI2jkHApxM6/QSgKsfAUsZV5DFDmDZr8zpIjd9w4z4KtZ6fgQjiE/Z1OZP0E3e
 VkaXoA7h4phsVxT5VgDBdrmbCF1Onv59ZnGLtkVCszGK9If6B6EhzJisos8vrvV3UsWHPQNrC+6
 QnGQ7lLp17/damFnzP/Mwr/ScWRBPl/W9LX176WGA=
X-Google-Smtp-Source: AGHT+IGWx8pClyyv+fwqMmfadY+EFKJ3wB6dWlOkYP5+md9yvkbLxk6rDA+10AGAbhs4VXwS+ST/CQ==
X-Received: by 2002:a17:907:da1:b0:b3a:e4b3:eeb9 with SMTP id
 a640c23a62f3a-b50abfcd075mr736168166b.55.1759994365069; 
 Thu, 09 Oct 2025 00:19:25 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-b341-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:b341:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 a640c23a62f3a-b4869b4dfbfsm1830088166b.68.2025.10.09.00.19.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 09 Oct 2025 00:19:24 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v4 07/12] util/grub-editenv: wire set_variables to optional
 fs_envblk
Date: Thu,  9 Oct 2025 15:18:40 +0800
Message-ID: <20251009071845.318828-8-mchang@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251009071845.318828-1-mchang@suse.com>
References: <20251009071845.318828-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::62e;
 envelope-from=mchang@suse.com; helo=mail-ej1-x62e.google.com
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
Cc: Michael Chang <mchang@suse.com>, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBwYXRjaCBjaGFuZ2VzIHNldF92YXJpYWJsZXMoKSBzbyB0aGF0IGl0IGNhbiB1c2UgYW4g
ZXh0ZXJuYWwKZW52aXJvbm1lbnQgYmxvY2sgd2hlbiBvbmUgaXMgcHJlc2VudC4gVGhlIHZhcmlh
YmxlIG5leHRfZW50cnkgaXMKd3JpdHRlbiBpbnRvIHRoZSBleHRlcm5hbCBibG9jaywgZW52X2Js
b2NrIGlzIHRyZWF0ZWQgYXMgcmVhZCBvbmx5LCBhbmQKYWxsIG90aGVyIHZhcmlhYmxlcyBhcmUg
d3JpdHRlbiBpbnRvIHRoZSBub3JtYWwgZmlsZSBiYXNlZCBlbnZibGsuCgpBIGNsZWFudXAgc3Rl
cCBpcyBhZGRlZCB0byBoYW5kbGUgY2FzZXMgd2hlcmUgR1JVQiBhdCBydW50aW1lIHdyaXRlcwp2
YXJpYWJsZXMgaW50byB0aGUgZXh0ZXJuYWwgYmxvY2sgYmVjYXVzZSBmaWxlIGJhc2VkIHVwZGF0
ZXMgYXJlIG5vdApzYWZlIG9uIGEgY29weSBvbiB3cml0ZSBmaWxlc3lzdGVtIHN1Y2ggYXMgQnRy
ZnMuIEZvciBleGFtcGxlLCB0aGUKc2F2ZWRlZmF1bHQgY29tbWFuZCBjYW4gdXBkYXRlIHNhdmVk
X2VudHJ5LCBhbmQgb24gQnRyZnMgR1JVQiB3aWxsIHBsYWNlCnRoYXQgdXBkYXRlIGluIHRoZSBl
eHRlcm5hbCBibG9jayBpbnN0ZWFkIG9mIHRoZSBmaWxlIGVudmJsay4gSWYgYW4Kb2xkZXIgY29w
eSByZW1haW5zIGluIHRoZSBleHRlcm5hbCBibG9jaywgaXQgd291bGQgb3ZlcnJpZGUgdGhlIG5l
d2VyCnZhbHVlIGZyb20gdGhlIGZpbGUgZW52YmxrIHdoZW4gR1JVQiBmaXJzdCBsb2FkcyB0aGUg
ZmlsZSBhbmQgdGhlbgphcHBsaWVzIHRoZSBleHRlcm5hbCBibG9jayBvbiB0b3Agb2YgaXQuIFRv
IGF2b2lkIHRoaXMsIHdoZW5ldmVyIGEKdmFyaWFibGUgaXMgdXBkYXRlZCBpbiB0aGUgZmlsZSBl
bnZibGssIGFueSBzYW1lIG5hbWVkIGtleSBpbiB0aGUKZXh0ZXJuYWwgYmxvY2sgaXMgZGVsZXRl
ZC4KClNpZ25lZC1vZmYtYnk6IE1pY2hhZWwgQ2hhbmcgPG1jaGFuZ0BzdXNlLmNvbT4KUmV2aWV3
ZWQtYnk6IE5lYWwgR29tcGEgPG5nb21wYTEzQGdtYWlsLmNvbT4KLS0tCiB1dGlsL2dydWItZWRp
dGVudi5jIHwgNTggKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKy0t
CiAxIGZpbGUgY2hhbmdlZCwgNTYgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKCmRpZmYg
LS1naXQgYS91dGlsL2dydWItZWRpdGVudi5jIGIvdXRpbC9ncnViLWVkaXRlbnYuYwppbmRleCA0
MmEwYzYzZjguLmJlYjJkZDRmYyAxMDA2NDQKLS0tIGEvdXRpbC9ncnViLWVkaXRlbnYuYworKysg
Yi91dGlsL2dydWItZWRpdGVudi5jCkBAIC00MDIsMTIgKzQwMiwzNSBAQCBmc19lbnZibGtfd3Jp
dGUgKGdydWJfZW52YmxrX3QgZW52YmxrKQogICBmY2xvc2UgKGZwKTsKIH0KIAorc3RydWN0IHZh
cl9sb29rdXBfY3R4IHsKKyAgY29uc3QgY2hhciAqdmFybmFtZTsKKyAgYm9vbCBmb3VuZDsKK307
Cit0eXBlZGVmIHN0cnVjdCB2YXJfbG9va3VwX2N0eCB2YXJfbG9va3VwX2N0eF90OworCitzdGF0
aWMgaW50Cit2YXJfbG9va3VwX2l0ZXIgKGNvbnN0IGNoYXIgKnZhcm5hbWUsIGNvbnN0IGNoYXIg
KnZhbHVlIF9fYXR0cmlidXRlX18gKCh1bnVzZWQpKSwgdm9pZCAqaG9va19kYXRhKQoreworICB2
YXJfbG9va3VwX2N0eF90ICpjdHggPSAodmFyX2xvb2t1cF9jdHhfdCAqKSBob29rX2RhdGE7CisK
KyAgaWYgKGdydWJfc3RyY21wIChjdHgtPnZhcm5hbWUsIHZhcm5hbWUpID09IDApCisgICAgewor
ICAgICAgY3R4LT5mb3VuZCA9IHRydWU7CisgICAgICByZXR1cm4gMTsKKyAgICB9CisgIHJldHVy
biAwOworfQorCiBzdGF0aWMgdm9pZAogc2V0X3ZhcmlhYmxlcyAoY29uc3QgY2hhciAqbmFtZSwg
aW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkKIHsKICAgZ3J1Yl9lbnZibGtfdCBlbnZibGs7CisgIGdy
dWJfZW52YmxrX3QgZW52YmxrX29uX2Jsb2NrID0gTlVMTDsKIAogICBlbnZibGsgPSBvcGVuX2Vu
dmJsa19maWxlIChuYW1lKTsKKyAgaWYgKGZzX2VudmJsayAhPSBOVUxMKQorICAgIGVudmJsa19v
bl9ibG9jayA9IGZzX2VudmJsay0+b3BzLT5vcGVuIChlbnZibGspOworCiAgIHdoaWxlIChhcmdj
KQogICAgIHsKICAgICAgIGNoYXIgKnA7CkBAIC00MTgsMTUgKzQ0MSw0NiBAQCBzZXRfdmFyaWFi
bGVzIChjb25zdCBjaGFyICpuYW1lLCBpbnQgYXJnYywgY2hhciAqYXJndltdKQogCiAgICAgICAq
KHArKykgPSAwOwogCi0gICAgICBpZiAoISBncnViX2VudmJsa19zZXQgKGVudmJsaywgYXJndlsw
XSwgcCkpCi0gICAgICAgIGdydWJfdXRpbF9lcnJvciAoIiVzIiwgXygiZW52aXJvbm1lbnQgYmxv
Y2sgdG9vIHNtYWxsIikpOworICAgICAgaWYgKChzdHJjbXAgKGFyZ3ZbMF0sICJuZXh0X2VudHJ5
IikgPT0gMCkgJiYgZW52YmxrX29uX2Jsb2NrICE9IE5VTEwpCisJeworCSAgaWYgKGdydWJfZW52
YmxrX3NldCAoZW52YmxrX29uX2Jsb2NrLCBhcmd2WzBdLCBwKSA9PSAwKQorCSAgICBncnViX3V0
aWxfZXJyb3IgKCIlcyIsIF8oImVudmlyb25tZW50IGJsb2NrIHRvbyBzbWFsbCIpKTsKKwkgIGdv
dG8gbmV4dDsKKwl9CisKKyAgICAgIGlmIChzdHJjbXAgKGFyZ3ZbMF0sICJlbnZfYmxvY2siKSA9
PSAwKQorCXsKKwkgIGdydWJfdXRpbF93YXJuIChfKCJjYW4ndCBzZXQgZW52X2Jsb2NrIGFzIGl0
J3MgcmVhZC1vbmx5IikpOworCSAgZ290byBuZXh0OworCX0KKworICAgICAgaWYgKGdydWJfZW52
YmxrX3NldCAoZW52YmxrLCBhcmd2WzBdLCBwKSA9PSAwKQorCWdydWJfdXRpbF9lcnJvciAoIiVz
IiwgXygiZW52aXJvbm1lbnQgYmxvY2sgdG9vIHNtYWxsIikpOwogCisgICAgICBpZiAoZW52Ymxr
X29uX2Jsb2NrICE9IE5VTEwpCisJeworCSAgdmFyX2xvb2t1cF9jdHhfdCBjdHggPSB7CisJICAg
IC52YXJuYW1lID0gYXJndlswXSwKKwkgICAgLmZvdW5kID0gZmFsc2UKKwkgIH07CisKKwkgIGdy
dWJfZW52YmxrX2l0ZXJhdGUgKGVudmJsa19vbl9ibG9jaywgJmN0eCwgdmFyX2xvb2t1cF9pdGVy
KTsKKwkgIGlmIChjdHguZm91bmQgPT0gdHJ1ZSkKKwkgICAgZ3J1Yl9lbnZibGtfZGVsZXRlIChl
bnZibGtfb25fYmxvY2ssIGFyZ3ZbMF0pOworCX0KKyBuZXh0OgogICAgICAgYXJnYy0tOwogICAg
ICAgYXJndisrOwogICAgIH0KIAogICB3cml0ZV9lbnZibGsgKG5hbWUsIGVudmJsayk7CiAgIGdy
dWJfZW52YmxrX2Nsb3NlIChlbnZibGspOworCisgIGlmIChlbnZibGtfb25fYmxvY2sgIT0gTlVM
TCkKKyAgICB7CisgICAgICBmc19lbnZibGstPm9wcy0+d3JpdGUgKGVudmJsa19vbl9ibG9jayk7
CisgICAgICBncnViX2VudmJsa19jbG9zZSAoZW52YmxrX29uX2Jsb2NrKTsKKyAgICB9CiB9CiAK
IHN0YXRpYyB2b2lkCi0tIAoyLjUxLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5v
cmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
