Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 21534EE0ADD
	for <grub-devel@archiver.kernel.org>; Mon,  9 Feb 2026 08:02:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vpMDr-0002K8-Sx; Mon, 09 Feb 2026 03:02:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1vpMDj-0002E0-SX
 for grub-devel@gnu.org; Mon, 09 Feb 2026 03:02:11 -0500
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1vpMDi-0000P0-71
 for grub-devel@gnu.org; Mon, 09 Feb 2026 03:02:11 -0500
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4807068eacbso36607115e9.2
 for <grub-devel@gnu.org>; Mon, 09 Feb 2026 00:02:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1770624128; x=1771228928; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=fNrDRGdrZKc8PKu+eAIUkK7RdRNiA3hbVyIZsFE+A2s=;
 b=bykE5Dlet87ISyuTbFcw9mLB4aoUiqzjmwukOsl0yaWVAGG4HJzF9cV1d00DAdTRye
 ShNxut+mRMFWd1vX0YTctKN6EdpJqQi6a6CRXc7t3hFsMtmi2Bh025o90EwSfOljlgsN
 LI+LFLsjoIdRRJkiZ8x0Mbdt2v9YmxXbZPdwF1d7BJIOotNsyU81JNsZoBsMOkrwMbvE
 G0ShTEEJ65woEHKh7wTedMi4A21bfOtQKn7EHiR/8Xe9DWo71FLDRk6r1FePKvnxEMWD
 yU/5vPJU5TDry+zD3ZabMUUc7qUNXDC4X1B/e9Q2Nfuk1cVZeg4beQSEZ4h4EBk+ORNu
 OY8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1770624128; x=1771228928;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=fNrDRGdrZKc8PKu+eAIUkK7RdRNiA3hbVyIZsFE+A2s=;
 b=vxHSNB8ZKvvJK2qtEixl9einCrNJVazN7TQ0wu/FuWwNyhdDrPSUTWOhYiS8EBkbZb
 kDcw5nzKkV4tRxJRrx3OkCrVISf2MmSrVkH0/MYhfp1DPanupA9nr4ZAfYeJaSYMbj7X
 /HAdVc+fWQyMYWsU2Sl1em8NsKH8oOrEzG+IdsbHfPyBkmYSyCwVEsZEWaVlmYgzLYSy
 96IKhw6ygimvJm2xVuG9hGoYlEOYqGQHenvFY3KjZ3gUKADTmAWVxnTvzlfdSFbxXRbD
 08dvfcupj/c4hCU1gJns7Y9yGsl643RV6iRhSK0/Dp1Hz1MrCMUmTMbWC94jNKQstWBZ
 HuYA==
X-Gm-Message-State: AOJu0YyU4BfeYyCmkxvMGeKW0W2Wh1jggjwwkVWhw1ySLUt4ZRxlczM4
 8o+f8/2uZfcVWGYyqh0uvTO/OXOPps8344nc5T72FU55kRpr2lMUAIzZwpGFHCSJmEF4RQ==
X-Gm-Gg: AZuq6aLDcOxA8xYxGmSZ8kO5w7U8hXXKnClO2O4BWuo69Un/Qxtl4RGtuqZsRh6R9ea
 Iwet99mk+uyMClKubw2IGyKO8F7I9tOjMZ+twfkR+qnawCBdzA3iyreG0hiucCGDbgPcZZmoSeK
 xfgkYSl3LFgdqXTjG9KYw9Ml79ShlZMdfRM6lv6xlLMXzLit1YQ8kYGdnDb8UqsVm+9vYXvcd6j
 jjKgDBC/afpM1fN2dM+mb5iBtDwCEsRl94vj+jkb5JpJk9APp17t5Daw+1OLtmE1ayp7N/twjQf
 VHrPgeyaWbjQXAwK8/RwvPsT+51PJUgO+m2e1dKXoPDWd/BYHxRLem387ismuyh03ztxNbzMq+1
 tG35tE1SO9J6n79vvF5KtaqSyUri6c5WfqA4uZ2tRYREzM15836rDipH6ZnJkdPx+yKJx43lC5P
 QH5PpKx+TMoEMSxWE2sI9R
X-Received: by 2002:a05:600c:c16d:b0:480:4a90:1b00 with SMTP id
 5b1f17b1804b1-4832021605bmr123040405e9.20.1770624127409; 
 Mon, 09 Feb 2026 00:02:07 -0800 (PST)
Received: from archlinux ([41.79.198.20]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-483179dbdcfsm391036235e9.0.2026.02.09.00.02.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 09 Feb 2026 00:02:07 -0800 (PST)
From: Khalid Ali <khaliidcaliy@gmail.com>
X-Google-Original-From: Khalid Ali <khaliidcaliy@gmail.com
To: grub-devel@gnu.org
Cc: Khalid Ali <khaliidcaliy@gmail.com>
Subject: [PATCH 0/2] Close uefi protocols after usage
Date: Mon,  9 Feb 2026 07:59:46 +0000
Message-ID: <20260209075948.1887-1-khaliidcaliy@gmail.com>
X-Mailer: git-send-email 2.52.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::336;
 envelope-from=khaliidcaliy@gmail.com; helo=mail-wm1-x336.google.com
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

RnJvbTogS2hhbGlkIEFsaSA8a2hhbGlpZGNhbGl5QGdtYWlsLmNvbT4KCkN1cnJlbnRseSwgR3J1
YiB3aGVuIGl0IG9wZW5zIGEgcHJvdG9jb2wgd2l0aCBPcGVuUHJvdG9jb2woKSBVRUZJCnNlcnZp
Y2VzIGl0IGRvZXNuJ3QgY2xvc2UgdGhvc2UgcHJvdG9jb2xzLCB0aGlzIGNhdXNlcyBpbnRlcm5h
bCBmaXJtd2FyZQpyZXNvdXJjZXMgdXNlZCBhbmQgYWxsb2NhdGVkIGJ5IE9wZW5Qcm90b3Rjb2wo
KSB0byBnZXQgbGVha2VkLiAKCkFzIHBlciBVRUZJIHNwZWMgYWZ0ZXIgT3BlblByb3RvY29sKCkg
aXMgY2FsbGVkIGFuZCBwcm90b2NvbCBpcyBmaW5pc2hlZAp3aXRoIHVzYWdlIHRoZSBjYWxsZXIg
c2hvdWxkIGNhbGwgQ2xvc2VQcm90b2NvbCAoKSB0byBmcmVlIGZpcm13YXJlCnJlc291cmNlIGFu
ZCB1cGRhdGUgZ2xvYmFsIGRhdGFiYXNlcy4KCkdydWIgY3VycmVudGx5IGhhcyBhc3N1bXB0aW9u
IHRoYXQgRXhpdEJvb3RTZXJ2aWNlICgpIHdpbGwgZnJlZQpyZXNvdXJjZXMsIGhvd2V2ZXIgaXQg
aXMgbm90IGdyYW50ZWVkIHRvIGRvIHNvLiBBbHNvLCBpZiBncnViIGZhaWxzIGl0Cm1heSBjYWxs
IEV4aXQgKCkgYm9vdCBzZXJ2aWNlcyB0byByZXR1cm4gdG8gZmlybXdhcmUsIGhvd2V2ZXIgaW4g
dGhhdApjYXNlIHRoZW4gZmlybXdhcmUgcmVzb3VyY2VzIHdpbGwgYmUgbGVha2VkLiBPbiB0aWFu
b2NvcmUgZWRrMiwgdGhpcyAKY29uc2lkZXJlZCBhIGJ1ZyBhbmQgYWxyZWFkeSB3ZXJlIHNlcnZl
cmFsIHBhdGNoZXMuCgoKVG8gcHJldmVudCB0aGF0LCBHcnViIHNob3VsZCBhbHdheXMgY2xvc2Ug
b3BlbmVkIHByb3RvY29scyBhZnRlciB0aGVyZQp1c2FnZSBpcyBmaW5pc2hlZC4KClRoaXMgcGF0
Y2ggc2V0IHJlc29sdmVzIHRoYXQgYnkgY2FsbGluZyBDbG9zZVByb3RvY29sICgpIGFsd2F5cyBh
ZnRlcgpwcm90b2NvbCBpcyB1c2VkLiBBbHNvLCBpdCBpcyBhZGRlZCB0d28gd3JhcHBlcnMgdG8g
Y2xvc2UgZGV2aWNlIHBhdGgKYW5kIGxvYWRlZCBpbWFnZSBwcm90b2NvbCB0aGUgb3Bwb3NpdGUg
b2Ygd3JhcHBlcnMgb3BlbmVkIHRoZSB0d28KcHJvdG9jb2xzLgoKUmVmZXJlbmNlcyBvZiBvcGVu
IGlzc3VlcyBhbmQgcGF0Y2hlcyBmb3IgdGlhbm9jb3JlIGVkazIgKHRoZSB1cHN0cmVhbQpyZWZl
cmVuY2Ugb2YgVUVGSSBpbXBsZW1lbnRhdGlvbik6Cklzc3VlOiBodHRwczovL2dpdGh1Yi5jb20v
dGlhbm9jb3JlL2VkazIvaXNzdWVzLzExMTEwCgpLaGFsaWQgQWxpICgyKToKICBlZmk6IEFkZCB3
cmFwcGVycyB0byBjbG9zZSBkZXZpY2UgcGF0aCBhbmQgbG9hZGVkIGltYWdlCiAgZWZpOiBBbHdh
eXMgY2xvc2UgcHJvdG9jb2xzIGFmdGVyIHVzYWdlCgogZ3J1Yi1jb3JlL2NvbW1hbmRzL2JsaS5j
ICAgICAgICAgICB8ICAxICsKIGdydWItY29yZS9jb21tYW5kcy9lZmkvbHNlZmkuYyAgICAgfCAg
MSArCiBncnViLWNvcmUvY29tbWFuZHMvZWZpL3RwbS5jICAgICAgIHwgIDUgKysrLS0KIGdydWIt
Y29yZS9kaXNrL2VmaS9lZmlkaXNrLmMgICAgICAgfCAgMyArKysKIGdydWItY29yZS9rZXJuL2Vm
aS9lZmkuYyAgICAgICAgICAgfCAxMyArKysrKysrKysrKysrCiBncnViLWNvcmUva2Vybi9lZmkv
aW5pdC5jICAgICAgICAgIHwgIDEgKwogZ3J1Yi1jb3JlL2xvYWRlci9lZmkvYXBwbGVsb2FkZXIu
YyB8ICAyICstCiBncnViLWNvcmUvbG9hZGVyL2VmaS9jaGFpbmxvYWRlci5jIHwgIDUgKysrLS0K
IGdydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMgICAgICAgfCAgMSArCiBncnViLWNvcmUvbmV0
L2RyaXZlcnMvZWZpL2VmaW5ldC5jIHwgIDYgKysrKysrCiBncnViLWNvcmUvdGVybS9lZmkvY29u
c29sZS5jICAgICAgIHwgIDIgKy0KIGdydWItY29yZS90ZXJtL2VmaS9zZXJpYWwuYyAgICAgICAg
fCAgMSArCiBncnViLWNvcmUvdmlkZW8vZWZpX2dvcC5jICAgICAgICAgIHwgIDQgKysrLQogaW5j
bHVkZS9ncnViL2VmaS9lZmkuaCAgICAgICAgICAgICB8ICAyICsrCiAxNCBmaWxlcyBjaGFuZ2Vk
LCA0MCBpbnNlcnRpb25zKCspLCA3IGRlbGV0aW9ucygtKQoKLS0gCjIuNTIuMAoKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCg==
