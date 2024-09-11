Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 14373EE498E
	for <grub-devel@archiver.kernel.org>; Wed, 11 Sep 2024 10:23:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1soKVG-0007R6-Tb; Wed, 11 Sep 2024 06:23:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adrian15sgd@gmail.com>)
 id 1soKVD-0007Qc-RU
 for grub-devel@gnu.org; Wed, 11 Sep 2024 06:23:11 -0400
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adrian15sgd@gmail.com>)
 id 1soKVC-00023o-3p
 for grub-devel@gnu.org; Wed, 11 Sep 2024 06:23:11 -0400
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-371941bbfb0so4060587f8f.0
 for <grub-devel@gnu.org>; Wed, 11 Sep 2024 03:23:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1726050187; x=1726654987; darn=gnu.org;
 h=content-transfer-encoding:in-reply-to:from:references:cc:to
 :content-language:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to;
 bh=Fx+cbwUlyhRIudr56kBlHyoIBI9atK3y2+Pj7bGOQmk=;
 b=OxKZpsEfPPczNTMRG5bvMWIycFhaTgxY2v8/+R+kO9NY+g1EzYMvgsaC4+ebtIVXTM
 PwIduH3ryBiYxF/ZIb3l5SQulx4K3rpUJnm1175cureyL6YfXjwsrh3VXnZq9W1XVQJj
 gXt+l3hiZOpSp20R0G99UgnDp247tXOm3l6taKx41lqoMH9r0HianbjO8Jnf/H7XEltR
 pcJFsXy1R5MCHIc+U65Cc/jGUAJIpC44mlZgTfH8ORXKaZNuaTviPrMPqnpgH3N1Cwvb
 Zq6TuDTiEkFNfiwdnKW/VMPKK0FR4os2w0UhZiOJ8zFcydIBGF5mG5DumPAkwJUQ4om6
 TJBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1726050187; x=1726654987;
 h=content-transfer-encoding:in-reply-to:from:references:cc:to
 :content-language:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=Fx+cbwUlyhRIudr56kBlHyoIBI9atK3y2+Pj7bGOQmk=;
 b=LvwmsUf4RwqdEZ6sY4zX+Js5kYyOnfqWZXhglf5LFomJdRhgMjGv5G1gv/3DywRKBL
 nv1UmZ0GYakxDoZr10SaovaFoaR+unRreZbNnQZtDXNNrEvlA9UerU/BoCTVVZFX3Rj1
 dt78QXjNekGuigC2ckhnaVN6kTj8ObSWrr6HFrarYVZyh1YkTa986hUprs/8lcZFkV6M
 C6i57/OXVqlZb+IrpyrNozv1kRB4aSkBnFT5CxZqJ4lJRgojdhoOQUhNEz+WmwoyExbg
 Er1sW6GxHtzSmtcY8S1oLpXufpNF6G06KQmnyBOPobbxfkVhmoxg/J3BC3sU3VlQTHhK
 Rseg==
X-Forwarded-Encrypted: i=1;
 AJvYcCXBUtvlyIO0s2wBL7lP0GCWfuYaPi7b4Fgj/QXlbOaENaVH43rbyGFU7EBD4dyNNEnYWblVWe70pxGf@gnu.org
X-Gm-Message-State: AOJu0YwqLDcBfQS+Gw9I0ZNUZWo6H60yVfIQx7Ay9YB45hgALEepbNFl
 W5gSBMlrap+ZbqWe/Rds7uIqkA+mZcX0HZw46JFP6aMrr8FgMI4j
X-Google-Smtp-Source: AGHT+IFoFowEisAyriQTWXU6BQUBSwX5MpBYFj3yIsVkvP0XEqakPHfpJr8SCavS22LOfeLuj1pFzg==
X-Received: by 2002:adf:f687:0:b0:374:cb17:c62f with SMTP id
 ffacd0b85a97d-37892685e58mr8412448f8f.11.1726050186850; 
 Wed, 11 Sep 2024 03:23:06 -0700 (PDT)
Received: from [192.168.1.100] ([109.227.144.188])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-378956de3f0sm11069405f8f.113.2024.09.11.03.23.06
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 11 Sep 2024 03:23:06 -0700 (PDT)
Message-ID: <2b5758cc-6a8c-0cf0-f111-7fc6c8802bd0@gmail.com>
Date: Wed, 11 Sep 2024 12:23:05 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.8.0
Subject: Re: [PATCH] Change "efi" to "EFI" in grub-mkrescue for secure boot
Content-Language: en-US
To: Askar Safin <safinaskar@zohomail.com>, grub-devel@gnu.org
Cc: pete@akeo.ie, scdbackup@gmx.net
References: <20240906132914.27842-1-safinaskar@zohomail.com>
From: adrian15sgd <adrian15sgd@gmail.com>
In-Reply-To: <20240906132914.27842-1-safinaskar@zohomail.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::432;
 envelope-from=adrian15sgd@gmail.com; helo=mail-wr1-x432.google.com
X-Spam_score_int: -46
X-Spam_score: -4.7
X-Spam_bar: ----
X-Spam_report: (-4.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 NICE_REPLY_A=-2.597, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RWwgNi85LzI0IGEgbGFzIDE1OjE1LCBBc2thciBTYWZpbiBlc2NyaWJpw7M6Cj4gSGkuIEkgcHJv
cG9zZSBjaGFuZ2luZyAiZWZpIiB0byAiRUZJIiBpbiBncnViLW1rcmVzY3VlLCBiZWNhdXNlIHRo
aXMgaXMgbmVlZGVkIGZvciBzZWN1cmUgYm9vdC4gUGxlYXNlLCBhcHBseSBwYXRjaCBiZWxvdy4g
SGVyZSBpcyB3aHkuCiguLi4pCj4KPiBJIENDIEFkcmlhbiwgYmVjYXVzZSBJIHRoaW5rIHRoZSBw
cm9ibGVtIEkgdGFsayBhYm91dCBpcyB0aGUgcHJvYmxlbSwgd2hpY2ggcHJldmVudGVkIHN1cGVy
Z3J1YmRpc2sgZnJvbSBtYWtpbmcgaW1hZ2UgZm9yIENEIHdpdGggc2VjdXJlIGJvb3Qgc3VwcG9y
dCAoIGh0dHBzOi8vZ2l0aHViLmNvbS9zdXBlcmdydWIvc3VwZXJncnViL2NvbW1pdC8yNTQxNGZj
YmJjYjQ3YzFkODYxNmZhMThkMjA0MDlkNTcwMTQ1YjhmICkuCgpObywgSSBkaWQgbm90IGRpc2Fi
bGUgdGhlIFNlY3VyZUJvb3Qgc3VwcG9ydCBpbiBTdXBlciBHcnViMiBEaXNrIGJlY2F1c2UgCm9m
IHRoaXMgImVmaSIgdG8gIkVGSSIgc3VwcG9zZWQgcHJvYmxlbSB0aGF0IHlvdSBkZXNjcmliZS4K
CkJhY2sgaW4gdGhlIGRheSBJIGFkZGVkIHRoYXQgY29tbWl0IG9uIHRoZSBzdXBlcmdydWIgaGlz
dG9yeSBiZWNhdXNlIEkgCndhc24ndCBwcm91ZCBlbm91Z2ggb2YgdGhlIFNlY3VyZUJvb3QgaW1w
bGVtZW50YXRpb24gb3IgSSBtZXNzZWQgdXAgaW4gCndoaWNoIGJyYW5jaCBJIHdhcyBwdXNoaW5n
IHRob3NlIGNoYW5nZXMuClJpZ2h0IG5vdyB0aGUgU2VjdXJlQm9vdCBidWlsZCBpcyB0dXJuZWQg
b24gb24gdGhlIG1haW4gc3VwZXJncnViIGNvZGViYXNlLgoKSXQgaXMgYmFzZWQgb24gdGhlIERl
YmlhbiBiaW5hcmllcyBhbmQsIGlmIEknbSBiZWluZyBob25lc3QsIEkgbWlnaHQgCnJlbW92ZSBp
dCAoYW5kIHN1Z2dlc3QgcGVvcGxlIHRvIGJvb3QgU3VwZXIgR3J1YjIgRGlzayB3aGlsZSBTZWN1
cmVCb290IAppcyBkaXNhYmxlZCkgaW4gdGhlIGZ1dHVyZSBiZWNhdXNlIG9mIHR3byBtYWluIHJl
YXNvbnM6CgotIE5vdCBiZWluZyBhYmxlIHRvIGtlZXAgdXAgd2l0aCBEZWJpYW4gdXBkYXRlcyBp
biBvcmRlciB0byBhdm9pZCAKcHJvYmxlbXMgd2l0aCByZXZva2VkIFNlY3VyZUJvb3QtZW5hYmxl
ZCBzaGltcy9ncnVicyAuCi0gTm9ib2R5IHNlZW0gdG8gYmUgYXNraW5nIGZvciBhbnkgRmVkb3Jh
IC8gUmVkSGF0IC8gU3VzRSwgeW91LW5hbWUtaXQgClNlY3VyZUJvb3Qgc3VwcG9ydCBmb3IgU3Vw
ZXIgR3J1YjIgRGlzay4KCkFsdGVybmF0aXZlbHkgSSBjb3VsZCB0cnkgdG8gZW1iZWQgc3VwZXJn
cnViIHNjcmlwdHMgb250byBhbiBvZmZpY2lhbCAKRGViaWFuIGdydWItcmVsYXRlZCBwYWNrYWdl
IGFuZC4uLiBqdXN0IHJlY29tbWVuZCB0aGF0IHdoZW4geW91IGNhbm5vdCAKdHVybiBvZmYgU2Vj
dXJlQm9vdCBvbiB5b3VyIFVFRkkgRmlybXdhcmUuCllvdSB3YW50IFNlY3VyZUJvb3QncyBTdXBl
ckdydWIgaW4gU3VzRSA/IEp1c3QgcG9ydCB0aGF0IHBhY2thZ2Ugb250byAKU3VzRSB5b3Vyc2Vs
Zi4KCk5vdGU6IEluIHRoaXMgbWVzc2FnZTogU3VwZXJHcnViID0gU3VwZXIgR3J1YiBEaXNrID0g
U3VwZXIgR3J1YjIgRGlzayAuCgphZHJpYW4xNQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
