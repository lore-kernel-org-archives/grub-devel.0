Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 83849CCFA13
	for <grub-devel@archiver.kernel.org>; Fri,  7 Nov 2025 03:42:43 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vHDMR-0001Am-KJ; Thu, 06 Nov 2025 22:42:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vHDMM-00019x-Ur
 for grub-devel@gnu.org; Thu, 06 Nov 2025 22:41:59 -0500
Received: from mail-qk1-x733.google.com ([2607:f8b0:4864:20::733])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vHDML-0007Jb-GY
 for grub-devel@gnu.org; Thu, 06 Nov 2025 22:41:58 -0500
Received: by mail-qk1-x733.google.com with SMTP id
 af79cd13be357-8b21fa7b91bso34066985a.1
 for <grub-devel@gnu.org>; Thu, 06 Nov 2025 19:41:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1762486908; x=1763091708; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=JaMoFITufK00axnH0lWQZRqme6aABdPZCpaqMGs64fo=;
 b=X+5LDOvsq/2ZYI3tJq2aq4ChkSmEwwkwCd4dYeBUslUeNPH662YJ6eM9Reaak6Zcdw
 r7jFHhO/VaVAQOTf/XiwRnbo8dXyeB4Fn2Mhkx+he7INi9PqT9aUOLiBTHhaVl1Crqmc
 pEgXDRgAvOGWba/uwaEl+7qc6DuoQiCRyvemhYoKwoG6hnRKSZh6v7YAyoalH5/O7jTh
 YEq5cnvgy8tPxCf/L5nlDyuscuwiQ4yQus7VPJfr7fa34K3TahVXPCa07Xj+g5reWnxP
 gz7DgHIVaJkUG2ZbWpKEKX++H7U5bOQJ8LZgTMRO9iq5UYE4vnwukuLKMg3OMoVlBuiC
 DIhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762486908; x=1763091708;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=JaMoFITufK00axnH0lWQZRqme6aABdPZCpaqMGs64fo=;
 b=tEStc4AxxF60TuSsoAObwY5FpUfpLxA0t4xiE7+kLtCFhOlmq7zr9sq5Ve12BSu6Mb
 w7qcpOBfMV6mGXGbG0nwlTx0LWzfaBEH2MVYHnI4+j0M5AwmJYcRg8xrcfvbu6q/tvU0
 TGF7h21aUF4OTjEL0XklzsLQCyt55XaPPYLpyEtdJjKvKxB3EjbZjn3wzAp+3SXyk9GG
 TUVtCLVK2C8acNhAXKNwwk8bUc5arr2sswbcs6tS4asUY2R1FyqsYd+jdXLlQCkEmOki
 byvgtXFW8aC04Birn8SV6gA3cYHKFcXW0BwUFmjwsj9SlLqdgg9eujNtO7KEaLqPQ6Ox
 SQTw==
X-Gm-Message-State: AOJu0YyJ3I3MCAwXliHTNUxhj7SbASsDrC/V2W4C5N626oAsKu63Pbem
 /g9Njtw71SwOgyEBz6ZRHOu/P8UgfFC8Ypa8+4/hP9Y62Ss06KQ/rTsKIFmx3VxY
X-Gm-Gg: ASbGncuI1JH9X1KQzzmPCfwakQ0ebEzdWafTfkENMVgSpzNCmRuys0izQNLk8lElcAS
 YqM+lhQF2411vo91EYf/Eruzu/SgbEQRDYAGxt5lz/UNAajydICAyj+eHyRXbJ2BClRXTFRTVu1
 dBwt9YS2PeUZX3jYxf/gKknyOuU/+HRgFl9R56/pGr6ld7HjSFMQ3HbGL6FGsLW8YutAzRYwNMP
 v9aEusQ/+GOFbGYn+3LgXfu1bnGKJns5VILbVQuJPaa9IMGBagOZFzgGBevexKmQXChaDFcex+j
 GlQwv5HO09ENVygeU5X09vHkdBbc5Pg8xbmhX8MiEULSjEACOPUhKEAB8+SvRs9uXeD87nmVYGv
 SdCjsGenQITqOiTzDjt0gRJzs3WbC381U+91XsdXTS/lTL4JLTSFHx73WBvcmM5WeXPdbH4XiKz
 H2t0/YR/SWqEEv1MH0THVhLs+Se+nMno+6HkM+Bzb2XrZEAN80cPpaLP5hvjki24hWA/8=
X-Google-Smtp-Source: AGHT+IHg3oq5u9pIvijzmonldeq3BsXqaFCBz+Tr87B/hzOBaWKH4noxol5AaLcljcf/VqZStERn7w==
X-Received: by 2002:a05:620a:4054:b0:8b2:35d2:98b9 with SMTP id
 af79cd13be357-8b245366cffmr242180085a.86.1762486908519; 
 Thu, 06 Nov 2025 19:41:48 -0800 (PST)
Received: from hp-eb845-g8.home.local
 (204-144-198-4.cgn.imoncommunications.net. [204.144.198.4])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-8b2358224d2sm329270885a.49.2025.11.06.19.41.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 06 Nov 2025 19:41:48 -0800 (PST)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, lsandova@redhat.com,
 Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v5 2/3] tests: Avoid Test Failure in erofs for label length
Date: Thu,  6 Nov 2025 21:41:38 -0600
Message-ID: <20251107034141.578535-3-adhamilt@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20251107034141.578535-1-adhamilt@gmail.com>
References: <20251107034141.578535-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::733;
 envelope-from=adhamilt@gmail.com; helo=mail-qk1-x733.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
