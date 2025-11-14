Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B8733CD98D1
	for <grub-devel@archiver.kernel.org>; Fri, 14 Nov 2025 01:09:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vJiJ6-0002cP-1D; Thu, 13 Nov 2025 20:08:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vJiIs-0002PN-D9
 for grub-devel@gnu.org; Thu, 13 Nov 2025 20:08:44 -0500
Received: from mail-io1-xd2c.google.com ([2607:f8b0:4864:20::d2c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vJiIo-0007Ix-Dr
 for grub-devel@gnu.org; Thu, 13 Nov 2025 20:08:40 -0500
Received: by mail-io1-xd2c.google.com with SMTP id
 ca18e2360f4ac-94895f6b144so67176939f.0
 for <grub-devel@gnu.org>; Thu, 13 Nov 2025 17:08:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1763082511; x=1763687311; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=JaMoFITufK00axnH0lWQZRqme6aABdPZCpaqMGs64fo=;
 b=nmoUEZwCol75Q0TzEoF085LbLrvXUbPitN3ohPldr2cXQYWEBoSMEfTInSPOqELz/M
 CTFehwa2pgc3RoZD5HBSYdOq5AzVdWmmERznGPK0njlFdVBTkKUfQDsQKwq2K8fgn0rt
 LwQJmh6dOtJKDzwwMqqg2DnBlA4EwMB5VBkUiKlO+gNPasHYzvEJQ9/oZn8X2bjO6Z0N
 okAzRKvw+IgjTZBwzX0KVMsmZ2dlfKbFbxPVq8prjtkQbOx+sQYNkC9ztaePIkc3ckdp
 yrrIw4pEK4J5zZUp7y1ZmuNhyX/C6KcvOYjFM22sGokLfVdBiXs+L1F3vbHszzUaYbyD
 WdVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763082511; x=1763687311;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=JaMoFITufK00axnH0lWQZRqme6aABdPZCpaqMGs64fo=;
 b=gmqho7pZLGsiZlnbAy+KjxdKb0CEG8uXzckcGn4B6JHTRj2BjXB8ATCyTsp5mYvTK2
 vsayRdArMgKamrBcaUJUA6gemg+zCxqf/bohC8HJOvmxFrMsDk67l2HJStDhfh+0srUq
 Qyn1tyQQu/2UXJD8t+p6KzxJtFnPosaOJcPjp6tSvJrMY4u+9ZI+AVOZs42IWRQkYmtf
 7y3qYnrz/MHLxfdFdHJfI3UnjFlJdcnlxBsgqAuxX3fml6x1Sa2tPvPrFy7Jl/5iQSeX
 3rETlluJOf8B7VnftT8M7BBaPIBs7/P1tuLX+tVICJO1O0IkotmnAq2XTS31owgRg1iu
 ukMA==
X-Gm-Message-State: AOJu0Yx5rR5k61zjzz1upf7eShX1Eddfm8sp8u0tWn41UhuQeHgDMrDL
 jJlCughAxdVnuKTA4hLNSly0Rp0BAZJx8U0EceJFr1oSYAbvU9xvDWKL/jbdh8pp
X-Gm-Gg: ASbGncvmEprGizB497t0oSyixMYib/w2Zxc2DjGwkeP2WdNz5ZX35JsQrIRq5jOhY1U
 UAm/rs1Zg//yMH1tBOkAgDy/RZmtWZiDE907yN2GlKIQCJpyTGm9gU7wjkts761n5wm/a9C/dbN
 QkL/chECw0bKuBpfNa7ffaArGZ0P1f+ikTd7RgeoMkPaNYrsFV3LZY/grLPJsF24Ks/hkxw4tG1
 EpxQkUI5R9xUss4lncc4vP7PZIYrazWBhWn84MeqHB46Zy/uImoagCm/icjA0t8RZNMAhbjWlxd
 WZfl3NGIVRbqEew9rcfUCroOq8HJ/YPOuYG2c3glRDk8hWtBiqXW/2BNTLQ4c+LICde9MdrJczi
 AhER8Qz72k6aQVgfLCnEfAXcaV2XFVxRO5fpKLha/vWiMiFmu6GIMNPucGzW1yPjyIZOVKTsbPZ
 IBxEvPQoOa1l6rWo73ySFYKGMcVVfxPGRowKNRxTSgBekX6mpGYTlVWIYTh1gVZw==
X-Google-Smtp-Source: AGHT+IEI2ZcKYmYd05wzNyNWVjGQoMDz9QH/J7Famq8CqwK4DZBYEEYadPyHlpIgyQITeRXkPQxEFg==
X-Received: by 2002:a05:6638:c1e7:b0:5ab:77fa:f19a with SMTP id
 8926c6da1cb9f-5b7c9c8c19fmr107952173.8.1763082511460; 
 Thu, 13 Nov 2025 17:08:31 -0800 (PST)
Received: from hp-eb845-g8.home.local
 (204-144-198-199.cgn.imoncommunications.net. [204.144.198.199])
 by smtp.gmail.com with ESMTPSA id
 8926c6da1cb9f-5b7bd364f83sm1302535173.64.2025.11.13.17.08.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 13 Nov 2025 17:08:31 -0800 (PST)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, lsandova@redhat.com, development@efficientek.com,
 Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v6 2/3] tests: Avoid Test Failure in erofs for label length
Date: Thu, 13 Nov 2025 19:08:05 -0600
Message-ID: <20251114010808.105002-3-adhamilt@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20251114010808.105002-1-adhamilt@gmail.com>
References: <20251114010808.105002-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::d2c;
 envelope-from=adhamilt@gmail.com; helo=mail-io1-xd2c.google.com
X-Spam_score_int: 12
X-Spam_score: 1.2
X-Spam_bar: +
X-Spam_report: (1.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

UmVjZW50bHksIG1rZnMuZXJvZnMgYmVnYW4gdG8gZW5mb3JjZSB0aGF0IHRoZSBmaWxlIHN5c3Rl
bQpsYWJlbCBpcyAxNSBjaGFyYWN0ZXJzIG9yIGxlc3MgKGV4bHVkaW5nIE5VTEwgdGVybWluYXRv
cikuClRoaXMgY2F1c2VzIHRoZSBjdXJyZW50IGVyb2ZzIHRlc3QgaW4gR1JVQiB0byBmYWlsLiBS
ZWR1Y2UKdGhlIHRlc3QgbGFiZWwgdXNlZCB0byBmaXQgaW4gdGhpcyBsaW1pdCBhbGxvd2luZyB0
aGUgdGVzdAp0byB3b3JrIGFzIGV4cGVjdGVkLgoKU2lnbmVkLW9mZi1ieTogQW5kcmV3IEhhbWls
dG9uIDxhZGhhbWlsdEBnbWFpbC5jb20+ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmll
bC5raXBlckBvcmFjbGUuY29tPgotLS0KIHRlc3RzL3V0aWwvZ3J1Yi1mcy10ZXN0ZXIuaW4gfCA3
ICsrKysrLS0KIDEgZmlsZSBjaGFuZ2VkLCA1IGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0p
CgpkaWZmIC0tZ2l0IGEvdGVzdHMvdXRpbC9ncnViLWZzLXRlc3Rlci5pbiBiL3Rlc3RzL3V0aWwv
Z3J1Yi1mcy10ZXN0ZXIuaW4KaW5kZXggMjMwMmMyYWIxLi41NGFkZDNiNzMgMTAwNjQ0Ci0tLSBh
L3Rlc3RzL3V0aWwvZ3J1Yi1mcy10ZXN0ZXIuaW4KKysrIGIvdGVzdHMvdXRpbC9ncnViLWZzLXRl
c3Rlci5pbgpAQCAtMzg2LDkgKzM4NiwxMiBAQCBmb3IgTE9HU0VDU0laRSBpbiAkKHJhbmdlICIk
TUlOTE9HU0VDU0laRSIgIiRNQVhMT0dTRUNTSVpFIiAxKTsgZG8KIAkJICAgIEZTTEFCRUw9Imc7
L1/DqeSPjOSQk+SPleSOm+SOvuSPtNC60LjRgiB1IgogCQkgICAgI0ZTTEFCRUw9Imc7L1/DqfCv
ppvwr6ad8J+YgdC60LjRgiB1IgogCQkgICAgOzsKLQkJIyBGUyBMSU1JVEFUSU9OOiByZWlzZXJm
cywgZXh0TiwgamZzIGFuZCBlcm9mcyBsYWJlbCBpcyBhdCBtb3N0IDE2IFVURi04IGNoYXJhY3Rl
cnMKLQkJeCJyZWlzZXJmc19vbGQiIHwgeCJyZWlzZXJmcyIgfCB4ImV4dCIqIHwgeCJsdm0iKiB8
IHgibHVrcyIqIHwgeCJtZHJhaWQiKiB8IHgiamZzIiB8IHgiamZzX2Nhc2VpbnMiIHwgeCJlcm9m
c18iKikKKwkJIyBGUyBMSU1JVEFUSU9OOiByZWlzZXJmcywgZXh0TiwgYW5kIGpmcyBsYWJlbCBp
cyBhdCBtb3N0IDE2IFVURi04IGNoYXJhY3RlcnMKKwkJeCJyZWlzZXJmc19vbGQiIHwgeCJyZWlz
ZXJmcyIgfCB4ImV4dCIqIHwgeCJsdm0iKiB8IHgibHVrcyIqIHwgeCJtZHJhaWQiKiB8IHgiamZz
IiB8IHgiamZzX2Nhc2VpbnMiKQogCQkgICAgRlNMQUJFTD0iZzsvw6nRgiDwr6ab8J+YgSI7Owor
CQkjIEZTIExJTUlUQVRJT046IGVyb2ZzIGxhYmVsIGlzIGF0IG1vc3QgMTUgVVRGLTggY2hhcmFj
dGVycworCQl4ImVyb2ZzXyIqKQorCQkgICAgRlNMQUJFTD0iZzsvw6kg8K+mm/CfmIEiOzsKIAkJ
IyBGUyBMSU1JVEFUSU9OOiBObyB1bmRlcnNjb3JlLCBzcGFjZSwgc2VtaWNvbG9uLCBzbGFzaCBv
ciBpbnRlcm5hdGlvbmFsIGNoYXJhY3RlcnMgaW4gVUZTKiBpbiBsYWJlbC4gTGltaXRlZCB0byAz
MiBVVEYtOCBjaGFyYWN0ZXJzCiAJCXgidWZzMSIgfCB4InVmczFfc3VuIiB8IHgidWZzMiIpCiAJ
CSAgICBGU0xBQkVMPSJncnVidGVzdCIiaWV1cnJ1Y25lbnJlZWl1cnVldXJld2YiOzsKLS0gCjIu
NDMuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
