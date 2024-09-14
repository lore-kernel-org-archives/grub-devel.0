Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D0274C02197
	for <grub-devel@archiver.kernel.org>; Sat, 14 Sep 2024 13:56:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1spTGG-0001mk-Vg; Sat, 14 Sep 2024 09:56:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adrian15sgd@gmail.com>)
 id 1spTGA-0001lw-NC
 for grub-devel@gnu.org; Sat, 14 Sep 2024 09:56:22 -0400
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adrian15sgd@gmail.com>)
 id 1spTG9-0007WO-1X
 for grub-devel@gnu.org; Sat, 14 Sep 2024 09:56:22 -0400
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-42cd46f3ac9so29479125e9.3
 for <grub-devel@gnu.org>; Sat, 14 Sep 2024 06:56:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1726322179; x=1726926979; darn=gnu.org;
 h=content-transfer-encoding:in-reply-to:from:references:cc:to
 :content-language:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to;
 bh=xwHmMEIRPqRW5zFrFzIYTYRhzoMr2kMsHZkaHV+wH1Q=;
 b=fSSz+VzvTRO1cFQOkdf80ZWxPDkqG00KcVB912WB3UtospbScAx5DYlNXFwHGpPhQ8
 HKo32/DmzwI7YgHg0hfvsJFt7f68ypjj4N4LjsMIbPDW+Xf+hTdD1/GEv4mXyuKQaCU7
 oc+Xr8RjWDBP1ZgyoOhf9xWIRgFKowL4yWsYVjlUsB+6Q/HDET7MjK9NggyJkfQUav7K
 TQt+Tut9Q/fMPnjWuL0kmU7gziuj6FuNa1yNANHG7VO7npHOvhPMv9fz/2KW3iMnLzEn
 TQ8BUwQGml1V2RYyUL/x+89p5iTRha4qvCYdh11JcRUiVF3iEnvPwkkZuIqzaAA6OAU5
 UxeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1726322179; x=1726926979;
 h=content-transfer-encoding:in-reply-to:from:references:cc:to
 :content-language:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=xwHmMEIRPqRW5zFrFzIYTYRhzoMr2kMsHZkaHV+wH1Q=;
 b=gOcC8n5Vjy+Mu4XgBCMI7Oh0sk+VcKkWIVIqBZdbpHOVTyThs3Zwfs477PpS5jpOzB
 YmHFx3nyAbpboTOMR0LcuVg+Ir+CRAMix+Umcgajf26xEprfQ6OTONq8PNeARmsBZdKO
 aP9LXYXIyHI6TEm49LsmSVsuU7/YcZUSxEbm9S5P6gJEA2LBLUtydVcwaHi6g1sfEbUx
 /PJlJF9y6zYDK32oS/mC8qcIZLrqvyHY9qFGwQfSRDauRRgaM/9HFioF9PY3v7Ujrr2Q
 LU6FC3T5+bD5Oe6PAQ4ke0SzeMXfs+ra0PXKmFt5jNaSvMrI2AS9DFOSQnF6f6n4Fa6q
 JUvw==
X-Gm-Message-State: AOJu0YzyNxddh34RDGDXAgzaQN41dSctFQvHdpP0CvmGFdpqoAW7UfEl
 fj9vEDhZw5ZTuRnNL3JM/sD7QtKSVOIcEXpTjD/0UeMuIdSuLUMLMsqa5w==
X-Google-Smtp-Source: AGHT+IHXZH136fGitw2s19rkyIE06w4VH84PG0Auz4FdAIEVP1EbHNytFUrKd76oScM7Kbwp7NP+ZA==
X-Received: by 2002:a05:6000:541:b0:374:c30c:3be with SMTP id
 ffacd0b85a97d-378c2d121cbmr6109032f8f.30.1726322179201; 
 Sat, 14 Sep 2024 06:56:19 -0700 (PDT)
Received: from [192.168.1.100] ([109.227.156.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-42cc137556esm145684735e9.1.2024.09.14.06.56.18
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 14 Sep 2024 06:56:18 -0700 (PDT)
Message-ID: <e0361529-f568-c525-c5bf-97c610af93e3@gmail.com>
Date: Sat, 14 Sep 2024 15:56:17 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.8.0
Subject: Re: [PATCH] Change "efi" to "EFI" in grub-mkrescue for secure boot
Content-Language: en-US
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Askar Safin <safinaskar@zohomail.com>,
 Tobias Powalowski <tobias.powalowski@googlemail.com>
References: <20240906132914.27842-1-safinaskar@zohomail.com>
 <2b5758cc-6a8c-0cf0-f111-7fc6c8802bd0@gmail.com>
 <3c3625cd-b2c9-4152-96df-ba23975113f2@googlemail.com>
 <191f034859c.df551dd583612.3758169210061193131@zohomail.com>
From: adrian15sgd <adrian15sgd@gmail.com>
In-Reply-To: <191f034859c.df551dd583612.3758169210061193131@zohomail.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::335;
 envelope-from=adrian15sgd@gmail.com; helo=mail-wm1-x335.google.com
X-Spam_score_int: -34
X-Spam_score: -3.5
X-Spam_bar: ---
X-Spam_report: (-3.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 NICE_REPLY_A=-1.432, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

RWwgMTQvOS8yNCBhIGxhcyAxMzowNCwgQXNrYXIgU2FmaW4gdmlhIEdydWItZGV2ZWwgZXNjcmli
acOzOgo+ICAgLS0tLSBPbiBXZWQsIDExIFNlcCAyMDI0IDE0OjM4OjMxICswNDAwICBUb2JpYXMg
UG93YWxvd3NraSB2aWEgR3J1Yi1kZXZlbCAgd3JvdGUgLS0tCj4gICA+IEkgd2FzIG5vdCBhYmxl
IHRvIHVzZSB2aXJ0dWFsYm94IG9uIG15IHByb2plY3QgdW50aWwgSSBwdXQgdGhlIGtlcm5lbAo+
ICAgPiBhbHNvIHRvIHRoZSBJU08gZnMgSSB0aGluaywKPgo+IEkgc3VzcGVjdCB0aGlzIGlzIGV4
YWN0bHkgc2FtZSBiZWhhdmlvdXIgSSdtIHRhbGtpbmcgYWJvdXQgaW4gbXkgZmlyc3QgbGV0dGVy
LiBJdCBpcyBiZWhhdmlvdXIgY2FsbGVkICJHUlVCIHNlYXJjaGVzIGZvciBmaWxlcyBpbiBJU08g
ZnMgd2hlbiBib290ZWQgZnJvbSBDRCAoaW4gVUVGSSBtb2RlKSBhbmQgaW4gRVNQIHdoZW4gYm9v
dGVkIGZyb20gVVNCIHN0aWNrIChpbiBVRUZJIG1vZGUpIi4gWW91IHNlZW0gdG8gY29ubmVjdCAu
aXNvIHRvIHZpcnR1YWxib3ggYXMgdmlydHVhbCBDRCBhcyBvcHBvc2VkIHRvIHZpcnR1YWwgVVNC
IHN0aWNrLiBUaGlzIGlzIHNpbXBseSBob3cgR1JVQiB3b3Jrcy4gVGhpcyBpcyBleGFjdGx5IGJl
aGF2aW91ciBkaXNjdXNzZWQgaW4gdGhlc2UgbGV0dGVycyBpbiB0aGlzIHRocmVhZDoKPiAtIGh0
dHBzOi8vbG9yZS5rZXJuZWwub3JnL2dydWItZGV2ZWwvMjAyNDA5MDYxMzI5MTQuMjc4NDItMS1z
YWZpbmFza2FyQHpvaG9tYWlsLmNvbS8KPiAtIGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2dydWIt
ZGV2ZWwvODVmYmEwZDUtZGU1MS00NzM2LTkyNTItMTM1NzY2NjRjYmMyQHBsb3VmLmZyLmV1Lm9y
Zy8KPiAtIGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2dydWItZGV2ZWwvMjk5NjMzMDk5Mjg5Njk5
MzQxODlAc2NkYmFja3VwLndlYmZyYW1lLm9yZy8KPiAtIGh0dHBzOi8vbG9yZS5rZXJuZWwub3Jn
L2dydWItZGV2ZWwvYmNkOWU1NTYtOWZlNy00NmFjLWJjNmYtNjgyMjViMGZlNDQ0QHBsb3VmLmZy
LmV1Lm9yZy8KPgo+IEFuZCB0aGlzIGJlaGF2aW91ciB3YXMgc3VycHJpc2UgdG8gYXV0aG9yIG9m
IHhvcnJpc28uIEFueXdheSBJIHdvdWxkIG5vdCBjYWxsIGl0IGEgYnVnLgoKID4gR1JVQiBzZWFy
Y2hlcyBmb3IgZmlsZXMgaW4gSVNPIGZzIHdoZW4gYm9vdGVkIGZyb20gQ0QgKGluIFVFRkkgbW9k
ZSkKCldlbGwsIHRoYXQgbmVlZHMgbW9yZSBkZXRhaWxlZCBleHBsYW5hdGlvbi4gVGhlcmUgYXJl
IHR3byBzdGVwcyBpbnZvbHZlZC4KQSBEZWJpYW4gbGl2ZSBjZCBhcyB5b3UgaGF2ZSBwb2ludGVk
IG91dCByZXVzZXMgYSBnY2R4NjQuZWZpIGZpbGUuClRoYXQgZ2NkeDY0LmVmaSBmaWxlIGhhcyBh
biBlbWJlZGRlZCBtZW1kaXNrIHdpdGggYW4gc3BlY2lhbCBncnViLmNmZy4gClRoZW4gdGhhdCBz
cGVjaWFsIGdydWIuY2ZnIGZpbmRzIHRob3NlIENEIGZpbGVzIGFuZCBjb25maWdmaWxlcyB0byB0
aGVyZS4KCkFzIEkgd2FudCB0byBiZSBhYmxlIHRvIHJlYWQgdGhlIEVsVG9yaXRvIGltYWdlIGNv
bnRlbnRzIHNvbWVob3cgSSBhbSAKYWN0dWFsbHkgdHJ5aW5nIHRvIGJ1aWxkIGEgYmFyZWJvbmVz
IEdydWIgRWxUb3JpdG8gaW1hZ2UgZm9yIFVFRkkgQ0QgCmJvb3QgaW4gbXkgUmVzY2F0dXggZGV2
ZWxvcG1lbnQgc3RyZWFtcy4KSSB3YW50IHRvIGNoZWNrIHdoYXQgYWN0dWFsbHkgaGFwcGVucyBp
biB0aGF0IHNjZW5hcmlvIHdpdGhvdXQgYW4gCmVtYmVkZGVkIG1lbWRpc2suCgphZHJpYW4xNQoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
