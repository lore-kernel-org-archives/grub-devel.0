Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 03168C4725D
	for <grub-devel@archiver.kernel.org>; Mon, 22 Jan 2024 14:10:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rRuzu-0006c9-Lu; Mon, 22 Jan 2024 09:09:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1rRuzt-0006a1-8R
 for grub-devel@gnu.org; Mon, 22 Jan 2024 09:09:57 -0500
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1rRuzq-00073O-P5
 for grub-devel@gnu.org; Mon, 22 Jan 2024 09:09:57 -0500
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com
 [209.85.160.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 962A73FDA2
 for <grub-devel@gnu.org>; Mon, 22 Jan 2024 14:09:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1705932590;
 bh=1epAJwcSiH3nL6T8I72endEBdUpyMBHQhRGwzjvST4w=;
 h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
 To:Content-Type;
 b=MByZ2ggT7omDhtntIPfgejU66aOTcwzC7fxdAot0fmGrHjiY+zpp7L5TsKqG5tOFh
 ySSwKqWEtkI53drnyT2f35hGWx1nRTZ8kJEEuk+ScLPbj8uBNrWTHyFOdkBeRFAITx
 D42AarRnAodkd26qGp5eCFyEaBDTWEVCiK3ABHH7EIWUpGS5jaYgjXJ94cYbrlLNXa
 17qQpGhW2IiSiHBl+GUgzfiveJYee2NixolQvoCzTwla8ymSuOSVtzaZyCkLgkFZjt
 8rayKPk9SgWiAadaf37hap5CuvzFUjeeutqFaO282eQOX50iaMWeXKZIePwfMYZr2/
 Oh/k8qhbd6IOA==
Received: by mail-oa1-f71.google.com with SMTP id
 586e51a60fabf-210d5a84109so2738447fac.1
 for <grub-devel@gnu.org>; Mon, 22 Jan 2024 06:09:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1705932589; x=1706537389;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=1epAJwcSiH3nL6T8I72endEBdUpyMBHQhRGwzjvST4w=;
 b=A+OTPl6/68Cnvsak7HbtETYayRa1fQ09GHH/RVYx/UZNYLx5BbBpqEJ3ySCviG4rKq
 nWUQt18YfHAval5kMZUpilmPsnTziAf7+GNSKHWVGBC6tSg4pPi8pSj7FpafuhsPAnpA
 E6yIans05jnWfZi9ww9WKaFwb2EUSR1IVK72QZw/lw+syBiigTwhH7gulqtyOTJno0u+
 N1Q5eueuCR1oAuGBYHIzLzXVGIyh5DJAWI7ZlOBfqWWlRRQQFBvqqHnTDhQZ9CrsHtrn
 Ti03ykXaCj+9DpU4RlWCGWgmuDaplYr7rfdK6K5DKHZBObc6WLGjwOct+XZXetqozKFH
 Q8Iw==
X-Gm-Message-State: AOJu0Yx26URvHaFrzN9NAIIdY3E/ZBjEasQCt7ktdEBrkeNYVFP9PzTb
 Sc5VBZKEt8+sb0VJNu3Zk7Tsx50ksokJ4JV9mgy5krobFAcWa7T2urAB8G7E2W6+3nLimvMH2e9
 LbcQcd5F4zgld74MaCuvqmROr254WFXyUBV9I4i0E6Z31Bj26LGG6TPq8bVkDjJdo85wqUNhuiD
 agGhnNJH5IX1d12jAmOomdYzTea7kD9oVaCtdYTi1luWhI/qa3OA==
X-Received: by 2002:a05:6870:ac08:b0:205:d44a:8c92 with SMTP id
 kw8-20020a056870ac0800b00205d44a8c92mr2305674oab.13.1705932589515; 
 Mon, 22 Jan 2024 06:09:49 -0800 (PST)
X-Google-Smtp-Source: AGHT+IEZ/ycWaxJj+/v7RT1iCUZ0fJ2fsY/K08Z5u9SPqv0BOt7lTmGNLf7yg2uO3qOMygAjeB2D2S3Uvmw3rdTXO+E=
X-Received: by 2002:a05:6870:ac08:b0:205:d44a:8c92 with SMTP id
 kw8-20020a056870ac0800b00205d44a8c92mr2305670oab.13.1705932589162; Mon, 22
 Jan 2024 06:09:49 -0800 (PST)
MIME-Version: 1.0
References: <20240120025251.967183-1-alec.r.brown@oracle.com>
 <20240120025251.967183-3-alec.r.brown@oracle.com>
In-Reply-To: <20240120025251.967183-3-alec.r.brown@oracle.com>
From: Mate Kukri <mate.kukri@canonical.com>
Date: Mon, 22 Jan 2024 14:09:38 +0000
Message-ID: <CAAfJHtr7XAVWkOkYF0DG+EWm1qEHbdhw8UXzjdmA8Z9Dm1REnA@mail.gmail.com>
Subject: Re: [PATCH 2/3] osdep/unix/getroot.c: Clean up redundant code
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.289,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_SORBS_WEB=1.5, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RGVhciBBbGVjLCBhbmQgZ3J1Yi1kZXZlbCwKCkkgaGF2ZW4ndCBjaGVja2VkIHRoZSBzcGVjaWZp
YyBjb2RlIGluIHF1ZXN0aW9uLCBidXQgZG8gd2UgcmVhbGx5IHdhbnQKdG8gYmUgcmVtb3Zpbmcg
c3VjaCBudWxsLWFzc2lnbm1lbnRzPyAoVGhpbmtpbmcgYWJvdXQgbXVsdGlwbGUgcGF0Y2hlcwpl
eGFjdGx5IGxpa2UgdGhpcykuCgpJbiBjb3JyZWN0IGNvZGUsIHRoZXkgYXJlIG9mIGNvdXJzZSBy
ZWR1bmRhbnQgYnkgZGVmaW5pdGlvbiwgaG93ZXZlcgp0aGVpciBpbnRlbmRlZCBwdXJwb3NlIGlz
IHRoYXQgaWYgdGhlIGNvZGUgaGFwcGVucyB0byBiZSBpbmNvcnJlY3QsCnRoZXkgdHVybiB1c2Ut
YWZ0ZXItZnJlZSBidWdzIGludG8gemVybyBwYWdlIGFjY2Vzc2VzLgoKU2luY2Ugc3RhdGljIGFu
YWx5c2lzIG9mIGEgbGFuZ3VhZ2UgbGlrZSBDIGlzIGluaGVyZW50bHkgY29uc2VydmF0aXZlLApp
dCBpcyBlbnRpcmVseSBwb3NzaWJsZSB0aGF0IGl0IGlzIGRldGVjdGluZyB0aGUgcmVkdW5kYW50
IGFzc2lnbm1lbnQsCmJ1dCBub3QgdGhlIHVzZSBhZnRlciBmcmVlIGl0IHdvdWxkIGhhdmUgcHJl
dmVudGVkLgoKV2l0aCBVRUZJIGxvb2tpbmcgdG8gZ2FpbiBtb3JlIG1lbW9yeSBwcm90ZWN0aW9u
cywgaW5jbHVkaW5nIHVuLW1hcHBlZAp6ZXJvLXBhZ2UgKGFsb25nc2lkZSBOWCksIGl0IG1pZ2h0
IGV2ZW4gYmUgYSBnb29kIGlkZWEgdG8gYWRkIG1vcmUKc3VjaCBhc3NpZ25tZW50cyBpbnN0ZWFk
IG9mIHJlbW92aW5nIHRoZW0uCgpCZXN0IHJlZ2FyZHMsCk1hdGUgS3VrcmkKCk9uIFNhdCwgSmFu
IDIwLCAyMDI0IGF0IDI6NTTigK9BTSBBbGVjIEJyb3duIDxhbGVjLnIuYnJvd25Ab3JhY2xlLmNv
bT4gd3JvdGU6Cj4KPiBJbiBncnViLWNvcmUvb3NkZXAvdW5peC9nZXRyb290LmMsIGNvdmVyaXR5
IHNwb3R0ZWQgcmVkdW5kYW50IGNvZGUgd2hlcmUgdGhlCj4gZG91YmxlIHBvaW50ZXIgb3NfZGV2
IHdhcyBiZWluZyBzZXQgdG8gMCBhbmQgdGhlbiBiZWluZyBvdmVyd3JpdHRlbiBsYXRlcgo+IHdp
dGhvdXQgYmVpbmcgdXNlZC4gU2luY2UgdGhpcyBpcyB1bm5lY2Vzc2FyeSwgd2UgY2FuIHJlbW92
ZSB0aGUgY29kZSB0aGF0IHNldHMKPiBvc19kZXYgdG8gMC4KPgo+IEZpeGVzOiBDSUQgNDI4ODc1
Cj4KPiBTaWduZWQtb2ZmLWJ5OiBBbGVjIEJyb3duIDxhbGVjLnIuYnJvd25Ab3JhY2xlLmNvbT4K
PiAtLS0KPiAgZ3J1Yi1jb3JlL29zZGVwL3VuaXgvZ2V0cm9vdC5jIHwgMSAtCj4gIDEgZmlsZSBj
aGFuZ2VkLCAxIGRlbGV0aW9uKC0pCj4KPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL29zZGVwL3Vu
aXgvZ2V0cm9vdC5jIGIvZ3J1Yi1jb3JlL29zZGVwL3VuaXgvZ2V0cm9vdC5jCj4gaW5kZXggY2Rl
ODIxZWI5Li4xMmIxMTE2MzQgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL29zZGVwL3VuaXgvZ2V0
cm9vdC5jCj4gKysrIGIvZ3J1Yi1jb3JlL29zZGVwL3VuaXgvZ2V0cm9vdC5jCj4gQEAgLTU0MCw3
ICs1NDAsNiBAQCBncnViX2d1ZXNzX3Jvb3RfZGV2aWNlcyAoY29uc3QgY2hhciAqZGlyX2luKQo+
ICAgICAgICBmb3IgKGN1ciA9IG9zX2RldjsgKmN1cjsgY3VyKyspCj4gICAgICAgICBmcmVlICgq
Y3VyKTsKPiAgICAgICAgZnJlZSAob3NfZGV2KTsKPiAtICAgICAgb3NfZGV2ID0gMDsKPiAgICAg
IH0KPgo+ICAgIGlmIChzdGF0IChkaXIsICZzdCkgPCAwKQo+IC0tCj4gMi4yNy4wCj4KPgo+IF9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCj4gR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKPiBHcnViLWRldmVsQGdudS5vcmcKPiBodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
