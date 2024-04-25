Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B50A2C4345F
	for <grub-devel@archiver.kernel.org>; Thu, 25 Apr 2024 08:04:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rzu4X-0005bK-I3; Thu, 25 Apr 2024 04:03:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rzu4Q-0005G7-Jq
 for grub-devel@gnu.org; Thu, 25 Apr 2024 04:03:08 -0400
Received: from mail-lj1-x231.google.com ([2a00:1450:4864:20::231])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rzu4O-0003LW-W1
 for grub-devel@gnu.org; Thu, 25 Apr 2024 04:03:06 -0400
Received: by mail-lj1-x231.google.com with SMTP id
 38308e7fff4ca-2de233961caso6343531fa.3
 for <grub-devel@gnu.org>; Thu, 25 Apr 2024 01:03:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1714032183; x=1714636983; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=7IoJb7exEuAzwJEmuClPX4YTAfw3hd6KlCpCabijb30=;
 b=BHs1PxFgANQ01wnshpCAiK4YFeK2Ab/sbka8Gxhj6ms4P2vedASil8VmvxZe5iFXqd
 KpdO2qiVsgJVMQ5cFHVqqIT/X7ApvgwACjYpPXzWbVlO1tBOLr1pfQ4wsBW4sIIVDyk1
 +MRFuuoQ2tF5tL1m9czQJTfPTcRLVUQj23jO4ahZkb1d/rd67LT5wkfhJ5h0+jmzdStu
 r0RiNEIR1EWnv+MBSFA1tc8M0sT8Z9RAcKShDyJRQ0qPRSl4gUHENK9PJk20L7dwuz1h
 yiocM2U6ODPWSewec9gW+sWTIcRbSGvZaFw6sDHidEsb4LIUA40pDmEmmNb+qV3NBJBh
 a9ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1714032183; x=1714636983;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=7IoJb7exEuAzwJEmuClPX4YTAfw3hd6KlCpCabijb30=;
 b=X34pFypBVpJp8xN4Z9/Ow0BCgG/BtXKwgmPJrVL67Ok1aZ+uY3ItLaI1K6seJCethn
 klPFWM0BdPgOMjw6ymH7VtRKKfYA3yKwLA1uddiWgDUbMOKY1s1CPZHDh6phqSYmr+Un
 Dkkb55WWlUCLcKwvJvBMC8hebmUEyeVszvaYHwHAmrh4pLiop2g+6abu6Hc3Rs0xFRgT
 11NZYK/f0XuTEQw7SbvGo+Mi1oxBm98I5+YKqBSUXNqO1tz923J/7OPkmwIGcByY2LQK
 CNUY9nWrmcoR8aIU7MSkAWIDYWNRsK7ES8iuo5C9FYU0zDD5fhN4BoCjt/XmPwtJsDMi
 O0sg==
X-Gm-Message-State: AOJu0YwCVmfY9xlPIKQ2W5wr+igdv9qGXJ+rogAsJ6jy9HUD6C3jaqUB
 gHx+dYsl4/wnDRuS5cuHNd26/FPQaQP9SvZdZgFUasRp9iWz0v0Cj+6WvqdDsxVQFKhWX+L3kt/
 b
X-Google-Smtp-Source: AGHT+IGyOrrZ/jcrEyfdybKEb2AOZb42UBoxtw25f5WW4Us3QB9FoAEP6ae6xLWBnXJz+EnwdsqC5g==
X-Received: by 2002:a2e:8687:0:b0:2db:98d0:fd1b with SMTP id
 l7-20020a2e8687000000b002db98d0fd1bmr4331941lji.46.1714032183325; 
 Thu, 25 Apr 2024 01:03:03 -0700 (PDT)
Received: from localhost (111-240-145-108.dynamic-ip.hinet.net.
 [111.240.145.108]) by smtp.gmail.com with ESMTPSA id
 o11-20020a1709026b0b00b001e289130862sm13151623plk.308.2024.04.25.01.03.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 25 Apr 2024 01:03:02 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v13 17/20] cryptodisk: wipe out the cached keys from protectors
Date: Thu, 25 Apr 2024 16:02:03 +0800
Message-Id: <20240425080206.23902-18-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240425080206.23902-1-glin@suse.com>
References: <20240425080206.23902-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::231;
 envelope-from=glin@suse.com; helo=mail-lj1-x231.google.com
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
 Fabian Vogt <fvogt@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QW4gYXR0YWNrZXIgbWF5IGluc2VydCBhIG1hbGljaW91cyBkaXNrIHdpdGggdGhlIHNhbWUgY3J5
cHRvIFVVSUQgYW5kCnRyaWNrIGdydWIyIHRvIG1vdW50IHRoZSBmYWtlIHJvb3QuIEV2ZW4gdGhv
dWdoIHRoZSBrZXkgZnJvbSB0aGUga2V5CnByb3RlY3RvciBmYWlscyB0byB1bmxvY2sgdGhlIGZh
a2Ugcm9vdCwgaXQncyBub3Qgd2lwZWQgb3V0IGNsZWFubHkgc28KdGhlIGF0dGFja2VyIGNvdWxk
IGR1bXAgdGhlIG1lbW9yeSB0byByZXRyaWV2ZSB0aGUgc2VjcmV0IGtleS4gVG8gZGVmZW5kCnN1
Y2ggYXR0YWNrLCB3aXBlIG91dCB0aGUgY2FjaGVkIGtleSB3aGVuIHdlIGRvbid0IG5lZWQgaXQu
CgpDYzogRmFiaWFuIFZvZ3QgPGZ2b2d0QHN1c2UuY29tPgpTaWduZWQtb2ZmLWJ5OiBHYXJ5IExp
biA8Z2xpbkBzdXNlLmNvbT4KUmV2aWV3ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGlu
dXguaWJtLmNvbT4KLS0tCiBncnViLWNvcmUvZGlzay9jcnlwdG9kaXNrLmMgfCA2ICsrKysrLQog
MSBmaWxlIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdp
dCBhL2dydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYyBiL2dydWItY29yZS9kaXNrL2NyeXB0b2Rp
c2suYwppbmRleCA4ZjAwZjIyYTguLjNiMTlmMmQyZCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2Rp
c2svY3J5cHRvZGlzay5jCisrKyBiL2dydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYwpAQCAtMTM0
OSw3ICsxMzQ5LDExIEBAIGdydWJfY3J5cHRvZGlza19jbGVhcl9rZXlfY2FjaGUgKHN0cnVjdCBn
cnViX2NyeXB0b21vdW50X2FyZ3MgKmNhcmdzKQogICAgIHJldHVybjsKIAogICBmb3IgKGkgPSAw
OyBjYXJncy0+cHJvdGVjdG9yc1tpXTsgaSsrKQotICAgIGdydWJfZnJlZSAoY2FyZ3MtPmtleV9j
YWNoZVtpXS5rZXkpOworICAgIHsKKyAgICAgIGlmIChjYXJncy0+a2V5X2NhY2hlW2ldLmtleSkK
KwlncnViX21lbXNldCAoY2FyZ3MtPmtleV9jYWNoZVtpXS5rZXksIDAsIGNhcmdzLT5rZXlfY2Fj
aGVbaV0ua2V5X2xlbik7CisgICAgICBncnViX2ZyZWUgKGNhcmdzLT5rZXlfY2FjaGVbaV0ua2V5
KTsKKyAgICB9CiAKICAgZ3J1Yl9mcmVlIChjYXJncy0+a2V5X2NhY2hlKTsKIH0KLS0gCjIuMzUu
MwoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
