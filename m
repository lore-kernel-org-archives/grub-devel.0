Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 72692CCF9F8
	for <grub-devel@archiver.kernel.org>; Mon, 10 Nov 2025 03:17:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vIIP3-0004CI-S7; Sun, 09 Nov 2025 22:17:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vIIP2-0004Bu-NE
 for grub-devel@gnu.org; Sun, 09 Nov 2025 22:17:12 -0500
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vIIP0-0007aW-T8
 for grub-devel@gnu.org; Sun, 09 Nov 2025 22:17:12 -0500
Received: by mail-ej1-x62f.google.com with SMTP id
 a640c23a62f3a-b70bee93dc4so335491966b.3
 for <grub-devel@gnu.org>; Sun, 09 Nov 2025 19:17:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1762744629;
 x=1763349429; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=oC1d3K1uGGUB3QqkZAoGHAlpMiokzHyR0LjEPFEqrs4=;
 b=WtXEMub7ND8JHP7VUhfvNdxfl+WGN2mI0SZQsS98SwbnwlRILL7UE8UZcxWjE2EOnp
 QrUFRHKWhj6zNESZZJzMA/AmsyjRbo13x0tnBJ8Ti5qyTo4f6+c0bOI9j/JG2FKe3z9s
 QRhcLs3sorj5iBnbGZtF3XZcEr/zxOtRfa2ZHJo0e9XtQzgg+sAXgE1iIYvdZQfNvjWk
 Vw5I3JqNW63XSq99en457KfJycHC95q5XQsU6Wxsy/nTq2UanrK2MKXhZVKbT4MjAUGJ
 C2OUOnlFA/ZpdVcJikrk90gDIIASUGJR5Omff6abuAQKli1LG+8mMetbfGFkIn73E1l4
 xFnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762744629; x=1763349429;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=oC1d3K1uGGUB3QqkZAoGHAlpMiokzHyR0LjEPFEqrs4=;
 b=BznEmAp0ZgYfiTENowBmp+XO/K/4Ogc7nqaz5W2rDhgDOS1urUUkBm+UrmhQljPvdJ
 y6rrIvnvO9IFoKw8eEDYL4QBkrscYG8Vxpc3AVG2ns45hhOEmhjQ8rOwQAshEV+P1U8r
 ebcVR2k0CWQKECSoBvKcm2V8rdHVi5SuyrwlGdD48IM27WcOAUQlf48+tqHCyxvvXwUL
 suCKNxWLPAi05tsALhJrNT1KlDN1n77MlK6Fgl+zSbWh12/s1cQiTlbcBDyN2W11e/mK
 9cGFBJDgW/00UeGspentpfI4d4rXaPk6hXHbSnJ+paG++fZat2zJf8o8ILEcD+dOnq8K
 5N8g==
X-Gm-Message-State: AOJu0Yz+a4A2rm4oxesmOvsL+V3VcX4KKnyYmxWdCoKoUhbGBY5/peI3
 UikcpxNkHZdkZebDJVOuM7uot3osBftCA6xxEnxxZGh7D7Ur7jZt4qmwhgWJwjZezF0r0mqw+5G
 0eUE=
X-Gm-Gg: ASbGnctqcsX9agk40XqyggG7K1GtlWjQFi/3+GKwoI66llNUofRK5FdP4LiC7YH0qkh
 QUOVfj2FGSWMVuF8ZLwcdHLF1u5oHRxOF5hycpXKC9VcjnXlo7A/ttThXMjGjceDK9vGPq2HIs+
 M7rcri9NMxJOIKXYAmTaXlZf6d0QbVcx7HwBc47yrSdlzP7mWmZlV262fk2roMEG3gA0iiY+qbw
 09AKwMXFQjw/HJqYJWOei64YkfVZd2lDE7bWCqUwFUXnIuFIS61nuixtpgtHNVgNySBqBjpoJLe
 UkOdlWZZ3abLuqFWQyhEh/+ckLid6amSvMVvojGCQSyjgx+/HJjBVGJi3t/4m9hLknNCIA6vSLC
 Djp46w3uL22df1FMUfgiNI8rafEWbQzLjt50moRCGCBgRkkXOB0AO6R35NUYYx6t1lamsQ1nDIt
 wKR37UyX1ZzAf5HlqfF0A1xCvWsMp/DQ==
X-Google-Smtp-Source: AGHT+IHstvC6oTThzmy/SKOpG6DF/ueXNDMjW8CwI/CSawvJt0Pa1NINOpvwC0rYnV23Wtca4aaXiw==
X-Received: by 2002:a17:907:7203:b0:b70:b661:cfcb with SMTP id
 a640c23a62f3a-b72e0410257mr722644166b.31.1762744628689; 
 Sun, 09 Nov 2025 19:17:08 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-b72bf9bc874sm985600166b.54.2025.11.09.19.17.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 09 Nov 2025 19:17:08 -0800 (PST)
Date: Sun, 9 Nov 2025 21:17:00 -0600
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH] gitignore: Remove po/*.po and po/LINGUAS
Message-ID: <20251109211700.5d06c6de@crass-HP-ZBook-15-G2>
In-Reply-To: <20251110030448.3826278-3-development@efficientek.com>
References: <20251110030448.3826278-1-development@efficientek.com>
 <20251110030448.3826278-3-development@efficientek.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::62f;
 envelope-from=development@efficientek.com; helo=mail-ej1-x62f.google.com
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

T24gU3VuLCAgOSBOb3YgMjAyNSAyMTowNDo0OCAtMDYwMApHbGVubiBXYXNoYnVybiA8ZGV2ZWxv
cG1lbnRAZWZmaWNpZW50ZWsuY29tPiB3cm90ZToKCj4gcG8gZmlsZXMgd2lsbCBub3cgYmUgdHJh
Y2tlZC4gVGhpcyBoYXMgdGhlIGZvbGxvd2luZyBiZW5lZml0cyBhcyBsaXN0ZWQKPiBieSBDb2xp
biBXYXRzb246CgpUaGlzIHNob3VsZCBoYXZlIGJlZW4gZG9uZSBhIGxvbmcgdGltZSBhZ29bMV0u
IElmIHNvbWVvbmUgY2hlY2tzIG91dCB0aGUKMi4xNCByZWxlYXNlIHRhZyBhbmQgYnVpbGRzIGl0
LCB0aGV5IHNob3VsZCBiZSBhYmxlIHRvIGdldCB0aGUgc2FtZSBwbwpmaWxlcyBhcyB3ZXJlIHVz
ZWQgYSB0aGUgdGltZSBvZiByZWxlYXNlLiBXaXRoIHRoZSBwcm9wb3NlZCBjaGFuZ2UgdG8KaGF2
ZSBsaW5ndWFzLnNoIHJ1biBhcyBhIHBhcnQgb2YgYm9vdHN0cmFwWzJdLCB0aGlzIG1pZ2h0IG5v
dCBleGFjdGx5CmhhcHBlbiBiZWNhdXNlIGEgdXNlciBidWlsZGluZyBmcm9tIHRhZyAyLjE0IHdp
bGwgc3RpbGwgZG93bmxvYWQgdGhlCmxhdGVzdCBwbyBmaWxlcyBieSBkZWZhdWx0IGlmIHRoZXkg
YXJlIGNvbm5lY3RlZCB0byB0aGUgaW50ZXJuZXQuIEJ1dAp0aGV5IGNvdWxkIGRpc2FibGUgdGhh
dCBieSBjb21tZW50aW5nIG91dCB0aGUgbGluZSBydW5uaW5nIGxpbmd1YXMuc2gKaW4gdGhlIGJv
b3RzdHJhcC5jb25mLgoKR2xlbm4gCgpbMV0KaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvZ3J1Yi1k
ZXZlbC8yMDI1MTEwOTIwMjE0Mi42Y2JkMWZjN0BjcmFzcy1IUC1aQm9vay0xNS1HMi9ULyN0Clsy
XQpodHRwczovL2xvcmUua2VybmVsLm9yZy9ncnViLWRldmVsLzIwMjUxMTA5MjEwODIzLjc2OTgy
MjU3QGNyYXNzLUhQLVpCb29rLTE1LUcyL1QvI3QKCj4gCj4gICAqIEJ1aWxkIHByb2Nlc3NlcyB3
b3VsZCBubyBsb25nZXIgYmUgdnVsbmVyYWJsZSB0byBhbiBleHRlcm5hbCBzZXJ2ZXIKPiAgICAg
cG90ZW50aWFsbHkgZ29pbmcgZG93biBmb3IgYW4gZXh0ZW5kZWQgcGVyaW9kIG9mIHRpbWU7IHRo
ZXknZCBiZQo+ICAgICBzdHVjayB3aXRoIG91dGRhdGVkIHRyYW5zbGF0aW9ucyB1bnRpbCB0aGUg
c2VydmVyIHdhcyBmaXhlZCBvciBjYW1lCj4gICAgIHVwIHdpdGggYSB3b3JrYXJvdW5kLCBidXQg
dGhhdCdzIGJldHRlciB0aGFuIG5vdGhpbmcuCj4gCj4gICAqIEl0IHdvdWxkIGJlIGVhc2llciB0
byBtYW5hZ2UgYnJhbmNoZXMgb2Ygc3RhYmxlIHJlbGVhc2VzLCByYXRoZXIgdGhhbgo+ICAgICBh
c3N1bWluZyB0aGF0IHRyYW5zbGF0aW9ucyBkb3dubG9hZGVkIGZvciBtYXN0ZXIgd2lsbCBtYXRj
aCB0aGUgUE9UCj4gICAgIGZpbGVzIGZvciBhIHN0YWJsZSByZWxlYXNlLgo+IAo+ICAgKiBUZXN0
cyB3b3VsZCBiZSBhYmxlIHRvIHBhc3MgZnJvbSBhIGNsZWFuIGdpdCBjaGVja291dCB3aXRob3V0
IHJlbHlpbmcKPiAgICAgb24gYW4gZXh0ZXJuYWwgc2VydmVyLCBpbXByb3ZpbmcgUUEgcmVsaWFi
aWxpdHkuCj4gCj4gICAqIEl0IHdvdWxkIGJlIGVhc2llciB0byBtYWtlIGFuZCB0ZXN0IGJyYW5j
aGVzIHdoaWxlIG9mZmxpbmUuCj4gCj4gICAqIFRoZSB0cmFuc2xhdGlvbnMgc2hpcHBlZCB3aXRo
IGEgcmVsZWFzZSB0YXJiYWxsIGNvdWxkIGJlIHRhZ2dlZCBpbgo+ICAgICBnaXQgc28gdGhhdCBp
dCdzIGVhc3kgdG8gaW52ZXN0aWdhdGUgYnVncyBpbiB0aGVtLgo+IAo+ICAgKiBEb3duc3RyZWFt
IGRpc3RyaWJ1dG9ycyB3b3VsZCBiZSBhYmxlIHRvIHVzZSBnaXQgYnJhbmNoZXMgd2l0aG91dAo+
ICAgICBoYXZpbmcgdG8gZmlsbCBpbiBhZGRpdGlvbmFsIGZpbGVzLgo+IAo+IFNpZ25lZC1vZmYt
Ynk6IEdsZW5uIFdhc2hidXJuIDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+Cj4gLS0tCj4g
IC5naXRpZ25vcmUgfCAyIC0tCj4gIDEgZmlsZSBjaGFuZ2VkLCAyIGRlbGV0aW9ucygtKQo+IAo+
IGRpZmYgLS1naXQgYS8uZ2l0aWdub3JlIGIvLmdpdGlnbm9yZQo+IGluZGV4IDUyNGYyZTZkMDA3
MC4uOWUzMzM4ODZjOTljIDEwMDY0NAo+IC0tLSBhLy5naXRpZ25vcmUKPiArKysgYi8uZ2l0aWdu
b3JlCj4gQEAgLTI0OSw4ICsyNDksNiBAQCB3aWR0aHNwZWMuYmluCj4gIC9wYXRhX3Rlc3QKPiAg
L3BvLyouZ21vCj4gIC9wby8qLm1vCj4gLS9wby8qLnBvCj4gLS9wby9MSU5HVUFTCj4gIC9wby9N
YWtlZmlsZS5pbi5pbgo+ICAvcG8vTWFrZXZhcnMKPiAgL3BvL01ha2V2YXJzLnRlbXBsYXRlCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVs
IG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
