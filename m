Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7AB48CE8D6B
	for <grub-devel@archiver.kernel.org>; Mon, 17 Nov 2025 19:35:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vL50p-0008QU-4L; Mon, 17 Nov 2025 14:35:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vL50n-0008Q7-8L
 for grub-devel@gnu.org; Mon, 17 Nov 2025 14:35:41 -0500
Received: from mail-ed1-x529.google.com ([2a00:1450:4864:20::529])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vL50k-0006eD-V0
 for grub-devel@gnu.org; Mon, 17 Nov 2025 14:35:41 -0500
Received: by mail-ed1-x529.google.com with SMTP id
 4fb4d7f45d1cf-6417313bddaso7690135a12.3
 for <grub-devel@gnu.org>; Mon, 17 Nov 2025 11:35:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1763408137;
 x=1764012937; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=9GiYz7p+6k6PNypIixGlFr+umn8KosxsDhLMGlBsmjc=;
 b=zSEMtF6atBvOj/pxRYaKDX0sJ3n5iY17T1IC1thT9reRp4cou4TedVLyhHGoLO+ntT
 QzHxRDiNie85ljYd0kWMEQzRrY5Z9yNMk1YGqhAYMQdIEAFzoG51IR+7syGlIP2Sbw43
 vJzBrxyofVY7NAycT2Q6NhLrFpr1ZBtiegedV+FsfczKme7kqSQT4mxXrYgLOsPxIxxC
 KfckNmO60i1KoZClvAJcd5qz4BU74as5aJJi+zhNWrfG/9K35g0IzEBDlj6aocsPN63r
 cmrQewPvRcLTS59GzzDLrgXa8R71Lg2pfQbQuU8AEu6jd/PNEdpd4JESMlZPrkuUF2SX
 Remw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763408137; x=1764012937;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=9GiYz7p+6k6PNypIixGlFr+umn8KosxsDhLMGlBsmjc=;
 b=rTeowM0rkRPbBlT0hmAvn55o/vj/NkrbKmYJq0LvvwzchhUfVcAQxPowmyAIcGPROG
 Bl7INjoQinujYX/GAdkqGWhIoqx3PSmjXUtVPhl7z3MJ/PdHwiFHUKmgQzHTTQeJcp27
 idYzEtPUitOSwlOzij6Nu7LDzELs+pYi9XzQFnYWZpamFK0GXBEmHP0wM7uDAYJHLEPi
 SVPvzkZI2wp9BChRqfVdiJURIwuvsF2rtAv7nqEa8ergyIBjXGeLXpJp9napQp1XnJGd
 mXr+1MQxTuSJMPjkPAcQfgtEuVXwRSgcP3oHJv9M0AU7v8qlqkm+Im2r/CjOeug4RFVf
 MpFQ==
X-Gm-Message-State: AOJu0YyW873BG8xGVEMZwur5SYM/AiFSS/YQLMWrKu2r5FxY0izX2o9g
 oYhOLDE8vFHf7UDpzmA/g/QG8qE1OfNp8VOSnroRIk1bIMiTuJkws6A+z9/6wphYwdgIlWmAoOo
 k+hY=
X-Gm-Gg: ASbGncvzcTvsqPeVfDs4MtoqueG7CpaZ0j+YQaEQ6bNy/9F1tFjTCq3HYvQoUUSYioK
 qFlvZFlN267sGKUmvDQfkDPF8atMzBaB+XWbgSkfOvRE3HU5arFthzBu6UNiWASkQQ74hexcJ65
 IvEDIwpsYz6RwLClCK7vYbyJgUAz+3VuBlZeDedfjpizAgeFF6YjJ6tzCJfEYnMSOYVfe+C4Klu
 F1MXQJQPPJaAz/jnWqup6U620+uaDvjRj1buBjdQgMO8VLE4i0TqfB2ulb0mK4LoiGFDPmndAaW
 7OcmrCces4kUxdIkHcdlEAJbzjqUlrKVG0syDQjOjU9eWQdKN+fA0z+1umwrAgunta0f4I/m9kJ
 9UWsc8xCqqTxVhLBmO3twdLu9HsPreJJaBzU9+m98NMHq0oi8Z9TtDG4PfD20wH7FCgID76EHjC
 nkZMH+3j0KbCem2ONCVI0YnmaxjsgtdJo8KacgjnGI
X-Google-Smtp-Source: AGHT+IEBEh7fd81aYUno1gion8BK7Y90ZT7JFiAxJemU+fTo1CFo0HvPx1BsgBCB5KkYbLNI3j5Jnw==
X-Received: by 2002:a17:906:7305:b0:b72:c103:88db with SMTP id
 a640c23a62f3a-b736780a895mr1309124766b.9.1763408136398; 
 Mon, 17 Nov 2025 11:35:36 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-b734fad3edasm1154573066b.17.2025.11.17.11.35.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 17 Nov 2025 11:35:36 -0800 (PST)
Date: Mon, 17 Nov 2025 13:35:25 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Mike Gilbert <floppym@gentoo.org>
Subject: Re: [PATCH v2 3/4] bootstrap: Condense and simplify LINGUAS generation
Message-ID: <20251117133525.57514df5@crass-HP-ZBook-15-G2>
In-Reply-To: <20251117172931.n43mzuoozzdstbpc@tomti.i.net-space.pl>
References: <cover.1762844371.git.development@efficientek.com>
 <b9bbe64cd8b85d52fa94b740026991b0528289d6.1762844371.git.development@efficientek.com>
 <20251117172931.n43mzuoozzdstbpc@tomti.i.net-space.pl>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::529;
 envelope-from=development@efficientek.com; helo=mail-ed1-x529.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCAxNyBOb3YgMjAyNSAxODoyOTozMSArMDEwMApEYW5pZWwgS2lwZXIgPGRraXBlckBu
ZXQtc3BhY2UucGw+IHdyb3RlOgoKPiBPbiBUdWUsIE5vdiAxMSwgMjAyNSBhdCAwMToxMzoyOEFN
IC0wNjAwLCBHbGVubiBXYXNoYnVybiB3cm90ZToKPiA+IFJlbW92ZSB1bm5lY2Vzc2FyeSBzdWJz
aGVsbHMuIExvb3Agb3ZlciBhdXRvZ2VuZXJhdGVkIHBvIGZpbGVzIG9ubHkgb25jZS4KPiA+IFVz
ZSBleGlzdGluZyBMSU5HVUFTIGNyZWF0ZWQgYnkgYm9vdHN0cmFwIGluc3RlYWQgb2YgZmluZGlu
ZyBwbyBmaWxlcwo+ID4gYWdhaW4uCj4gPgo+ID4gU2lnbmVkLW9mZi1ieTogR2xlbm4gV2FzaGJ1
cm4gPGRldmVsb3BtZW50QGVmZmljaWVudGVrLmNvbT4KPiA+IC0tLQo+ID4gIGJvb3RzdHJhcC5j
b25mIHwgMTkgKysrKysrKy0tLS0tLS0tLS0tLQo+ID4gIDEgZmlsZSBjaGFuZ2VkLCA3IGluc2Vy
dGlvbnMoKyksIDEyIGRlbGV0aW9ucygtKQo+ID4KPiA+IGRpZmYgLS1naXQgYS9ib290c3RyYXAu
Y29uZiBiL2Jvb3RzdHJhcC5jb25mCj4gPiBpbmRleCA3OWQ0MjQ4Yzg0YWEuLjcxMDQ2OTJkNDNl
YSAxMDA2NDQKPiA+IC0tLSBhL2Jvb3RzdHJhcC5jb25mCj4gPiArKysgYi9ib290c3RyYXAuY29u
Zgo+ID4gQEAgLTExMywxNyArMTEzLDEyIEBAIGJvb3RzdHJhcF9lcGlsb2d1ZSAoKSB7Cj4gPiAg
ICAgICMgbGFuZ3VhZ2VzLgo+ID4gICAgICBhdXRvZ2VuZXJhdGVkPSJlbkBxdW90IGVuQGhlYnJl
dyBkZUBoZWJyZXcgZW5AY3lyaWxsaWMgZW5AZ3JlZWsgZW5AYXJhYmljIGVuQHBpZ2xhdGluIGRl
X0NIIgo+ID4KPiA+IC0gICAgZm9yIHggaW4gJGF1dG9nZW5lcmF0ZWQ7IGRvCj4gPiAtICAgICAg
cm0gLWYgInBvLyR4LnBvIjsKPiA+IC0gICAgZG9uZQo+ID4gLQo+ID4gLSAgICAoCj4gPiAtICAg
ICAgKAo+ID4gLSAgICAgICAgY2QgcG8gJiYgbHMgKi5wb3wgY3V0IC1kLiAtZjEKPiA+IC0gICAg
ICAgIGZvciB4IGluICRhdXRvZ2VuZXJhdGVkOyBkbwo+ID4gLSAgICAgICAgICAgIGVjaG8gIiR4
IjsKPiA+IC0gICAgICAgIGRvbmUKPiA+IC0gICAgICApIHwgc29ydCB8IHVuaXEgfCB4YXJncwo+
ID4gLSAgICApID5wby9MSU5HVUFTCj4gPiArICAgIHsKPiA+ICsgICAgICBscyBwby8qLnBvIHwg
eGFyZ3MgLUwgMTAwIGJhc2VuYW1lIC1zIC5wbyAtYQo+IAo+IEkgc3VnZ2VzdCB0byBhZGQgIi1y
IiBvcHRpb24gdG8gdGhlIHhhcmdzIGNvbW1hbmQuCgpZZXMsIGdvb2QgY2F0Y2guCgo+IAo+ID4g
KyAgICAgIGZvciB4IGluICRhdXRvZ2VuZXJhdGVkOyBkbwo+ID4gKyAgICAgICAgcm0gLWYgInBv
LyR4LnBvIgo+ID4gKyAgICAgICAgZWNobyAiJHgiCj4gPiArICAgICAgZG9uZQo+ID4gKyAgICB9
IHwgc29ydCB8IHVuaXEgfCB4YXJncyA+cG8vTElOR1VBUwo+IAo+IERpdHRvLi4uCgpIZXJlIEkg
ZG9uJ3QgdGhpbmsgaXQgbWF0dGVycy4gVGhlcmUgaXMgbm8gY29tbWFuZCwgc28gbm8gY29tbWFu
ZCBpcwpydW4gcmVnYXJkbGVzcyBpZiB0aGVyZSdzIGlucHV0IG9yIG5vdC4gV2UgZG9uJ3QgaGF2
ZSB0aGUgcHJvYmxlbSBvZiB0aGUKdXNhZ2UgYWJvdmUgKG5hbWVseSBydW5uaW5nIHRoZSBjb21t
YW5kIHdpdGggbm8gYXJndW1lbnRzKS4gSXQgc2hvdWxkCmJlIHNhaWQgdGhhdCB0aGlzIHVzYWdl
IGlzIHVubW9kaWZpZWQgZnJvbSBsaW5ndWFzLnNoLiBJdCBhcHBlYXJzIHRoYXQKdGhlIG9ubHkg
cmVhc29uIHhhcmdzIGlzIHVzZWQgaGVyZSBpcyB0byBjb252ZXJ0IG5ld2xpbmVzIHRvIHNwYWNl
cywKd2hpY2ggY291bGQgYmUgbW9yZSBleHBsaWNpdGx5IGRvbmUgYnkgdXNpbmcgInRyICdcbicg
JyAnIi4gU2luY2UgaXQKd2FzIGEgc3RyYW5nZSB1c2FnZSBhbmQgd2Fzbid0IDEwMCUgc3VyZSBp
ZiB0aGVyZSB3ZXJlIG90aGVyIHJlYXNvbnMgaXQKd2FzIHVzZWQsIEkgbGVmdCBpdCBhcyBpcy4g
U28gSSB0aGluayB3ZSBzaG91bGQgbGVhdmUgYXMgaXMgb3IgY29udmVydAp0byB0ci4gSSdsbCBs
ZWF2ZSBhcyBpcyBmb3Igbm93LCB1bmxlc3MgeW91J3JlIGFkYW1hbnQgYWJvdXQgYWRkaW5nIC1y
LgoKR2xlbm4KCj4gCj4gSWYgeW91IGZpeCB0aGVzZSBtaW5vciBpc3N1ZXMgeW91IGNhbiBhZGQg
bXkgUkIgdG8gYWxsIHBhdGNoZXMuLi4KPiAKPiBEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
