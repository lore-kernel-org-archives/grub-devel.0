Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 72033D3E78F
	for <grub-devel@archiver.kernel.org>; Thu, 11 Dec 2025 05:25:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vTZAR-0002mK-Nc; Thu, 11 Dec 2025 00:24:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vTZAP-0002jw-Pu
 for grub-devel@gnu.org; Thu, 11 Dec 2025 00:24:41 -0500
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vTZAN-0005fn-AX
 for grub-devel@gnu.org; Thu, 11 Dec 2025 00:24:41 -0500
Received: by mail-ej1-x631.google.com with SMTP id
 a640c23a62f3a-b7cee045187so114779266b.0
 for <grub-devel@gnu.org>; Wed, 10 Dec 2025 21:24:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1765430676;
 x=1766035476; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=lOAHa+AcTY1SovLfldDzV/9Jq3Au3Az171rNKBfefcs=;
 b=Rzt5sihDfVojQXG4iA9hOLIOXXXz+U838cv6zopz99ZTVOy2EptySZUKeXzyNOMZTl
 UaOPQKpd2z8c9urPFYhGC6YDoyNKqDXOoWzktuvGW3/gBnzuxT+p7Xcg4Xka2SQtuzz+
 HdZ3AXYTojbCB5ma/A/FGmN/q7vb392CE2BDJKHmSPk/XkTOgpm2Yc639nqig6uv27El
 Lfruw8H1+VYhQZoILbEcIQidrIWvUcjW2AR4MlUN1csmQNydXGgMbojgNy3behq4gQGX
 /yGhaX96MMhCSHYx72xUjQalZgTzcLneUS1jXzVcuE2qmeyhZ//I/GTOfWwQgb7upz2a
 6olg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1765430676; x=1766035476;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=lOAHa+AcTY1SovLfldDzV/9Jq3Au3Az171rNKBfefcs=;
 b=l65B5jkiPhqhrs7SzBq1c1dlJA33+oOwjalUL1VV23gsJ6qVNBX1FG1ENTZOZmis9A
 bMTscC3Bu1AP4g06wkiZU+eKnhO24wTvx0ZRt1+4z2GWnBUNsaFNAzby+edXt1VkIZuP
 owoQGW4h/lbdozH9J9uXU4y35pEfas5bqP/QUA48DzyWevJDP2P3ECV64kePMQ0XIb8n
 BCK129rUI6NpV7MUlhuRPKq9hzD47RgFaU8+scrV2E2PXKhWF4xnxheg8EPXq1glNuRZ
 r18sI8w9x1lXmFckVHHuLDENFbwFkpPdqGECewPIhjt5uHOuLsLnm1Y4TasNUVVTyaww
 pYIA==
X-Gm-Message-State: AOJu0Ywn+1QcoeNcwpmtb9uQicL6ogWW1ZYjYRFA5E3/f5qu1rYSCzQL
 RBWBsR5es4MtwDQ43plz0c7KtkHe30wTYDHsd9A2Vj9BhwNuAtLNTo8L7+yy2991Pw==
X-Gm-Gg: AY/fxX6n4fSrzga7Yr+V8zv5swRKfbPtYHXKpKrviw8yjohYjnVNP/AggXmbGckHhvF
 uUOHud8L+7TcLeritv+mc1eJrSIpOKIWRJRVY07V0NtZ6wvhlQ69kGnDUlVYwJnt0tlzlkejkTX
 FwORUYLFcAcXfn99yIRaCBYYYUWKOiPXRlbNo2chdYeP/WnmnkXyeCXRae7z+gYIeiTfPtW1t/K
 P4Z4nsCHT8FcGmVticj5h8Jzvd2eoyAhoZVBAN74vkv6k+vaUIDnOpMTN972U42ay3RAR4S8dSA
 +wUYDH+5XZRNgW59hWJDxMJqP9SZA8cg04lr28ssS+w7MrSzJ66CzbGbfR3O7DxHLaAbiun3+nx
 k5RX9A2O+jGwiHi3B9YhXGSso32naGz5kIv2CzT9GGFL2BgYa5dUE+majLf7zMGp2zTUY1uzv+W
 pr8PHwV1bsWFJHDNvE67TXD2vUMexJXeLU6NWCmI6q
X-Google-Smtp-Source: AGHT+IGLemIZPJ8/lVJ7Dn/A65INjVwd6AuZvvoD6Bx8p/fpMvvtrm1XXm0s1ZJW0g4u7djO6+DWlw==
X-Received: by 2002:a17:907:3da6:b0:b3f:f6d:1d9e with SMTP id
 a640c23a62f3a-b7d02138442mr111225866b.6.1765430676276; 
 Wed, 10 Dec 2025 21:24:36 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.10])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-b7cfa339230sm160140766b.29.2025.12.10.21.24.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 10 Dec 2025 21:24:36 -0800 (PST)
Date: Wed, 10 Dec 2025 23:24:30 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Murcia <danielmr97@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: New feature request: icon_offset
Message-ID: <20251210232430.141eee02@crass-HP-ZBook-15-G2>
In-Reply-To: <CAG6fPcv4Wt7D05b0xBQMsLEEqs_E+-gLmaGBH6W1QC4u_sk7UA@mail.gmail.com>
References: <CAG6fPcv4Wt7D05b0xBQMsLEEqs_E+-gLmaGBH6W1QC4u_sk7UA@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::631;
 envelope-from=development@efficientek.com; helo=mail-ej1-x631.google.com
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

SGkgRGFuaWVsLAoKT24gV2VkLCAxMCBEZWMgMjAyNSAxMzoyNzowNSAtMDUwMApEYW5pZWwgTXVy
Y2lhIDxkYW5pZWxtcjk3QGdtYWlsLmNvbT4gd3JvdGU6Cgo+IEhpIEdydWIgY29tbXVuaXR5IQo+
IEkgYW0gYSBmcmVxdWVudCB1c2VyIG9mIHRoZSBncnViIHNvZnR3YXJlOyBJIGhhdmUgY29uZmln
dXJlZCBteSBib290bG9hZGVyCj4gd2l0aCBzb21lIG5pY2UgY3VzdG9tIHRoZW1lcywgaG93ZXZl
ciBJIGVuY291bnRlciBhIHByb2JsZW0gdHJ5aW5nIHRvIGFsaWduCj4gc29tZSBpdGVtcy4uLgo+
IAo+IEluIHRoZSBwcm9ibGVtYXRpYyB0aGVtZSwgdGhlcmUgaXMgYSBjdXN0b20gc2VsZWN0ZWRf
aXRlbV9waXhtYXBfc3R5bGUgdGhhdAo+IGlzIG92ZXJsYXBwaW5nIHRoZSBpY29ucy4KPiBJIHRy
aWVkIHZhcmlvdXMgY29uZmlndXJhdGlvbiBvcHRpb25zLCBidXQgbm9uZSBvZiB0aGVtIHNlZW1z
IHRvIHNlcGFyYXRlCj4gdGhlIGljb24gZnJvbSB0aGUgc2VsZWN0ZWQtYmFja2dyb3VuZC4KPiBU
aGlzIGlzIGFuIGltYWdlIG9mIHRoZSBwcm9ibGVtLgo+IFtpbWFnZTogaW1hZ2UucG5nXQo+IFRo
ZSBzZWxlY3RlZF9iYWNrZ3JvdW5kICh0aGUgdmVydGljYWwgYmFyKSBvdmVybGFwcyAodG91Y2hl
cykgc29tZSBpY29ucy4KPiAKPiBJIHdhcyBhYmxlIHRvIGNyZWF0ZSAyIHdvcmthcm91bmRzOgo+
IDEuIG1vZGlmeSB0aGUgaWNvbiBpbWFnZXMgdG8gY3JlYXRlIGFuIGFydGlmaWNpYWwgaWNvbiBv
ZmZzZXQKPiAyLiBpbXBsZW1lbnQgYSBuZXcgaWNvbl9vZmZzZXQgY29uZmlndXJhdGlvbiBvcHRp
b24gaW50byBncnViCj4gCj4gVGhlIGZpcnN0IGFwcHJvYWNoIHdhcyBhIHRlbXBvcmFsIHNvbHV0
aW9uLCBidXQgbm93IHRoYXQgSSB3YXMgYWJsZSB0bwo+IGltcGxlbWVudCBhIHJlYWwgaWNvbiBv
ZmZzZXQgaW50byBncnViLCBJIHdvbmRlciBob3cgSSBjYW4gcHVzaCB0aGF0Cj4gY29udHJpYnV0
aW9uIHRvIHRoZSB1cHN0cmVhbSBwcm9qZWN0PwoKV2VsbCB5b3UncmUgaW4gdGhlIHJpZ2h0IHBs
YWNlLiBKdXN0IHNlbmQgeW91ciBwYXRjaGVzIHRvIHRoaXMgbGlzdAp1c2luZyBnaXQgc2VuZC1l
bWFpbCAoc2hvdWxkIHByb2JhYmx5IHVzZSBnaXQgZm9ybWF0LXBhdGNoIHRvIGNyZWF0ZQp0aGUg
cGF0Y2ggc2VyaWVzIHRvIHNlbmQpLiBNYWtlIHN1cmUgdGhhdCB5b3VyIHBhdGNoZXMgYXJlIGJh
c2VkIG9mZgp0aGUgbGF0ZXN0IG1hc3Rlci4gQWxzbyBDQyBEYW5pZWwgS2lwZXIgPGRraXBlckBu
ZXQtc3BhY2UucGw+LiBUaGVuCmlkZWFsbHksIHNvbWVvbmUgd2lsbCByZXZpZXcgdGhlIHBhdGNo
ZXMgYW5kIGdpdmUgZmVlZGJhY2sgZm9yCm1vZGlmaWNhdGlvbnMgYW5kIHlvdSdsbCBzZW5kIGEg
djIgb3IgaXQnbGwgYmUgYWNjZXB0ZWQgYXMgaXMuCgo+IElzIHRoZXJlIGEgdGVzdC9saW50L0NJ
LXBpcGVsaW5lIHRoYXQgSSBzaG91bGQgZXhlY3V0ZSBiZWZvcmU/CgpOb3QgcmlnaHQgbm93LiBZ
b3UgY2FuIHJ1biAibWFrZSBjaGVjay1ub25uYXRpdmUiIGFuZCBzZWUgd2hhdCBmYWlscwphbmQg
dGhlcmUgd2lsbCBiZSBhdCBsZWFzdCBvbmUgZmFpbHVyZS4gQW5kIHJlcG9ydCBiYWNrIHRvIHRo
ZSBsaXN0LgpIb3dldmVyLCBhcyBJJ20gbm90IGF3YXJlIG9mIGFueSB0ZXN0cyB0aGF0IGNvdmVy
IHRoZSBhcmVhIHlvdSdyZQptb2RpZnlpbmcsIEkgZG91YnQgdGhlIHRlc3RzIHdvdWxkIGNhdGNo
IGFueXRoaW5nLgoKR2xlbm4KCj4gRllJOiBBcyB5b3UgY2FuIHNlZSBvbiB0aGUgZXhhbXBsZSBp
bWFnZSwgSSBhbSBhIHVzZXIgb2YgTml4T1MgYW5kIHRoZSB3YXkKPiBJIGFtIHRlc3RpbmcgdGhp
cyBuZXcgZmVhdHVyZSBpcyBieSBwYXRjaGluZyB0aGUgc3JjIG9mIGdydWIgaXRzZWxmLCBhbmQK
PiB1c2luZyB0aGlzIG1vZGlmaWVkIGdydWIgaW4gbXkgbWFjaGluZS4KCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
