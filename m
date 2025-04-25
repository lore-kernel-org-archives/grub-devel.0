Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EBF20C369D1
	for <grub-devel@archiver.kernel.org>; Fri, 25 Apr 2025 12:17:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u8Hzx-0001Ym-Is; Fri, 25 Apr 2025 08:17:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1u8Hzu-0001Xl-Eq
 for grub-devel@gnu.org; Fri, 25 Apr 2025 08:17:39 -0400
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1u8Hzs-0003O6-6d
 for grub-devel@gnu.org; Fri, 25 Apr 2025 08:17:37 -0400
Received: by mail-ej1-x634.google.com with SMTP id
 a640c23a62f3a-ac2a81e41e3so385264266b.1
 for <grub-devel@gnu.org>; Fri, 25 Apr 2025 05:17:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1745583452; x=1746188252; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=ThBjsP+ErFveUWU7uM/NMA79DmE9ODPjw7LWidjwUPo=;
 b=a2FcPQSmFq7DoBwuuBU/EU9WMeDnAWasvGz8HYwRdvOkYYpfb/a/wmS2is8er4dE8D
 4MNPTJhiLTQ9a93WprjS2z7DT4gZATzzjSxn5WHGwm04288lB/VrX0RPsdgGk7EW9xwn
 6v1ARqu6b/zWIAmAGR/Z5GkahoFrILD5yLDZ+qnYgXtkBgqaBTMj2EM9OjlARTIDpXzV
 vUz999zqMvK0EWgFItIumrG1EfD6NY4u6cvOcykYJE44f/9JNtwl9ojDgXzwPK0ahYKO
 hYTktaVTY6y8WkV9R2En9pJCabSf9zrDHc98WZRzgcYF4oBT6JWYDzDOc/yc4tQDCh9h
 mGPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1745583452; x=1746188252;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=ThBjsP+ErFveUWU7uM/NMA79DmE9ODPjw7LWidjwUPo=;
 b=ZZ6NvFYzYK26lDzIqitGK8nl6QIpeJ+NF8ORZjd0Gr2ZhUEXWJ7VfqWsRQb+tQ9HRi
 cPddf/s3wdtne+Sd8KKYx17OChT6KlZOl/2oKEJApRCNpE3xlgAs+eGDMYlV3rg0oaef
 /UnYAcUjw3lpyuWOFwzhLhxKL09h/J5h7OJlXW23GUlnXtq+nT70hhmbAL+W6LU84tEG
 9noY6gN0u5ASSab2dL3J6LbC1WJeF736E20LrtE5NztvSW1rx0H/+ZcSl0HQz/aLrc+E
 B9ZRoDycw2z23NflFl7yU1Ufo6/X7vnJA4S6cDFKqGcTBc9ndp9qY5vHfuHmflE6p0J6
 pUGw==
X-Gm-Message-State: AOJu0YxxKXSrbr+EyIvHoGpVK5xqzJJd8tjh+Vu32HJuo7G9uBO5mDK1
 Q4CMW2/WpPeTn/TTblO3vkXj5fYa/mhZxTHH78g18VP1RDRy0razqV3crfRgaOeuA/RGs4tRm+N
 nPxTFIDkabpGZclLWbPO+7YmgIumhE1W2
X-Gm-Gg: ASbGncvdmv72c0Si5PQ4t1b0qvKunixQkGsum9QHQ0L+wvXZANRfpQzglKMHAYRBXq0
 F6HuysQP0PfjgsuappFW1WNtuNli4frLTxq+Ma2RmIs6FkVRzxQU7yWW6KR3CRP8h5llrgMwcW9
 I6VEGgehzknHiehPqn9tkv
X-Google-Smtp-Source: AGHT+IGA81hEjuMci1X0E5+ewhtAjSYWzUukRgX1rXED87hSXulzg0FCWQxo7EOtb2uYPNpbiylwGbDjLkh0RXIYSxg=
X-Received: by 2002:a17:906:db08:b0:aca:d4af:39ed with SMTP id
 a640c23a62f3a-ace71038a9fmr206201866b.4.1745583451796; Fri, 25 Apr 2025
 05:17:31 -0700 (PDT)
MIME-Version: 1.0
From: khaliid caliy <khaliidcaliy@gmail.com>
Date: Fri, 25 Apr 2025 15:17:20 +0300
X-Gm-Features: ATxdqUH35vqkQFfVZ72CBCc21UG5to1R8eCZ98eHy5xfe4lu07qiQZadhg68KGA
Message-ID: <CADnyKV99HhPTb-6OEa07pU4ogJ=smOAmfcOskBt2SOULtEeZBA@mail.gmail.com>
Subject: [PATCH 0/1] loader/efi/chainloader: Enhance error message of
 chainloader command
To: grub-devel@gnu.org
Received-SPF: pass client-ip=2a00:1450:4864:20::634;
 envelope-from=khaliidcaliy@gmail.com; helo=mail-ej1-x634.google.com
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

VGhpcyBwYXRjaCBhZGRyZXNzZXMgc29tZSB1bmRlc2NyaXB0aXZlIGVycm9yIG1lc3NhZ2VzIHRo
YXQgZ3J1YgpjaGFpbmxvYWRlciBjb21tYW5kIHJldHVybnMgd2hlbiBpc3N1ZSBlbmNvdW50ZXJl
ZCwgc3BlY2lmaWNhbGx5CmR1cmluZyB0aGUgbG9hZGluZyBvZiB0aGUgdWVmaSBpbWFnZSBvciBz
dGFydGluZyB0aGUgaW1hZ2UuCgpBcyBwZXIgdWVmaSBVRUZJIHNwZWNpZmljYXRpb24gKDIuMTEp
IGJvb3Qgc2VydmljZSBmdW5jdGlvbnMKYFN0YXJ0SW1hZ2UoKWAgYW5kIGBMb2FkSW1hZ2VgIHJl
dHVybiBlcnJvciBjb2RlcyB0aGF0IGRlc2NyaWJlIHRoZQppc3N1ZSBoYXBwZW5lZCwgd2hpY2gg
dGhlIGNvbW1hbmQgZGlkbid0IGNoZWNrIGFuZCBzdXBwcmVzc2VkIGl0LiBUaGUKY3VycmVudCBp
bXBsZW1lbnRhdGlvbiBvZiB0aGUgY29tbWFuZCBwcmludHMgc29tZSBnZW5lcmljIGVycm9yCm1l
c3NhZ2VzIGxpa2UgInVua25vd24gZXJyb3IiLCAiY2Fubm90IGxvYWQgaW1hZ2UiLiBXaGljaCBk
b2Vzbid0IHRlbGwKbXVjaCBvZiB0aGUgbmF0dXJlIG9mIHRoZSBpc3N1ZSBhbmQgd2hhdCBoYXBw
ZW5lZC4KClNvIG15IHBhdGNoIGFkZHJlc3NlcyB0aGUgY29tbWFuZCBlcnJvciBtZXNzYWdlIGFu
ZCBwcmludHMgdGhlIGVycm9yCmJhc2VkIG9uIHRoZSByZXR1cm4gdmFsdWUgb2YgdGhlIGZ1bmN0
aW9ucyBvciBlbHNlIHByaW50cyB0aGUgc3RhdHVzCmNvZGUgcmV0dXJuZWQgYnkgdGhlIGZ1bmN0
aW9ucy4KCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbG9hZGVyL2VmaS9jaGFpbmxvYWRlci5jCmIv
Z3J1Yi1jb3JlL2xvYWRlci9lZmkvY2hhaW5sb2FkZXIuYwppbmRleCA4NjkzMDdiZjMuLmMwZWYz
NzQ4OSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvY2hhaW5sb2FkZXIuYworKysg
Yi9ncnViLWNvcmUvbG9hZGVyL2VmaS9jaGFpbmxvYWRlci5jCkBAIC05MSw3ICs5MSw3IEBAIGdy
dWJfY2hhaW5sb2FkZXJfYm9vdCAodm9pZCAqY29udGV4dCkKICAgICAgICAgICB9CiAgICAgICB9
CiAgICAgIGVsc2UKLSAgICAgICBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfT1MsICJ1bmtub3du
IGVycm9yIik7CisgICAgICAgZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX09TLCAiY2Fubm90IHN0
YXJ0IGltYWdlIDB4JSIKUFJJeEdSVUJfRUZJX1VJTlROX1QsIHN0YXR1cyk7CiAgICB9CgogIGlm
IChleGl0X2RhdGEpCkBAIC0zNDYsOCArMzQ2LDEyIEBAIGdydWJfY21kX2NoYWlubG9hZGVyIChn
cnViX2NvbW1hbmRfdCBjbWQKX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpLAogICAgewogICAgICBp
ZiAoc3RhdHVzID09IEdSVUJfRUZJX09VVF9PRl9SRVNPVVJDRVMpCiAgICAgICBncnViX2Vycm9y
IChHUlVCX0VSUl9PVVRfT0ZfTUVNT1JZLCAib3V0IG9mIHJlc291cmNlcyIpOworICAgICAgZWxz
ZSBpZiAoc3RhdHVzID09IEdSVUJfRUZJX1VOU1VQUE9SVEVEKQorICAgICAgIGdydWJfZXJyb3Io
R1JVQl9FUlJfQkFEX09TLCAiaW1hZ2UgaXMgbm90IHN1cHBvcnRlZCIpOworICAgICAgZWxzZSBp
ZiAoc3RhdHVzID09IEdSVUJfRUZJX0lOVkFMSURfUEFSQU1FVEVSKQorICAgICAgIGdydWJfZXJy
b3IoR1JVQl9FUlJfQkFEX0FSR1VNRU5ULCAiaW52YWxpZCBhcmd1bWVudCIpOwogICAgICBlbHNl
Ci0gICAgICAgZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX09TLCAiY2Fubm90IGxvYWQgaW1hZ2Ui
KTsKKyAgICAgICBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfT1MsICJjYW5ub3QgbG9hZCBpbWFn
ZSAweCUiClBSSXhHUlVCX0VGSV9VSU5UTl9ULCBzdGF0dXMpOwoKICAgICAgZ290byBmYWlsOwog
ICAgfQoKQ2hlY2tpbmcgZXJyb3IgbWVzc2FnZXMgaXMgaW1wb3J0YW50IGFuZCBtYXkgc2F2ZSB0
aW1lIGZvciB1c2VycyBvcgpwcm9mZXNzaW9uYWxzLiBTbyBwbGVhc2UgbGV0IG1lIGtub3cgZm9y
IGFueSBpbXByb3ZlbWVudCwgYWRqdXN0bWVudApvciBhbnkgb3RoZXIgZmVlZGJhY2suCgpUaGFu
a3MgYmVzdCByZWdhcmRzIGtoYWFsaWQKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
