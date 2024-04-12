Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7048EC4345F
	for <grub-devel@archiver.kernel.org>; Fri, 12 Apr 2024 08:42:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rvCTj-0008D6-W0; Fri, 12 Apr 2024 04:41:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rvCTQ-0007CC-KY
 for grub-devel@gnu.org; Fri, 12 Apr 2024 04:41:33 -0400
Received: from mail-lj1-x232.google.com ([2a00:1450:4864:20::232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rvCSu-00032H-FU
 for grub-devel@gnu.org; Fri, 12 Apr 2024 04:41:20 -0400
Received: by mail-lj1-x232.google.com with SMTP id
 38308e7fff4ca-2d8863d8a6eso7283451fa.3
 for <grub-devel@gnu.org>; Fri, 12 Apr 2024 01:40:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1712911254; x=1713516054; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=DCP/l8j3mRoZZZH1ZIfZ3q1fJaSHWCrBPE4Yi3NVlAc=;
 b=D2lTQ9d/rK9SQWWkMuNqLLjUcIAP5MOBcWIV6g4uJUxQ7QCjW76jK3lHs/zRwVx+Vi
 Jy0jTmZfWqdiFiGkaKEZaG+oZpjccZ0CxmKWlFrGKUPSEiNEh4E95cyZgadb6ooApE/q
 U8Q+1gMNbl8qAlQtF1JLYlA1sE+dX21DB+afDf/HpIdVSiOGTPQ1cCdiiV9/25s7RzCd
 IsAXf2rbHi8cS0W7py/6fuKaxBC4hT+u3ADyr7xx5iR6QgCfGiHf4ULWsxe7UfWfR1UV
 RRT6FzuqTK3zJJDis8bibw06ybVqdLM6W+1iEK8tgCgxtVhK9XRCU23PpaHfw5LnVjLr
 n95w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1712911254; x=1713516054;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=DCP/l8j3mRoZZZH1ZIfZ3q1fJaSHWCrBPE4Yi3NVlAc=;
 b=BOlk44YZShf9SOl8N7qpVQmWvXD7hMfQoSyzaaKPhq39EOHYVAlgdWbr7yvM6I1HtF
 7Ybs3L/MogmttzczsmpJrLIV0/KO/EJsiLM0YOJucsfb7xAWENT1B5jC9Wwnf0SdEXgf
 HDRUV4PfKZAp0bWQCp4S5rHkbIOVUS1mEK3FCjaYqfkHjUjP8TIWlf/W4REWwnm0CgKZ
 DdpAFSvlPkOJ0JEDPCH6ouoy0ip6WzP9rDmYbddedgTMyAMARM3wGMwq01DWyyKbONKI
 ZbvFQtFMmFWI5j9v/QgBiouqxml2xDXPtLRmZwGf9vbQk82kLfnRJTR0xz5uKJxDXf4f
 qrrA==
X-Gm-Message-State: AOJu0YzGntsP6OT9zbQqluLIHij7oUB76UMUngCIgvwH357oNrxOvLlp
 xNA7Txi2O4vXby1U/7igaceJ99X/Cc7bSziYVdLCHI7j9k68puBeUcKPhL3N76faMtiG83fpEfX
 j
X-Google-Smtp-Source: AGHT+IFDit57uvFvh0C8C4xqTeTHtBStHXywTE/9+btoodqck0yo954Typ3sxyeLAajeyNBDwLrxcQ==
X-Received: by 2002:a2e:8612:0:b0:2d8:b74c:ee72 with SMTP id
 a18-20020a2e8612000000b002d8b74cee72mr1482092lji.23.1712911247087; 
 Fri, 12 Apr 2024 01:40:47 -0700 (PDT)
Received: from localhost (111-240-138-204.dynamic-ip.hinet.net.
 [111.240.138.204]) by smtp.gmail.com with ESMTPSA id
 s14-20020a170902a50e00b001ddc83fda95sm2459686plq.186.2024.04.12.01.40.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 12 Apr 2024 01:40:46 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v11 15/20] tpm2: Implement NV index
Date: Fri, 12 Apr 2024 16:39:55 +0800
Message-Id: <20240412084000.4864-16-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240412084000.4864-1-glin@suse.com>
References: <20240412084000.4864-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::232;
 envelope-from=glin@suse.com; helo=mail-lj1-x232.google.com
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
 patrick.colp@oracle.com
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
ZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KLS0tCiBncnViLWNvcmUvdHBtMi9t
b2R1bGUuYyB8IDI1ICsrKysrKysrKysrKysrKysrKysrLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCAy
MCBpbnNlcnRpb25zKCspLCA1IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS90
cG0yL21vZHVsZS5jIGIvZ3J1Yi1jb3JlL3RwbTIvbW9kdWxlLmMKaW5kZXggMGVkOGYyNjgyLi5i
NGQ1ODhiMGMgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS90cG0yL21vZHVsZS5jCisrKyBiL2dydWIt
Y29yZS90cG0yL21vZHVsZS5jCkBAIC0xMDIyLDEyICsxMDIyLDI3IEBAIHN0YXRpYyBncnViX2Vy
cl90CiBncnViX3RwbTJfcHJvdGVjdG9yX252X3JlY292ZXIgKGNvbnN0IHN0cnVjdCBncnViX3Rw
bTJfcHJvdGVjdG9yX2NvbnRleHQgKmN0eCwKIAkJCQlncnViX3VpbnQ4X3QgKiprZXksIGdydWJf
c2l6ZV90ICprZXlfc2l6ZSkKIHsKLSAgKHZvaWQpY3R4OwotICAodm9pZClrZXk7Ci0gICh2b2lk
KWtleV9zaXplOworICBUUE1fSEFORExFIHNlYWxlZF9oYW5kbGUgPSBjdHgtPm52OworICB0cG0y
a2V5X3BvbGljeV90IHBvbGljeV9zZXEgPSBOVUxMOworICBncnViX2Vycl90IGVycjsKKworICAv
KiBDcmVhdGUgYSBiYXNpYyBwb2xpY3kgc2VxdWVuY2UgYmFzZWQgb24gdGhlIGdpdmVuIFBDUiBz
ZWxlY3Rpb24gKi8KKyAgZXJyID0gZ3J1Yl90cG0yX3Byb3RlY3Rvcl9zaW1wbGVfcG9saWN5X3Nl
cSAoY3R4LCAmcG9saWN5X3NlcSk7CisgIGlmIChlcnIgIT0gR1JVQl9FUlJfTk9ORSkKKyAgICBn
b3RvIGV4aXQ7CisKKyAgZXJyID0gZ3J1Yl90cG0yX3Byb3RlY3Rvcl91bnNlYWwgKHBvbGljeV9z
ZXEsIHNlYWxlZF9oYW5kbGUsIGtleSwga2V5X3NpemUpOworCisgIC8qIFBvcCBlcnJvciBtZXNz
YWdlcyBvbiBzdWNjZXNzICovCisgIGlmIChlcnIgPT0gR1JVQl9FUlJfTk9ORSkKKyAgICB3aGls
ZSAoZ3J1Yl9lcnJvcl9wb3AgKCkpOworCitleGl0OgorICBUUE0yX0ZsdXNoQ29udGV4dCAoc2Vh
bGVkX2hhbmRsZSk7CiAKLSAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX05PVF9JTVBMRU1F
TlRFRF9ZRVQsCi0JCSAgICAgTl8oIk5WIEluZGV4IG1vZGUgaXMgbm90IGltcGxlbWVudGVkIHll
dCIpKTsKKyAgZ3J1Yl90cG0ya2V5X2ZyZWVfcG9saWN5X3NlcSAocG9saWN5X3NlcSk7CisKKyAg
cmV0dXJuIGVycjsKIH0KIAogc3RhdGljIGdydWJfZXJyX3QKLS0gCjIuMzUuMwoKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCg==
