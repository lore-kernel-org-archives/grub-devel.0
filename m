Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 21875C2BD09
	for <grub-devel@archiver.kernel.org>; Wed,  3 Jul 2024 14:26:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sP0vo-0002pD-TI; Wed, 03 Jul 2024 10:26:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sairon@sairon.cz>) id 1sP0vn-0002nk-77
 for grub-devel@gnu.org; Wed, 03 Jul 2024 10:25:59 -0400
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <sairon@sairon.cz>) id 1sP0vl-0007nf-Eg
 for grub-devel@gnu.org; Wed, 03 Jul 2024 10:25:58 -0400
Received: by mail-ej1-x62e.google.com with SMTP id
 a640c23a62f3a-a70c0349b64so715003866b.1
 for <grub-devel@gnu.org>; Wed, 03 Jul 2024 07:25:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sairon.cz; s=google; t=1720016754; x=1720621554; darn=gnu.org;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to;
 bh=Swgi9d8UqKGIzhvew/qPTfQT9A807saRhEuW95slDnE=;
 b=WPhsP2jeHTkDc7shFcoslw2hu87RidWOSRffKgRf/bAXxUXWBkwO3elGePToOKphlW
 hPRUVlzMbxQUYgh1bjWF2/uSb1v6buW0h/5+Jf97qqrk0t9aBxLfxcqklEGjED7IXic8
 +C34H6vE5X603WCcNUOujwAd9c1YAhTfFdOKluBLy9W+QORkZ7YpcolnDHXb0Xtpapus
 B94zvifFdxHdjvzf3smM/3dnb4x6ebSi6gZNActFYASua8n/z6RkQ3q+ucUdZMd4Avfy
 3/SFMmKXctcmvSY5md26aoOxgvXmzozXAXyrxngZXjXUaEPe6t+jq9PYvSgpd27oqm1Y
 MdGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1720016754; x=1720621554;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=Swgi9d8UqKGIzhvew/qPTfQT9A807saRhEuW95slDnE=;
 b=MAO3lv6NYIaJiv0bDpmwdcpX+JU6Yv6k2MA6IXjbq2DPxJkb5FpNrNl3EwdbyRnjSW
 2rKrMYduN7qE0Hi7opjwZA924o0EDhmxAXw0rW4ADXR4W7NfsCgN2IBpIx/RTAk+9wG0
 0nDCzSenlmIftodMyek1xkwPCsnUSEWaE4MVjgj1A2ilU0XjR63R8V/tAPCbL6PqCyoF
 1gz5AiKYljmfTZlmtqW1LwIUl+sPHVTgfEMP20thvoj5vgZyN+sFKTKyE18mat7rLSBB
 FfpcfZSDT/ghXOxPS4VWZzGohbSW6izAjAjgf6e80tuqWaUK/1eWQ8D+om/cp8NCgysJ
 ZfOw==
X-Gm-Message-State: AOJu0YyysgPCX2m/zbfy7vCJciWMkW68IYi/sGaX8D1FweM/Q3BEq918
 D5sPaDOARWLhs318K47+I4A7A8FHzO4jQyV+stEYorWnPqjvwPVoPA4pl4lO3mM=
X-Google-Smtp-Source: AGHT+IFMSQ3UKsDgnxiBOZOuBU1lAsHib1JW3MWieMWdEEjELhpJ12ca9/EttiO5a8Ovw2rrax0e+Q==
X-Received: by 2002:a17:906:6898:b0:a6f:2ee7:b21a with SMTP id
 a640c23a62f3a-a75144a7a7fmr726825266b.65.1720016754358; 
 Wed, 03 Jul 2024 07:25:54 -0700 (PDT)
Received: from [192.168.127.42] (ip-89-103-66-201.bb.vodafone.cz.
 [89.103.66.201]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-a75390ca05fsm199185266b.92.2024.07.03.07.25.53
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 03 Jul 2024 07:25:53 -0700 (PDT)
Message-ID: <42a10166-959c-46f1-9a88-5efc537cc58c@sairon.cz>
Date: Wed, 3 Jul 2024 16:25:53 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] Re: [PATCH v4 5/5] efi: Use generic EFI loader for
 x86_64 and i386
To: Ard Biesheuvel <ardb@kernel.org>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>,
 Glenn Washburn <development@efficientek.com>, Stefan Agner <stefan@agner.ch>
References: <20230523153145.822782-1-ardb@kernel.org>
 <20230523153145.822782-6-ardb@kernel.org>
 <1f418572-0028-423f-a9fc-bc788d091e2a@sairon.cz>
 <CAMj1kXGkoWf-Q-wQWvY+s7bhr3j47VSY0U_KdxopHdmLCWYbzQ@mail.gmail.com>
 <53670c23-fcfd-430f-9b1b-079049801a5d@sairon.cz>
 <CAMj1kXEOn_xdquYTBXof0JAjfBVrSZJ+C3kXpHHspw8AzApuTA@mail.gmail.com>
Content-Language: en-US
From: =?UTF-8?B?SmFuIMSMZXJtw6Fr?= <sairon@sairon.cz>
In-Reply-To: <CAMj1kXEOn_xdquYTBXof0JAjfBVrSZJ+C3kXpHHspw8AzApuTA@mail.gmail.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::62e;
 envelope-from=sairon@sairon.cz; helo=mail-ej1-x62e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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

SGkgQXJkCgpPbiAyOC4gMDYuIDI0IDE5OjI4LCBBcmQgQmllc2hldXZlbCB3cm90ZToKPiBHaXZl
biB0aGF0IHlvdSBjYXJyeSB5b3VyIG93biBHUlVCIGJ1aWxkLCBJIHdvdWxkIHJlY29tbWVuZCBy
ZXZlcnRpbmcKPiB0byBub24tRUZJIHN0dWIgYm9vdCBmb3IgYWZmZWN0ZWQgQXRvbSBzeXN0ZW1z
LCBpZGVudGlmaWVkIGJ5IERNSQo+IGRhdGEsIHdoaWNoIHNob3VsZCBiZSBlYXN5IHRvIGFjY2Vz
cyBvbiBzdWNoIHN5c3RlbXMuCj4gCj4gTG9vayBmb3IgJ2dvdG8gZmFsbGJhY2snIGluIHRoZSBl
eGlzdGluZyBsb2FkZXIgbG9naWMgaW4KPiBncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jIC0g
eW91J2QgbmVlZCB0byBqdW1wIHRvIHRoZSBzYW1lIHBvaW50IHRvCj4gdXNlIHRoZSBHUlVCIDIu
MDYgbG9naWMgZm9yIHN5c3RlbXMgdGhhdCBmYWlsIHRoYXQgY2Fubm90IGxvYWQgdGhlIEVGSQo+
IHN0dWIga2VybmVsIGltYWdlLgoKVGhhbmtzIGZvciB0aGUgc3VnZ2VzdGlvbiwgdGhhdCBzb3Vu
ZHMgbGlrZSBhIG1vcmUgYWNjZXB0YWJsZSBzb2x1dGlvbiAKKHRoYW4gdGhlIHJldmVydCkuIEhv
d2V2ZXIsIHdvdWxkIGEgcXVpcmsgbGlrZSB0aGF0IGJlIGFjY2VwdGFibGUgaW4gCnVwc3RyZWFt
IGNvZGUgYXMgd2VsbD8gSW4gbG9uZyB0ZXJtLCB3ZSdkIGxpa2UgdG8gb25seSBzdXBwb3J0IGhh
cmR3YXJlIAp0aGF0IGlzIHN1cHBvcnRlZCBpbiB1cHN0cmVhbSwgaW5zdGVhZCBvZiB0YWtpbmcg
dGhlIG1haW50ZW5hbmNlIGJ1cmRlbiAKb2YgY2FycnlpbmcgY3VzdG9tIHBhdGNoZXMgaW5kZWZp
bml0ZWx5LCBzbyBpZiBpdCBpcyBHUlVCJ3MgbWFpbnRhaW5lcnMnIApkZWNpc2lvbiB0byBhYmFu
ZG9uIHN1cHBvcnQgZm9yIG9sZCBidWdneSBoYXJkd2FyZSwgd2Ugc2hhbGwgZGVjbGFyZSBpdCAK
YWJhbmRvbmVkIGFzIHdlbGwuCgo+IE91dCBvZiBjdXJpb3NpdHkgLSB0aGVzZSBhcmUgYWxsIHg4
Nl82NCBBdG9tcyByaWdodD8gSG93IG9sZCBhcmUgdGhleT8KClllcywgdGhleSBhcmUsIGUuZy4g
QXRvbSBENTI1IFsxXSwgYnV0IGZyb20gdGhlIHJlcG9ydHMgd2UndmUgcmVjZWl2ZWQgCml0IHNl
ZW1zIHRoZSBwcm9ibGVtIGlzIHdpdGggdGhlIE5NMTAgY2hpcHNldCBbMl0gaW4gZ2VuZXJhbCAo
YXMgSSAKc3RhdGVkIGluIHRoZSBmaXJzdCBtZXNzYWdlIGluIHRoZSB0aHJlYWQpLiBUaGV5IGFy
ZSB+MTQgeWVhcnMgb2xkIHNvIApwcmV0dHkgYXJjaGFpYyBJJ2Qgc2F5IE86LSkKClJlZ2FyZHMs
CkphbgoKWzFdIApodHRwczovL2Fyay5pbnRlbC5jb20vY29udGVudC93d3cvdXMvZW4vYXJrL3By
b2R1Y3RzLzQ5NDkwL2ludGVsLWF0b20tcHJvY2Vzc29yLWQ1MjUtMW0tY2FjaGUtMS04MC1naHou
aHRtbApbMl0gCmh0dHBzOi8vd3d3LmludGVsLmNvbS9jb250ZW50L3d3dy91cy9lbi9wcm9kdWN0
cy9za3UvNDc2MTAvaW50ZWwtbm0xMC1leHByZXNzLWNoaXBzZXQvc3BlY2lmaWNhdGlvbnMuaHRt
bAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
