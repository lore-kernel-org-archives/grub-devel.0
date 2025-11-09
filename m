Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7F9F0CCF9F8
	for <grub-devel@archiver.kernel.org>; Sun,  9 Nov 2025 03:35:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vHwCQ-0003g6-UA; Sat, 08 Nov 2025 22:34:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vHwCP-0003fK-GA
 for grub-devel@gnu.org; Sat, 08 Nov 2025 22:34:41 -0500
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vHwCN-0005wy-UL
 for grub-devel@gnu.org; Sat, 08 Nov 2025 22:34:41 -0500
Received: by mail-ej1-x636.google.com with SMTP id
 a640c23a62f3a-b72b495aa81so224751966b.2
 for <grub-devel@gnu.org>; Sat, 08 Nov 2025 19:34:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1762659277;
 x=1763264077; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=lzB0fy8d5FX+NX18dbycCqRw982TnkqfBNQ5lLHhXgY=;
 b=zb+66zPc9auDvAuadFIsWkcXlhZea5FTaSDQ5NYyVwnXrGFTFcNKswZPXbyayWkH/7
 D7s72+NHebuRRmnzGCzlCv8vSmwwaroquo+sIDuUYlFGXPIiSR9QML3Vdw/bhhzps1iZ
 g3297FMbxK5k0MqPIWbNBE8v4VRu1NNnbiXbi/xwRcrAnVdEvSIdHERcUasZaZ7DolTM
 uQQL/vLDgIh716XN0r1TzO1v1yu3E2r7Tkp2vW32TEk2sPknWYFqWw2tbO7LWmvpZHqM
 s+MeXBOHN/0vXmIsK1h3uMpmY2wxyUnTv+WXYUtJiSw0AltWaYPimgFhesu3M7g7ZCDw
 9rEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762659277; x=1763264077;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=lzB0fy8d5FX+NX18dbycCqRw982TnkqfBNQ5lLHhXgY=;
 b=n80Bl2ZunBt8X9d5ZIJzQPObxn88Ba54HlUkjqA6WmdwkZuxi6OKaD5RvTqUQAGcu7
 KrOhsdhRDtc2kIYri+tPokftye6J9N0LhmeEh/8ZkOiIx5RIsivglQ0rFadqEWucSDgq
 5o8evrC0cCZrJ5LsLzHpQ8BcDl9/z95Mez7IymEkLuAoMnr/inkIPQIbsdVNLKLtsNGU
 IYyOEspaMFqfslojW22Gmaua1nbszXDO55ZiTJ9caX4Cp+nbO4bZpTQ3LziGlHVW1PpJ
 A+PAZmQRsaLb1rUwoeBrEF20E/1ZDIl0tvhclREfjLTeVBBOItiT/Qexo9UP6wnJltE1
 Z2DA==
X-Gm-Message-State: AOJu0Yyhyhw5D5LyZYvAOowsfYpS2QUu9nn4aFVnjw+StfJWzIX1HkKT
 lXmOmHieOFRbSC/tdbinwwUFbUaQ9cVEHbXRvXuQxElml1yEnmAdUB+GGS3o6O0SBq3E8rCBh99
 0UXc=
X-Gm-Gg: ASbGncu3R3ksT07OxSt9DwRTmY5CerIMiBc9/1qKbdwcJNMPA/Aut2lkR+kqVzjFHa/
 SSNZOC1hqo0unYbmzJvkDtKIGDGwtjUTFhjbMgX0RkOCGwCK9KyHplQ1Ynuc+5n+JkdbNn0iemi
 +Ns9jpNYqeuQUMPPClUhtyRh7HAun5ZauUkDvDLKAZUbav4B8rWX/8hKGPSnpHZ2X3ePoGaHG4B
 GaTtORaeI4dQcF/iX2vSuazqKfT6zFqjWcjkb8RJtZgVrBozmAyHE0CPEYXG95tl0GNY9COPL7Q
 CcZiMkP6v9ZQ+GeuOMA7FbX8yetjm79kPP9WsvTuti4vmwYc+54kzcayBieWuazKD5xWIHj5CRI
 kt5aq1Qevrycx8Liri2rGs3xvw+Jfsa55OOSSoThSN7rPTGzTl+xRUBNkSJRcfDWSIE4A7Lc6f9
 3223mTEIyQ/pvPo+2HxUQFVT/AzZ1Mzw==
X-Google-Smtp-Source: AGHT+IHAZ4bHFihoucBnwYj7ZfWAjmBqJHVEO9pKLkuJfQL5pDVjp4DCDTHq7Oo0okY9s2JHUaX33Q==
X-Received: by 2002:a17:907:3c82:b0:b50:697e:ba3 with SMTP id
 a640c23a62f3a-b72e0565b97mr371061366b.63.1762659276818; 
 Sat, 08 Nov 2025 19:34:36 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-b72bf9bd3d1sm717131666b.58.2025.11.08.19.34.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 08 Nov 2025 19:34:36 -0800 (PST)
Date: Sat, 8 Nov 2025 21:34:27 -0600
From: Glenn Washburn <development@efficientek.com>
To: Leo Sandoval via Grub-devel <grub-devel@gnu.org>
Cc: Leo Sandoval <lsandova@redhat.com>
Subject: Re: [PATCH 3/3] tests: remove -w param from mkfs.hfsplus
Message-ID: <20251108213427.4e605df3@crass-HP-ZBook-15-G2>
In-Reply-To: <20250919214516.1693171-4-lsandova@redhat.com>
References: <20250919214516.1693171-1-lsandova@redhat.com>
 <20250919214516.1693171-4-lsandova@redhat.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::636;
 envelope-from=development@efficientek.com; helo=mail-ej1-x636.google.com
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

T24gRnJpLCAxOSBTZXAgMjAyNSAxNTo0NTowNSAtMDYwMApMZW8gU2FuZG92YWwgdmlhIEdydWIt
ZGV2ZWwgPGdydWItZGV2ZWxAZ251Lm9yZz4gd3JvdGU6Cgo+IEFwcGFyZW50bHkgdGhlIG1hbiBw
YWdlIGlzIG91dGRhdGVkIGJlY2F1c2UgdGhlIG9wdGlvbiAnLXcnIGlzIHNob3duCj4gYnV0IG5v
dCBvbiAnbWtmcy5oZnNwbHVzIC0tdXNhZ2UnLiBBY2NvcmRpbmcgdG8gR2VtaW5pCj4gCj4gICAg
IFRoZSAtdyBvcHRpb24gaXMgdXNlZHRvIGFkZCBhbiBIRlMgd3JhcHBlciBhcm91bmQgYW4gSEZT
IFBsdXMgZmlsZQo+ICAgICBzeXN0ZW0sIHdoaWNoIGlzIHNvbWV0aW1lcyByZXF1aXJlZCBmb3Ig
Y29tcGF0aWJpbGl0eSB3aXRoIG9sZGVyCj4gICAgIE1hYyBPUyA5IHN5c3RlbXMuIEhvd2V2ZXIs
IHRoaXMgaXMgbm90IGEgc3RhbmRhcmQgb3IgY29tbW9ubHkgdXNlZAo+ICAgICBvcHRpb24gYW5k
IG1heSBub3QgYmUgYXZhaWxhYmxlIGluIGFsbCB2ZXJzaW9ucyBvZiB0aGUgaGZzcHJvZ3MgcGFj
a2FnZSwKPiAgICAgZXNwZWNpYWxseSBvbiBMaW51eC4KClNvPyBUaGlzIGlzIG5vdCBhIHJlYXNv
biB0byBub3QgdGVzdCBmb3Igc29tZXRoaW5nLiBUaGUgdGVzdHMgYXJlIG1lYW50CnRvIF90ZXN0
XyBHUlVCLCBub3QgdG8gYmUgbmV1dGVyZWQgdGhlIGxvd2VzdCBjb21tb24gZGVub21pbmF0b3Ig
c28KdGhleSBjYW4gYmUgcnVuIHN1Y2Nlc3NmdWxseSBvbiBldmVyeSBPUy4gVW5sZXNzIHNvbWV0
aGluZyBoYXMgY2hhbmdlZApyZWNlbnRseSwgbXkgdW5kZXJzdGFuZGluZyBpcyB0aGF0IHRoZSB0
ZXN0cyBhcmUgb25seSBvZmZpY2lhbGx5CnN1cHBvcnRlZCBvbiBEZWJpYW4uIEV2ZW4gb24gRGVi
aWFuIHRoZXJlIGFyZSBpc3N1ZXMsIGJlY2F1c2UgdGhleQpuZXV0ZXJlZCB0aGVpciBoZnMtcHJv
Z3Mgc28gd2UgY2FuJ3QgdGVzdCBoZnMgZnVsbHkgb24gbmV3ZXIgRGViaWFucy4KCj4gCj4gU2ln
bmVkLW9mZi1ieTogTGVvIFNhbmRvdmFsIDxsc2FuZG92YUByZWRoYXQuY29tPgo+IC0tLQo+ICB0
ZXN0cy91dGlsL2dydWItZnMtdGVzdGVyLmluIHwgMiArLQo+ICAxIGZpbGUgY2hhbmdlZCwgMSBp
bnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKPiAKPiBkaWZmIC0tZ2l0IGEvdGVzdHMvdXRpbC9n
cnViLWZzLXRlc3Rlci5pbiBiL3Rlc3RzL3V0aWwvZ3J1Yi1mcy10ZXN0ZXIuaW4KPiBpbmRleCBj
YWM1OGRhZmE4Li41OTliNWYxNzYyIDEwMDY0NAo+IC0tLSBhL3Rlc3RzL3V0aWwvZ3J1Yi1mcy10
ZXN0ZXIuaW4KPiArKysgYi90ZXN0cy91dGlsL2dydWItZnMtdGVzdGVyLmluCj4gQEAgLTcyNyw3
ICs3MjcsNyBAQCBmb3IgTE9HU0VDU0laRSBpbiAkKHJhbmdlICIkTUlOTE9HU0VDU0laRSIgIiRN
QVhMT0dTRUNTSVpFIiAxKTsgZG8KPiAgCQkgICAgIm1rZnMuaGZzcGx1cyIgLWIgJEJMS1NJWkUg
LXYgIiRGU0xBQkVMIiAiJHtNT1VOVERFVklDRX0iCj4gIAkJICAgIGRkIGlmPS9kZXYvdXJhbmRv
bSBvZj0iJHtNT1VOVERFVklDRX0iIGJzPTEgc2Vlaz0kKCgweDQ2OCkpIGNvbnY9bm90cnVuYyBj
b3VudD04IDs7Cj4gIAkJeCJoZnNwbHVzX3dyYXAiKQo+IC0JCSAgICAibWtmcy5oZnNwbHVzIiAt
dyAtYiAkQkxLU0laRSAtdiAiJEZTTEFCRUwiICIke01PVU5UREVWSUNFfSIKPiArCQkgICAgIm1r
ZnMuaGZzcGx1cyIgLWIgJEJMS1NJWkUgLXYgIiRGU0xBQkVMIiAiJHtNT1VOVERFVklDRX0iCgpU
aGlzIGlzIG5vdCBhIGdvb2QgY2hhbmdlLiBOb3RpY2UgdGhhdCBub3cgdGhlIHRlc3QgaXMgdGhl
IHNhbWUgYXMgdGhlCm9uZSBhYm92ZS4gVGhpcyB0ZXN0IHNwZWNpZmljYWxseSB0ZXN0cyB0aGF0
IGFuIEhGUysgd3JhcHBlZCBsaWtlIHRoaXMKcGFzc2VzIHRoZSBmaWxlc3lzdGVtIHRlc3QuIFRo
YXQgaXMgdGhhdCBHUlVCIHN1cHBvcnRzIHRoZXNlIHR5cGVzIG9mCmZpbGVzeXN0ZW1zLiBUaGlz
IGNoYW5nZSBpbmRpY2F0ZXMgdGhhdCB0aGUgdGVzdHMgYXJlIHRlc3Rpbmcgc3VjaCBhCnNjZW5h
cmlvLCBidXQgaXMgYWN0dWFsbHkgdGVzdGluZyBzb21ldGhpbmcgZWxzZS4gU28gZWl0aGVyIHdl
IHJlbW92ZQp0aGlzIHRlc3Qgb3Igd2UgY29udGludWUgdGVzdGluZyBmb3IgdGhpcy4gQnV0IGRl
ZmluaXRlbHkgZG8gbm90CnByZXRlbmQgdG8gdGVzdCBmb3Igc29tZXRoaW5nIGFuZCBkbyBzb21l
dGhpbmcgZWxzZS4KCkkgYmVsaWV2ZSB0aGlzIHN0aWxsIHdvcmtzIGluIERlYmlhbiwgc28gcGVy
aGFwcyBSZWRoYXQgc2hvdWxkIGluY2x1ZGUKRGViaWFuJ3MgY2hhbmdlcyB0aGF0IG1ha2UgLXcg
d29yay4KCk9uZSBpZGVhLCB3aGljaCBoYXMgaXRzIHNob3J0IGNvbWluZ3MsIHdvdWxkIGJlIHRv
IGNyZWF0ZSBhbiBmcyBpbWFnZQphbmQgdXNlIHRoYXQsIGluc3RlYWQgb2YgcmVxdWlyaW5nIHRl
c3RpbmcgZW52aXJvbm1lbnRzIHRvIGJ1aWxkIHRoZWlyCm93biBpbWFnZS4KCkdsZW5uCgo+ICAJ
CSAgICBkZCBpZj0vZGV2L3VyYW5kb20gb2Y9IiR7TU9VTlRERVZJQ0V9IiBicz0xIHNlZWs9JCgo
MHg0NjgpKSBjb252PW5vdHJ1bmMgY291bnQ9OAo+ICAJCSAgICBNT1VOVEZTPSJoZnNwbHVzIjs7
Cj4gIAkJeCJoZnNwbHVzX2Nhc2VzZW5zIikKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
