Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1952FC3ABC0
	for <grub-devel@archiver.kernel.org>; Wed,  7 May 2025 16:21:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uChWS-000133-61; Wed, 07 May 2025 12:21:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uChWP-00012P-W6
 for grub-devel@gnu.org; Wed, 07 May 2025 12:21:26 -0400
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uChWO-0007PC-5H
 for grub-devel@gnu.org; Wed, 07 May 2025 12:21:25 -0400
Received: by mail-ej1-x635.google.com with SMTP id
 a640c23a62f3a-ac2c663a3daso1420583966b.2
 for <grub-devel@gnu.org>; Wed, 07 May 2025 09:21:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1746634881; x=1747239681; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=ThBjsP+ErFveUWU7uM/NMA79DmE9ODPjw7LWidjwUPo=;
 b=cGoR8B0Hvlu5Xqi7YvTDArEdMsFeu/oJq2s1jUwzyoXNviB7aX+icjDS5x/6bfTWRe
 a18VYBGE3oW4q8UwLdor8/4EZKdBtkMHYsB3qIMzjANlBuzXl1KFd92duxPBR7k48Csc
 Zd4+LdfFYMAY+behlGSsO6K4nXbd4VuP2uY1HnWBC/NmJGB9ZgPHH06T7S5ley+Zgnno
 R7CT1bVjRgp4p+TOvVbb8FjW2kQb8BLpFH/xd2HAdGLTA2tgjZ9HE3IwjWVKCXkwmq5H
 TOrtU9UcuogSgdor+NOShBbCBQNABwePJu2na/+FVxquuRWGHj9pV7TjLx+hi/Q8txYB
 Y2pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1746634881; x=1747239681;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=ThBjsP+ErFveUWU7uM/NMA79DmE9ODPjw7LWidjwUPo=;
 b=dTDz8w0YAo5ZuBTLj06OWhPOGb0JJSzziDQO+fpyJNBtKRIINziJ3+qJTRFPfWcMDO
 LqYqgtJF9PUxG8RdhWLYzdfB6WsspKsvbfEVEP/bgQketYsQ5jl1jOFswII2vKDOw8/K
 JyRRey0u+dG5nIUUs2+RJUZ/HqGBauNIJgLNt+nDF63knW54ficSFqxmQGJM51kS/NfV
 sqtkoAoYqhP7uxTyvdniLvdt2hyC7hlXKssGSLXEVcVlv2RuREaNwGftwLzd+yjjEWh5
 8QYDzeCHK22p+/6SnPbU4AZKvbXLq9MXt8c0w8N2NfEA8qvNGCx/MtRIxV64fz8ZeYeH
 KXGw==
X-Gm-Message-State: AOJu0Ywd0ZgoMmL5C5bDBLMaj3QM1P5rYYgm9qlXaTJLw78rHuDdIEw0
 LQ7e1BsYnafyYujyvT7mY0weLUCNCF4rDmYT8x63NgPSF5m+Hww9gmRYZ762kIM7Idc6/nYCq/t
 VBTi0nalfemC5CY+o/Y53qlOLiKYvmelRjWM=
X-Gm-Gg: ASbGncvKPVTGWI1PWKj5CYoMHwhZeOCPmaAaO06/9GBcv/FUUHfoeUuEX+mfjhWcVxy
 8oB3DBLaqdOWiwRoxcQEt3LFc877PVLj9xTKCHpRX1SggRx0RkUhKRi0+8bPhvZupJPw2idRVTT
 1sN++n4KNIDasW0BKBPl95
X-Google-Smtp-Source: AGHT+IEtWGVdp9xR+qru4r9f7jwaFhDiYDACpeSqWzPByejfAbnJ62VXfno0by8F/0RpD3iEHbs8zRHc0ePeLZMVvFI=
X-Received: by 2002:a17:907:9406:b0:ac7:cdbb:bf4a with SMTP id
 a640c23a62f3a-ad1e8b95661mr389178066b.1.1746634880556; Wed, 07 May 2025
 09:21:20 -0700 (PDT)
MIME-Version: 1.0
From: khaliid caliy <khaliidcaliy@gmail.com>
Date: Wed, 7 May 2025 19:21:09 +0300
X-Gm-Features: ATxdqUG3D1zd56MghGVCubmKMA8E_Xyn2pAiwZ30T0lIDbU7Vl5ZxmwPKn5Bhlo
Message-ID: <CADnyKV8JSoFbZwF-jdCrdJrQPPz6qwo9q9jt2YHt3MCS6KGMgg@mail.gmail.com>
Subject: [PATCH v2 0/1] loader/efi/chainloader: Enhance error message of
 chainloader
To: grub-devel@gnu.org
Received-SPF: pass client-ip=2a00:1450:4864:20::635;
 envelope-from=khaliidcaliy@gmail.com; helo=mail-ej1-x635.google.com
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
