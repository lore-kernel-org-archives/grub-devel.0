Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 31BCCC54E5D
	for <grub-devel@archiver.kernel.org>; Thu, 14 Mar 2024 07:24:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rkfRh-0001Ul-Fh; Thu, 14 Mar 2024 03:24:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jbeulich@suse.com>) id 1rkfRf-0001UX-Ap
 for grub-devel@gnu.org; Thu, 14 Mar 2024 03:24:07 -0400
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jbeulich@suse.com>) id 1rkfRc-0001bR-ND
 for grub-devel@gnu.org; Thu, 14 Mar 2024 03:24:06 -0400
Received: by mail-ej1-x62d.google.com with SMTP id
 a640c23a62f3a-a28a6cef709so80013266b.1
 for <grub-devel@gnu.org>; Thu, 14 Mar 2024 00:24:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1710401042; x=1711005842; darn=gnu.org;
 h=content-transfer-encoding:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to;
 bh=4sDFUaYnqDqb/TMVYQI7f7jRxysLpxHHjCEPGJ6Lvyg=;
 b=a5iTBBGYCEBjH4myacXbmNF4qnKfd6d6g2sbY4iW9+9ZUcRf+GIAZuUlq/hgOHMkCQ
 xi2UurbTWRw4dAWFDFcuD02YW1LFYV8He3bCrszOdrj6P3H/5SJQJk2FFSL8RFOTyfM6
 Ff1XTA4HChG9+hbk0bBXfSU7KnT8XLGq/+XRlIZiembZIUbyKxKSkweiUeiuJxb+sFvv
 o9yMK0Uj1I+OdDOgs0IOfPP6z13jjxedf4nqvuyHvjkSmjNyVvE0R/sR0tjRn6vzZsBX
 kA0bFlIsbM3gMbJf7m2uVG2lL296/wToFjl8jVu+Cm9WfQKNjvWh+A+BZd37BRAfnBNX
 NVbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1710401042; x=1711005842;
 h=content-transfer-encoding:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=4sDFUaYnqDqb/TMVYQI7f7jRxysLpxHHjCEPGJ6Lvyg=;
 b=WJE6PI0vHvgGEmLx+a2oWrfMy9TjYzmGfc94suAiZXFtyyJcdRJSxfZmPGuG7rVwpf
 PEIPZdqMxqsXYfed0apu/DeYyOK0lH9DE5KMJt8OcyB07UVsUCQvAyZB70il8cn0Q/fC
 Z+azstWc/heUnje61oLQWAO959zvj0cDUSdBw9yS8vqY0YTnPuRvXhpRMfQkFV4yIUNz
 J67MoY0tfkuhd6gdrJZ+OQQPYB1ZyA8yTYXCrIArkV2fCKL6heSYJH8EUmwu6KwEjhy5
 gawLYnq8a1SayPW8/WccAPxa0Ldk7svelnHPcW5Vr/9qU8tCruBCmLAUzfA4a+SX1FNj
 LqCg==
X-Forwarded-Encrypted: i=1;
 AJvYcCXDFtpK3/1yhcHyz+ifK7LQuqsfn/deOZLVlCEceIgcqhUbGGWalQGRXdpWaIlVB9ey/jGAPeveLQ1RDyeRaTg9+O0=
X-Gm-Message-State: AOJu0YwPqlFSeHkHswHauBsPowizLWFz9tvtjss3JJThG5FDTp+9PXq6
 TcKQNMx3g1kq9lXg9AlAtn4cQw/YawamKwXbqNzPLqaveemNIN6WmtheqN7MAA==
X-Google-Smtp-Source: AGHT+IE2GSrgo1+8c4+6Fx6+UXTZLKakH6dZIJlaj7SOhEJgh4l4lKhn4uNNtJl/Zgzw/TZa9/oZ+g==
X-Received: by 2002:a17:906:e11:b0:a45:8b6d:9c92 with SMTP id
 l17-20020a1709060e1100b00a458b6d9c92mr649867eji.31.1710401042262; 
 Thu, 14 Mar 2024 00:24:02 -0700 (PDT)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 h25-20020a17090634d900b00a4519304f8bsm427417ejb.14.2024.03.14.00.24.01
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 14 Mar 2024 00:24:02 -0700 (PDT)
Message-ID: <c6e79962-0537-4ed8-b99f-f2614f5a7987@suse.com>
Date: Thu, 14 Mar 2024 08:24:00 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/7] multiboot2: Add load type header and support for the
 PE binary type
To: Ross Lagerwall <ross.lagerwall@citrix.com>
References: <20240313150748.791236-1-ross.lagerwall@citrix.com>
 <20240313150748.791236-2-ross.lagerwall@citrix.com>
Content-Language: en-US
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
In-Reply-To: <20240313150748.791236-2-ross.lagerwall@citrix.com>
Received-SPF: permerror client-ip=2a00:1450:4864:20::62d;
 envelope-from=jbeulich@suse.com; helo=mail-ej1-x62d.google.com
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

T24gMTMuMDMuMjAyNCAxNjowNywgUm9zcyBMYWdlcndhbGwgd3JvdGU6Cj4gSW4gYWRkaXRpb24g
dG8gdGhlIGV4aXN0aW5nIGFkZHJlc3MgYW5kIEVMRiBsb2FkIHR5cGVzLCBzcGVjaWZ5IGEgbmV3
Cj4gb3B0aW9uYWwgUEUgYmluYXJ5IGxvYWQgdHlwZS4gVGhpcyBuZXcgdHlwZSBpcyBhIHVzZWZ1
bCBhZGRpdGlvbiBzaW5jZQo+IFBFIGJpbmFyaWVzIGNhbiBiZSBzaWduZWQgYW5kIHZlcmlmaWVk
IChpLmUuIHVzZWQgd2l0aCBTZWN1cmUgQm9vdCkuCgpBbmQgdGhlIGNvbnNpZGVyYXRpb24gdG8g
aGF2ZSBFTEYgc2lnbmFibGUgKGJ5IHdoYXRldmVyIGV4dGVuc2lvbiB0bwp0aGUgRUxGIHNwZWMp
IHdlbnQgbm93aGVyZT8KCkphbgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0
dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
