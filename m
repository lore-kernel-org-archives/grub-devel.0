Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 04491C54E60
	for <grub-devel@archiver.kernel.org>; Thu, 14 Mar 2024 13:37:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rklHD-0002OR-G7; Thu, 14 Mar 2024 09:37:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jbeulich@suse.com>) id 1rklHB-0002Nu-US
 for grub-devel@gnu.org; Thu, 14 Mar 2024 09:37:41 -0400
Received: from mail-ed1-x52d.google.com ([2a00:1450:4864:20::52d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jbeulich@suse.com>) id 1rklHA-0000Zc-2h
 for grub-devel@gnu.org; Thu, 14 Mar 2024 09:37:41 -0400
Received: by mail-ed1-x52d.google.com with SMTP id
 4fb4d7f45d1cf-568a5114881so507895a12.1
 for <grub-devel@gnu.org>; Thu, 14 Mar 2024 06:37:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1710423458; x=1711028258; darn=gnu.org;
 h=content-transfer-encoding:in-reply-to:autocrypt:from:references:cc
 :to:content-language:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to;
 bh=LRPBSc9tVTtYpmQX2XYGrzNR5RaaO3zD+OQAAHDOvQw=;
 b=ZFVLGhl9h1K6S7IL1itYaL93X8v9IZlLG8BLSlQ3A1Cj55WVNPXhyJMvIU9BgVnQBI
 xvgm1cjPJ+3TD6hDTe/5q5zE85uSfzxVcdjGLtsnMzhU5qi1ypLCp+aPeQWxCiCcdnEL
 CjHoaQTZnNSCi1nYYs3LDdL4Aa82KA2sOmHXx5IPl2fO24cUX9ia7nTvEx5nmzw+umw9
 rsnHILKFc7L+9SvxHR/WEpG7nAbhoMI2JJ/Iy9XMZMbQph58JeICzfBdKce1xDZ9dBJg
 oqyVHKKNrXi5/K4cT/Ws5ZtIlrIYU2az1qISFjA2JjedrZXW6PZNBerh9qThZ7GuonPF
 UeQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1710423458; x=1711028258;
 h=content-transfer-encoding:in-reply-to:autocrypt:from:references:cc
 :to:content-language:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=LRPBSc9tVTtYpmQX2XYGrzNR5RaaO3zD+OQAAHDOvQw=;
 b=cjaX3WWxOsWKfqeeG64oDbQhUOyyLSlCaIEJdCuEcYVTusbLuJ2GxBMMg5YM+XjEyC
 cWDvHR4zW6eaDeAQwAtrTyc9x05RHOTq2OrL2y3zOl4MD6Upv54zvBv8pdNRsOwPtuDm
 ogdW/nKKqHLJBCqsT05+ja7NjfHcS6ejF4cmH8bJY7t5gB8qb23RuTM9AFyu4VcCOFG6
 CYWQnEOzocRxS5safJq0QebcGSq/NrWMOlX72NClnKqsrp1jfXCE3gzivuNyK9XQKq3N
 rLsepZM2gQQisjGek3zVyhvuh6iGzvfK+d+8725tUEIsxhc6N4CG6cK/KjaKZdjEC/oj
 aKgQ==
X-Forwarded-Encrypted: i=1;
 AJvYcCU6EoB8hPMnJzPLgUhDF7fJtzbPf52VvvKNM78FofeF3sG0J5Wn273+fu4EGyiUFkSR2v091kI3KWIV0xOUam52Nc0=
X-Gm-Message-State: AOJu0YyJcmti8NDDzgK4r4+tjIYCr4deXEFHUvZBmL4Mbag4ZBajt93u
 dCqqGY4/pdIvIbF9SvMe+i5i4t1DwOxIIy3zvyGFByueurzijrJAsqy9LB0rXw==
X-Google-Smtp-Source: AGHT+IHj9RaEr/1IeBfRbWxPvhwnXm2Z4pLX6zJ4vTzphYNCb6jWQln9LpIlJvEyMmHgrJftx+i91g==
X-Received: by 2002:a05:6402:4586:b0:568:2505:93ad with SMTP id
 ig6-20020a056402458600b00568250593admr1218061edb.5.1710423458382; 
 Thu, 14 Mar 2024 06:37:38 -0700 (PDT)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 z20-20020aa7c654000000b005686184eb77sm723829edr.78.2024.03.14.06.37.37
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 14 Mar 2024 06:37:38 -0700 (PDT)
Message-ID: <d2be3727-3a94-408f-a751-e91792c9d15c@suse.com>
Date: Thu, 14 Mar 2024 14:37:37 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/7] multiboot2: Add load type header and support for the
 PE binary type
Content-Language: en-US
To: Ross Lagerwall <ross.lagerwall@citrix.com>
References: <20240313150748.791236-1-ross.lagerwall@citrix.com>
 <20240313150748.791236-2-ross.lagerwall@citrix.com>
 <c6e79962-0537-4ed8-b99f-f2614f5a7987@suse.com>
 <CAG7k0Ep6fDfjKXj-iwuGh=pF_BS-1EaT9kRm1xJTZ=bmt=3+rA@mail.gmail.com>
Autocrypt: addr=jbeulich@suse.com; keydata=
 xsDiBFk3nEQRBADAEaSw6zC/EJkiwGPXbWtPxl2xCdSoeepS07jW8UgcHNurfHvUzogEq5xk
 hu507c3BarVjyWCJOylMNR98Yd8VqD9UfmX0Hb8/BrA+Hl6/DB/eqGptrf4BSRwcZQM32aZK
 7Pj2XbGWIUrZrd70x1eAP9QE3P79Y2oLrsCgbZJfEwCgvz9JjGmQqQkRiTVzlZVCJYcyGGsD
 /0tbFCzD2h20ahe8rC1gbb3K3qk+LpBtvjBu1RY9drYk0NymiGbJWZgab6t1jM7sk2vuf0Py
 O9Hf9XBmK0uE9IgMaiCpc32XV9oASz6UJebwkX+zF2jG5I1BfnO9g7KlotcA/v5ClMjgo6Gl
 MDY4HxoSRu3i1cqqSDtVlt+AOVBJBACrZcnHAUSuCXBPy0jOlBhxPqRWv6ND4c9PH1xjQ3NP
 nxJuMBS8rnNg22uyfAgmBKNLpLgAGVRMZGaGoJObGf72s6TeIqKJo/LtggAS9qAUiuKVnygo
 3wjfkS9A3DRO+SpU7JqWdsveeIQyeyEJ/8PTowmSQLakF+3fote9ybzd880fSmFuIEJldWxp
 Y2ggPGpiZXVsaWNoQHN1c2UuY29tPsJgBBMRAgAgBQJZN5xEAhsDBgsJCAcDAgQVAggDBBYC
 AwECHgECF4AACgkQoDSui/t3IH4J+wCfQ5jHdEjCRHj23O/5ttg9r9OIruwAn3103WUITZee
 e7Sbg12UgcQ5lv7SzsFNBFk3nEQQCACCuTjCjFOUdi5Nm244F+78kLghRcin/awv+IrTcIWF
 hUpSs1Y91iQQ7KItirz5uwCPlwejSJDQJLIS+QtJHaXDXeV6NI0Uef1hP20+y8qydDiVkv6l
 IreXjTb7DvksRgJNvCkWtYnlS3mYvQ9NzS9PhyALWbXnH6sIJd2O9lKS1Mrfq+y0IXCP10eS
 FFGg+Av3IQeFatkJAyju0PPthyTqxSI4lZYuJVPknzgaeuJv/2NccrPvmeDg6Coe7ZIeQ8Yj
 t0ARxu2xytAkkLCel1Lz1WLmwLstV30g80nkgZf/wr+/BXJW/oIvRlonUkxv+IbBM3dX2OV8
 AmRv1ySWPTP7AAMFB/9PQK/VtlNUJvg8GXj9ootzrteGfVZVVT4XBJkfwBcpC/XcPzldjv+3
 HYudvpdNK3lLujXeA5fLOH+Z/G9WBc5pFVSMocI71I8bT8lIAzreg0WvkWg5V2WZsUMlnDL9
 mpwIGFhlbM3gfDMs7MPMu8YQRFVdUvtSpaAs8OFfGQ0ia3LGZcjA6Ik2+xcqscEJzNH+qh8V
 m5jjp28yZgaqTaRbg3M/+MTbMpicpZuqF4rnB0AQD12/3BNWDR6bmh+EkYSMcEIpQmBM51qM
 EKYTQGybRCjpnKHGOxG0rfFY1085mBDZCH5Kx0cl0HVJuQKC+dV2ZY5AqjcKwAxpE75MLFkr
 wkkEGBECAAkFAlk3nEQCGwwACgkQoDSui/t3IH7nnwCfcJWUDUFKdCsBH/E5d+0ZnMQi+G0A
 nAuWpQkjM1ASeQwSHEeAWPgskBQL
In-Reply-To: <CAG7k0Ep6fDfjKXj-iwuGh=pF_BS-1EaT9kRm1xJTZ=bmt=3+rA@mail.gmail.com>
Received-SPF: permerror client-ip=2a00:1450:4864:20::52d;
 envelope-from=jbeulich@suse.com; helo=mail-ed1-x52d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
From: Jan Beulich via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Jan Beulich <jbeulich@suse.com>, xen-devel@lists.xenproject.org,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMTQuMDMuMjAyNCAxMDozMCwgUm9zcyBMYWdlcndhbGwgd3JvdGU6Cj4gT24gVGh1LCBNYXIg
MTQsIDIwMjQgYXQgNzoyNOKAr0FNIEphbiBCZXVsaWNoIDxqYmV1bGljaEBzdXNlLmNvbT4gd3Jv
dGU6Cj4+Cj4+IE9uIDEzLjAzLjIwMjQgMTY6MDcsIFJvc3MgTGFnZXJ3YWxsIHdyb3RlOgo+Pj4g
SW4gYWRkaXRpb24gdG8gdGhlIGV4aXN0aW5nIGFkZHJlc3MgYW5kIEVMRiBsb2FkIHR5cGVzLCBz
cGVjaWZ5IGEgbmV3Cj4+PiBvcHRpb25hbCBQRSBiaW5hcnkgbG9hZCB0eXBlLiBUaGlzIG5ldyB0
eXBlIGlzIGEgdXNlZnVsIGFkZGl0aW9uIHNpbmNlCj4+PiBQRSBiaW5hcmllcyBjYW4gYmUgc2ln
bmVkIGFuZCB2ZXJpZmllZCAoaS5lLiB1c2VkIHdpdGggU2VjdXJlIEJvb3QpLgo+Pgo+PiBBbmQg
dGhlIGNvbnNpZGVyYXRpb24gdG8gaGF2ZSBFTEYgc2lnbmFibGUgKGJ5IHdoYXRldmVyIGV4dGVu
c2lvbiB0bwo+PiB0aGUgRUxGIHNwZWMpIHdlbnQgbm93aGVyZT8KPj4KPiAKPiBJJ20gbm90IHN1
cmUgaWYgeW91J3JlIHJlZmVycmluZyB0byBzb21lIG9uZ29pbmcgd29yayB0byBjcmVhdGUgc2ln
bmFibGUKPiBFTEZzIHRoYXQgSSdtIG5vdCBhd2FyZSBvZi4KClNvbWV0aGluZyBtdXN0IGhhdmUg
YmVlbiBpbnZlbnRlZCBhbHJlYWR5IHRvIG1ha2UgTGludXggbW9kdWxlcyBzaWduYWJsZS4KCj4g
SSBkaWRuJ3QgY2hvb3NlIHRoYXQgcm91dGUgYmVjYXVzZToKPiAKPiAqIFNpZ25lZCBQRSBiaW5h
cmllcyBhcmUgdGhlIGN1cnJlbnQgc3RhbmRhcmQgZm9yIFNlY3VyZSBCb290Lgo+IAo+ICogSGF2
aW5nIHNpZ25lZCBFTEYgYmluYXJpZXMgd291bGQgbWVhbiB0aGF0IGNvZGUgdG8gaGFuZGxlIHRo
ZW0gbmVlZHMKPiB0byBiZSBhZGRlZCB0byBTaGltIHdoaWNoIGNvbnRyYXZlbmVzIGl0cyBnb2Fs
cyBvZiBiZWluZyBzbWFsbCBhbmQKPiBzaW1wbGUgdG8gdmVyaWZ5LgoKQm90aCB0cnVlLCBidXQg
bmVpdGhlciBnb2VzIGVudGlyZWx5IHdpdGhvdXQgc2F5aW5nLCBJIHN1cHBvc2UuCgo+ICogSSBj
b3VsZCBiZSB3cm9uZyBvbiB0aGlzIGJ1dCB0byBteSBrbm93bGVkZ2UsIHRoZSBFTEYgZm9ybWF0
IGlzIG5vdAo+IGJlaW5nIGFjdGl2ZWx5IHVwZGF0ZWQgbm9yIGlzIHRoZSBzdGFuZGFyZCBvd25l
ZC9tYWludGFpbmVkIGJ5IGEKPiBzcGVjaWZpYyBncm91cCB3aGljaCBtYWtlcyB1cGRhdGluZyBp
dCBkaWZmaWN1bHQuCgpBbmQgUEUvQ09GRiBpc24ndCB1bmRlciBjb250cm9sIG9mIGEgcHVibGlj
IGVudGl0eSAvIGdyb3VwIGFmYWlrLCB3aGljaAptYXkgYmUgdmlld2VkIGFzIG5vIGJldHRlciwg
aWYgbm90IHdvcnNlLgoKPiAqIFRvb2xzIHdvdWxkIG5lZWQgdG8gYmUgdXBkYXRlZC9kZXZlbG9w
ZWQgdG8gYWRkIHN1cHBvcnQgZm9yIHNpZ25pbmcKPiBFTEYgYmluYXJpZXMgYW5kIGluc3BlY3Rp
bmcgdGhlIHNpZ25hdHVyZXMuCgpBcyBhYm92ZSwgeWVzIGluZGVlZC4KCkphbgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
