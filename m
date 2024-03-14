Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B78D9C54E67
	for <grub-devel@archiver.kernel.org>; Thu, 14 Mar 2024 14:33:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rkm8v-0000iM-Tq; Thu, 14 Mar 2024 10:33:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jbeulich@suse.com>) id 1rkm8q-0000gN-DS
 for grub-devel@gnu.org; Thu, 14 Mar 2024 10:33:09 -0400
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jbeulich@suse.com>) id 1rkm8n-00026v-W1
 for grub-devel@gnu.org; Thu, 14 Mar 2024 10:33:08 -0400
Received: by mail-ej1-x62f.google.com with SMTP id
 a640c23a62f3a-a466381b411so121259366b.2
 for <grub-devel@gnu.org>; Thu, 14 Mar 2024 07:33:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1710426783; x=1711031583; darn=gnu.org;
 h=content-transfer-encoding:in-reply-to:autocrypt:from:references:cc
 :to:content-language:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to;
 bh=QRzneQIbB1lWKpJoC5q0aXoJLsyRGUVQnNwFc8SYcz8=;
 b=gusm2j8dszURRwlx2SFMRaQDo0t/GRa58I9HkJv9sAWTFxD7ySU+ZcEEsJvyV+Kmcx
 Cq7a8pOS6myW63LZSvVHNCBhE/LWLMR2WGcihzDYkZ0sxt9Lod9qZILJRfzdk238MJoS
 sArw3/WQkJb+fKOVyUK56oon7eD3VDoK4UD9Z+A7cTvn8v/Lprozc17T60nmmcMbR0ke
 Aqe3iiyKJEdLHXEZL/OsL1GG0SVRHW0sBV+6q8YPPsUWw80uk0IetdrXfswAXHx0W1t7
 VGQEu3ZBbKkYm0NvLLQh3/u97h494cba2+ff8OkzBc886xAwR4ziXGgxz2rAgkJ0m5JN
 aTYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1710426783; x=1711031583;
 h=content-transfer-encoding:in-reply-to:autocrypt:from:references:cc
 :to:content-language:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=QRzneQIbB1lWKpJoC5q0aXoJLsyRGUVQnNwFc8SYcz8=;
 b=i1mwue0HjTxSOXZ2NiNuISuA1F5fpIGuPgWDWfn3SoXUIC7h3tbalHxNcWq1mUPqgt
 wx2H+x3X8IOJ2Wc6dcIZ3u7GUSKLKQRXumn4gzcwsjLKKASkh+tEKDwAmL6N6i5y0Lmi
 SAnOmPSW1aDLXRRLz/zM/6Welq0CGTU5hhO0NrTT6oY9RQpZ81at6ZNn9rFOW4IZHhGY
 1ciZXaAvVwvTnnSm4Zwmud7ZQv4ZmMbnhLRLNw5VOSBSeLwSk+lVg3HlnAI9qZijKyTY
 VRqSxz7AekqlkjTAta4i6Q1Rq3iNwJcdsjYPE2faBu7ANh4RX+sO/fszE1B0MODRT+2F
 YsAw==
X-Forwarded-Encrypted: i=1;
 AJvYcCW12V00gJS77HW69n2DVKjFoKGiL6u/cLkCSf0K7Fn2xLhUBuvu1qDuD/Tt76IPrEuB82h68lB5fN3SKmhe6CHeF/A=
X-Gm-Message-State: AOJu0YyScn+pY6+bnjrFsOCIzxQ6oUWc/SrgeGdDLUBPN1m4fCmPwtg5
 AFXuI6v9ES9Vugf4lqAl6s4uehT8wWpXAHYk67PuO0Rkct6BF0f/szZ55m5jcTid6zCXJUs+OMk
 =
X-Google-Smtp-Source: AGHT+IE/hyKjk4oxselP63p81n5F0QgPzuyAWalggblhlofF0UOzNbsSYDYrVITmuTXodkKqJqyyZw==
X-Received: by 2002:a17:907:d40d:b0:a43:49ca:2473 with SMTP id
 vi13-20020a170907d40d00b00a4349ca2473mr947071ejc.0.1710426782891; 
 Thu, 14 Mar 2024 07:33:02 -0700 (PDT)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 v23-20020a1709067d9700b00a4663a7120asm758327ejo.166.2024.03.14.07.33.02
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 14 Mar 2024 07:33:02 -0700 (PDT)
Message-ID: <b9709a9e-841d-4dfa-ad40-db2a2ffde95c@suse.com>
Date: Thu, 14 Mar 2024 15:33:01 +0100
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
 <d2be3727-3a94-408f-a751-e91792c9d15c@suse.com>
 <CAG7k0EoHs7WZrgL4ixZWvfc1VUv40pQe=qt8WTLMdQhBv54ngA@mail.gmail.com>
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
In-Reply-To: <CAG7k0EoHs7WZrgL4ixZWvfc1VUv40pQe=qt8WTLMdQhBv54ngA@mail.gmail.com>
Received-SPF: permerror client-ip=2a00:1450:4864:20::62f;
 envelope-from=jbeulich@suse.com; helo=mail-ej1-x62f.google.com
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

T24gMTQuMDMuMjAyNCAxNToyNCwgUm9zcyBMYWdlcndhbGwgd3JvdGU6Cj4gT24gVGh1LCBNYXIg
MTQsIDIwMjQgYXQgMTozN+KAr1BNIEphbiBCZXVsaWNoIDxqYmV1bGljaEBzdXNlLmNvbT4gd3Jv
dGU6Cj4+IE9uIDE0LjAzLjIwMjQgMTA6MzAsIFJvc3MgTGFnZXJ3YWxsIHdyb3RlOgo+Pj4gT24g
VGh1LCBNYXIgMTQsIDIwMjQgYXQgNzoyNOKAr0FNIEphbiBCZXVsaWNoIDxqYmV1bGljaEBzdXNl
LmNvbT4gd3JvdGU6Cj4+Pj4gT24gMTMuMDMuMjAyNCAxNjowNywgUm9zcyBMYWdlcndhbGwgd3Jv
dGU6Cj4+Pj4+IEluIGFkZGl0aW9uIHRvIHRoZSBleGlzdGluZyBhZGRyZXNzIGFuZCBFTEYgbG9h
ZCB0eXBlcywgc3BlY2lmeSBhIG5ldwo+Pj4+PiBvcHRpb25hbCBQRSBiaW5hcnkgbG9hZCB0eXBl
LiBUaGlzIG5ldyB0eXBlIGlzIGEgdXNlZnVsIGFkZGl0aW9uIHNpbmNlCj4+Pj4+IFBFIGJpbmFy
aWVzIGNhbiBiZSBzaWduZWQgYW5kIHZlcmlmaWVkIChpLmUuIHVzZWQgd2l0aCBTZWN1cmUgQm9v
dCkuCj4+Pj4KPj4+PiBBbmQgdGhlIGNvbnNpZGVyYXRpb24gdG8gaGF2ZSBFTEYgc2lnbmFibGUg
KGJ5IHdoYXRldmVyIGV4dGVuc2lvbiB0bwo+Pj4+IHRoZSBFTEYgc3BlYykgd2VudCBub3doZXJl
Pwo+Pj4KPj4+IEknbSBub3Qgc3VyZSBpZiB5b3UncmUgcmVmZXJyaW5nIHRvIHNvbWUgb25nb2lu
ZyB3b3JrIHRvIGNyZWF0ZSBzaWduYWJsZQo+Pj4gRUxGcyB0aGF0IEknbSBub3QgYXdhcmUgb2Yu
Cj4+Cj4+IFNvbWV0aGluZyBtdXN0IGhhdmUgYmVlbiBpbnZlbnRlZCBhbHJlYWR5IHRvIG1ha2Ug
TGludXggbW9kdWxlcyBzaWduYWJsZS4KPiAKPiBMaW51eCBtb2R1bGUgc2lnbmF0dXJlcyBvcGVy
YXRlIG91dHNpZGUgb2YgdGhlIEVMRiBjb250YWluZXIuIEluIGZhY3QsCj4gQUZBSUsgdGhlIGFj
dHVhbCBzaWduZWQgY29udGVudCBjb3VsZCBiZSBhbnl0aGluZy4gVGhlIGZpbGUgZm9ybWF0IGlz
Ogo+IAo+ICogQ29udGVudCAoaS5lLiBFTEYgYmluYXJ5KQo+ICogU2lnbmF0dXJlIG9mIGNvbnRl
bnQgaW4gUEtDUzcgZm9ybWF0Cj4gKiBTaWduYXR1cmUgaW5mbywgaW5jbHVkaW5nIHNpZ25hdHVy
ZSBsZW5ndGgKPiAqIE1hZ2ljIG1hcmtlcjogIn5Nb2R1bGUgc2lnbmF0dXJlIGFwcGVuZGVkflxu
Igo+IAo+IFRoaXMga2luZCBvZiBhcnJhbmdlbWVudCBkb2VzIGluZGVlZCB3b3JrIGJ1dCBpdCBp
cyBmcmFnaWxlLiBTaW5jZSB0aGUKPiBzaWduYXR1cmUgaXMgb24gdGhlIGVudGlyZSBjb250ZW50
cyBhbmQgdG9vbHMgdGhhdCB1bmRlcnN0YW5kIEVMRiBkb24ndAo+IHBhcnNlIHRoZSBzaWduYXR1
cmUsIGFueSB0cmFuc2Zvcm1hdGlvbiBvZiB0aGUgYmluYXJ5IChlLmcuIHRvCj4gc3RyaXAgb3V0
IGRlYnVnaW5mbykgd2lsbCBjYXVzZSB0aGUgc2lnbmF0dXJlIHRvIGJlIGxvc3QgLyBpbnZhbGlk
YXRlZC4KClRoaXMgbG9va3MgZXh0cmVtZWx5IHBvb3IgdG8gbWUsIHNvIC4uLgoKPiBOZXZlcnRo
ZWxlc3MsIHRoaXMgY291bGQgc3RpbGwgYmUgYW4gb3B0aW9uIGZvciBYZW4gaWYgdGhpcyBpcwo+
IGRlZW1lZCB0byBiZSBhIHByZWZlcnJlZCBzb2x1dGlvbiBieSBvdGhlcnMuIEl0IHdvdWxkIGJl
IGdvb2QgdG8gaGVhcgo+IHNvbWUgb3BpbmlvbnMgb24gdGhpcy4KCi4uLiBJJ2QgcmF0aGVyIG5v
dCBzZWUgdGhpcyB1c2VkIGZvciBYZW4uCgpKYW4KCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
