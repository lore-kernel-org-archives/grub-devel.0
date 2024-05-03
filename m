Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 593F7C4345F
	for <grub-devel@archiver.kernel.org>; Fri,  3 May 2024 06:51:43 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s2mkq-0000YB-QS; Fri, 03 May 2024 02:50:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1s2mjt-00085d-QB
 for grub-devel@gnu.org; Fri, 03 May 2024 02:49:51 -0400
Received: from mail-lj1-x234.google.com ([2a00:1450:4864:20::234])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1s2mjq-00044l-C5
 for grub-devel@gnu.org; Fri, 03 May 2024 02:49:49 -0400
Received: by mail-lj1-x234.google.com with SMTP id
 38308e7fff4ca-2d8a24f8a3cso108242231fa.1
 for <grub-devel@gnu.org>; Thu, 02 May 2024 23:49:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1714718985; x=1715323785; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=JVb69SlgjIOLC9PLtllAFnQD40QtIQulRgQnLsEu1Dk=;
 b=XSWUJxJCQythkjcMACmhnnvibHDrfSLMJELO0cKUKaW8tuu5faCfolzVvy3gFPTg5L
 UD4Hdx4AtqMhfGhA3Z5NgK8pR5fok01wkXMoLxMU1MhKYZuzWxLw5J48zckex9wvyuNW
 l7Wu4wnQdlIUqi88B9MirTAeO+YbikGATF70tl5QVGoXbcd1pWXgS7v42qkPONSEpwe7
 LqW0NR/emIyJDB6BcNzMnexPoQK7rs7AnU0QbeVFZGdj5ZWN/4KxVbWvWENwqBbAYV9C
 LOOvzXGebqheJ0TNdfZHRvHsrG+EzYAkpzE2/2cjFyqSZz0qFrveRsRVxipQ88JyXr7j
 e9bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1714718985; x=1715323785;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=JVb69SlgjIOLC9PLtllAFnQD40QtIQulRgQnLsEu1Dk=;
 b=wezUMMKBZ6/5adBWFTc/MJ1tu6Hg3/0bmAQcuXM9ibHjpa6DI2TaZQwNL+Pnczhvab
 YeFzvJoSAWSRwHJtQ9YF6Jcsdx8HOxHoK5VV/QughuzH5/pCTTPwqDVM8wPOYWSpOlSu
 VWM6t41VlyMII+y46WSZR9Ww/2Fh+VFcfDBOoNJaH+gHheT5jSRvIdlFVtpZSyQLFHDN
 Le2TyxDCK47AjBbpYOR81WAnELA4lQqd1coBdVuABgvi0iduZeCxoR6cCJWoPhks9Fr6
 5VJSa3XKQRIYZLKEtPEKweH8S/MfoHyMciJaHPNoLTWvWHsM+d+7sKSvXvxv1pU6LCfM
 qhCg==
X-Gm-Message-State: AOJu0YzLT1uKkO+9oHDvV1u/JnVyRQM/NhGQW1Q5srizbA5QlEZFWRJl
 52V2D2QE9rIAVygXFhQIeoz5cy9gZqX4kmydaoQeGVZxsbIlMLOsHs04wDXLd1OTXPyxAwQ9qjH
 U
X-Google-Smtp-Source: AGHT+IF40klrdhiGmZjatac25/nHhaYkiAPbGr7Z0sT8S2VTGvb+Maa8PnSCXl/EIf9xRqs9QX81KQ==
X-Received: by 2002:a2e:9e07:0:b0:2e0:e40f:3b41 with SMTP id
 e7-20020a2e9e07000000b002e0e40f3b41mr959739ljk.0.1714718984780; 
 Thu, 02 May 2024 23:49:44 -0700 (PDT)
Received: from localhost (111-240-150-218.dynamic-ip.hinet.net.
 [111.240.150.218]) by smtp.gmail.com with ESMTPSA id
 ka7-20020a056a00938700b006ecf0ad97bbsm2458610pfb.17.2024.05.02.23.49.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 02 May 2024 23:49:44 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v14 16/20] cryptodisk: Fallback to passphrase
Date: Fri,  3 May 2024 14:48:52 +0800
Message-Id: <20240503064856.840-17-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240503064856.840-1-glin@suse.com>
References: <20240503064856.840-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::234;
 envelope-from=glin@suse.com; helo=mail-lj1-x234.google.com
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
