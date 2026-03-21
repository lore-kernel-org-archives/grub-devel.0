Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 48F541094489
	for <grub-devel@archiver.kernel.org>; Sat, 21 Mar 2026 15:50:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1w3yab-0005qP-1A; Sat, 21 Mar 2026 11:50:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tgamblin@baylibre.com>)
 id 1w3yKT-0000Pi-CR
 for grub-devel@gnu.org; Sat, 21 Mar 2026 11:33:33 -0400
Received: from mail-qk1-x731.google.com ([2607:f8b0:4864:20::731])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tgamblin@baylibre.com>)
 id 1w3yKQ-0008KF-I2
 for grub-devel@gnu.org; Sat, 21 Mar 2026 11:33:33 -0400
Received: by mail-qk1-x731.google.com with SMTP id
 af79cd13be357-8cd90401034so275296985a.0
 for <grub-devel@gnu.org>; Sat, 21 Mar 2026 08:33:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre-com.20230601.gappssmtp.com; s=20230601; t=1774107204; x=1774712004;
 darn=gnu.org; 
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to;
 bh=Z7kLb+KoxAfQsL0c0zQ4bdhWC9kBadYkEz5kOjOLR74=;
 b=IxpBSPrLhGbFCfZyM7aE3nBVPN8x5SZBzPgvCtxmHQTAy6tYzTn96khL2jH+BeZEuJ
 Q2YI6KCNH6qQEAAMgVrcGSmg++QzKzX+z8qkDy1YGnpvMjGEvBmDLeoevPa5ntzdiFHC
 jdESIu2YYCcX60L/OJ6g79wU3FbDjjk6Hm3tIQ4c1papmrmCOniX/42I8Flt/yTOt5er
 ATVgJweWHRxNS484IijM0TWkFcBenIELiN3KorZiaSITSWdnK+b+qsbeM53qGBXJEWE+
 M+yEGaN8CgaROun2K7jjbOoSPcK0stqieaw6b5VJuFjkgkqHrvyW7y1A5/Ztymf81zyi
 Vs9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20251104; t=1774107204; x=1774712004;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=Z7kLb+KoxAfQsL0c0zQ4bdhWC9kBadYkEz5kOjOLR74=;
 b=dFPiXPLFqxwTJuIxbs7fN8xGjc6BEQVDNzGREdW2XBcYbNu4++w56hGo5h1vycBr5I
 m/fli8+68Q3z2TRSKZynb36p5LjRz0CnVp30XME/QAR+74F2YRjRbvXfeK+lNUYHGtyC
 Af1Vp0lg77WTlC4iZdJga7eTIQYU1/CqtTviSKpy0p+UJEXecdV3iglVZTgZPK5Eo5AT
 q4C/HqXabES89qaAyXb1l+f3IG4387GNKlMLw2ko77Orc9BSKtPF7K+93MZaaNdZ0lc8
 QlBiSchThCN1A3KprCdk1JsRLOfzA8Rkz9m/SMDoGAhwT/d/pAonFIjB+UeAGSHEyNll
 cB8A==
X-Forwarded-Encrypted: i=1;
 AJvYcCXR7KFZTqVWcwDGc6h2K0Zv9lWvngYkdbH8UIawPLO7BdI3X8Xc1xdRmCgg8AdaRIj4Cn5PxjyfCz30@gnu.org
X-Gm-Message-State: AOJu0YzGgd5srTDJzdhR6BRYnSX7V6hLpR4RD/iC1qLM+vHiD8ggAzaw
 qeufS8MBeCE/vQ8FN8V96YyPvfjCalcGIFUKbYsSB2ZxY0kce+o2cgYTyveMoWmU5q8=
X-Gm-Gg: ATEYQzwqY7TOoIxTCKorF8M4WD/hnqud7I8tfiTf9adkMwz+qZXGEMgpyZKxIYT1mxC
 r4MZLEEpbztA0iu0thvNGVt+57RQJCd3IbF9eTCWtfxUF9JYot/yQcHFyYlh8ZDfAThynJiXpY9
 2bVuNqiFiMbMSK2hNFZ2ayijSp1HVITac5avMOB5OQK0H7lsl+S7mdDwnpP4ILzBNAcr+rmACU5
 b3W5XJWKwIyJk5m44M1G8FAaCuZDd7jdqVhSYqpNOauQ5ruezSB4+9NvkywISV5IaUKGnCW8wlz
 Z4MtnEi4dfSV2ixvTY9pW2j30QleiCeplnlNMNVdUNC5dSPbbFSYj1d3atetBFev0/2P+MbyPiK
 EDJ4/rrPH5IWvGyj6/H0nj4bZydDb+ScS8Xo7v1y6rq1oW+vL/MUUxdgSi/nni2mnXlYEgYbbq0
 HgjmgPoBdUIAT4OC6GQij5quoeJr2v02nk88FrmZc1+2vKzI+SNVoQBq1hHqTH8GMtoxdGzkCNJ
 Bery36Lq0S5MRY=
X-Received: by 2002:a05:620a:25cb:b0:8cd:933f:d909 with SMTP id
 af79cd13be357-8cfc7f861b8mr1003104785a.64.1774107204167; 
 Sat, 21 Mar 2026 08:33:24 -0700 (PDT)
Received: from ?IPV6:2001:1970:3847:e000:1977:be2f:4a71:2892?
 ([2001:1970:3847:e000:1977:be2f:4a71:2892])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-8cfc8f5d128sm401610285a.8.2026.03.21.08.33.23
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 21 Mar 2026 08:33:23 -0700 (PDT)
Message-ID: <50d8bc92-4219-41fa-b9f4-0697baca62d7@baylibre.com>
Date: Sat, 21 Mar 2026 11:33:21 -0400
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] Use medany instead of large model for RISCV
To: Yao Zi <me@ziyao.cc>, The development of GNU GRUB <grub-devel@gnu.org>
Cc: jason@montleon.com
References: <20260320144415.411971-1-tgamblin@baylibre.com>
 <ab5VnutXW8ubjfdX@pie>
Content-Language: en-US
From: Trevor Gamblin <tgamblin@baylibre.com>
In-Reply-To: <ab5VnutXW8ubjfdX@pie>
Received-SPF: pass client-ip=2607:f8b0:4864:20::731;
 envelope-from=tgamblin@baylibre.com; helo=mail-qk1-x731.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sat, 21 Mar 2026 11:50:11 -0400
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Ck9uIDIwMjYtMDMtMjEgMDQ6MjMsIFlhbyBaaSB3cm90ZToKPiBPbiBGcmksIE1hciAyMCwgMjAy
NiBhdCAxMDo0NDoxNUFNIC0wNDAwLCBUcmV2b3IgR2FtYmxpbiB3cm90ZToKPj4gRnJvbTogSmFz
b24gTW9udGxlb24gPGphc29uQG1vbnRsZW9uLmNvbT4KPj4KPj4gVXBzdHJlYW0tU3RhdHVzOiBT
dWJtaXR0ZWQgW2h0dHBzOi8vc2F2YW5uYWguZ251Lm9yZy9idWdzLz82NTkwOV0KPj4KPj4gU2ln
bmVkLW9mZi1ieTogSmFzb24gTW9udGxlb24gPGphc29uQG1vbnRsZW9uLmNvbT4KPj4gU2lnbmVk
LW9mZi1ieTogVHJldm9yIEdhbWJsaW4gPHRnYW1ibGluQGJheWxpYnJlLmNvbT4KPj4gLS0tCj4+
IFdlIGhhdmUgcmVjZW50bHkgYWRkZWQgdGhpcyB0byB0aGUgb3BlbmVtYmVkZGVkLWNvcmUgbGF5
ZXIgdG8gaGVscCB3aXRoIFJJU0MtVgo+PiBidWlsZHMgb24gY2VydGFpbiBwbGF0Zm9ybXMgKGUu
Zy4gdGhlIFZpc2lvbkZpdmUgMikuIEkgaGF2ZSBsZWZ0IHRoZSBwYXRjaCBhcyBpdAo+PiBpcyB0
aGVyZSwgaW5jbHVkaW5nIHRoZSBsaW5rIHRvIHRoZSBvcmlnaW5hbCBidWcgc3VibWlzc2lvbiBh
bmQgdGhlIGF1dGhvcidzCj4+IGF0dHJpYnV0aW9uLiBKYXNvbiwgaWYgeW91IHdvdWxkIGxpa2Ug
dG8gY2hhbmdlIHRoZSBhdHRyaWJ1dGlvbiBvciBhbnl0aGluZwo+PiBhYm91dCB0aGUgcGF0Y2gs
IGxldCBtZSBrbm93IGFuZCBJIGNhbiByZS1zdWJtaXQuCj4gSG93ZXZlciBvbiByaXNjdjY0LCBt
ZWRhbnkgbWVtb3J5IG1vZGVsIG9ubHkgYWxsb3dzIGFkZHJlc3NpbmcgaW4gKy0yR2lCCj4gcmFu
Z2UsIHdoaWxlIGxhcmdlIG1lbW9yeSBtb2RlbCBjb3VsZCBpbmRleCB0aGUgd2hvbGUgNjQtYml0
IGFkZHJlc3MKPiBzcGFjZS4gVGhpcyBwYXRjaCB3b3VsZCBicmVhayBjYXNlcyB0aGF0IGdydWIg
Y29yZSBhbmQgZHluYW1pY2FsbHkKPiBsb2FkZWQgbW9kdWxlcyAoaS5lLiBFRkkgbWVtb3J5IGFs
bG9jYXRlZCB3aXRoIHR5cGUgRUZJX0xPQURFUl9DT0RFKSBhcmUKPiBsb2NhdGVkIHRvbyBmYXIg
YXdheSB0byBhZGRyZXNzIGVhY2ggb3RoZXIgd2l0aCBtZWRhbnkgY29kZSBtb2RlbC4KPgo+IFRo
ZSBpc3N1ZSByZXBvcnRlZCBpbiB5b3VyIGxpbmsgaXMgcmVsYXRlZCB0byBoYW5kbGluZyBvZiBS
X1JJU0NWX0FMSUdOCj4gcmVsb2NhdGlvbnMsIHdoaWNoIHNob3VsZG4ndCBoYXBwZW4gYW55bW9y
ZSBpbiBHcnViIDIuMTQrIGFzIGNvbW1pdAo+IDhmZWY1MzNjZjY5NSAoImNvbmZpZ3VyZTogQWRk
IC1tbm8tcmVsYXggb24gcmlzY3YqIikgaXMgYSBmaXggZm9yIGl0LgoKVGhhbmsgeW91IGZvciBj
bGFyaWZ5aW5nLiBJJ3ZlIHN1Ym1pdHRlZCBhIHJldmVyc2lvbiBwYXRjaCBpbiBvZS1jb3JlIHNv
IAp3ZSBkb24ndCBjYXJyeSB0aGlzIGFuZCBydW4gaW50byB0aGUgcHJvYmxlbSBsYXRlci4KClRy
ZXZvcgoKPgo+IFRoYW5rcywKPiBZYW8gWmkKPgo+PiAgIGNvbmZpZ3VyZS5hYyB8IDYgKysrKy0t
Cj4+ICAgMSBmaWxlIGNoYW5nZWQsIDQgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKPj4K
Pj4gZGlmZiAtLWdpdCBhL2NvbmZpZ3VyZS5hYyBiL2NvbmZpZ3VyZS5hYwo+PiBpbmRleCBkMTlm
YjYyNWQuLjJhMDcwYzU3NyAxMDA2NDQKPj4gLS0tIGEvY29uZmlndXJlLmFjCj4+ICsrKyBiL2Nv
bmZpZ3VyZS5hYwo+PiBAQCAtMTY3NSw3ICsxNjc1LDcgQEAgZmldCj4+ICAgCj4+ICAgQ0ZMQUdT
PSIkVEFSR0VUX0NGTEFHUyIKPj4gICAKPj4gLWlmIHRlc3QgIiR0YXJnZXRfY3B1IiA9IHg4Nl82
NCB8fCB0ZXN0ICIkdGFyZ2V0X2NwdSIgPSBzcGFyYzY0IHx8IHRlc3QgIiR0YXJnZXRfY3B1IiA9
IHJpc2N2NjQgOyB0aGVuCj4+ICtpZiB0ZXN0ICIkdGFyZ2V0X2NwdSIgPSB4ODZfNjQgfHwgdGVz
dCAiJHRhcmdldF9jcHUiID0gc3BhcmM2NCA7IHRoZW4KPj4gICAgICMgVXNlIGxhcmdlIG1vZGVs
IHRvIHN1cHBvcnQgNEcgbWVtb3J5Cj4+ICAgICBBQ19DQUNIRV9DSEVDSyhbd2hldGhlciBvcHRp
b24gLW1jbW9kZWw9bGFyZ2Ugd29ya3NdLCBncnViX2N2X2NjX21jbW9kZWwsIFsKPj4gICAgICAg
Q0ZMQUdTPSIkVEFSR0VUX0NGTEFHUyAtbWNtb2RlbD1sYXJnZSIKPj4gQEAgLTE2ODUsOSArMTY4
NSwxMSBAQCBpZiB0ZXN0ICIkdGFyZ2V0X2NwdSIgPSB4ODZfNjQgfHwgdGVzdCAiJHRhcmdldF9j
cHUiID0gc3BhcmM2NCB8fCB0ZXN0ICIkdGFyZ2V0Xwo+PiAgICAgXSkKPj4gICAgIGlmIHRlc3Qg
IngkZ3J1Yl9jdl9jY19tY21vZGVsIiA9IHh5ZXM7IHRoZW4KPj4gICAgICAgVEFSR0VUX0NGTEFH
Uz0iJFRBUkdFVF9DRkxBR1MgLW1jbW9kZWw9bGFyZ2UiCj4+IC0gIGVsaWYgdGVzdCAiJHRhcmdl
dF9jcHUiID0gc3BhcmM2NCB8fCB0ZXN0ICIkdGFyZ2V0X2NwdSIgPSByaXNjdjY0OyB0aGVuCj4+
ICsgIGVsaWYgdGVzdCAiJHRhcmdldF9jcHUiID0gc3BhcmM2NDsgdGhlbgo+PiAgICAgICBUQVJH
RVRfQ0ZMQUdTPSIkVEFSR0VUX0NGTEFHUyAtbWNtb2RlbD1tZWRhbnkiCj4+ICAgICBmaQo+PiAr
ZWxpZiB0ZXN0ICIkdGFyZ2V0X2NwdSIgPSByaXNjdjY0IDsgdGhlbgo+PiArICAgIFRBUkdFVF9D
RkxBR1M9IiRUQVJHRVRfQ0ZMQUdTIC1tY21vZGVsPW1lZGFueSIKPj4gICBmaQo+PiAgIAo+PiAg
ICMgU3RhY2sgc21hc2hpbmcgcHJvdGVjdG9yLgo+PiAtLSAKPj4gMi41My4wCj4+Cj4+Cj4+IF9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCj4+IEdydWItZGV2
ZWwgbWFpbGluZyBsaXN0Cj4+IEdydWItZGV2ZWxAZ251Lm9yZwo+PiBodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
