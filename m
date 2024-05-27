Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2FE3EC25B74
	for <grub-devel@archiver.kernel.org>; Mon, 27 May 2024 04:04:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sBRb8-0004wf-RY; Mon, 27 May 2024 00:04:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1sBRb6-0004wO-No
 for grub-devel@gnu.org; Mon, 27 May 2024 00:04:32 -0400
Received: from mail-lj1-x22d.google.com ([2a00:1450:4864:20::22d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1sBRaZ-0004Xp-9i
 for grub-devel@gnu.org; Mon, 27 May 2024 00:04:04 -0400
Received: by mail-lj1-x22d.google.com with SMTP id
 38308e7fff4ca-2e73359b979so77627241fa.1
 for <grub-devel@gnu.org>; Sun, 26 May 2024 21:03:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1716782635; x=1717387435; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=PQ01Zz5pbA9HxMGRdk4Nay56OjTcswLzO0J1lwGzQCs=;
 b=fj5etbaCZ58evftBy0Sd7f9+1y/0pkuEKyOXyogcnxHoFqASsDJ/ogyI0F11aoS+Wk
 K+OO06JKCHMOUEE7CNHhlcYLtzzB9km1YKFTIxhtrC2/+iyiq1FByu/62kqlTBaCqU7C
 yvsJzVcR/6K7NpR8oEyfhVI29P2UWKmEvinJctuHSkgg5BxeZtLiYsTktStNuijk7XSN
 xsdgo+rClQKApwQ0hxzdIY2jtvuiRY8p/yKXh7iwDucL9c/Jh5V6wQH82sEms1AXrdKg
 GelnLAvQsn2rJxN/yTPqaf9txknsBQ6OV1INTyzn6irQYdiWnvGKNs+qjFxngbEiyZI+
 4hYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1716782635; x=1717387435;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=PQ01Zz5pbA9HxMGRdk4Nay56OjTcswLzO0J1lwGzQCs=;
 b=PORK0NtY6xaVQwaAF1KXwxxNpPf9z0t0kMl5SMK79YWTDxYvnI/hidLinuD4S2QaJl
 g0mjGRlSeeUEf77MQ2EHLwgSsU5/CskGKO3V1MVoKBbT/+uhv+XKyWyl/v+jR5h52vUR
 j7GbOGZEphHLQTI8gX9xMllAki5gKNl9MQX3go0slhYruBbib6lacVNhfiEqb+Y1r2uz
 epIaeKrvyu7V/DeiIF4Dg37UWWWrluUFuXWJxl5BYiBc0nTeJXn2GjTRv2PRLfKjy3K/
 6FyfeN0oqzwC8e4Ozh7w67owRtvrpCanYxNWPq64l4FQlaCzaSZN78lbdvdJb3XyC63I
 NoEA==
X-Gm-Message-State: AOJu0YwM7H7sGp0YEv5WqaC4hGtRS06bm/TioRAP4Od3L3hPphP2vnES
 rwt8AFYMnQGikN1exynlXdsM2ZxN/DumLAO1wgYfShd8/zAiZr108Ug/6MYcu7dN4yY9xy5ye6o
 O
X-Google-Smtp-Source: AGHT+IFI6/Z+FCs21Ev/+ntaFzrX6qTIM7TD3M7bfIf/0R2KMxht6Q8sIDCWYOnX+GcUZ9wlX7Wxig==
X-Received: by 2002:a2e:7c16:0:b0:2e0:1a40:6ff1 with SMTP id
 38308e7fff4ca-2e95b03f295mr51014591fa.6.1716782634881; 
 Sun, 26 May 2024 21:03:54 -0700 (PDT)
Received: from localhost (118-168-151-64.dynamic-ip.hinet.net.
 [118.168.151.64]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-1f48e6ff59csm14853815ad.36.2024.05.26.21.03.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 26 May 2024 21:03:54 -0700 (PDT)
Date: Mon, 27 May 2024 12:03:51 +0800
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] ofnet: Remove 200 ms timeout in get_card_packet to
 reduce input latency
Message-ID: <htj4vsjy262dqzpqxl26oi6b4dgvxsw75onqsacaqn3dcanmxn@abyjxygky34b>
References: <20240506023422.6891-1-mchang@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240506023422.6891-1-mchang@suse.com>
Received-SPF: permerror client-ip=2a00:1450:4864:20::22d;
 envelope-from=mchang@suse.com; helo=mail-lj1-x22d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, T_SCC_BODY_TEXT_LINE=-0.01,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
Cc: Michael Chang <mchang@suse.com>, Tony Jones <tonyj@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGksCgpBIGdlbnRsZSBwaW5nLiBXaXRoIG1hbnkgcGF0Y2hlcyBwb3N0ZWQgdGhlc2UgZGF5cywg
SSBob3BlIHRoaXMgb25lIGlzCm5vdCBvdmVybG9va2VkLgoKQSBxdWljayBub3RlOiBUaGlzIGZp
eGVzIGEgb25lIHNlY29uZCBsYXRlbmN5IGZvciBlYWNoIHRleHQgaW5wdXQgaW4gdGhlCmdydWIg
aW50ZXJhY3RpdmUgc2hlbGwvZWRpdG9yIHdoZW4gdGhlIGltYWdlIGlzIG5ldCBib290ZWQsIGFz
IHJlcG9ydGVkCm9uIG1rdnRlcm0gb24gcG93ZXJobWMsIGNhdXNlZCBxdWl0ZSBhIGZldyBjb21w
bGFpbnRzIGZyb20gb3VyIGludGVybmFsCmxhYiBhbmQgUUEuCgpUaGFua3MsCk1pY2hhZWwKCk9u
IE1vbiwgTWF5IDA2LCAyMDI0IGF0IDEwOjM0OjIyQU0gR01ULCBNaWNoYWVsIENoYW5nIHdyb3Rl
Ogo+IFdoZW4gZ3J1YiBpbWFnZSBpcyBuZXRib290ZWQgb24gcHBjNjRsZSwgdGhlIGtleWJvYXJk
IGlucHV0IGV4aGliaXRzCj4gc2lnbmlmaWNhbnQgbGF0ZW5jeSwgcmVwb3J0cyBldmVuIHNheSB0
aGF0IGNoYXJhY3RlcnMgYXJlIHByb2Nlc3NlZAo+IGFib3V0IG9uY2UgcGVyIHNlY29uZC4gVGhp
cyBpc3N1ZSBtYWtlcyBpbnRlcmFjdGl2ZWx5IHRyeWluZyB0byBkZWJ1ZyBhCj4gcHBjNjRsZSBj
b25maWcgdmVyeSBkaWZmaWN1bHQuCj4gCj4gSXQgc2VlbXMgdGhhdCB0aGUgbGF0ZW5jeSBpcyBs
YXJnZWx5IGNhdXNlZCBieSBhIDIwMCBtcyB0aW1lb3V0IGluIHRoZQo+IGlkbGUgZXZlbnQgbG9v
cCwgZHVyaW5nIHdoaWNoIHRoZSBuZXR3b3JrIGNhcmQgaW50ZXJmYWNlIGlzIGNvbnNpc3RlbnRs
eQo+IHBvbGxlZCBmb3IgaW5jb21pbmcgcGFja2V0cy4gT2Z0ZW4sIG5vIHBhY2tldHMgYXJyaXZl
IGR1cmluZyB0aGlzCj4gcGVyaW9kLCBzbyB0aGUgdGltZW91dCBuZWFybHkgYWx3YXlzIGV4cGly
ZXMsIHdoaWNoIGJsb2NrcyB0aGUgcmVzcG9uc2UKPiB0byBrZXkgaW5wdXRzLgo+IAo+IEZ1cnRo
ZXJtb3JlLCB0aGlzIDIwMCBtcyB0aW1lb3V0IG1pZ2h0IG5vdCBuZWVkIHRvIGJlIGVuZm9yY2Vk
IGF0IHRoaXMKPiBiYXNpYyBsYXllciwgY29uc2lkZXJpbmcgdGhhdCBncnViIHBlcmZvcm1zIHN5
bmNocm9ub3VzIHJlYWRzIGFuZCBpdHMKPiB0aW1lb3V0IG1hbmFnZW1lbnQgaXMgYWN0dWFsbHkg
aGFuZGxlZCBieSBoaWdoZXIgbGF5ZXJzLCBub3QgZGlyZWN0bHkgaW4KPiB0aGUgY2FyZCBpbnN0
YW5jZS4gQWRkaXRpb25hbGx5LCB0aGUgaWRsZSBwb2xsaW5nLCB3aGljaCByZWFjdHMgdG8KPiB1
bnNvbGljaXRlZCBwYWNrZXRzIGxpa2UgSUNNUCBhbmQgU0xBQUMsIHdvdWxkIGJlIGZpbmUgYXQg
YSBsZXNzCj4gZnJlcXVlbnQgcG9sbGluZyBpbnRlcnZhbCwgcmF0aGVyIHRoYW4gbmVlZGluZyBh
IHRpbWVvdXQgZm9yIHJlY2VpdmluZyBhCj4gcmVzcG9uc2UuCj4gCj4gRm9yIHRoZXNlIHJlYXNv
bnMsIHdlIGJlbGlldmUgdGhlIHRpbWVvdXQgaW4gZ2V0X2NhcmRfcGFja2V0IHNob3VsZCBiZQo+
IGVmZmVjdGl2ZWx5IHJlbW92ZWQuIEFjY29yZGluZyB0byB0ZXN0IHJlc3VsdHMsIHRoZSBkZWxh
eSBoYXMKPiBkaXNhcHBlYXJlZCwgYW5kIGl0IGlzIG5vdyBtdWNoIGVhc2llciB0byB1c2UgaW50
ZXJhY3RpdmVseS4KPiAKPiBTaWduZWQtT2ZmLWJ5OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3Vz
ZS5jb20+Cj4gVGVzdGVkLWJ5OiBUb255IEpvbmVzIDx0b255akBzdXNlLmNvbT4KPiAtLS0KPiAg
Z3J1Yi1jb3JlL25ldC9kcml2ZXJzL2llZWUxMjc1L29mbmV0LmMgfCA4ICsrLS0tLS0tCj4gIDEg
ZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKyksIDYgZGVsZXRpb25zKC0pCj4gCj4gZGlmZiAt
LWdpdCBhL2dydWItY29yZS9uZXQvZHJpdmVycy9pZWVlMTI3NS9vZm5ldC5jIGIvZ3J1Yi1jb3Jl
L25ldC9kcml2ZXJzL2llZWUxMjc1L29mbmV0LmMKPiBpbmRleCA3OGYwM2RmOGUuLjNiZjQ4YjNm
MCAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvbmV0L2RyaXZlcnMvaWVlZTEyNzUvb2ZuZXQuYwo+
ICsrKyBiL2dydWItY29yZS9uZXQvZHJpdmVycy9pZWVlMTI3NS9vZm5ldC5jCj4gQEAgLTgyLDE1
ICs4MiwxMSBAQCBnZXRfY2FyZF9wYWNrZXQgKHN0cnVjdCBncnViX25ldF9jYXJkICpkZXYpCj4g
ICAgZ3J1Yl9zc2l6ZV90IGFjdHVhbDsKPiAgICBpbnQgcmM7Cj4gICAgc3RydWN0IGdydWJfb2Zu
ZXRjYXJkX2RhdGEgKmRhdGEgPSBkZXYtPmRhdGE7Cj4gLSAgZ3J1Yl91aW50NjRfdCBzdGFydF90
aW1lOwo+ICAgIHN0cnVjdCBncnViX25ldF9idWZmICpuYjsKPiAgCj4gLSAgc3RhcnRfdGltZSA9
IGdydWJfZ2V0X3RpbWVfbXMgKCk7Cj4gLSAgZG8KPiAtICAgIHJjID0gZ3J1Yl9pZWVlMTI3NV9y
ZWFkIChkYXRhLT5oYW5kbGUsIGRldi0+cmN2YnVmLCBkZXYtPnJjdmJ1ZnNpemUsICZhY3R1YWwp
Owo+IC0gIHdoaWxlICgoYWN0dWFsIDw9IDAgfHwgcmMgPCAwKSAmJiAoZ3J1Yl9nZXRfdGltZV9t
cyAoKSAtIHN0YXJ0X3RpbWUgPCAyMDApKTsKPiArICByYyA9IGdydWJfaWVlZTEyNzVfcmVhZCAo
ZGF0YS0+aGFuZGxlLCBkZXYtPnJjdmJ1ZiwgZGV2LT5yY3ZidWZzaXplLCAmYWN0dWFsKTsKPiAg
Cj4gLSAgaWYgKGFjdHVhbCA8PSAwKQo+ICsgIGlmIChhY3R1YWwgPD0gMCB8fCByYyA8IDApCj4g
ICAgICByZXR1cm4gTlVMTDsKPiAgCj4gICAgbmIgPSBncnViX25ldGJ1ZmZfYWxsb2MgKGFjdHVh
bCArIDIpOwo+IC0tIAo+IDIuNDQuMAo+IAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
