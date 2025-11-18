Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0737CCEBF93
	for <grub-devel@archiver.kernel.org>; Tue, 18 Nov 2025 08:03:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vLGfm-0004pf-PS; Tue, 18 Nov 2025 03:02:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1vLGfe-0004nq-Rd
 for grub-devel@gnu.org; Tue, 18 Nov 2025 03:02:39 -0500
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1vLGfc-0003AF-Vb
 for grub-devel@gnu.org; Tue, 18 Nov 2025 03:02:38 -0500
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-477632b0621so33813295e9.2
 for <grub-devel@gnu.org>; Tue, 18 Nov 2025 00:02:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1763452955; x=1764057755; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date:from:to:cc
 :subject:date:message-id:reply-to;
 bh=+GcCHrrbfO7o9Gy99hmCEFaApgADqLqMXJ6hqvj8k/U=;
 b=AQwFjyRXOQWjFsX5WbryHEyNSzyAYBdA9bWyNSpOBeJUgNdLCuYy9s6ZNwgEVx3I7S
 TuQ76kgAWJIoEUv8y7547oxSBfAZJ+0lhLSizo/whC17pMkfw6xr0o3dXErn9WhxW4oW
 APoZ8pA8hTpRUwYQbnNr4AOzA2XMD49Ab8Y0q2292CHzUKuVKvRutt/u7NguRJYRPiDu
 q8Lvm8XB7hAuyJAsItN2/4ZQjBFMiX90dKmjG8/9IrcgXPMPDl2XL0zYRt+n0fcih4jB
 CHYFKfhRius/rga8qBKd/EtPWfDwH8I2fq0J4xNQZ/5R+fqXY7LwVhJ0GJRdL7X2o9Yu
 uMEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763452955; x=1764057755;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=+GcCHrrbfO7o9Gy99hmCEFaApgADqLqMXJ6hqvj8k/U=;
 b=UAc7AfRHgwsDTGt3yWVbTTTr1nvnyGitWcor9tGLY+ZtHN2RNr+fTUyKib7+7374UE
 j84kOJCzW9qyPdEV84BZaEReX9pMVfv/0odMeEtpremkfkxtIZ3cYnHd+UT4p39p6Z7Q
 BB5NULVXFnTBIAJHZPBpZeqJ8eiApNv5cKxDYUArjTM2SdgGUiNa8rjza4ltfDqKwZZL
 LLmYCc8hV1QS4deobv8nOOpx1fdktLZwHXxSgfJs0JxnbAtZvAF6MS84+z/f2xziZNuk
 7LGOW41R8xhRjNyEc3Baz6seIwcEOIduidPL/6nBCue8pFvaH18J97teS0LNE1n0G3Gx
 5wYA==
X-Gm-Message-State: AOJu0YyUqLvW9mJDm/kiRjqPnv3FsUj91dVEStrbNJLI/85vKOVzkuMi
 h3nEyLu0sXtcO2Ym5F2OJyQXgnKLKVwFccgLz3LC3dBxWzfeD+nknIid3UmZ6JvMQMY=
X-Gm-Gg: ASbGncucc7usTEwm5L6wGBIsAOLHfldDTxNIjYXO7VDEaJS9+HoJdBg56E+tDBSBS13
 d1da2HAAx9nTzAfBgB6bq7lnBrhWQNUWZMBQprfRgL4fjcB5l3NFV6B5oqCPRcqoljlG0xCvXqg
 Px9Xq22DIXsEVGX8hs2qSkKIrmG7Vs4R2GxG7etAv8Fwc1hf0APhL9t2LNDtqEV/w6NAS0yOdAL
 eXwGTdUhIEeIY24VhqeYL+IjyTZxZX6jpG0kjsm0gbVOoCimfl+MVhVChBFdOGsQu1Svl56HxnI
 DKD96jJUSwkxgOKwj3QMvcfj95pJrRXZaM4X4SgHuPfJmWYwL3EkUmfjwTwKloNbrFq1KXpuhZu
 Y8bnB5KfbchkuF+0Nj2+HiMjr5+xkuCCeNgtWsscAusatZangHLFswQD2OOdRPXOi5TooW6c2cm
 VcThnWRFsscVgMJW+mQ4RUEmDZ9eZdwqjySnE79MZ60nZ4FQfsFUNp2vughVwoPdBHp8oLl8XaS
 9hKpBs=
X-Google-Smtp-Source: AGHT+IFEB2ZJTfDuWUXonAKyMkUQs7b/jEUsdXiaYkqpu6tPimOzrWS9THMNZfCw0KFrEl/jWFdu2Q==
X-Received: by 2002:a05:600c:8010:b0:477:abea:9023 with SMTP id
 5b1f17b1804b1-477abea9258mr5867695e9.9.1763452955159; 
 Tue, 18 Nov 2025 00:02:35 -0800 (PST)
Received: from localhost
 (2001-b011-300c-d125-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:d125:7e57:58ff:fec7:948b])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-343e0794e56sm21108149a91.10.2025.11.18.00.02.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 18 Nov 2025 00:02:34 -0800 (PST)
Date: Tue, 18 Nov 2025 16:02:32 +0800
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v2] blsuki: Fix grub_errno leakage in
 blsuki_is_default_entry()
Message-ID: <trd6457p77swposxan366362wplgyr2onuvxs4ojdtvv25ynf6@c4kgjkdg6usz>
Mail-Followup-To: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org
References: <20251111064920.199446-1-mchang@suse.com>
 <20251117170622.htqmgvypct6ziajv@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251117170622.htqmgvypct6ziajv@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::332;
 envelope-from=mchang@suse.com; helo=mail-wm1-x332.google.com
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
Cc: Michael Chang <mchang@suse.com>, grub-devel@gnu.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBOb3YgMTcsIDIwMjUgYXQgMDY6MDY6MjJQTSArMDEwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIFR1ZSwgTm92IDExLCAyMDI1IGF0IDAyOjQ5OjIwUE0gKzA4MDAsIE1pY2hhZWwg
Q2hhbmcgdmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gPiBUaGUgZ3J1Yl9zdHJ0b2woKSBjYWxsIGlu
IGJsc3VraV9pc19kZWZhdWx0X2VudHJ5KCkgY2FuIHNldCBncnViX2Vycm5vCj4gPiB0byBlaXRo
ZXIgR1JVQl9FUlJfQkFEX05VTUJFUiBvciBHUlVCX0VSUl9PVVRfT0ZfUkFOR0UgaWYgdGhlIGlu
cHV0Cj4gPiBzdHJpbmcgaXMgaW52YWxpZCBvciBvdXQgb2YgcmFuZ2UuCj4gPgo+ID4gVGhpcyBl
cnJubyB2YWx1ZSBpcyBjdXJyZW50bHkgbGVmdCB1bmNsZWFyZWQsIHdoaWNoIGNhbiBsZWFkIHRv
Cj4gPiB1bmV4cGVjdGVkIGJlaGF2aW9yIGluIHN1YnNlcXVlbnQgZnVuY3Rpb25zIHRoYXQgcmVs
eSBvbiBjaGVja2luZwo+ID4gY3VycmVudCBzdGF0ZSBvZiBncnViX2Vycm5vLgo+ID4KPiA+IENs
ZWFyIGdydWJfZXJybm8gYW5kIHJldHVybiBmYWxzZSB3aGVuIEdSVUJfRVJSX0JBRF9OVU1CRVIg
b3IKPiA+IEdSVUJfRVJSX09VVF9PRl9SQU5HRSBpcyBlbmNvdW50ZXJlZC4gVGhpcyBlbnN1cmVz
IHRoYXQgdGhlIGVycm9yIGlzCj4gPiBoYW5kbGVkIGFzIGZhbHNlIHJldHVybiBhbmQgbm8gZ3J1
Yl9lcnJubyBsZWFrYWdlLgo+ID4KPiA+IFNpZ25lZC1vZmYtYnk6IE1pY2hhZWwgQ2hhbmcgPG1j
aGFuZ0BzdXNlLmNvbT4KPiA+IFJldmlld2VkLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhh
a2FyQGxpbnV4LmlibS5jb20+Cj4gPiBSZXZpZXdlZC1ieTogQXZuaXNoIENob3VoYW4gPGF2bmlz
aEBsaW51eC5pYm0uY29tPgo+ID4gLS0tCj4gPiAgZ3J1Yi1jb3JlL2NvbW1hbmRzL2Jsc3VraS5j
IHwgNiArKysrKysKPiA+ICAxIGZpbGUgY2hhbmdlZCwgNiBpbnNlcnRpb25zKCspCj4gPgo+ID4g
ZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYyBiL2dydWItY29yZS9jb21t
YW5kcy9ibHN1a2kuYwo+ID4gaW5kZXggMjFkNzY3ZjA1Li44YTM0NDYzMzYgMTAwNjQ0Cj4gPiAt
LS0gYS9ncnViLWNvcmUvY29tbWFuZHMvYmxzdWtpLmMKPiA+ICsrKyBiL2dydWItY29yZS9jb21t
YW5kcy9ibHN1a2kuYwo+ID4gQEAgLTE1MTAsNiArMTUxMCwxMiBAQCBibHN1a2lfaXNfZGVmYXVs
dF9lbnRyeSAoY29uc3QgY2hhciAqZGVmX2VudHJ5LCBncnViX2Jsc3VraV9lbnRyeV90ICplbnRy
eSwgaW50Cj4gPiAgICAgIHJldHVybiB0cnVlOwo+ID4KPiA+ICAgIGRlZl9pZHggPSBncnViX3N0
cnRvbCAoZGVmX2VudHJ5LCAmZGVmX2VudHJ5X2VuZCwgMCk7Cj4gPiArICBpZiAoZ3J1Yl9lcnJu
byA9PSBHUlVCX0VSUl9CQURfTlVNQkVSIHx8IGdydWJfZXJybm8gPT0gR1JVQl9FUlJfT1VUX09G
X1JBTkdFKQo+ID4gKyAgICB7Cj4gPiArICAgICAgZ3J1Yl9lcnJubyA9IEdSVUJfRVJSX05PTkU7
Cj4gPiArICAgICAgcmV0dXJuIGZhbHNlOwo+ID4gKyAgICB9Cj4gCj4gSSB3b3VsZCB1bmNvbmRp
dGlvbmFsbHkgcmVzZXQgZ3J1Yl9lcnJubyB0byBHUlVCX0VSUl9OT05FIGFuZCBiZSBkb25lLgoK
T0suIEl0IG1ha2VzIHNlbnNlIHRvIG1lLgoKVGhhbmtzLApNaWNoYWVsCgo+IAo+ID4gICAgaWYg
KCpkZWZfZW50cnlfZW5kICE9ICdcMCcgfHwgZGVmX2lkeCA8IDAgfHwgZGVmX2lkeCA+IEdSVUJf
SU5UX01BWCkKPiA+ICAgICAgcmV0dXJuIGZhbHNlOwo+IAo+IERhbmllbAoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
