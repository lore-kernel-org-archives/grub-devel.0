Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 470F2D0E6C1
	for <grub-devel@archiver.kernel.org>; Mon, 21 Oct 2024 08:09:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t2nSX-0005V6-FD; Mon, 21 Oct 2024 04:08:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1t2nSF-00053C-PM
 for grub-devel@gnu.org; Mon, 21 Oct 2024 04:07:55 -0400
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1t2nSE-0001t9-1d
 for grub-devel@gnu.org; Mon, 21 Oct 2024 04:07:55 -0400
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4314c452180so34235395e9.0
 for <grub-devel@gnu.org>; Mon, 21 Oct 2024 01:07:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1729498072; x=1730102872; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Ymd8AVWP9CmJzgdtWd8cx+8Lki598gVmL4+87fBQWh4=;
 b=G4pUgpzs3cUatbGufMW8NVw5qMyTGz89nF9ErIDIk3CF2I8HbcT7gwtJ4ssx+VYlMx
 aRYJ4UJKunSkRGYhWM0wghCgMTB+WEvmQ6LfAhh/3rgTZ5Lu3C7kyeZLsqt+2hhBMHNe
 xi+wEpZb2a0xysyYWXO4ElvXXk25jFzXagADQ/uL2GOiL6NdNSM8B5lqxtWgb3z0RnEx
 SZjYlW9OflqbtFCb/UqFhjhEWNp1Q1YX6rz9OAoFmZhbtjRYX6Wq3hve2JUeqx2eeQSp
 hYL8FrFHqvBRnYqaLSLIK/Dey8v8NR5zZmVuTaFsLDQ7tUQFCG4E7ACtph2+u4+teW83
 oj/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1729498072; x=1730102872;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Ymd8AVWP9CmJzgdtWd8cx+8Lki598gVmL4+87fBQWh4=;
 b=hQFL2f8jGR9TZChcaRLdI0ttSvrzcOtp4Piu48Bn1lfK/upbgIaOCE+knV7uvdN61v
 xIZS6YtnelCKfSp0LvBkdw0ZeWo+YXepDQDopYGc+AZiQoSDceNIAPH2qvo3Oj4Vp0A4
 KvKYUe2Y0wrrCPIDWutxL+Yd5iW2ScEUO2O9eijB6OdYZqMZyOPNxRPgkiQ/oapwjlch
 7uNcoQnl40plzXzg0DGtgLigTtJCn5n2Ilp+QXFykbwURJk+H9xv2xQ88sRdYeWL/rZs
 uxVeVNrbgqGkel29WuAIPRnTNeO1AgljFtH2fe3AdkyO8bF3NEqpU8CN3fvweiOGhhvz
 Xz8A==
X-Gm-Message-State: AOJu0Yx5VaswMQKmBMXl63UTpcOnINo5L14t5JaStC1upT5N/tULMICo
 UBffmTylsXQuDEW1r0iYsGuGrrPpZv4o5J8LIf6SJzewZ/ty8F9nNNKm4NNnz8cWRauz4YRZ9O9
 l
X-Google-Smtp-Source: AGHT+IEOuuTJUbLzNilqLlBRgjXqr/Bf0/GtS9asvyisi/6S+GTbE9s9ycQZNvX90OTyGv21N4bzvQ==
X-Received: by 2002:a5d:408e:0:b0:37d:4660:c027 with SMTP id
 ffacd0b85a97d-37d93e4cc1dmr9349845f8f.24.1729498072293; 
 Mon, 21 Oct 2024 01:07:52 -0700 (PDT)
Received: from localhost (111-240-137-26.dynamic-ip.hinet.net.
 [111.240.137.26]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-71ec1313a10sm2301380b3a.38.2024.10.21.01.07.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Oct 2024 01:07:51 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v20 11/33] asn1_test: return either 0 or 1 to reflect the
 results
Date: Mon, 21 Oct 2024 16:06:49 +0800
Message-ID: <20241021080712.14138-12-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20241021080712.14138-1-glin@suse.com>
References: <20241021080712.14138-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::336;
 envelope-from=glin@suse.com; helo=mail-wm1-x336.google.com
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
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

U29tZSB0ZXN0Y2FzZXMgdXNlIGV4aXQoKSB0byBlbmQgdGhlIHRlc3QuIFNpbmNlIGFsbCB0aGUg
YXNuMSB0ZXN0Y2FzZXMKYXJlIGludm9rZWQgYXMgZnVuY3Rpb25zLCB0aGlzIGNvbW1pdCByZXBs
YWNlcyBleGl0KCkgd2l0aCByZXR1cm4gdG8KcmVmbGVjdCB0aGUgdGVzdCByZXN1bHRzLCBzbyB0
aGF0IHRoZSBtYWluIHRlc3QgZnVuY3Rpb24gY2FuIGNoZWNrIHRoZQpyZXN1bHRzLgoKU2lnbmVk
LW9mZi1ieTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+ClNpZ25lZC1vZmYtYnk6IEdh
cnkgTGluIDxnbGluQHN1c2UuY29tPgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwu
a2lwZXJAb3JhY2xlLmNvbT4KLS0tCiAuLi4tZWl0aGVyLTAtb3ItMS10by1yZWZsZWN0LXRoZS1y
ZXN1bHQucGF0Y2ggfCA3OCArKysrKysrKysrKysrKysrKysrCiAxIGZpbGUgY2hhbmdlZCwgNzgg
aW5zZXJ0aW9ucygrKQogY3JlYXRlIG1vZGUgMTAwNjQ0IGdydWItY29yZS9saWIvbGlidGFzbjEt
cGF0Y2hlcy8wMDA5LWFzbjFfdGVzdC1yZXR1cm4tZWl0aGVyLTAtb3ItMS10by1yZWZsZWN0LXRo
ZS1yZXN1bHQucGF0Y2gKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL2xpYnRhc24xLXBhdGNo
ZXMvMDAwOS1hc24xX3Rlc3QtcmV0dXJuLWVpdGhlci0wLW9yLTEtdG8tcmVmbGVjdC10aGUtcmVz
dWx0LnBhdGNoIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1wYXRjaGVzLzAwMDktYXNuMV90ZXN0
LXJldHVybi1laXRoZXItMC1vci0xLXRvLXJlZmxlY3QtdGhlLXJlc3VsdC5wYXRjaApuZXcgZmls
ZSBtb2RlIDEwMDY0NAppbmRleCAwMDAwMDAwMDAuLmI3Njk0MmQ4NAotLS0gL2Rldi9udWxsCisr
KyBiL2dydWItY29yZS9saWIvbGlidGFzbjEtcGF0Y2hlcy8wMDA5LWFzbjFfdGVzdC1yZXR1cm4t
ZWl0aGVyLTAtb3ItMS10by1yZWZsZWN0LXRoZS1yZXN1bHQucGF0Y2gKQEAgLTAsMCArMSw3OCBA
QAorRnJvbSAxMDNlYzM5ZGU1Mjc3ZTI2ODMwOTkwMTc5NTk0MTVlMTA3Yjg4NWE1IE1vbiBTZXAg
MTcgMDA6MDA6MDAgMjAwMQorRnJvbTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+CitEYXRlOiBG
cmksIDE2IEF1ZyAyMDI0IDE1OjMyOjM5ICswODAwCitTdWJqZWN0OiBbUEFUQ0ggMDkvMTNdIGFz
bjFfdGVzdDogcmV0dXJuIGVpdGhlciAwIG9yIDEgdG8gcmVmbGVjdCB0aGUgcmVzdWx0cworCitT
b21lIHRlc3RjYXNlcyB1c2UgZXhpdCgpIHRvIGVuZCB0aGUgdGVzdC4gU2luY2UgYWxsIHRoZSBh
c24xIHRlc3RjYXNlcworYXJlIGludm9rZWQgYXMgZnVuY3Rpb25zLCB0aGlzIGNvbW1pdCByZXBs
YWNlcyBleGl0KCkgd2l0aCByZXR1cm4gdG8KK3JlZmxlY3QgdGhlIHRlc3QgcmVzdWx0cywgc28g
dGhhdCB0aGUgbWFpbiB0ZXN0IGZ1bmN0aW9uIGNhbiBjaGVjayB0aGUKK3Jlc3VsdHMuCisKK1Np
Z25lZC1vZmYtYnk6IERhbmllbCBBeHRlbnMgPGRqYUBheHRlbnMubmV0PgorU2lnbmVkLW9mZi1i
eTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+CitSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxk
YW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KKy0tLQorIGdydWItY29yZS90ZXN0cy9hc24xL3Rlc3Rz
L0NWRS0yMDE4LTEwMDA2NTQuYyB8IDYgKysrLS0tCisgZ3J1Yi1jb3JlL3Rlc3RzL2FzbjEvdGVz
dHMvcmVwcm9kdWNlcnMuYyAgICAgIHwgNiArKystLS0KKyAyIGZpbGVzIGNoYW5nZWQsIDYgaW5z
ZXJ0aW9ucygrKSwgNiBkZWxldGlvbnMoLSkKKworZGlmZiAtLWdpdCBhL2dydWItY29yZS90ZXN0
cy9hc24xL3Rlc3RzL0NWRS0yMDE4LTEwMDA2NTQuYyBiL2dydWItY29yZS90ZXN0cy9hc24xL3Rl
c3RzL0NWRS0yMDE4LTEwMDA2NTQuYworaW5kZXggYTkzNWFiNTQxLi4yMDg1YjNjZDMgMTAwNjQ0
CistLS0gYS9ncnViLWNvcmUvdGVzdHMvYXNuMS90ZXN0cy9DVkUtMjAxOC0xMDAwNjU0LmMKKysr
KyBiL2dydWItY29yZS90ZXN0cy9hc24xL3Rlc3RzL0NWRS0yMDE4LTEwMDA2NTQuYworQEAgLTQ1
LDcgKzQ1LDcgQEAgdGVzdF9DVkVfMjAxOF8xMDAwNjU0ICh2b2lkKQorICAgICB7CisgICAgICAg
YXNuMV9wZXJyb3IgKHJlc3VsdCk7CisgICAgICAgcHJpbnRmICgiRXJyb3JEZXNjcmlwdGlvbiA9
ICVzXG5cbiIsIGVycm9yRGVzY3JpcHRpb24pOworLSAgICAgIGV4aXQgKDEpOworKyAgICAgIHJl
dHVybiAxOworICAgICB9CisgCisgICBhc24xX2RlbGV0ZV9zdHJ1Y3R1cmUgKCZkZWZpbml0aW9u
cyk7CitAQCAtNTksMTIgKzU5LDEyIEBAIHRlc3RfQ1ZFXzIwMThfMTAwMDY1NCAodm9pZCkKKyAg
ICAgeworICAgICAgIGFzbjFfcGVycm9yIChyZXN1bHQpOworICAgICAgIHByaW50ZiAoIkVycm9y
RGVzY3JpcHRpb24gPSAlc1xuXG4iLCBlcnJvckRlc2NyaXB0aW9uKTsKKy0gICAgICBleGl0ICgx
KTsKKysgICAgICByZXR1cm4gMTsKKyAgICAgfQorIAorICAgYXNuMV9kZWxldGVfc3RydWN0dXJl
ICgmZGVmaW5pdGlvbnMpOworIAorICAgaWYgKHZlcmJvc2UpCisgICAgIHByaW50ZiAoIlN1Y2Nl
c3NcbiIpOworLSAgZXhpdCAoMCk7CisrICByZXR1cm4gMDsKKyB9CitkaWZmIC0tZ2l0IGEvZ3J1
Yi1jb3JlL3Rlc3RzL2FzbjEvdGVzdHMvcmVwcm9kdWNlcnMuYyBiL2dydWItY29yZS90ZXN0cy9h
c24xL3Rlc3RzL3JlcHJvZHVjZXJzLmMKK2luZGV4IGU4NDNiNzRiOS4uNTRhMjQzZDUxIDEwMDY0
NAorLS0tIGEvZ3J1Yi1jb3JlL3Rlc3RzL2FzbjEvdGVzdHMvcmVwcm9kdWNlcnMuYworKysrIGIv
Z3J1Yi1jb3JlL3Rlc3RzL2FzbjEvdGVzdHMvcmVwcm9kdWNlcnMuYworQEAgLTYzLDcgKzYzLDcg
QEAgdGVzdF9yZXByb2R1Y2VycyAodm9pZCkKKyAgICAgeworICAgICAgIGFzbjFfcGVycm9yIChy
ZXN1bHQpOworICAgICAgIHByaW50ZiAoIkVycm9yRGVzY3JpcHRpb24gPSAlc1xuXG4iLCBlcnJv
ckRlc2NyaXB0aW9uKTsKKy0gICAgICBleGl0IChFWElUX0ZBSUxVUkUpOworKyAgICAgIHJldHVy
biAxOworICAgICB9CisgCisgICBhc24xX2RlbGV0ZV9zdHJ1Y3R1cmUgKCZkZWZpbml0aW9ucyk7
CitAQCAtNzQsNyArNzQsNyBAQCB0ZXN0X3JlcHJvZHVjZXJzICh2b2lkKQorICAgICB7CisgICAg
ICAgYXNuMV9wZXJyb3IgKHJlc3VsdCk7CisgICAgICAgcHJpbnRmICgiRXJyb3JEZXNjcmlwdGlv
biA9ICVzXG5cbiIsIGVycm9yRGVzY3JpcHRpb24pOworLSAgICAgIGV4aXQgKEVYSVRfRkFJTFVS
RSk7CisrICAgICAgcmV0dXJuIDE7CisgICAgIH0KKyAKKyAgIGFzbjFfZGVsZXRlX3N0cnVjdHVy
ZSAoJmRlZmluaXRpb25zKTsKK0BAIC04Miw1ICs4Miw1IEBAIHRlc3RfcmVwcm9kdWNlcnMgKHZv
aWQpCisgICBpZiAodmVyYm9zZSkKKyAgICAgcHJpbnRmICgiU3VjY2Vzc1xuIik7CisgCistICBl
eGl0IChFWElUX1NVQ0NFU1MpOworKyAgcmV0dXJuIDA7CisgfQorLS0gCisyLjQzLjAKKwotLSAK
Mi40My4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
