Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 45AC4C10F16
	for <grub-devel@archiver.kernel.org>; Fri,  3 May 2024 06:51:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s2mkk-0008Ny-QD; Fri, 03 May 2024 02:50:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1s2mjq-00083R-51
 for grub-devel@gnu.org; Fri, 03 May 2024 02:49:49 -0400
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1s2mjo-00044P-09
 for grub-devel@gnu.org; Fri, 03 May 2024 02:49:45 -0400
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-34d7b0dac54so1498557f8f.0
 for <grub-devel@gnu.org>; Thu, 02 May 2024 23:49:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1714718982; x=1715323782; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=zZpqa2PRqO3R2IhZx8Oe4Rf0Dbd0k/ZqO0aMBskh5s4=;
 b=gLp0dxP29exTIV8nV+FSc4L5ubYd/EULm3qRzcQ548PIsPj3tkUjuxrB0kXoewIJiD
 EK9tF67ZGTKaAxDX/DUKqL9OsPyQFJMZtkj1tphVypl+cUnaqgxNRJI28ERbnBO4Imz3
 mB6X2tVxzQaHOP27HfwGwkDJZdDVYjKDHVwAeS6e2lKbGSz0kQIc51uZj8foH7auxlxz
 nmtL1WCvA8DL6pjToTiNZmi6ii2khMhXcSsccUnooluL7VlJ50Jt6NAZUI/XZj0EAko3
 dtme6lFenqs2TyELqaq6F2i8HJw0HK2Ll7C8uzpV1o+MSsjSXkLBySxwAzAHqN+3yXDg
 KzPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1714718982; x=1715323782;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=zZpqa2PRqO3R2IhZx8Oe4Rf0Dbd0k/ZqO0aMBskh5s4=;
 b=iEyanNGonrfJbFWP09gtA4vXOqLpLLGsiia/DNd058Y1NB4qZlArLmh+bCU0lcYJ33
 a1GFL4lQS3sBxMdNvnfhDFjg8VuG/fIJmBEFV9Jf8jpKQ1GGWYsiSChYXRugVYpMkMZ8
 jboMDueuMy2PjjDd2j/roE1hH3UoGd+gp7biuT4bYgP1dUlRCB9y6KnF0Tj0mafDyEcg
 SA2xJGAm15ZFfCmsXVdd5IWyTYDXKqw+CymKvxxdhMgw+D73VeLUe0mJiUc9tMtj6IH8
 1vrwaxZTp4yovl/c6ttKfNsSJrKj3TqC3G8knVVoZQ5muWIr6UXfIgtM6nRq2Zgrf0fi
 4nDg==
X-Gm-Message-State: AOJu0Yw8MD7GXQNiXsTtDll4vtDyCCho2ISUAAwj/VExr0g9qrqnc6Dd
 vmlhTUzC/DvCS61z4uzly4X5vIB+Y64EDd46WufYONbyGsMQuoCRrsy4qvO7wQPak7rkC5trnp6
 N
X-Google-Smtp-Source: AGHT+IHD920yMhxUhrxyAXr0U/dIFLcRG0xXzf+FBW1a8Le45jYNcR3ksgJTU+oQ+v+mAEm8LsGToA==
X-Received: by 2002:adf:f7c9:0:b0:34d:9478:7d35 with SMTP id
 a9-20020adff7c9000000b0034d94787d35mr4704046wrq.21.1714718982400; 
 Thu, 02 May 2024 23:49:42 -0700 (PDT)
Received: from localhost (111-240-150-218.dynamic-ip.hinet.net.
 [111.240.150.218]) by smtp.gmail.com with ESMTPSA id
 h5-20020a170902f2c500b001e797d4b8acsm2489886plc.174.2024.05.02.23.49.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 02 May 2024 23:49:42 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v14 15/20] tpm2: Implement NV index
Date: Fri,  3 May 2024 14:48:51 +0800
Message-Id: <20240503064856.840-16-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240503064856.840-1-glin@suse.com>
References: <20240503064856.840-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::436;
 envelope-from=glin@suse.com; helo=mail-wr1-x436.google.com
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

RnJvbTogUGF0cmljayBDb2xwIDxwYXRyaWNrLmNvbHBAb3JhY2xlLmNvbT4KCkN1cnJlbnRseSB3
aXRoIHRoZSBUUE0yIHByb3RlY3Rvciwgb25seSBTUksgbW9kZSBpcyBzdXBwb3J0ZWQgYW5kCk5W
IGluZGV4IHN1cHBvcnQgaXMganVzdCBhIHN0dWIuIEltcGxlbWVudCB0aGUgTlYgaW5kZXggb3B0
aW9uLgoKTm90ZTogVGhpcyBvbmx5IGV4dGVuZHMgc3VwcG9ydCBvbiB0aGUgdW5zZWFsIHBhdGgu
IGdydWIyX3Byb3RlY3QKaGFzIG5vdCBiZWVuIHVwZGF0ZWQuIHRwbTItdG9vbHMgY2FuIGJlIHVz
ZWQgdG8gaW5zZXJ0IGEga2V5IGludG8KdGhlIE5WIGluZGV4LgoKQW4gZXhhbXBsZSBvZiBpbnNl
cnRpbmcgYSBrZXkgdXNpbmcgdHBtMi10b29sczoKCiAgIyBHZXQgcmFuZG9tIGtleS4KICB0cG0y
X2dldHJhbmRvbSAzMiA+IGtleS5kYXQKCiAgIyBDcmVhdGUgcHJpbWFyeSBvYmplY3QuCiAgdHBt
Ml9jcmVhdGVwcmltYXJ5IC1DIG8gLWcgc2hhMjU2IC1HIGVjYyAtYyBwcmltYXJ5LmN0eAoKICAj
IENyZWF0ZSBwb2xpY3kgb2JqZWN0LiBgcGNycy5kYXRgIGNvbnRhaW5zIHRoZSBQQ1IgdmFsdWVz
IHRvIHNlYWwgYWdhaW5zdC4KICB0cG0yX3N0YXJ0YXV0aHNlc3Npb24gLVMgc2Vzc2lvbi5kYXQK
ICB0cG0yX3BvbGljeXBjciAtUyBzZXNzaW9uLmRhdCAtbCBzaGEyNTY6NywxMSAtZiBwY3JzLmRh
dCAtTCBwb2xpY3kuZGF0CiAgdHBtMl9mbHVzaGNvbnRleHQgc2Vzc2lvbi5kYXQKCiAgIyBTZWFs
IGtleSBpbnRvIFRQTS4KICBjYXQga2V5LmRhdCB8IHRwbTJfY3JlYXRlIC1DIHByaW1hcnkuY3R4
IC11IGtleS5wdWIgLXIga2V5LnByaXYgLUwgcG9saWN5LmRhdCAtaS0KICB0cG0yX2xvYWQgLUMg
cHJpbWFyeS5jdHggLXUga2V5LnB1YiAtciBrZXkucHJpdiAtbiBzZWFsaW5nLm5hbWUgLWMgc2Vh
bGluZy5jdHgKICB0cG0yX2V2aWN0Y29udHJvbCAtQyBvIC1jIHNlYWxpbmcuY3R4IDB4ODEwMDAw
MDAKClRoZW4gdG8gdW5zZWFsIHRoZSBrZXkgaW4gZ3J1YiwgYWRkIHRoaXMgdG8gZ3J1Yi5jZmc6
CgogIHRwbTJfa2V5X3Byb3RlY3Rvcl9pbml0IC0tbW9kZT1udiAtLW52aW5kZXg9MHg4MTAwMDAw
MCAtLXBjcnM9NywxMQogIGNyeXB0b21vdW50IC11IDxVVUlEPiAtLXByb3RlY3RvciB0cG0yCgpT
aWduZWQtb2ZmLWJ5OiBQYXRyaWNrIENvbHAgPHBhdHJpY2suY29scEBvcmFjbGUuY29tPgpTaWdu
ZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KUmV2aWV3ZWQtYnk6IFN0ZWZhbiBC
ZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KLS0tCiBncnViLWNvcmUvdHBtMi9tb2R1bGUu
YyB8IDI1ICsrKysrKysrKysrKysrKysrKysrLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCAyMCBpbnNl
cnRpb25zKCspLCA1IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS90cG0yL21v
ZHVsZS5jIGIvZ3J1Yi1jb3JlL3RwbTIvbW9kdWxlLmMKaW5kZXggZTgzYjAyODY1Li5iNzU0YjM4
ZGYgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS90cG0yL21vZHVsZS5jCisrKyBiL2dydWItY29yZS90
cG0yL21vZHVsZS5jCkBAIC0xMDM1LDEyICsxMDM1LDI3IEBAIHN0YXRpYyBncnViX2Vycl90CiBn
cnViX3RwbTJfcHJvdGVjdG9yX252X3JlY292ZXIgKGNvbnN0IHN0cnVjdCBncnViX3RwbTJfcHJv
dGVjdG9yX2NvbnRleHQgKmN0eCwKIAkJCQlncnViX3VpbnQ4X3QgKiprZXksIGdydWJfc2l6ZV90
ICprZXlfc2l6ZSkKIHsKLSAgKHZvaWQpY3R4OwotICAodm9pZClrZXk7Ci0gICh2b2lkKWtleV9z
aXplOworICBUUE1fSEFORExFIHNlYWxlZF9oYW5kbGUgPSBjdHgtPm52OworICB0cG0ya2V5X3Bv
bGljeV90IHBvbGljeV9zZXEgPSBOVUxMOworICBncnViX2Vycl90IGVycjsKKworICAvKiBDcmVh
dGUgYSBiYXNpYyBwb2xpY3kgc2VxdWVuY2UgYmFzZWQgb24gdGhlIGdpdmVuIFBDUiBzZWxlY3Rp
b24gKi8KKyAgZXJyID0gZ3J1Yl90cG0yX3Byb3RlY3Rvcl9zaW1wbGVfcG9saWN5X3NlcSAoY3R4
LCAmcG9saWN5X3NlcSk7CisgIGlmIChlcnIgIT0gR1JVQl9FUlJfTk9ORSkKKyAgICBnb3RvIGV4
aXQ7CisKKyAgZXJyID0gZ3J1Yl90cG0yX3Byb3RlY3Rvcl91bnNlYWwgKHBvbGljeV9zZXEsIHNl
YWxlZF9oYW5kbGUsIGtleSwga2V5X3NpemUpOworCisgIC8qIFBvcCBlcnJvciBtZXNzYWdlcyBv
biBzdWNjZXNzICovCisgIGlmIChlcnIgPT0gR1JVQl9FUlJfTk9ORSkKKyAgICB3aGlsZSAoZ3J1
Yl9lcnJvcl9wb3AgKCkpOworCitleGl0OgorICBUUE0yX0ZsdXNoQ29udGV4dCAoc2VhbGVkX2hh
bmRsZSk7CiAKLSAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX05PVF9JTVBMRU1FTlRFRF9Z
RVQsCi0JCSAgICAgTl8oIk5WIEluZGV4IG1vZGUgaXMgbm90IGltcGxlbWVudGVkIHlldCIpKTsK
KyAgZ3J1Yl90cG0ya2V5X2ZyZWVfcG9saWN5X3NlcSAocG9saWN5X3NlcSk7CisKKyAgcmV0dXJu
IGVycjsKIH0KIAogc3RhdGljIGdydWJfZXJyX3QKLS0gCjIuMzUuMwoKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
