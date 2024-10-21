Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F2B31D0E6CA
	for <grub-devel@archiver.kernel.org>; Mon, 21 Oct 2024 08:10:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t2nTt-0000Ks-6X; Mon, 21 Oct 2024 04:09:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1t2nT7-0006YD-Op
 for grub-devel@gnu.org; Mon, 21 Oct 2024 04:08:51 -0400
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1t2nT5-00020g-It
 for grub-devel@gnu.org; Mon, 21 Oct 2024 04:08:49 -0400
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-37d495d217bso4114976f8f.0
 for <grub-devel@gnu.org>; Mon, 21 Oct 2024 01:08:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1729498126; x=1730102926; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=8LJTwScEJDPzJ6y/B/iYlswa2cbfScBkToU68De19Fo=;
 b=g6pt+UNLRAHg49gN2Adq4JUwgTwN9YeJrh8amXYgPec2OejaR/OHwtgCpuYid7nYoN
 sa/Bt/Sj87zViP0+8wwNn94dA2y06YLXKG2OlO3+zFT5PihP+cMVYbzs5dLwtOXKpYkD
 RQqMAdAul4cONJ8iwACTpNiuZ7BWuAK7DsOJIOH8fTwDrLFIgHpxq9iFLhM2Ln2/EHmZ
 k5e3ah1ALVDElGzXlIG0jTs5XmZkc9qS8yPWh8sGU/nlTI9DtS+UwL9GIY/xfdaEuCit
 0w4kwwkt6/wt4E1fVHP9pLAohGleAdXdSNEN3ziiRj6txx7XR4lAZhGI/mA7yiJ9vbel
 SPWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1729498126; x=1730102926;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=8LJTwScEJDPzJ6y/B/iYlswa2cbfScBkToU68De19Fo=;
 b=N/NG6920MnI8Dx9MdsRtFcXX/eVooEoJbQ5e2to90Xw9lp0fgQLZmpbo/HUV3LtvIZ
 MLEVx7DhKzVZFL0AJ1/pp50pKeS22hVHyA4P3dEdOt7gH8fV5L453uKtEz+jNMMTiqiR
 DjdP8mdGF8gEKAFbYmujgyHOGgxhvYQ6uYqMk9AvNp65mFPGGWxxffpSQQ9pJQrHeN56
 xivJPiEZ0hoUhBz/S579QyIXVnJuRCiZghZ4qXA+idHNhmEALU2S+RPwfunyOww/LRdv
 FbpuvMRLekf/xrSONfacrVB+W3gAuLNH3+KwcGiMjb5vlsBw3uUQvsxEpiHKMRxbc2o/
 DoIA==
X-Gm-Message-State: AOJu0YxEq7qA8pACJQFipBCd07H3pIn8oNp37FPjWvi1rPa7GgI5f9Yh
 xA5ZpzcBAzimOk+J9LIv+pBqYpO7a9wzg/I/9t5FrKldYCce8pKT3cgkURuZejPD212nNWEx7pd
 R
X-Google-Smtp-Source: AGHT+IFPdSPqr6sEaKtvC4fhBh32kW4bEYvUzvjCBhXuxwoCWE9Pe8/YFx4vVdPtajPgXRZGEzmIDA==
X-Received: by 2002:a05:6000:124a:b0:37d:9508:1947 with SMTP id
 ffacd0b85a97d-37eb476876amr7978941f8f.51.1729498125937; 
 Mon, 21 Oct 2024 01:08:45 -0700 (PDT)
Received: from localhost (111-240-137-26.dynamic-ip.hinet.net.
 [111.240.137.26]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-20e7eeedc25sm20445755ad.25.2024.10.21.01.08.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Oct 2024 01:08:45 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v20 28/33] cryptodisk: Fallback to passphrase
Date: Mon, 21 Oct 2024 16:07:06 +0800
Message-ID: <20241021080712.14138-29-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20241021080712.14138-1-glin@suse.com>
References: <20241021080712.14138-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::430;
 envelope-from=glin@suse.com; helo=mail-wr1-x430.google.com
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

RnJvbTogUGF0cmljayBDb2xwIDxwYXRyaWNrLmNvbHBAb3JhY2xlLmNvbT4KCklmIGEgcHJvdGVj
dG9yIGlzIHNwZWNpZmllZCwgYnV0IGl0IGZhaWxzIHRvIHVubG9jayB0aGUgZGlzaywgZmFsbCBi
YWNrCnRvIGFza2luZyBmb3IgdGhlIHBhc3NwaHJhc2UuCgpCZWZvcmUgcmVxdWVzdGluZyB0aGUg
cGFzc3BocmFzZSwgdGhlIGVycm9yIGZyb20gdGhlIGtleSBwcm90ZWN0b3IocykKaGFzIHRvIGJl
IGNsZWFyZWQsIG9yIHRoZSBsYXRlciBjb2RlIChlLmcuLCBMVUtTIGNvZGUpIG1heSBzdG9wIGFz
CidncnViX2Vycm5vJyBpcyBzZXQuIFRoaXMgY29tbWl0IHByaW50cyBlcnJvciBmcm9tIHRoZSBr
ZXkgcHJvdGVjdG9yKHMpCmFuZCBzZXRzICdncnViX2Vycm5vJyB0byAnR1JVQl9FUlJfTk9ORScg
dG8gaGF2ZSBhIGZyZXNoIHN0YXJ0LgoKU2lnbmVkLW9mZi1ieTogUGF0cmljayBDb2xwIDxwYXRy
aWNrLmNvbHBAb3JhY2xlLmNvbT4KU2lnbmVkLW9mZi1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5j
b20+ClJldmlld2VkLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+ClJl
dmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgotLS0KIGdy
dWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYyB8IDIzICsrKysrKysrKysrKysrKysrKysrKystCiAx
IGZpbGUgY2hhbmdlZCwgMjIgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdp
dCBhL2dydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYyBiL2dydWItY29yZS9kaXNrL2NyeXB0b2Rp
c2suYwppbmRleCA2ZjczOTQ5NDIuLjQyMTlmMWZiNiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2Rp
c2svY3J5cHRvZGlzay5jCisrKyBiL2dydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYwpAQCAtMTE2
Nyw2ICsxMTY3LDEwIEBAIGdydWJfY3J5cHRvZGlza19zY2FuX2RldmljZV9yZWFsIChjb25zdCBj
aGFyICpuYW1lLAogCSAgcmV0ID0gY3ItPnJlY292ZXJfa2V5IChzb3VyY2UsIGRldiwgY2FyZ3Mp
OwogCSAgaWYgKHJldCAhPSBHUlVCX0VSUl9OT05FKQogCSAgICB7CisJICAgICAgLyogUmVzZXQg
a2V5IGRhdGEgdG8gdHJpZ2dlciB0aGUgcGFzc3BocmFzZSBwcm9tcHQgbGF0ZXIgKi8KKwkgICAg
ICBjYXJncy0+a2V5X2RhdGEgPSBOVUxMOworCSAgICAgIGNhcmdzLT5rZXlfbGVuID0gMDsKKwog
CSAgICAgIHBhcnQgPSBncnViX3BhcnRpdGlvbl9nZXRfbmFtZSAoc291cmNlLT5wYXJ0aXRpb24p
OwogCSAgICAgIGdydWJfZHByaW50ZiAoImNyeXB0b2Rpc2siLAogCQkJICAgICJyZWNvdmVyZWQg
YSBrZXkgZnJvbSBrZXkgcHJvdGVjdG9yICVzIGJ1dCBpdCAiCkBAIC0xMTkyLDcgKzExOTYsNiBA
QCBncnViX2NyeXB0b2Rpc2tfc2Nhbl9kZXZpY2VfcmVhbCAoY29uc3QgY2hhciAqbmFtZSwKIAkJ
ICBzb3VyY2UtPm5hbWUsIHNvdXJjZS0+cGFydGl0aW9uICE9IE5VTEwgPyAiLCIgOiAiIiwKIAkJ
ICBwYXJ0ICE9IE5VTEwgPyBwYXJ0IDogTl8oIlVOS05PV04iKSwgZGV2LT51dWlkKTsKICAgICAg
IGdydWJfZnJlZSAocGFydCk7Ci0gICAgICBnb3RvIGVycm9yOwogICAgIH0KIAogICBpZiAoY2Fy
Z3MtPmtleV9sZW4pCkBAIC0xMjA3LDYgKzEyMTAsMjQgQEAgZ3J1Yl9jcnlwdG9kaXNrX3NjYW5f
ZGV2aWNlX3JlYWwgKGNvbnN0IGNoYXIgKm5hbWUsCiAgICAgICB1bnNpZ25lZCBsb25nIHRyaWVz
ID0gMzsKICAgICAgIGNvbnN0IGNoYXIgKnRyaWVzX2VudjsKIAorICAgICAgLyoKKyAgICAgICAq
IFByaW50IHRoZSBlcnJvciBmcm9tIGtleSBwcm90ZWN0b3JzIGFuZCBjbGVhciBncnViX2Vycm5v
LgorICAgICAgICoKKyAgICAgICAqIFNpbmNlICctLXByb3RlY3RvcicgY2Fubm90IGNvZXhpc3Qg
d2l0aCAnLS1wYXNzd29yZCcgYW5kCisgICAgICAgKiAnLS1rZXktZmlsZScsIGluIGNhc2Uga2V5
IHByb3RlY3RvcnMgZmFpbCwgb25seQorICAgICAgICogImNhcmdzLT5rZXlfbGVuID09IDAiIGlz
IGV4cGVjdGVkLCBzbyBjcnlwdG9tb3VudCBmYWxscyBiYWNrCisgICAgICAgKiBoZXJlIHRvIHJl
cXVlc3QgdGhlIHBhc3NwaHJhc2UuCisgICAgICAgKgorICAgICAgICogVG8gYXZvaWQgdGhlIGVy
cm9yIGZyb20ga2V5IHByb3RlY3RvcnMgc3RvcHMgdGhlIGZ1cnRoZXIgY29kZSwKKyAgICAgICAq
IHByaW50IHRoZSBlcnJvciB0byBub3RpZnkgdGhlIHVzZXIgd2h5IGtleSBwcm90ZWN0b3JzIGZh
aWwgYW5kCisgICAgICAgKiBjbGVhciBncnViX2Vycm5vIHRvIGhhdmUgYSBmcmVzaCBzdGFydC4K
KyAgICAgICAqLworICAgICAgaWYgKGdydWJfZXJybm8gIT0gR1JVQl9FUlJfTk9ORSkKKwl7CisJ
ICBncnViX3ByaW50X2Vycm9yICgpOworCSAgZ3J1Yl9lcnJubyA9IEdSVUJfRVJSX05PTkU7CisJ
fQorCiAgICAgICBhc2twYXNzID0gMTsKICAgICAgIGNhcmdzLT5rZXlfZGF0YSA9IGdydWJfbWFs
bG9jIChHUlVCX0NSWVBUT0RJU0tfTUFYX1BBU1NQSFJBU0UpOwogICAgICAgaWYgKGNhcmdzLT5r
ZXlfZGF0YSA9PSBOVUxMKQotLSAKMi40My4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
