Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9E298CCD19A
	for <grub-devel@archiver.kernel.org>; Fri, 17 Oct 2025 09:04:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v9gM0-0005bs-Qk; Fri, 17 Oct 2025 05:02:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v9gLu-0005Zt-Ed
 for grub-devel@gnu.org; Fri, 17 Oct 2025 05:02:22 -0400
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v9gLk-0007ag-82
 for grub-devel@gnu.org; Fri, 17 Oct 2025 05:02:21 -0400
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-3f0ae439b56so1207129f8f.3
 for <grub-devel@gnu.org>; Fri, 17 Oct 2025 02:02:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1760691727; x=1761296527; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=60shGLQlHlaWEhkMtixdhghRzcUVbvzv1ynxAjCzQHk=;
 b=T19c2qwGiFndIX1HQzEEbIE37gz4e32TTo+Lba8ycjphJNegj1g4TS4cl9vZLERqo0
 VlpOYTDrYc/Z4gxAmlOtwctnkVgrNjTLvleNF5XJKn8xyZbC1HaG5tc6+EQXg+580KTb
 qQyhUuHFh0T7z/2NwNnbKsJZGgaYD3P1uEhR2h5twbeTnUJxOjqOp/y30bc+ycL8GxF8
 gZRaix6975bnsMPcJYSQUTSZi5+XBV7vbw8IKld68+v/3k4K/4yBi9zdhRuIA+3GINmS
 KnAfaT60rb9gnOphwu2ZAkhpxZKvZ14MpN/2lnthhXaaBYA2zKpSGt58qkPi3v6+NLBU
 l0ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760691727; x=1761296527;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=60shGLQlHlaWEhkMtixdhghRzcUVbvzv1ynxAjCzQHk=;
 b=ZWFeTYsX1McEY4NrguvilzX7RuMyl+a8NjabZqB/8TUha1zagA7VPyJ4OMNgFj7OiD
 hizhl6Za0PsjedLIfBcVKvcvQliPCca36R7hFTgLO3EcY9a7o5KUnUYNje1yebzngWq/
 aovMTBnNOyveAcAVP8ono04pd9rOW7y0P7HP3liHwpSaOLMcq9kkrTk3+KQrnuuYNTaW
 kKGsH9PIG2lQA2HU8ck8B7/uuUUoXYUn/Tkc0rUb66aRjSB92upSSUWgA4o0812A3YK6
 nBT02IFfMnVWNnxrRiv/6PGA476nlX+FsTV7H0+f0AOh+hDkszYPtmPUyxFphLnMdmzz
 /Zog==
X-Gm-Message-State: AOJu0YyalTHfWAgnzfN2UUuoRTb/c/jlxNlvEFfAAcVZlKk7OHOgpZap
 BXF6jzcvtwPT6mL0C0OzWPwTMSwHsYubyEKoNrcdrQPZuMXhhj5za1241v3G4/T14M1Mq5Z/EtU
 OS0sy
X-Gm-Gg: ASbGncvOPVS+aQYNeox0iNpOiGUkigxonPBe9p6gAZYT+6zA6f4UDEZwSpE8fofEcZn
 +pE9YAnP8LQKS8NdPnYYw7ah490RYz/YkNQAsqhaqQx6n8mia3Hu4YxdRInqGM4Qtc1gvWeDWQa
 092VcqoPSoOPKPr6i9grVcmnChM4PHID85CaQPTYQjliWKHMIAkRxwR8uNbWX2DTx9V9rdLnKjl
 FoqIOLfLxUZuSdgdMsSFoIFkZiCbFgqR41l7K8l+GVJj1wsS5cEC57CEP/hNcE8xc3sySTdHRFw
 HgXorkEcBUiIJpGt+mE1FZ41goxICutWETZFaayNgMGCv5SIwpNz/D+6OC/PR1f9itQO96HgJ3+
 WquXveS3F6QZ73SoAPNUvcy5B2KioxJ1zkI3F++sU84zF27rp53c+ste5mbo9gx7twWsfa+N1ze
 KEFGo5iS38Rx2oHqtAP5qlg+wynvx3k9w4K/HwYlALOz1WJI8Unoe/Z7ge7CVB2+D0122f+o5Ah
 RD75wA=
X-Google-Smtp-Source: AGHT+IHWhKhaxCys+nz0pfhLVde+NecQm3gBIIup5QEo+FHDjILxhZORPpxGMhB/0V5HZpPtRJtGww==
X-Received: by 2002:a05:6000:2307:b0:425:76a7:c910 with SMTP id
 ffacd0b85a97d-42704da2bc7mr1637603f8f.49.1760691727298; 
 Fri, 17 Oct 2025 02:02:07 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-7147-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:7147:7e57:58ff:fec7:948b])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-33bd7b52c28sm2169111a91.22.2025.10.17.02.02.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 17 Oct 2025 02:02:06 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v6 07/12] util/grub-editenv: wire list_variables to optional
 fs_envblk
Date: Fri, 17 Oct 2025 17:01:38 +0800
Message-ID: <20251017090143.326215-8-mchang@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251017090143.326215-1-mchang@suse.com>
References: <20251017090143.326215-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::432;
 envelope-from=mchang@suse.com; helo=mail-wr1-x432.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBwYXRjaCB1cGRhdGVzIGxpc3RfdmFyaWFibGVzKCkgc28gdGhhdCBpdCBhbHNvIHByaW50
cyBlbnRyaWVzIGZyb20KdGhlIGV4dGVybmFsIGVudmlyb25tZW50IGJsb2NrIHdoZW4gb25lIGlz
IHByZXNlbnQuIFRoZSBmdW5jdGlvbiBmaXJzdApsaXN0cyBhbGwgdmFyaWFibGVzIGZyb20gdGhl
IGZpbGUgYmFzZWQgZW52YmxrLCB0aGVuIGl0ZXJhdGVzIG92ZXIgdGhlCmV4dGVybmFsIGVudmJs
ayBhbmQgcHJpbnRzIHRob3NlIGFzIHdlbGwuCgpUaGUgb3V0cHV0IGZvcm1hdCByZW1haW5zIHRo
ZSBzYW1lIGFzIGJlZm9yZS4gVGhlIGNoYW5nZSBtYWtlcyBpdApwb3NzaWJsZSB0byBpbnNwZWN0
IHZhcmlhYmxlcyByZWdhcmRsZXNzIG9mIHdoZXRoZXIgdGhleSBhcmUgc3RvcmVkIGluCnRoZSBm
aWxlIGVudmJsayBvciBpbiB0aGUgcmVzZXJ2ZWQgYmxvY2suCgpTaWduZWQtb2ZmLWJ5OiBNaWNo
YWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+ClJldmlld2VkLWJ5OiBOZWFsIEdvbXBhIDxuZ29t
cGExM0BnbWFpbC5jb20+ClJldmlld2VkLWJ5OiBBdm5pc2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4
LmlibS5jb20+ClJldmlld2VkLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4
LmlibS5jb20+ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUu
Y29tPgotLS0KIHV0aWwvZ3J1Yi1lZGl0ZW52LmMgfCA3ICsrKysrKysKIDEgZmlsZSBjaGFuZ2Vk
LCA3IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS91dGlsL2dydWItZWRpdGVudi5jIGIvdXRp
bC9ncnViLWVkaXRlbnYuYwppbmRleCA3ZjM5ZmYxMjAuLmY4ZmEyOTRkOCAxMDA2NDQKLS0tIGEv
dXRpbC9ncnViLWVkaXRlbnYuYworKysgYi91dGlsL2dydWItZWRpdGVudi5jCkBAIC0zNTUsMTAg
KzM1NSwxNyBAQCBzdGF0aWMgdm9pZAogbGlzdF92YXJpYWJsZXMgKGNvbnN0IGNoYXIgKm5hbWUp
CiB7CiAgIGdydWJfZW52YmxrX3QgZW52YmxrOworICBncnViX2VudmJsa190IGVudmJsa19vbl9i
bG9jayA9IE5VTEw7CiAKICAgZW52YmxrID0gb3Blbl9lbnZibGtfZmlsZSAobmFtZSk7CisgIGdy
dWJfZW52YmxrX2l0ZXJhdGUgKGVudmJsaywgJmVudmJsa19vbl9ibG9jaywgcmVhZF9lbnZfYmxv
Y2tfdmFyKTsKICAgZ3J1Yl9lbnZibGtfaXRlcmF0ZSAoZW52YmxrLCBOVUxMLCBwcmludF92YXIp
OwogICBncnViX2VudmJsa19jbG9zZSAoZW52YmxrKTsKKyAgaWYgKGVudmJsa19vbl9ibG9jayAh
PSBOVUxMKQorICAgIHsKKyAgICAgIGdydWJfZW52YmxrX2l0ZXJhdGUgKGVudmJsa19vbl9ibG9j
aywgTlVMTCwgcHJpbnRfdmFyKTsKKyAgICAgIGdydWJfZW52YmxrX2Nsb3NlIChlbnZibGtfb25f
YmxvY2spOworICAgIH0KIH0KIAogc3RhdGljIHZvaWQKLS0gCjIuNTEuMAoKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
