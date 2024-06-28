Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8DD7DC3064D
	for <grub-devel@archiver.kernel.org>; Fri, 28 Jun 2024 08:20:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sN6qJ-0005LB-52; Fri, 28 Jun 2024 04:20:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sN6q9-00057g-LV
 for grub-devel@gnu.org; Fri, 28 Jun 2024 04:20:17 -0400
Received: from mail-lj1-x22a.google.com ([2a00:1450:4864:20::22a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sN6q4-0000Xi-WA
 for grub-devel@gnu.org; Fri, 28 Jun 2024 04:20:14 -0400
Received: by mail-lj1-x22a.google.com with SMTP id
 38308e7fff4ca-2ec5779b423so2937691fa.0
 for <grub-devel@gnu.org>; Fri, 28 Jun 2024 01:20:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1719562811; x=1720167611; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=9EWGAOETQdNLaWWV6Nb8AeJ6GkGPEL0uKm0QaSNqwcI=;
 b=bivkiAlMDszuxGrZf9Bys/feY/FI7+lS7N/vVa6eju0SGyCP+xu4OJTW+aA5aa4M/o
 2Dhk6DOjQV+4ij80CiQLgDW89lrMGE58IWboHZ56sn2joSeJJCC2whv+tVu+Qmm9D1yt
 7QTlc09XU6Uod1m6c+V6crOp54CrmoctOl9m19+il7k2UMINrLQdgVfmKSNRj+SDThQ7
 e8VLUe9wS7RZVo5FgRM+9yI9tw5MpfpXzV/PDoiCEhso8YWyO8s+ud5+lqGiK/3PIvrQ
 /98s3otO2F8jVH84GzzUbp8mfUAzuJPiPCiryikXnfxWZMme6TyYUGbw/6KEg87FDnir
 pBKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1719562811; x=1720167611;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=9EWGAOETQdNLaWWV6Nb8AeJ6GkGPEL0uKm0QaSNqwcI=;
 b=YObTftWKbAUV0UaURnPHRAsCPxd1oSLyZEVkWfM4syEACeulWFipfFaUjTofkMSnrg
 NNkxh7466pj3eCwFJqOno2Tb9JXKHtTeHdr5zTeQm+whYGw45A/yrLtpBPFYDNh2H4Lz
 sq251zS+GIFm2E6tnzNkBlheDWuLp0KyDEd8LjUG1Kc4dgISJFcvmz1XiObVe54hYDJ2
 nYtnJAdA4W0UlIYqDiANuJkMU8d7cYHAGVfWsdUvLbHYaxn2ozrEQCGAtPHti9zbXqJR
 +Vnhy5HS6/OSOb3QzDOmIucavIziR+rXsPKW/k0DjMQEB4Tk35jQfovobeWVnIEuZq5x
 N+vw==
X-Gm-Message-State: AOJu0YzLaPJsq1ibWlrj0iz5HLtcddlkEoO1ZJCAko2DqIqqST0m329R
 ZtQQbFLS84ca7Rte5M9CGadRqfqTqA7NH2Ff7qQL+xIskyjFIco2snWYU1CdjIozfW3YPt1BHoy
 8
X-Google-Smtp-Source: AGHT+IH2WgKxCYLGgUor+tQFccAoAg7ylP6fwNt83/ljfaR6fCG3jKZH92YISfJN8Yiqf9G2QxLqzw==
X-Received: by 2002:a2e:9b09:0:b0:2ec:1890:5e8 with SMTP id
 38308e7fff4ca-2ec5938a542mr112735461fa.52.1719562811142; 
 Fri, 28 Jun 2024 01:20:11 -0700 (PDT)
Received: from localhost (111-240-133-1.dynamic-ip.hinet.net. [111.240.133.1])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-72c6d41655fsm843361a12.92.2024.06.28.01.20.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 28 Jun 2024 01:20:10 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v18 21/25] cryptodisk: Fallback to passphrase
Date: Fri, 28 Jun 2024 16:19:04 +0800
Message-Id: <20240628081908.32502-22-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240628081908.32502-1-glin@suse.com>
References: <20240628081908.32502-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::22a;
 envelope-from=glin@suse.com; helo=mail-lj1-x22a.google.com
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
 Vladimir Serbinenko <phcoder@gmail.com>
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
ZS9kaXNrL2NyeXB0b2Rpc2suYyB8IDE3ICsrKysrKysrKysrKysrKystCiAxIGZpbGUgY2hhbmdl
ZCwgMTYgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29y
ZS9kaXNrL2NyeXB0b2Rpc2suYyBiL2dydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYwppbmRleCA2
ZjczOTQ5NDIuLjFhOTk0ZDkzNSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2Rpc2svY3J5cHRvZGlz
ay5jCisrKyBiL2dydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYwpAQCAtMTE2Nyw2ICsxMTY3LDEw
IEBAIGdydWJfY3J5cHRvZGlza19zY2FuX2RldmljZV9yZWFsIChjb25zdCBjaGFyICpuYW1lLAog
CSAgcmV0ID0gY3ItPnJlY292ZXJfa2V5IChzb3VyY2UsIGRldiwgY2FyZ3MpOwogCSAgaWYgKHJl
dCAhPSBHUlVCX0VSUl9OT05FKQogCSAgICB7CisJICAgICAgLyogUmVzZXQga2V5IGRhdGEgdG8g
dHJpZ2dlciB0aGUgcGFzc3BocmFzZSBwcm9tcHQgbGF0ZXIgKi8KKwkgICAgICBjYXJncy0+a2V5
X2RhdGEgPSBOVUxMOworCSAgICAgIGNhcmdzLT5rZXlfbGVuID0gMDsKKwogCSAgICAgIHBhcnQg
PSBncnViX3BhcnRpdGlvbl9nZXRfbmFtZSAoc291cmNlLT5wYXJ0aXRpb24pOwogCSAgICAgIGdy
dWJfZHByaW50ZiAoImNyeXB0b2Rpc2siLAogCQkJICAgICJyZWNvdmVyZWQgYSBrZXkgZnJvbSBr
ZXkgcHJvdGVjdG9yICVzIGJ1dCBpdCAiCkBAIC0xMTkyLDcgKzExOTYsNiBAQCBncnViX2NyeXB0
b2Rpc2tfc2Nhbl9kZXZpY2VfcmVhbCAoY29uc3QgY2hhciAqbmFtZSwKIAkJICBzb3VyY2UtPm5h
bWUsIHNvdXJjZS0+cGFydGl0aW9uICE9IE5VTEwgPyAiLCIgOiAiIiwKIAkJICBwYXJ0ICE9IE5V
TEwgPyBwYXJ0IDogTl8oIlVOS05PV04iKSwgZGV2LT51dWlkKTsKICAgICAgIGdydWJfZnJlZSAo
cGFydCk7Ci0gICAgICBnb3RvIGVycm9yOwogICAgIH0KIAogICBpZiAoY2FyZ3MtPmtleV9sZW4p
CkBAIC0xMjA3LDYgKzEyMTAsMTggQEAgZ3J1Yl9jcnlwdG9kaXNrX3NjYW5fZGV2aWNlX3JlYWwg
KGNvbnN0IGNoYXIgKm5hbWUsCiAgICAgICB1bnNpZ25lZCBsb25nIHRyaWVzID0gMzsKICAgICAg
IGNvbnN0IGNoYXIgKnRyaWVzX2VudjsKIAorICAgICAgLyoKKyAgICAgICAqIFByaW50IHRoZSBl
cnJvciBmcm9tIGtleSBwcm90ZWN0b3JzIGFuZCBjbGVhciBncnViX2Vycm5vLgorICAgICAgICog
U2luY2UgJy0tcHJvdGVjdG9yJyBkb2Vzbid0IG5vdCBjb2V4aXN0IHdpdGggJy0tcGFzc3dvcmQn
IGFuZAorICAgICAgICogJy0ta2V5LWZpbGUnLCBvbmx5ICJjYXJncy0+a2V5X2xlbiA9PSAwIiBp
cyBleHBlY3RlZCBpZiBhbGwKKyAgICAgICAqIGtleSBwcm90ZWN0b3JzIGZhaWwuCisgICAgICAg
Ki8KKyAgICAgIGlmIChncnViX2Vycm5vKQorCXsKKwkgIGdydWJfcHJpbnRfZXJyb3IgKCk7CisJ
ICBncnViX2Vycm5vID0gR1JVQl9FUlJfTk9ORTsKKwl9CisKICAgICAgIGFza3Bhc3MgPSAxOwog
ICAgICAgY2FyZ3MtPmtleV9kYXRhID0gZ3J1Yl9tYWxsb2MgKEdSVUJfQ1JZUFRPRElTS19NQVhf
UEFTU1BIUkFTRSk7CiAgICAgICBpZiAoY2FyZ3MtPmtleV9kYXRhID09IE5VTEwpCi0tIAoyLjM1
LjMKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnVi
LWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUu
b3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
