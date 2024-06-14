Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2C778C27C77
	for <grub-devel@archiver.kernel.org>; Fri, 14 Jun 2024 06:48:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sI0i4-0005jP-1T; Fri, 14 Jun 2024 02:46:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sI0i2-0005iC-7C
 for grub-devel@gnu.org; Fri, 14 Jun 2024 02:46:50 -0400
Received: from mail-lj1-x234.google.com ([2a00:1450:4864:20::234])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sI0hy-0006qG-Av
 for grub-devel@gnu.org; Fri, 14 Jun 2024 02:46:49 -0400
Received: by mail-lj1-x234.google.com with SMTP id
 38308e7fff4ca-2ec0f3b9cfeso7200311fa.0
 for <grub-devel@gnu.org>; Thu, 13 Jun 2024 23:46:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1718347605; x=1718952405; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=UWhjVYr4KhDV2FkF9ra6SwwPZAw/xJKWK1rhNme87qI=;
 b=SVz2Y3UnnfmdvtjdbAkG97EXmUB7+s7wsBJlWZg4yeJmI/E6UyxvX6UzTpN1ZTdjm/
 NX04B6d1XKSp+lHFx7ziR1XwktBQ9eqCW4Fl3AH9rAdygwmcA5rwhZzy/sDapdUjHOE+
 zzgC2O9ZNskMJCFUBnn9CpBxwJ/E5RPnU6nxL1sXTxu3mEL3yz+BHi2cpnXI+ufqwQeN
 nX3LoAiAohK1aTiqrlfJ7S1m4t3YQsppkHZyBE83kiGNaArqYwHPZ+5diQaihtebe4kN
 Q4tksNa+cZI0jTdrR2kGQRnSW4j4bebK6PtPeT602lH5EVhousl+J611iPUFBPuwjWIk
 xaBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1718347605; x=1718952405;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=UWhjVYr4KhDV2FkF9ra6SwwPZAw/xJKWK1rhNme87qI=;
 b=cE4LYX0thxDPMXQ3i05oXE/erPzNYqliQ9GVE19QK/BfMlg2fep4/bDPwr7P7fpJs6
 xSexW9xH7PTQc1sSHIWYtb9mFPh6HvITJg9E89nPIKuoDBhOhRndjDrpwdyhIjWtIHGF
 +J9TxvKuLBWOnR5FtBXOTM8BfEakXrZgHXodt1h68Kd97rHVOSQWilRqEZfz0pszjQCG
 ZMdYiqToO6LCs1/mXnOZfu3H5Q9CON+2isXrKaYT+e+HdRyHxD5bFCh+yZ+7nj3FEmsG
 yR9W+ZiPGGz3W4ePTqRDhez+2Nl3TpfYB4XURGKsobK/7rqZ8OlmVfTSi+hNMzm9SD3w
 wPUQ==
X-Gm-Message-State: AOJu0Yzjks49JthAvWaE2CBy+uqhPNBohxULZnfNoE/YC1Drcy02WhC9
 R+g45h24Pn8gso/gUWObBL0lxwhAk5UTfaZxTmPV+ZlrQGXFo7wpBBM6Eym+Yw2SRdjgrq2ERAw
 /
X-Google-Smtp-Source: AGHT+IHXmpmaf6O1VyzRixuf0sCfkg6ekfg1AnFvc3+5knDCwaUak8kCDVEf2avKtT+v6mEJDEunQA==
X-Received: by 2002:a2e:a0d7:0:b0:2eb:d856:4255 with SMTP id
 38308e7fff4ca-2ec0e5ad9ffmr10563721fa.49.1718347604782; 
 Thu, 13 Jun 2024 23:46:44 -0700 (PDT)
Received: from localhost (111-240-129-196.dynamic-ip.hinet.net.
 [111.240.129.196]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-705cd079ea8sm2338248b3a.192.2024.06.13.23.46.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 13 Jun 2024 23:46:44 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v17 16/20] cryptodisk: Fallback to passphrase
Date: Fri, 14 Jun 2024 14:45:49 +0800
Message-Id: <20240614064553.21614-17-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240614064553.21614-1-glin@suse.com>
References: <20240614064553.21614-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::234;
 envelope-from=glin@suse.com; helo=mail-lj1-x234.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
ZS9kaXNrL2NyeXB0b2Rpc2suYyB8IDE3ICsrKysrKysrKysrKysrKystCiAxIGZpbGUgY2hhbmdl
ZCwgMTYgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29y
ZS9kaXNrL2NyeXB0b2Rpc2suYyBiL2dydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYwppbmRleCBj
ZmEzZTI4Y2UuLmZmYjQxYTVmZSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2Rpc2svY3J5cHRvZGlz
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
