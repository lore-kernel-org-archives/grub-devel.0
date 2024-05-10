Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A5868C25B10
	for <grub-devel@archiver.kernel.org>; Fri, 10 May 2024 06:37:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s5Jrr-0003Mn-0j; Fri, 10 May 2024 02:36:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1s5Jrh-00039c-Ko
 for grub-devel@gnu.org; Fri, 10 May 2024 02:36:22 -0400
Received: from mail-lj1-x229.google.com ([2a00:1450:4864:20::229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1s5JrY-0000lu-Ul
 for grub-devel@gnu.org; Fri, 10 May 2024 02:36:15 -0400
Received: by mail-lj1-x229.google.com with SMTP id
 38308e7fff4ca-2e1fa824504so21612691fa.0
 for <grub-devel@gnu.org>; Thu, 09 May 2024 23:36:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1715322970; x=1715927770; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=JVb69SlgjIOLC9PLtllAFnQD40QtIQulRgQnLsEu1Dk=;
 b=KB1ziGye2aYhA6hbm05yMgKVx24bxePgtuSARr7VlJ1v/6R1vVsC68vJTuOskX+j52
 QWW6gMKkOQmSfK4wyfbZk4TAdPVcXGDxcLBbJJro3cLAWUjE6pYcKPXeM3b22GX4iFph
 9cGAguS+b0D7iNga0zXCqv7iN/NRct+NlEhacwb+LHggG7RvdRAMfK5Nn94QD3wCIBH5
 Ifb65u3pUhMaa3yhoSjoGFmZH4+94U3rYeYCTueHz4W2buhEXb5khzHcLLbTy6RzvuCP
 Jh6RfCt4begRPvMWkccgmuGD/MJIwSsbPf5MexAmeYBwG2rHhWy0UZp1bFdrShoqeojV
 Qt3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1715322970; x=1715927770;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=JVb69SlgjIOLC9PLtllAFnQD40QtIQulRgQnLsEu1Dk=;
 b=G6BRMYbAgFlVJ0v79FROfWcy0lLEfSbDTEPB+D3KV4mxuq8/YF2WAkdN/C9GM393L+
 BoVfjuC1vXec1nC2b9+3g7wFBOJ06jrOI5upw0vIt5XUnISY6msDRy56vb06Y1eq1/gF
 o56DYzCg3a6izwMEGMrEmLE5WDVEpCzIwxGT3kBAw1U8OB7vBk+nfF1KlbmTJNjcy56e
 BzXVh9wN6H8eOK1SGZ1YGJtNbPYPr0rcJR4110ZD8molp8zlEk+Z49NsMgsVMvyqpWU9
 Ii93FCGzC9ZsoGUQ0ts3NVuuKn7wFEsH0XzR8Pmy0yBOJ1Ubja8XOrdlFLpPydaXhwoV
 LUMg==
X-Gm-Message-State: AOJu0YxpdB72HsYt4a8DoLVePC76X7GEhwpu89t7NOaRdChbAodPyhIo
 TPCL5RZIPCsCqYp9tcmYoFurgD/rK4yZTAXDYLHkADEZWtGj7Mz4iKiDYnNvvsRLVKvkNkP2jD5
 d
X-Google-Smtp-Source: AGHT+IGn4WlOl10rWLzNmY47IQnT5c3aexNihGMj4PYNtwHhz0sEUpCHCxl4M0Qm1TpOQuCgmDum+A==
X-Received: by 2002:a2e:b6c2:0:b0:2e1:ba1c:efea with SMTP id
 38308e7fff4ca-2e51ff4d69fmr9719331fa.19.1715322970349; 
 Thu, 09 May 2024 23:36:10 -0700 (PDT)
Received: from localhost (111-240-155-59.dynamic-ip.hinet.net.
 [111.240.155.59]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-1ef0bf30d2dsm24756325ad.155.2024.05.09.23.36.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 09 May 2024 23:36:09 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v15 16/20] cryptodisk: Fallback to passphrase
Date: Fri, 10 May 2024 14:35:04 +0800
Message-Id: <20240510063508.22265-17-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240510063508.22265-1-glin@suse.com>
References: <20240510063508.22265-1-glin@suse.com>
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
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogUGF0cmljayBDb2xwIDxwYXRyaWNrLmNvbHBAb3JhY2xlLmNvbT4KCklmIGEgcHJvdGVj
dG9yIGlzIHNwZWNpZmllZCwgYnV0IGl0IGZhaWxzIHRvIHVubG9jayB0aGUgZGlzaywgZmFsbCBi
YWNrCnRvIGFza2luZyBmb3IgdGhlIHBhc3NwaHJhc2UuIEhvd2V2ZXIsIGFuIGVycm9yIHdhcyBz
ZXQgaW5kaWNhdGluZyB0aGF0CnRoZSBwcm90ZWN0b3IocykgZmFpbGVkLiBMYXRlciBjb2RlIChl
LmcuLCBMVUtTIGNvZGUpIGZhaWxzIGFzCmBncnViX2Vycm5vYCBpcyBub3cgc2V0LiBQcmludCB0
aGUgZXhpc3RpbmcgZXJyb3JzIG91dCBmaXJzdCwgYmVmb3JlCnByb2NlZWRpbmcgd2l0aCB0aGUg
cGFzc3BocmFzZS4KClNpZ25lZC1vZmYtYnk6IFBhdHJpY2sgQ29scCA8cGF0cmljay5jb2xwQG9y
YWNsZS5jb20+ClNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgpSZXZpZXdl
ZC1ieTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgotLS0KIGdydWItY29y
ZS9kaXNrL2NyeXB0b2Rpc2suYyB8IDcgKysrKysrLQogMSBmaWxlIGNoYW5nZWQsIDYgaW5zZXJ0
aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9kaXNrL2NyeXB0
b2Rpc2suYyBiL2dydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYwppbmRleCBiNzY0OGZmYjcuLjhm
MDBmMjJhOCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2Rpc2svY3J5cHRvZGlzay5jCisrKyBiL2dy
dWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYwpAQCAtMTE5MSwxMSArMTE5MSwxNiBAQCBncnViX2Ny
eXB0b2Rpc2tfc2Nhbl9kZXZpY2VfcmVhbCAoY29uc3QgY2hhciAqbmFtZSwKIAkJICBzb3VyY2Ut
Pm5hbWUsIHNvdXJjZS0+cGFydGl0aW9uICE9IE5VTEwgPyAiLCIgOiAiIiwKIAkJICBwYXJ0ICE9
IE5VTEwgPyBwYXJ0IDogTl8oIlVOS05PV04iKSwgZGV2LT51dWlkKTsKICAgICAgIGdydWJfZnJl
ZSAocGFydCk7Ci0gICAgICBnb3RvIGVycm9yOwogICAgIH0KIAogICBpZiAoIWNhcmdzLT5rZXlf
bGVuKQogICAgIHsKKyAgICAgIGlmIChncnViX2Vycm5vKQorCXsKKwkgIGdydWJfcHJpbnRfZXJy
b3IgKCk7CisJICBncnViX2Vycm5vID0gR1JVQl9FUlJfTk9ORTsKKwl9CisKICAgICAgIC8qIEdl
dCB0aGUgcGFzc3BocmFzZSBmcm9tIHRoZSB1c2VyLCBpZiBubyBrZXkgZGF0YS4gKi8KICAgICAg
IGFza3Bhc3MgPSAxOwogICAgICAgcGFydCA9IGdydWJfcGFydGl0aW9uX2dldF9uYW1lIChzb3Vy
Y2UtPnBhcnRpdGlvbik7Ci0tIAoyLjM1LjMKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdu
dS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
