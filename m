Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9D8D0CCD187
	for <grub-devel@archiver.kernel.org>; Thu,  9 Oct 2025 07:19:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v6kvh-0007jz-79; Thu, 09 Oct 2025 03:19:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v6kvf-0007j2-4b
 for grub-devel@gnu.org; Thu, 09 Oct 2025 03:19:11 -0400
Received: from mail-ed1-x535.google.com ([2a00:1450:4864:20::535])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v6kvU-0000LE-Iu
 for grub-devel@gnu.org; Thu, 09 Oct 2025 03:19:10 -0400
Received: by mail-ed1-x535.google.com with SMTP id
 4fb4d7f45d1cf-636de696e18so1222872a12.3
 for <grub-devel@gnu.org>; Thu, 09 Oct 2025 00:18:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1759994337; x=1760599137; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=mxgIozoA3HkIXUmyNstXyMLozMsW81tjqDio1fAS1IE=;
 b=Sx/h8K+zJ2rrh7+CARhPTXZqWNvoguKzbmc5cRY41yoQvL6o9A4koxQxgQO9WpNu9d
 00DVOJ1mmT3UVBRgBSUCRMZMqEMbXFhBwobzkWDXbdBOjWdi/ZVlUrb3jzQBqSf3f+9C
 FgnuQ+GTadaJUU8IAluTS4Y9LO0uvoMKunCr0+uaimEvbIjb/bMRAiEYu7V0lH5VmrGU
 8/tzQsPNETZ3XjWTxe3UEK5HLmVlh/GyKaNI3Ohg5cu1c621nQ/2VMFMZ03R+22R3le+
 eeNhF/5rJ4hYi9kMcsBJMjrntZ+su7w7EuVLSI07eSYN4fcOnEryPORl3JLGuaYprLEy
 rqVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1759994337; x=1760599137;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=mxgIozoA3HkIXUmyNstXyMLozMsW81tjqDio1fAS1IE=;
 b=hlMM10LBw5LGE5YZANSiP3uxmJIplkJTc+yrLTGA2+847YiflrqILyc3O91kPJzNcd
 MEDrvLuwVn/4Uvy8JcoML9/idmu4Y8WeEDQpliK0RC1uhHXsflRaYamTPsowuxu7dWYy
 Zf50n4F88ywH/O2HYHGYJWwQT28zpfvFHQsYc7IzwXtdu6a1uJHO09nfcNo3PY73ub5y
 tX7/8i34S8YD6Qp6B5WVSqENe637rmjXXTwyTXSQyQPv48lffoAgfOj2Xm69Tsjbzqxa
 BOiuak0QH5vA3JFDcPnvt4LL3+C/G43Amz3mnzV8zFK4CsGPcFYGQU7EXWIguT/gELfl
 NxlQ==
X-Gm-Message-State: AOJu0YwLjygXBzH2Wqu8+he4w2++TS5waz74yyZWo3kWz9rS2BPZolIX
 qR6eDIvfzgv6huem6/2cxRuNbm4WdXoh5qXTPAB2JugrGzmREFCACuUwYyTvpquQTHltPgSgh5N
 g0GaK
X-Gm-Gg: ASbGnctB9THres0KPSGSmibkwf14Sz6EJ130knQ6NcmfWt4HXaytBbQUgVOL4OKutwT
 RUIzYSlKWOmF6/2tduWgOCErPyxbm5Lh/jalORvRTJNMz56NGcVHzOM49Sx9K1G3G1NQr1p7BKi
 ZA2b0k+AJxXJxEcxB6fP9jXUFHAbtbFDc7jXLq1aBz3W0UgDZ0EXB27Pyl99VxHONlQ9wubmpvL
 5SYzjTXot4/28X9mzkMFUE2aESawLomcSktv10shc6MoRw3xB03YvzZ3ePT9snnncgDRBk81o5I
 9OM+ndZF8hlgUPDAOjLWVfptMzUjO276mrAUssO4KavtdURRTNWBEzYT9x8gik3YzYCG+OA243a
 uaI0lyoYhHvHz5NoN168D0KQkrLVhFeUqDYQm7m3P1U9UJ1jD2nYfq9Xw9AM4snjIQk8K/knX4t
 V2HmLCPRQhKzdj+ygVEVoXxWJOLBhv089RBqiSS+c=
X-Google-Smtp-Source: AGHT+IG+RDBviM0rIa+j6a/9zkcOiMGuZz2fm1Cd4fWEQagFr+fbgAq9/vCymH3SrF8BRQ5ba3qXaA==
X-Received: by 2002:a17:906:eecc:b0:b2e:9926:3919 with SMTP id
 a640c23a62f3a-b50aa3937efmr699459166b.22.1759994337519; 
 Thu, 09 Oct 2025 00:18:57 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-b341-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:b341:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 a640c23a62f3a-b4869c4fd92sm1825234266b.74.2025.10.09.00.18.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 09 Oct 2025 00:18:57 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v4 01/12] misc: add z length modifier support
Date: Thu,  9 Oct 2025 15:18:34 +0800
Message-ID: <20251009071845.318828-2-mchang@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251009071845.318828-1-mchang@suse.com>
References: <20251009071845.318828-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::535;
 envelope-from=mchang@suse.com; helo=mail-ed1-x535.google.com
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

QWRkIHN1cHBvcnQgZm9yIHRoZSAneicgbGVuZ3RoIG1vZGlmaWVyIGluIHRoZSBwcmludGYgY29k
ZS4gVGhpcyBhbGxvd3MKcHJpbnRpbmcgb2Ygc2l6ZV90IGFuZCBzc2l6ZV90IHZhbHVlcyB1c2lu
ZyAlenUsICV6ZCBhbmQgcmVsYXRlZApmb3JtYXRzLiBUaGUgcGFyc2VyIG1hcHMgJ3onIHRvIHRo
ZSBjb3JyZWN0IGludGVnZXIgd2lkdGggYmFzZWQgb24Kc2l6ZW9mIChzaXplX3QpLgoKU2lnbmVk
LW9mZi1ieTogTWljaGFlbCBDaGFuZyA8bWNoYW5nQHN1c2UuY29tPgotLS0KIGdydWItY29yZS9r
ZXJuL21pc2MuYyB8IDIwICsrKysrKysrKysrKysrKysrKysrCiAxIGZpbGUgY2hhbmdlZCwgMjAg
aW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL21pc2MuYyBiL2dydWIt
Y29yZS9rZXJuL21pc2MuYwppbmRleCAyYjc5MjIzOTMuLmZmNjE0YWRkNSAxMDA2NDQKLS0tIGEv
Z3J1Yi1jb3JlL2tlcm4vbWlzYy5jCisrKyBiL2dydWItY29yZS9rZXJuL21pc2MuYwpAQCAtMjYs
NiArMjYsNyBAQAogI2luY2x1ZGUgPGdydWIvaTE4bi5oPgogI2luY2x1ZGUgPGdydWIvdHlwZXMu
aD4KICNpbmNsdWRlIDxncnViL2NoYXJzZXQuaD4KKyNpbmNsdWRlIDxzdGRkZWYuaD4KIAogdW5p
b24gcHJpbnRmX2FyZwogewpAQCAtNzM5LDYgKzc0MCw5IEBAIHBhcnNlX3ByaW50Zl9hcmdfZm10
IChjb25zdCBjaGFyICpmbXQwLCBzdHJ1Y3QgcHJpbnRmX2FyZ3MgKmFyZ3MsCiAgIENPTVBJTEVf
VElNRV9BU1NFUlQgKHNpemVvZiAobG9uZykgPD0gc2l6ZW9mIChsb25nIGxvbmcpKTsKICAgQ09N
UElMRV9USU1FX0FTU0VSVCAoc2l6ZW9mIChsb25nIGxvbmcpID09IHNpemVvZiAodm9pZCAqKQog
CQkgICAgICAgfHwgc2l6ZW9mIChpbnQpID09IHNpemVvZiAodm9pZCAqKSk7CisgIENPTVBJTEVf
VElNRV9BU1NFUlQgKHNpemVvZiAoc2l6ZV90KSA9PSBzaXplb2YgKHVuc2lnbmVkKQorCQkgICAg
ICAgfHwgc2l6ZW9mIChzaXplX3QpID09IHNpemVvZiAodW5zaWduZWQgbG9uZykKKwkJICAgICAg
IHx8IHNpemVvZiAoc2l6ZV90KSA9PSBzaXplb2YgKHVuc2lnbmVkIGxvbmcgbG9uZykpOwogCiAg
IGZtdCA9IGZtdDA7CiAgIHdoaWxlICgoYyA9ICpmbXQrKykgIT0gMCkKQEAgLTc3MywxMSArNzc3
LDE3IEBAIHBhcnNlX3ByaW50Zl9hcmdfZm10IChjb25zdCBjaGFyICpmbXQwLCBzdHJ1Y3QgcHJp
bnRmX2FyZ3MgKmFyZ3MsCiAJZm10Kys7CiAKICAgICAgIGMgPSAqZm10Kys7CisgICAgICBpZiAo
YyA9PSAneicpCisJeworCSAgYyA9ICpmbXQrKzsKKwkgIGdvdG8gZG9fY291bnQ7CisJfQogICAg
ICAgaWYgKGMgPT0gJ2wnKQogCWMgPSAqZm10Kys7CiAgICAgICBpZiAoYyA9PSAnbCcpCiAJYyA9
ICpmbXQrKzsKIAorIGRvX2NvdW50OgogICAgICAgc3dpdGNoIChjKQogCXsKIAljYXNlICdwJzoK
QEAgLTg3NCw2ICs4ODQsMTQgQEAgcGFyc2VfcHJpbnRmX2FyZ19mbXQgKGNvbnN0IGNoYXIgKmZt
dDAsIHN0cnVjdCBwcmludGZfYXJncyAqYXJncywKIAkgIGNvbnRpbnVlOwogCX0KIAorICAgICAg
aWYgKGMgPT0gJ3onKQorCXsKKwkgIGMgPSAqZm10Kys7CisJICBpZiAoc2l6ZW9mIChzaXplX3Qp
ID09IHNpemVvZiAodW5zaWduZWQgbG9uZykpCisJICAgIGxvbmdmbXQgPSAxOworCSAgZWxzZSBp
ZiAoc2l6ZW9mIChzaXplX3QpID09IHNpemVvZiAodW5zaWduZWQgbG9uZyBsb25nKSkKKwkgICAg
bG9uZ2ZtdCA9IDI7CisJfQogICAgICAgaWYgKGMgPT0gJ2wnKQogCXsKIAkgIGMgPSAqZm10Kys7
CkBAIC0xMDUwLDYgKzEwNjgsOCBAQCBncnViX3ZzbnByaW50Zl9yZWFsIChjaGFyICpzdHIsIGdy
dWJfc2l6ZV90IG1heF9sZW4sIGNvbnN0IGNoYXIgKmZtdDAsCiAJfQogCiAgICAgICBjID0gKmZt
dCsrOworICAgICAgaWYgKGMgPT0gJ3onKQorCWMgPSAqZm10Kys7CiAgICAgICBpZiAoYyA9PSAn
bCcpCiAJYyA9ICpmbXQrKzsKICAgICAgIGlmIChjID09ICdsJykKLS0gCjIuNTEuMAoKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
