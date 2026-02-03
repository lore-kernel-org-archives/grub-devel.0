Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A2306E8783B
	for <grub-devel@archiver.kernel.org>; Tue,  3 Feb 2026 14:27:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vnHMe-0001i9-IK; Tue, 03 Feb 2026 09:26:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vnHMb-0001hz-2W
 for grub-devel@gnu.org; Tue, 03 Feb 2026 09:26:45 -0500
Received: from mail-qk1-x72a.google.com ([2607:f8b0:4864:20::72a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vnHMY-0004EN-2W
 for grub-devel@gnu.org; Tue, 03 Feb 2026 09:26:43 -0500
Received: by mail-qk1-x72a.google.com with SMTP id
 af79cd13be357-8c70daf9c94so607407785a.0
 for <grub-devel@gnu.org>; Tue, 03 Feb 2026 06:26:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1770128801; x=1770733601; darn=gnu.org;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to;
 bh=G/AgdOdl5PkAyDGGEZN1s8GTzxWBDZJTPB2WYPbJVl8=;
 b=mX6KuIeB4fmsFBp7bCOo1NUPrnq2P37Mg5R0Jc08zSQqSV1QqfojKvSJep+uYRFGKD
 7ixK6tgPAIrHUGBbuzVMCAWCO/aUI34EBqc2cFZVEn3OVt917+dhtfMpJN5TJ5ORCExj
 D4agO3PtlIYIRxjTvc7h2owAJrDDHqXdi5hxjkR3T/P3H/Lc5xlmb/YLZ2NXBXeDF9Ad
 ReGZzuOy9Ro+LSGvgfFGHKny4zjY4fG1XnkuIEdfBbzF24+XGVlswtsk2B7Yi6Nt/Hvu
 gCNInn0gtNJm6BhDGNw7VKgI8jJGs9sfNrr1wPkQoFE0jdp55KhBhEkQthPqAqND+Gyw
 0Stw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1770128801; x=1770733601;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=G/AgdOdl5PkAyDGGEZN1s8GTzxWBDZJTPB2WYPbJVl8=;
 b=e73tyjKecGetMMhA+22CtsXwIQMKPIFnZEXOEAUjlWAbrkjqnAV5pA95IFer7qvWCT
 HAjuOnF93kQK7MLwsfIEWxuGGSISONuLJO8ON4zappdROMafY1jWBhEtmhV7f4SoVzHd
 oRUHU9Mm/BZWL7UKIBedaJZSYNrjqbTD557GkEbxie55ej8v3A7B1QS4qwruIQ65Owpf
 W8y7F8QF2Lf2PjPth+aCujLoI4btQe/wzYLRtrL3sHMDQ+tK3M9OQ5Z4mAuTgA1Ou3JJ
 nr921q8yK5Q3jOhM1WNzZ4fqg8wwFDqLDHvSaTMhwFUwPOUyamRX34jfeWaa7GW4uvha
 SEEw==
X-Gm-Message-State: AOJu0Yw7xxqV9tM/49S1AZLxkiQxKbNO+gj+9GpiXdwViejRsAeoIIKi
 kCAw+K5LpxxzL5fAPPJ3Bpo8sIxwN2gpGE2b+8H25RSQbXC4R888GQSB
X-Gm-Gg: AZuq6aIoH9Lcgt2EVS2g1V+JtZc3wzSHhCr2qvVLfnvcceH9EHootpkdsQg7KkqWjt1
 TwJ3eYta4jX+91n6MWmIGCxX4RqJrMtEpRjGVVjjxXAfbJlDVvt72N2gRhRxYgHNrJ2AVsEjhKQ
 tG2lAJWWYxxraw7giMPMdr7YW6VNe3k9jJU1CYRxoi7ygH4/tJFVUf2t3nMHb0lyL7qwuzJ6cfY
 2GDZfyrb+a717d3539LMCLeILL06DmPxKBom28w0S05LjbOSkinVCpGRQ9cDHCdGtevk3YDUq1X
 3Aev/6/xypuNwA1wCP1Zc4PiLGHhzFy8NZcu6KErPU4SDvNNWREOVRXZGbh21IemlkF5qPYXgOp
 jGZXEHb66Rb9hugimURuXfVY979/J0+5cmdqOa6Wns8jXqhoJpvkbwPIzxy6n3vhVVo491gwpbO
 lZjAe3rI4R4ZbNTL8Doko1UKNewnC573wO0gIW7+Ail1O4A9Bh5LlXet05pWEuDeKYpg==
X-Received: by 2002:a05:620a:28d1:b0:8c7:d2b:b5ab with SMTP id
 af79cd13be357-8c9eb2cd5b5mr2200270285a.37.1770128800928; 
 Tue, 03 Feb 2026 06:26:40 -0800 (PST)
Received: from ?IPV6:2602:47:d950:ab00:99dc:b0a5:1b57:eee8?
 ([2602:47:d950:ab00:99dc:b0a5:1b57:eee8])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-8c711b7ba79sm1403353085a.11.2026.02.03.06.26.40
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 03 Feb 2026 06:26:40 -0800 (PST)
Message-ID: <2f031fcd-125e-4118-b22c-bf738263c34b@gmail.com>
Date: Tue, 3 Feb 2026 09:26:40 -0500
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5/5] configure: drop -Ttext checks for i386-pc
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, floppym@gentoo.org
References: <cover.1769419912.git.nvinson234@gmail.com>
 <bb475c26c750b1a433ffc81523cf598da7aa45af.1769419912.git.nvinson234@gmail.com>
 <20260127172415.6e2g2apdnp4xd4ax@tomti.i.net-space.pl>
Content-Language: en-US
From: Nicholas Vinson <nvinson234@gmail.com>
In-Reply-To: <20260127172415.6e2g2apdnp4xd4ax@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2607:f8b0:4864:20::72a;
 envelope-from=nvinson234@gmail.com; helo=mail-qk1-x72a.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

CgpPbiAxLzI3LzI2IDEyOjI0LCBEYW5pZWwgS2lwZXIgd3JvdGU6Cj4gT24gTW9uLCBKYW4gMjYs
IDIwMjYgYXQgMDY6NTk6MzZBTSAtMDUwMCwgTmljaG9sYXMgVmluc29uIHdyb3RlOgo+PiBUaGUg
aTM4Ni1wYyB0YXJnZXQgbm93IHVzZXMgYSBsaW5rZXIgc2NyaXB0LCBzbyAtVHRleHQgaXMgbm8g
bG9uZ2VyCj4+IHJlcXVpcmVkLgo+Pgo+PiBTaWduZWQtb2ZmLWJ5OiBOaWNob2xhcyBWaW5zb24g
PG52aW5zb24yMzRAZ21haWwuY29tPgo+IAo+IFJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRh
bmllbC5raXBlckBvcmFjbGUuY29tPgo+IAo+IEFuZCB5b3UgY2FuIGlnbm9yZSBteSBjb21tZW50
IFdSVCAiPSIgYW5kICIsIiBpbiBwYXRjaCAjMiByZXZpZXcuCj4gTm93IEkgdW5kZXJzdGFuZCB0
aGUgcmVhc29uLiBUaG91Z2ggSSB0aGluayBpdCBzaG91bGQgYmUgZXhwbGFpbmVkIGluCj4gdGhl
IGNvbW1pdCBtZXNzYWdlIG9mICMyLi4uCgpEb25lLgoKSSBmb3VuZCBhbiBhZGRpdGlvbmFsIGlz
c3VlIHJlbGF0ZWQgdG8gbGQubGxkIHRoYXQgSSBoYWQgb3JpZ2luYWxseSAKZGlzcmVnYXJkZWQg
YXMgYSB0ZXN0aW5nIGVycm9yIG9uIG15IHBhcnQgZHVlIHRvIGl0cyBpbnRlcm1pdHRlbnQgCm5h
dHVyZS4gT25jZSBJIGhhdmUgYSBmaXggZm9yIGl0LCBJJ2xsIHJlc3BpbiB0aGlzIHBhdGNoIHNl
cmllcy4KClRoYW5rcywKTmljaG9sYXMgVmluc29uCgo+IAo+IERhbmllbAoKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
