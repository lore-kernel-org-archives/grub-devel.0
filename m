Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4C6ECCCF9E3
	for <grub-devel@archiver.kernel.org>; Tue, 11 Nov 2025 04:38:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vIg8x-00081l-Og; Mon, 10 Nov 2025 23:38:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1vIg8v-00080q-S2
 for grub-devel@gnu.org; Mon, 10 Nov 2025 23:38:10 -0500
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1vIg8u-00058q-3a
 for grub-devel@gnu.org; Mon, 10 Nov 2025 23:38:09 -0500
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-477619f8ae5so28340785e9.3
 for <grub-devel@gnu.org>; Mon, 10 Nov 2025 20:38:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1762835887; x=1763440687; darn=gnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:mail-followup-to:message-id:subject:cc:to
 :from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=BP0gVRxUjXRr8bykouRZamJkORozztBzSDF3fKGerRU=;
 b=ZcboLApwXwsSxH06LOxqrLROtmqUmmVTnpqPPybBu7Bi5uDgb6P8xJS7qb5NmZCWDr
 E6pwaePrzkVaINjQHChxd3SUaJxV4/5mENcNXn2RHhjMX69FILtnf8v/iXMAEOZdnTcN
 Gb/1HatZUGS3TRWnxn1ljhwGEQwJ0oM2szcok+lYUV/4xoqX2v9m/rSqLWwxnQAQ0e6e
 iOvv1l2x9CvB2sXtKpTazHSEr/LFxICPZAuXSfKTloBb5LeOXjRNUCJlfwBNmweO9j8G
 0qxd7juEPlJ1ZxKVVRynQmAMQpYrR2ogMJSyqFa65MO8f4boUxs3riJB4zYjXTJQPPwM
 ExUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762835887; x=1763440687;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:mail-followup-to:message-id:subject:cc:to
 :from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=BP0gVRxUjXRr8bykouRZamJkORozztBzSDF3fKGerRU=;
 b=QIizzztSw6IcV8q4Ir4DJmNI7oiRxkZfIWjNqvJYjDQbYDzLhsCWMJnx4V5/aOswq/
 AOzqXANMRcVG8QxSAWzwCBtfe8Fs024k1wzSoQFe4F2cCr/+bzetxxGWU8ZfPDSgXvpv
 uHmPYGaavNlbeRyC4cMDcryXqZ2BD29PKhUyDTp035e4pvRw6XDX/cJaBNPm9G/si+h0
 ZeoWQaOgc+Rgig3EW+ONXY1cou69uAiLvClS5JbBtsMbmBRMQQ77UaqTxVarMglWGXKb
 +e7Rtknv8CZKWRq/w4wrB1zA/mWge6hVyDjpXR1XIA1soetl+MyVYUTgb2w2j7Zz5wdj
 pq5g==
X-Gm-Message-State: AOJu0YwirZEdGv8YcBXtCO1bPIc9LocbWq6mkjlJunMqbHYdHxmbp0+5
 Uzp+4JiMoo3azWFkM8aVQW0vPlpR/M6kMq2C0s1qLUo/Xmth1OyayFVutVshxRzlO4k=
X-Gm-Gg: ASbGncsMq7a9EVsMqrmURpLwywUTL0NzXJXWbvpewZfm4IkAXRT9nvP6a9r8Dwxqt7H
 UKH0K/s1XYyNR7AEgLmqlh4ABUFJ+1EWbNzH3pk2CwZzwS8APb+3vbwwNdbRREkM83QZemBpFsw
 3qnLoTjL+bfIiQ9IFqXJEZkq++hZriVw1iPNWuzMAkgIMqKmITXuY0N7jEDCvVB4BgWfFHHI7ff
 WjDflH1EUkvdcjHOHOLkk8ztJwsyqsfwNRBmgpPNk1KJV4MhR/j+KGf5LR4BhAAFlVWdxefIIqS
 Z6Y8mRWXA//ahfIA1C+3pH9aYm7PAGWts4CO4LPoDzzr4hoaJWRoiym30D1D1N7OQ/1upy956+P
 hxACyhMlD9mUHGArcT+Tu1VY+tL4h0+PnMS24A7gJ84AUkHABGb5osY28IIqrPIgEYt7D9H2Aa4
 eA+GXEeV8LaGY7cpRlyhTKsBOsuDvVkNwsbCGyuCvKR/7zSgM+yygel58qrgAh7jo9Dre7
X-Google-Smtp-Source: AGHT+IEIdvoImB6QNRW41fe//ExW0/72nQEdID93zMgJJFcGdVVh5ya+/T0t6QrqJrDA32Oc93h/Lg==
X-Received: by 2002:a05:600c:a44:b0:477:5c70:e15d with SMTP id
 5b1f17b1804b1-477731d1340mr80107315e9.0.1762835886651; 
 Mon, 10 Nov 2025 20:38:06 -0800 (PST)
Received: from localhost
 (2001-b011-300c-f29d-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:f29d:7e57:58ff:fec7:948b])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-297d4c54be0sm113941015ad.103.2025.11.10.20.38.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 10 Nov 2025 20:38:06 -0800 (PST)
Date: Tue, 11 Nov 2025 12:38:04 +0800
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: Re: [PATCH] blsuki: Fix grub_errno leakage in
 blsuki_is_default_entry()
Message-ID: <izp2hoyfivgpz7lq6lklyu6psnt5v5je6bq6izlmqyrz32lc64@alve5b7mboo2>
Mail-Followup-To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, 
 The development of GNU GRUB <grub-devel@gnu.org>
References: <20251110073813.20146-1-mchang@suse.com>
 <58C7C4F5-F7E9-4DAB-8DFB-F48B8BE82C98@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <58C7C4F5-F7E9-4DAB-8DFB-F48B8BE82C98@linux.ibm.com>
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
Cc: Michael Chang <mchang@suse.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBOb3YgMTAsIDIwMjUgYXQgMDc6MDU6MTBQTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVz
YW15IHdyb3RlOgo+IAo+IAo+ID4gT24gMTAgTm92IDIwMjUsIGF0IDE6MDjigK9QTSwgTWljaGFl
bCBDaGFuZyB2aWEgR3J1Yi1kZXZlbCA8Z3J1Yi1kZXZlbEBnbnUub3JnPiB3cm90ZToKPiA+IAo+
ID4gVGhlIGdydWJfc3RydG9sKCkgY2FsbCBpbiBibHN1a2lfaXNfZGVmYXVsdF9lbnRyeSgpIGNh
biBzZXQgZ3J1Yl9lcnJubwo+ID4gdG8gR1JVQl9FUlJfQkFEX05VTUJFUiBpZiB0aGUgaW5wdXQg
c3RyaW5nIGNhbm5vdCBiZSBjb252ZXJ0ZWQgaW50byBhbnkKPiA+IHZhbGlkIGRpZ2l0cy4KPiA+
IAo+ID4gVGhpcyBlcnJubyB2YWx1ZSBpcyBjdXJyZW50bHkgbGVmdCB1bmNsZWFyZWQsIHdoaWNo
IGNhbiBsZWFkIHRvCj4gPiB1bmV4cGVjdGVkIGJlaGF2aW9yIGluIHN1YnNlcXVlbnQgbG9naWMg
dGhhdCB0ZXN0cyB0aGUgcmVzdWx0IG9mIGEKPiA+IGZ1bmN0aW9uIGJ5IGNoZWNraW5nIGdydWJf
ZXJybm8uCj4gPiAKPiA+IENsZWFyIGdydWJfZXJybm8gYW5kIHJldHVybiBmYWxzZSB3aGVuIEdS
VUJfRVJSX0JBRF9OVU1CRVIgaXMgc2V0LCBhcwo+ID4gdGhpcyBzcGVjaWZpYyBlcnJvciBzaG91
bGQgYmUgaWdub3JlZCBpbiB0aGlzIGNvbnRleHQuCj4gPiAKPiA+IFNpZ25lZC1vZmYtYnk6IE1p
Y2hhZWwgQ2hhbmcgPG1jaGFuZ0BzdXNlLmNvbT4KPiAKPiBSZXZpZXdlZC1ieTogU3VkaGFrYXIg
S3VwcHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0uY29tPgoKVGhhbmtzIGZvciB0aGUgcmV2aWV3
LiBJJ2xsIGFkZCB5b3VyIFJldmlld2VkLWJ5IHRhZyBpbiBuZXh0IHZlcnNpb24uCgpUaGFua3Ms
Ck1pY2hhZWwKCj4gCj4gCj4gVGhhbmtzLAo+IFN1ZGhha2FyICAKPiA+IC0tLQo+ID4gZ3J1Yi1j
b3JlL2NvbW1hbmRzL2Jsc3VraS5jIHwgNiArKysrKysKPiA+IDEgZmlsZSBjaGFuZ2VkLCA2IGlu
c2VydGlvbnMoKykKPiA+IAo+ID4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9ibHN1
a2kuYyBiL2dydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYwo+ID4gaW5kZXggMjFkNzY3ZjA1Li5k
ZjI1YjZmYmMgMTAwNjQ0Cj4gPiAtLS0gYS9ncnViLWNvcmUvY29tbWFuZHMvYmxzdWtpLmMKPiA+
ICsrKyBiL2dydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYwo+ID4gQEAgLTE1MTAsNiArMTUxMCwx
MiBAQCBibHN1a2lfaXNfZGVmYXVsdF9lbnRyeSAoY29uc3QgY2hhciAqZGVmX2VudHJ5LCBncnVi
X2Jsc3VraV9lbnRyeV90ICplbnRyeSwgaW50Cj4gPiAgICAgcmV0dXJuIHRydWU7Cj4gPiAKPiA+
ICAgZGVmX2lkeCA9IGdydWJfc3RydG9sIChkZWZfZW50cnksICZkZWZfZW50cnlfZW5kLCAwKTsK
PiA+ICsgIGlmIChncnViX2Vycm5vID09IEdSVUJfRVJSX0JBRF9OVU1CRVIpCj4gPiArICAgIHsK
PiA+ICsgICAgICBncnViX2Vycm5vID0gR1JVQl9FUlJfTk9ORTsKPiA+ICsgICAgICByZXR1cm4g
ZmFsc2U7Cj4gPiArICAgIH0KPiA+ICsKPiA+ICAgaWYgKCpkZWZfZW50cnlfZW5kICE9ICdcMCcg
fHwgZGVmX2lkeCA8IDAgfHwgZGVmX2lkeCA+IEdSVUJfSU5UX01BWCkKPiA+ICAgICByZXR1cm4g
ZmFsc2U7Cj4gPiAKPiA+IC0tIAo+ID4gMi41MS4xCj4gPiAKPiA+IAo+ID4gX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KPiA+IEdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0Cj4gPiBHcnViLWRldmVsQGdudS5vcmcKPiA+IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwKPiAKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
