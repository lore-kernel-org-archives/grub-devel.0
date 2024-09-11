Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EB467EE4987
	for <grub-devel@archiver.kernel.org>; Wed, 11 Sep 2024 10:09:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1soKHf-0001ZI-Va; Wed, 11 Sep 2024 06:09:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adrian15sgd@gmail.com>)
 id 1soKHc-0001Yo-PR
 for grub-devel@gnu.org; Wed, 11 Sep 2024 06:09:08 -0400
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adrian15sgd@gmail.com>)
 id 1soKHb-0000UJ-4X
 for grub-devel@gnu.org; Wed, 11 Sep 2024 06:09:08 -0400
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-374bd0da617so1199043f8f.3
 for <grub-devel@gnu.org>; Wed, 11 Sep 2024 03:09:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1726049345; x=1726654145; darn=gnu.org;
 h=content-transfer-encoding:in-reply-to:from:references:cc:to
 :content-language:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to;
 bh=Rq3l2V2UyWLCWTnlsDhrZBUvJNG6mjpTtNGkYVGMMeY=;
 b=csHxiqKcKYo0hKikLmoKnN7gQLkjLslmqYTkZ1/hkQsr5CYsyEf4jqME/hVy6++JY7
 gB8Q+bTGIGA+thJ72GIQp0SxWwBTR3TagmipHxo1fgNPuiqc55E57M5sdI35jNidu7yk
 NXQRY9J0gszPe3NY/YLCRB+D9Gr659kBXn/FrI8worcmClcP+/Sr/t40GRPRrO4yS+dF
 i7Emej/HQapV+Dqn2XZEfPz2/e8SbBHWSzLrXHVrypBmcYMJMdBQxYkPgCIpbOBFI66w
 F67nOsd/G2UOuh2EIZKpDfxSXF7uezYUtdnkWKFZHX2P6eclPVPNJaZxGd5BnJrSiyzQ
 a57g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1726049345; x=1726654145;
 h=content-transfer-encoding:in-reply-to:from:references:cc:to
 :content-language:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=Rq3l2V2UyWLCWTnlsDhrZBUvJNG6mjpTtNGkYVGMMeY=;
 b=WDIIjlJuQf2xNIErzoSCxiYRNsqOYToPI3l7FFs8+PwsFKovyLv902gNUXbkXw2xbh
 F6SPJ2sF0+bIzmCE/krTDPihqmFo2gOk+bOw5VisVRsoJmal06khnfrE/ABgsJ2YDvZc
 P7yWl9Qq4KBf03VMFMygkQbw8a2eaMPe05PrM9zBO1zTGfZgldCEZ0eOPgBoP5RAlGxJ
 7rKRCr6TZgthYuh7iKPJgUmr+PfmnbcxOpqYD9JU6ezyp6s5n3qIlaWnYBeEv1YpBrz6
 ZHtPVt2O3pbwHjZOPkSaGhnJvmSojczdo2+tJa4UJkP/faSFxDQgEpMaD6tmoa3iReLh
 BYbQ==
X-Forwarded-Encrypted: i=1;
 AJvYcCVWF6VlLi6phKjjTY+oBL9c1yBfQkZZ/pb0gtse3fRBmeU0KaQJBGYzIouDCn2EnoQhyB6qVqsh2Pm8@gnu.org
X-Gm-Message-State: AOJu0Yxhs9p9HVIn/IochE0W/yhcXHhv7Pk1ae80Tg/1KUGwc2YCVOlY
 eHRRJuv3ne0CsFNeLo0JbbnUZ+N7qwTMyKRQBCEDg7f4o4hyQLxf
X-Google-Smtp-Source: AGHT+IGOTejWhHjp9CuWp+M3mgOuinugJEe0hF0Cr47TGeB0zCQv5y+Xhb3Os30Evzr4NTCXrQD1cw==
X-Received: by 2002:adf:fd01:0:b0:368:37ac:3f95 with SMTP id
 ffacd0b85a97d-378b07c7d6bmr1636370f8f.31.1726049344495; 
 Wed, 11 Sep 2024 03:09:04 -0700 (PDT)
Received: from [192.168.1.100] ([109.227.144.188])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-378956d3840sm11182001f8f.89.2024.09.11.03.09.03
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 11 Sep 2024 03:09:04 -0700 (PDT)
Message-ID: <cc322740-3860-2d7d-fe61-e8ffdef99c12@gmail.com>
Date: Wed, 11 Sep 2024 12:09:02 +0200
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
Received-SPF: pass client-ip=2a00:1450:4864:20::431;
 envelope-from=adrian15sgd@gmail.com; helo=mail-wr1-x431.google.com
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
SGVyZSBpcyB3aHkuCgooLi4uKQoKCj4gSSBzZW5kIHRoaXMgbGV0dGVyIHRvIGdydWItZGV2ZWwu
IEFsc28gSSBDQyBQZXRlIEJhdGFyZCwgYmVjYXVzZSBpdCBzZWVtcyBteSB3b3JrIGlzIHNvbWVo
b3cgcmVsYXRlZCB0byBoaXMgd29yayBvbiBncnViLW1rcmVzY3VlICggaHR0cHM6Ly9saXN0cy5n
bnUub3JnL2FyY2hpdmUvaHRtbC9ncnViLWRldmVsLzIwMjItMDYvbXNnMDAwMjQuaHRtbCApLiBJ
IENDIFRob21hcyBTY2htaXR0LCBiZWNhdXNlIG15IHdvcmsgc2VlbXMgdG8gYmUgcmVsYXRlZCB0
byB4b3JyaXNvLiBJIENDIEFkcmlhbiwgYmVjYXVzZSBJIHRoaW5rIHRoZSBwcm9ibGVtIEkgdGFs
ayBhYm91dCBpcyB0aGUgcHJvYmxlbSwgd2hpY2ggcHJldmVudGVkIHN1cGVyZ3J1YmRpc2sgZnJv
bSBtYWtpbmcgaW1hZ2UgZm9yIENEIHdpdGggc2VjdXJlIGJvb3Qgc3VwcG9ydCAoIGh0dHBzOi8v
Z2l0aHViLmNvbS9zdXBlcmdydWIvc3VwZXJncnViL2NvbW1pdC8yNTQxNGZjYmJjYjQ3YzFkODYx
NmZhMThkMjA0MDlkNTcwMTQ1YjhmICkuCgpXb3VsZCB5b3UgcGxlYXNlIHJlbW92ZSB0aGUgYnRh
Y3RpYyBlbWFpbCBDQyB3aGVuIGFuc3dlcmluZz8gVGhhbmsgeW91LgoKYWRyaWFuMTUKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
