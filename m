Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 47CC9EE3683
	for <grub-devel@archiver.kernel.org>; Thu, 12 Feb 2026 13:21:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vqWdW-0004g9-P9; Thu, 12 Feb 2026 08:21:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vqWdU-0004eI-Vj
 for grub-devel@gnu.org; Thu, 12 Feb 2026 08:21:36 -0500
Received: from mail-qt1-x835.google.com ([2607:f8b0:4864:20::835])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vqWdQ-0002DT-S3
 for grub-devel@gnu.org; Thu, 12 Feb 2026 08:21:35 -0500
Received: by mail-qt1-x835.google.com with SMTP id
 d75a77b69052e-5013d163e2fso70596641cf.0
 for <grub-devel@gnu.org>; Thu, 12 Feb 2026 05:21:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1770902490; x=1771507290; darn=gnu.org;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to;
 bh=9wwNubUC5riZC47OM7krs5Qs+SaiQCQQUlm69E8ecPk=;
 b=UHSAT/g0RJU7IyZBoLjbwxIGdNcMVQN41fmIkytoiphVsyIVLkCITIcLrVGrx7xI0h
 k9fiaSqDndSQXFOPgzlu07ehFgd6VoGf4j84300O/mKDO5F66uCJBi1ibGUDPOM2y3A2
 5+YIuEApojyg4rvmT5qUW2wOohwUtDEAJBjpKZ6NVwwd4wy4wDTqvwfEyfIW2ME3bt+t
 27Jp3S1uhY4Y8Hfjd5Yso0Apdvf5yMqKiALP5FGZgytMGs/fupBHaecfErYadGmG81YB
 dsyeSviMjkFj5ipeiZnQPhV/5KVCaI8NYKtX39Q3kR+GalY88GlJBpNLTAZvRIZSnhBY
 HEUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1770902490; x=1771507290;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=9wwNubUC5riZC47OM7krs5Qs+SaiQCQQUlm69E8ecPk=;
 b=NeUXJv2jnSrsjA71JlzAeGZ9gLjKY6GVUdTTsGKFCVduyLHL7Vm9OaI5I2iKUsLry3
 E8AqVLyqVCw5BvBclX/RPp81D12kmg/E6HJkLlgbAe7YCxsZ/AACgICVDadOCagS7z3E
 8VRSoSMK32TpNfFujf369ebjPMToLtSjYlbrpG/x0/PW/9Yah8amui6waxoE1ovGW2rk
 +Zipgxwa95kIIdlTvEMMf7Kyh5Bu+O8BEId/tcj1f34rQ5w74zIspkFnrk8yw74Ft4B5
 X3zVpqq3/b9ZZiTt2Q4oxDgkNemLQk8dSMujSSMeQU2/fBkH26JRg/rfTNgvnFR9uVb7
 yl2g==
X-Forwarded-Encrypted: i=1;
 AJvYcCUhXp4o/ac9zYKjwPOcYVFtdo0jkh59mUrGOJD3yBiydvLqte+logoAiYwyS+EkCWII8B9LVvhHqcLq@gnu.org
X-Gm-Message-State: AOJu0YwC10ZpueZJ6pyqwqJ5rdmoMrDkzMrRzkmzetnALozPzILROLZA
 WhnKSNEObKRlyFIdnveDn8OiX825JSPNEo//S8Zg0sep64zW27PI99b4+JMdsQ==
X-Gm-Gg: AZuq6aKy9Wp/6RxGt8ygLLXocpv3RjeUDnWy12JoVfkVvVEr9luZEYy7H9Pq1V+5daV
 NDeyYeXItoIx0CVHqfbbWQsgR2FL5XWaMFfr4BMHuocSN78AuoGNlFNBkzTOEi3xv+zXS8ZhcIm
 yequI5wNBh8XgHHPBiC23IIBeD+5XhjPak5u6e5laz73bhmg+IdETfm+oVieXAm+Z4H/ZUDEpRE
 W9eNxWBOUmQeYIZYCuaj61IW1X9j5ACx+DupK+mTQiMehQsI0gFZNPv8LFRHr/Pmwz2lP/kEj6/
 1ro7Rmq1YgktW0JKZzNZCepfweekk0nJhWb9vmW6qwoOm/SAZ020AjTUUC+grjDuWkoh7j3CVZv
 jcsmCzRsgpEgY6RCUYqxp2UlRN8aaduL/ktt+Ge38MvHfXJWyIZglzHgTwIvWMK876E9UnQNtVO
 JhxKIg0LPhjvO6xETleGZgt9n9HfXSJoq622+11w20js0gvWFGsTuv+Qg1jUHtE8pp
X-Received: by 2002:ac8:7fcd:0:b0:4ff:b231:eea8 with SMTP id
 d75a77b69052e-50691c60692mr35723821cf.14.1770902489811; 
 Thu, 12 Feb 2026 05:21:29 -0800 (PST)
Received: from ?IPV6:2602:47:d950:ab00:cab:299d:f504:59b1?
 ([2602:47:d950:ab00:cab:299d:f504:59b1])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-506847d77cesm35835331cf.3.2026.02.12.05.21.28
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 12 Feb 2026 05:21:29 -0800 (PST)
Message-ID: <2f701137-648b-422e-88f3-3f32031c175a@gmail.com>
Date: Thu, 12 Feb 2026 08:21:28 -0500
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/8] Improve ld.lld-21+ compatibility when building
 i386-pc target
To: Radoslav Kolev <radoslav.kolev@suse.com>
Cc: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org, floppym@gentoo.org
References: <cover.1770683931.git.nvinson234@gmail.com>
 <20260210154741.6zzavjzf3pr3qw2h@tomti.i.net-space.pl>
 <5d473776-e5dc-402e-8038-e395ae42821a@gmail.com>
 <CAPZ8gQtfcmCKaTmC99z0wF_M0jByOih4O7qaKuB2LrJuLZhoCA@mail.gmail.com>
Content-Language: en-US
From: Nicholas Vinson <nvinson234@gmail.com>
In-Reply-To: <CAPZ8gQtfcmCKaTmC99z0wF_M0jByOih4O7qaKuB2LrJuLZhoCA@mail.gmail.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::835;
 envelope-from=nvinson234@gmail.com; helo=mail-qt1-x835.google.com
X-Spam_score_int: -7
X-Spam_score: -0.8
X-Spam_bar: /
X-Spam_report: (-0.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FORGED_GMAIL_RCVD=1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMi8xMi8yNiAwMjo1MywgUmFkb3NsYXYgS29sZXYgd3JvdGU6Cj4gT24gV2VkLCBGZWIgMTEs
IDIwMjYgYXQgMToyOOKAr0FNIE5pY2hvbGFzIFZpbnNvbiA8bnZpbnNvIGluIGEgbGlua2VyCj4g
ZXJyb3IuIEZ1cnRoZXJtb3JlLAo+PiBUaGUgY2hhbmdlcyBmb3Igb2ZwYXRoLmMgYXJlIGEgYml0
IG1vcmUgaW52b2x2ZWQgYmVjYXVzZSB0aGUgb3JpZ2luYWwKPj4gY29kZSB3b3VsZCBtb2RpZnkg
dGhlIHN0cmluZyAnZWQnIHBvaW50ZWQgdG8uIFdpdGggQzIzLCBlZCBuZWVkcyB0byBiZSBhCj4+
ICdjb25zdCBjaGFyIConIGJlY2F1c2Ugc3lzZnNfcGF0aCBpcyBhICdjb25zdCBjaGFyIConLiBU
aGlzIGFsc28gbWVhbnMKPj4gdGhhdCB0aGUgbGluZSAiKnEgPSAnXDAnIiBpcyBubyBsb25nZXIg
dmFsaWQgYmVjYXVzZSB5b3UgY2Fubm90IHNhZmVseQo+PiBtb2RpZnkgYSBjb25zdCBjaGFyIHN0
cmluZy4KPiAKPiBJIG1heSBiZSBjb21wbGV0ZWx5IG1pc3Npbmcgc29tZXRoaW5nIGltcG9ydGFu
dCBoZXJlLCBidXQgSSBydW4gaW50bwo+IHRoZSBzYW1lIGlzc3VlIHRyeWluZyB0byBidWlsZCBh
Z2FpbnN0IGdsaWJjIDIuNDMgYW5kIG15IGZpeCBmb3IKPiBvZnBhdGguYyB3YXMgbGVzcyBpbnZh
c2l2ZS4gSSdtIHNlbmRpbmcgbXkgcGF0Y2ggaW4gYSByZXBseSwgcGxlYXNlCj4gaGF2ZSBhIGxv
b2suCgpJIHRoaW5rIHRoZSBpc3N1ZSBpcyBJIG1pc3NlZCB0aGUgeHN0cmR1cCgpIGNhbGwgb24g
bXkgZmlyc3QgcGFzcyAKdGhyb3VnaC4gVGhhdCBzYWlkLCBvbiByZS1ldmFsdWF0aW9uLCBJIGZp
bmQgdGhlIHhzdHJkdXAoKSBjYWxsIHRvIGJlIApzdXBlcmZsdW91cyBhbmQgcmVjb21tZW5kIHJl
bW92aW5nIGl0LiBJdCdzIHJlbW92YWwgd291bGQgYWxsb3cgdGhlIApmdW5jdGlvbiB0byBleGVj
dXRlIHdpdGhvdXQgcmVkdWNlZCBkeW5hbWljIG1lbW9yeSBhbGxvY2F0aW9uIChvbmx5IApzcGFj
ZSBmb3IgcGF0aCBpcyBuZWVkZWQpIGFuZCByZWR1Y2VzIHRoZSB0b3RhbCBudW1iZXIgb2Ygc3Ry
c3RyKCkgY2FsbHMgCnRvIDEuCgpJIHdhbnQgdG8gcmV2aWV3IG15IGNvbW1pdCBtZXNzYWdlcyBi
ZWZvcmUgcHVibGlzaGluZyB0aGUgcmV2aXNlZCBwYXRjaCAKKHdoaWNoIEknbGwgZG8gbGF0ZXIp
LgoKVGhhbmtzLApOaWNob2xhcyBWaW5zb24KCj4gCj4gUmVnYXJkcywKPiBSYWRvCgoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
