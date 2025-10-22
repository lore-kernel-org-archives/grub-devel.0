Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C33EACCD195
	for <grub-devel@archiver.kernel.org>; Wed, 22 Oct 2025 04:30:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vBQUc-0000G0-J7; Wed, 22 Oct 2025 00:30:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1vBQUa-0000Fh-QG
 for grub-devel@gnu.org; Wed, 22 Oct 2025 00:30:32 -0400
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1vBQUX-00026e-VP
 for grub-devel@gnu.org; Wed, 22 Oct 2025 00:30:32 -0400
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-3f2cf786abeso4812300f8f.3
 for <grub-devel@gnu.org>; Tue, 21 Oct 2025 21:30:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1761107427; x=1761712227; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date:from:to:cc
 :subject:date:message-id:reply-to;
 bh=1Lh6nGjzZWLPCw472VrY4N1Y3A0xFVdvb3zf/kl59K4=;
 b=emgxmBNXROlVBJH+IwHz0oepB+tSYOTVzO8kWm3Qkdb6o7eq1sfAxDfu+6xDawAFCp
 6rn5V7DwKfhtn9fwrRNfnngiRgDXQJgVf1uSmF0sg9NxkZrtaGzGMtsFDy/GRF1VW342
 MheCIQ2an693FAO76s7JqwFGKF2np/+WhjC/UW5F7hmI3x3NW+GaKxCrYqmV18rIT4td
 fQBh3UDp3y7+EcU1QQFBC1omVFCHspGiswGhR8WZpQ7LM/Lnl+emr/0cvpXxAT6FEHoA
 LkhWZPoQsvISE1VLo6qNWryG5J4IFAugZK9UaSeFVEQKqnOreMCs5WL7zbcZXbujjJXe
 Aoqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1761107427; x=1761712227;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=1Lh6nGjzZWLPCw472VrY4N1Y3A0xFVdvb3zf/kl59K4=;
 b=u/+cYrlOcRVJCsTizo/7R+JwCukBnzyFaCpr+Uff6fWQiItOkKrXRCAAU1L/kATASz
 VGFp3Bmr1CxbevzNaUOm0YYQ5LjpEbLWY8qUt7ilDVyN96gVVberOrib4EZvbugjsC5f
 1r+8iIKPjszEKY9LES8XOrl3UAQjOMLlrhOmXr5LhsXNNbD/rSBBJdn9gQkXFzHLDpHk
 /ARkjWYNW7/KoEt/pzE6I+3dT4QpyyoOj/iopQLmv56V6b29/ajLgw1NQhooEa6a8g1u
 9RcKTFms6Ub3JWP5Sd4hAoFroQo2sD3zgVREub1lXh8fErd/N2t45ZgLFlhV1xQXRLHc
 lfog==
X-Gm-Message-State: AOJu0YycbnmKQSw/emVyiUpFNDv4aWsXXfs4/0WGz8V2WPFlPoAj86jJ
 9VNgXmoaRqurdw7zaJ537Gi0yB5eg+xsWAd3eKJRArkRASdPAsLMfz35l5pCMIwMcmk=
X-Gm-Gg: ASbGncthjCfftsDt35u2lYdI5zUt8ZgyL6nREowL7T0TM7CILFA+Zn+avGZ4jSvYXvS
 amdCUiDfn/94xCccNTU+YSrNX+RIweXvVuDoGL/jDs+R07ErTkYhOW6jNUidW6zvRc/DW0qf8Y0
 Pe02qsh8jnhKxPcqsFt4eKAxcHzd0byHASUjHtXqc/Z2YfcIUyCASM8Zgvc7SXMSyZPnWJBVYqn
 V0tcz6PyxPx2OxdScPGwPDG11nrm2o4HoS1JmBqOCO/gpLlwgP/UudcJ/dS8IC/5EZnz6Gykgb2
 KI6Y/zJGwY8om7KdwUxC0SVyOgmi0AkYln3m/sIZl9dNl6Sds1EkMc1BCSEix0ZycTeP1Wb6xaH
 fFuGKTgKiM6ltq++qzHPeHvhKhtZM52J7q4lpqRX7XNTQgUuBuj89dkadBaT6WnizQZoK2xbC85
 HRouPynlrsbjafR6GPWY8FcKyhEhZ2vEoN9AS3JEXYezP0WiVXc4VQyvCqR4e7VWJs/EL0
X-Google-Smtp-Source: AGHT+IFdGmmxsHZPVjWaCg+nhBf2YzLm3XeN9Tv3ywLc/Pi2N1gXXuzC0QlmN+U9qVcgogFhdwQt+A==
X-Received: by 2002:a5d:5f94:0:b0:425:856f:70ff with SMTP id
 ffacd0b85a97d-42704d99cf6mr14711106f8f.45.1761107426953; 
 Tue, 21 Oct 2025 21:30:26 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-b174-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:b174:7e57:58ff:fec7:948b])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-7a22ff157f4sm13229111b3a.6.2025.10.21.21.30.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 21 Oct 2025 21:30:26 -0700 (PDT)
Date: Wed, 22 Oct 2025 12:30:23 +0800
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v6 01/12] misc: add z length modifier support
Message-ID: <ibn43wklrrhdynejvypswbofatlvb7lxeq2y5cj3ruj4incjwg@zq2efjzqnnvv>
Mail-Followup-To: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org, 
 Neal Gompa <ngompa13@gmail.com>, Marta Lewandowska <mlewando@redhat.com>
References: <20251017090143.326215-1-mchang@suse.com>
 <20251017090143.326215-2-mchang@suse.com>
 <20251021151758.kuuetfsabik3nk2l@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251021151758.kuuetfsabik3nk2l@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::42f;
 envelope-from=mchang@suse.com; helo=mail-wr1-x42f.google.com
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, grub-devel@gnu.org,
 Neal Gompa <ngompa13@gmail.com>, Marta Lewandowska <mlewando@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBPY3QgMjEsIDIwMjUgYXQgMDU6MTc6NThQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIEZyaSwgT2N0IDE3LCAyMDI1IGF0IDA1OjAxOjMyUE0gKzA4MDAsIE1pY2hhZWwg
Q2hhbmcgdmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gPiBBZGQgc3VwcG9ydCBmb3IgdGhlICd6JyBs
ZW5ndGggbW9kaWZpZXIgaW4gdGhlIHByaW50ZiBjb2RlLiBUaGlzIGFsbG93cwo+ID4gcHJpbnRp
bmcgb2Ygc2l6ZV90IGFuZCBzc2l6ZV90IHZhbHVlcyB1c2luZyAlenUsICV6ZCBhbmQgcmVsYXRl
ZAo+ID4gZm9ybWF0cy4gVGhlIHBhcnNlciBtYXBzICd6JyB0byB0aGUgY29ycmVjdCBpbnRlZ2Vy
IHdpZHRoIGJhc2VkIG9uCj4gPiBzaXplb2YgKHNpemVfdCkuCj4gPgo+ID4gU2lnbmVkLW9mZi1i
eTogTWljaGFlbCBDaGFuZyA8bWNoYW5nQHN1c2UuY29tPgo+ID4gUmV2aWV3ZWQtYnk6IE5lYWwg
R29tcGEgPG5nb21wYTEzQGdtYWlsLmNvbT4KPiA+IFJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIg
PGRhbmllbC5raXBlckBvcmFjbGUuY29tPgo+ID4gLS0tCj4gPiAgZ3J1Yi1jb3JlL2tlcm4vbWlz
Yy5jIHwgMjAgKysrKysrKysrKysrKysrKysrKysKPiA+ICAxIGZpbGUgY2hhbmdlZCwgMjAgaW5z
ZXJ0aW9ucygrKQo+ID4KPiA+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9taXNjLmMgYi9n
cnViLWNvcmUva2Vybi9taXNjLmMKPiA+IGluZGV4IDJiNzkyMjM5My4uZmY2MTRhZGQ1IDEwMDY0
NAo+ID4gLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vbWlzYy5jCj4gPiArKysgYi9ncnViLWNvcmUva2Vy
bi9taXNjLmMKPiA+IEBAIC0yNiw2ICsyNiw3IEBACj4gPiAgI2luY2x1ZGUgPGdydWIvaTE4bi5o
Pgo+ID4gICNpbmNsdWRlIDxncnViL3R5cGVzLmg+Cj4gPiAgI2luY2x1ZGUgPGdydWIvY2hhcnNl
dC5oPgo+ID4gKyNpbmNsdWRlIDxzdGRkZWYuaD4KPiA+Cj4gPiAgdW5pb24gcHJpbnRmX2FyZwo+
ID4gIHsKPiA+IEBAIC03MzksNiArNzQwLDkgQEAgcGFyc2VfcHJpbnRmX2FyZ19mbXQgKGNvbnN0
IGNoYXIgKmZtdDAsIHN0cnVjdCBwcmludGZfYXJncyAqYXJncywKPiA+ICAgIENPTVBJTEVfVElN
RV9BU1NFUlQgKHNpemVvZiAobG9uZykgPD0gc2l6ZW9mIChsb25nIGxvbmcpKTsKPiA+ICAgIENP
TVBJTEVfVElNRV9BU1NFUlQgKHNpemVvZiAobG9uZyBsb25nKSA9PSBzaXplb2YgKHZvaWQgKikK
PiA+ICAJCSAgICAgICB8fCBzaXplb2YgKGludCkgPT0gc2l6ZW9mICh2b2lkICopKTsKPiA+ICsg
IENPTVBJTEVfVElNRV9BU1NFUlQgKHNpemVvZiAoc2l6ZV90KSA9PSBzaXplb2YgKHVuc2lnbmVk
KQo+ID4gKwkJICAgICAgIHx8IHNpemVvZiAoc2l6ZV90KSA9PSBzaXplb2YgKHVuc2lnbmVkIGxv
bmcpCj4gPiArCQkgICAgICAgfHwgc2l6ZW9mIChzaXplX3QpID09IHNpemVvZiAodW5zaWduZWQg
bG9uZyBsb25nKSk7Cj4gPgo+ID4gICAgZm10ID0gZm10MDsKPiA+ICAgIHdoaWxlICgoYyA9ICpm
bXQrKykgIT0gMCkKPiA+IEBAIC03NzMsMTEgKzc3NywxNyBAQCBwYXJzZV9wcmludGZfYXJnX2Zt
dCAoY29uc3QgY2hhciAqZm10MCwgc3RydWN0IHByaW50Zl9hcmdzICphcmdzLAo+ID4gIAlmbXQr
KzsKPiA+Cj4gPiAgICAgICAgYyA9ICpmbXQrKzsKPiA+ICsgICAgICBpZiAoYyA9PSAneicpCj4g
PiArCXsKPiA+ICsJICBjID0gKmZtdCsrOwo+ID4gKwkgIGdvdG8gZG9fY291bnQ7Cj4gPiArCX0K
PiA+ICAgICAgICBpZiAoYyA9PSAnbCcpCj4gPiAgCWMgPSAqZm10Kys7Cj4gPiAgICAgICAgaWYg
KGMgPT0gJ2wnKQo+ID4gIAljID0gKmZtdCsrOwo+ID4KPiA+ICsgZG9fY291bnQ6Cj4gPiAgICAg
ICAgc3dpdGNoIChjKQo+ID4gIAl7Cj4gPiAgCWNhc2UgJ3AnOgo+ID4gQEAgLTg3NCw2ICs4ODQs
MTQgQEAgcGFyc2VfcHJpbnRmX2FyZ19mbXQgKGNvbnN0IGNoYXIgKmZtdDAsIHN0cnVjdCBwcmlu
dGZfYXJncyAqYXJncywKPiA+ICAJICBjb250aW51ZTsKPiA+ICAJfQo+ID4KPiA+ICsgICAgICBp
ZiAoYyA9PSAneicpCj4gPiArCXsKPiA+ICsJICBjID0gKmZtdCsrOwo+ID4gKwkgIGlmIChzaXpl
b2YgKHNpemVfdCkgPT0gc2l6ZW9mICh1bnNpZ25lZCBsb25nKSkKPiA+ICsJICAgIGxvbmdmbXQg
PSAxOwo+ID4gKwkgIGVsc2UgaWYgKHNpemVvZiAoc2l6ZV90KSA9PSBzaXplb2YgKHVuc2lnbmVk
IGxvbmcgbG9uZykpCj4gPiArCSAgICBsb25nZm10ID0gMjsKPiAKPiBJIGhhdmUganVzdCByZWFs
aXplZCB3ZSBzaG91bGQgcHJvYmFibHkgaGF2ZToKPiAKPiAjaWZkZWYgR1JVQl9VVElMCj4gICBp
ZiAoc2l6ZW9mIChzaXplX3QpID09IHNpemVvZiAodW5zaWduZWQgbG9uZykpCj4gICAgIGxvbmdm
bXQgPSAxOwo+ICAgZWxzZSBpZiAoc2l6ZW9mIChzaXplX3QpID09IHNpemVvZiAodW5zaWduZWQg
bG9uZyBsb25nKSkKPiAgICAgbG9uZ2ZtdCA9IDI7Cj4gI2Vsc2UKPiAgIGlmIChzaXplb2YgKGdy
dWJfc2l6ZV90KSA9PSBzaXplb2YgKHVuc2lnbmVkIGxvbmcpKQo+ICAgICBsb25nZm10ID0gMTsK
PiAgIGVsc2UgaWYgKHNpemVvZiAoZ3J1Yl9zaXplX3QpID09IHNpemVvZiAodW5zaWduZWQgbG9u
ZyBsb25nKSkKPiAgICAgbG9uZ2ZtdCA9IDI7Cj4gI2VuZGlmCj4gCj4gU2FtZSBmb3IgQ09NUElM
RV9USU1FX0FTU0VSVCgpIGFib3ZlLgo+IAo+IElmIGl0IG1ha2VzIHNlbnNlIGZvciB5b3UgcGxl
YXNlIHBvc3QgdXBkYXRlZCBwYXRjaCBzZXQuIEkgd2FudCB0byBtZXJnZQo+IGl0IHRvbW9ycm93
Li4uCgpUaGUgdHlwZSBzaXplX3QgaXMgbm90IG9ubHkgdXNlZCBpbiBMaW51eCB1dGlsaXRpZXMg
YnV0IGFsc28gYnkgY29yZQpjb21wb25lbnRzIHRoYXQgaW1wb3J0IHNvdXJjZXMgZnJvbSBMaW51
eCBsaWJyYXJpZXMsIHN1Y2ggYXMgbGliZ2NyeXB0CmFuZCB6c3RkLCB3aGljaCBydW4gaW4gR1JV
QidzIGFyY2gtcGxhdGZvcm0gcHJlLWJvb3QgZW52aXJvbm1lbnQuCgpMaWtld2lzZSwgZ3J1Yl9z
aXplX3QgaXMgbm90IGxpbWl0ZWQgdG8gdGhlIHByZS1ib290IGNvbnRleHQgYnV0IGlzIGFsc28K
dXNlZCBpbiBMaW51eCB1dGlsaXRpZXMuCgpBcyBhIHJlc3VsdCwgdGhlaXIgc2NvcGUgaXMgbm90
IHJlc3RyaWN0ZWQgYnkgY29uZGl0aW9uYWwgY2hlY2tzLiBFYWNoCnR5cGUgc2hvdWxkIGZvbGxv
dyBpdHMgb3duIGVzdGFibGlzaGVkIGNvbnZlbnRpb24gZm9yIHBvcnRhYmxlIGZvcm1hdApzcGVj
aWZpZXJzOiAneicgZm9yIHNpemVfdCBhbmQgUFJJW3V4XUdSVUJfU0laRSBmb3IgZ3J1Yl9zaXpl
X3QuIFRoaXMKY2FuIGF2b2lkIGFtYmlndWl0eS4KClRoYW5rcywKTWljaGFlbAoKPiAKPiBEYW5p
ZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
