Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6D07ECFD355
	for <grub-devel@archiver.kernel.org>; Mon, 24 Nov 2025 19:59:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vNchn-00012s-P9; Mon, 24 Nov 2025 14:58:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vNchR-0000m1-O7
 for grub-devel@gnu.org; Mon, 24 Nov 2025 14:58:20 -0500
Received: from mail-qk1-x734.google.com ([2607:f8b0:4864:20::734])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vNchN-0002iB-T5
 for grub-devel@gnu.org; Mon, 24 Nov 2025 14:58:13 -0500
Received: by mail-qk1-x734.google.com with SMTP id
 af79cd13be357-8b29ff9d18cso453053285a.3
 for <grub-devel@gnu.org>; Mon, 24 Nov 2025 11:58:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1764014282;
 x=1764619082; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=axo7ENllNyik7zKnuTAQBZlIAXXNn3C8qqkmZbocXME=;
 b=fK8ksGAvgQ0HUysL2nYCzhQOkLigBrWFOHfL+M3Rw/KIWp2HeaIOXeE7Y3BeRwG3yD
 ttAhrFlvszbx7AzQZ/3aG7OCYQF5eFYlfAjstTahsupyGN5CkCpcpceQI09ZS60kP0oR
 M9xtFmSKaqaZlwm5/H4owJ9wKrQsQCxelqF6CJxK7mInXxF3TATxC1M7HJiiTKGB8MhE
 NZDHZbp4aXY6dAEEOxqXcRV6+r7JGU1HEnYsVr3kd2KAsKOBUPrUcpIdMGPUusQyk2Fl
 t+3TwIXdsoRhJ1AIPofORBHunSrxrvTtMwzopLcmBSloc0/MxlKO2slRUGdkNypb7CML
 GJzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1764014282; x=1764619082;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=axo7ENllNyik7zKnuTAQBZlIAXXNn3C8qqkmZbocXME=;
 b=LV+CY6vZHh/Ao8QXKObDU9RwSlJu6JL/cVEaZfA2CY5riYhbE0+6F+/wfK9878YJFs
 eNKUa6QJDtQEk837HHbE5n1y17i6PdX0JymKt7SkErPoxUpOHY6SjsFovpEqfIHmD9f6
 SUQk6p6EfGm1Kb/p5Hh31vs9k9PWCzoxKsXLz33bTklZ5gLiFleDxdvBJgJXxFvoNWl3
 MYbFE1Y/ngXO6B+WmVgtgT1GFDRbzOKc6HlIKJdVBacUgBWCKY5CV0wxjKXhDosEVWfu
 y/NW9xUmuxPXfiq55/+N8SzmVwbc0/on0oSBFAG+s6l66XlAdtLTJ+PelGTtWtL7s1mK
 TzAQ==
X-Forwarded-Encrypted: i=1;
 AJvYcCWP0EM5yZ9uXcdwBYRhMg+m6Fq+A11ZyCrxjig9g2YZFcEI/obYslAhYbJE7ezJiQVsYZwv745pCcul@gnu.org
X-Gm-Message-State: AOJu0YyZIZDrc6IIpnV+5VQ33Hp5LLLLHW1AThCkd8JYAS6e4HGr8nMq
 Ppt6l70EiZTmXxo6Mg0igA4xyku5O/OaNC8t3/YajDlt/+xns7lCB0jfbhJAWDrtZqD4SEHqFKH
 0LUg=
X-Gm-Gg: ASbGncs6Tkat/YJIZLe/BG6u8pojsUXI4C+Y5pbhEZIawESgbflkkIb/ik2rNZtNXUt
 jHdWUwAeeOpPHMCeQuLQcK4TUNEiCPXF5I+8ARIZxTOB4yn+1zU+RCHHNZXZd8LtVt3jCA9arg+
 fnEM1bMkeKcjff3SybroQi7IIdug1z9nv4vXE1vPGtxi9m+5dztpqBEcHYgy+r6M9eKFxdJ0OeA
 83jo+jjrwe3+0gdiN8MhNlsrIi2jM9aLvr+immg9p1Ch9vtTYgb0xOTX5wQvaE3NiLh25XTp9/r
 5Xmc8N3LYWXDKg0tpd6Z6YaB6ilARQt7GJv1P4pAozyxsyJOVNbGmsBSUUIrVdmObSkAZ2E0P7p
 rm3h04eWYQ+/2T5dUr+1bK37i9SNatQudgboTLm+Odpz0hYe7D4UtaCj1suI1JNEp/t6KMFO7tJ
 jTp3hdMnBOliIpWQUnd7QIAyQ03marag==
X-Google-Smtp-Source: AGHT+IGBoEcus7rjx2k/I+Hq+1SMVyre5//iBtnU6b5lgi8tFeDHGlnTzwrgArXnIodG8CYMgBRTYQ==
X-Received: by 2002:a05:620a:2a02:b0:8b2:5ded:ff86 with SMTP id
 af79cd13be357-8b33d2697a1mr1634392085a.44.1764014282164; 
 Mon, 24 Nov 2025 11:58:02 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.10])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-8b3295c2276sm1011949885a.30.2025.11.24.11.58.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 24 Nov 2025 11:58:01 -0800 (PST)
Date: Mon, 24 Nov 2025 13:57:55 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Ingo =?UTF-8?B?QnJlw59sZXI=?= <dev@ingobressler.net>,
 grub-devel@gnu.org, John Lane <john@lane.uk.net>, Denis 'GNUtoo' Carikli
 <GNUtoo@cyberdimension.org>, Patrick Steinhardt <ps@pks.im>
Subject: Re: bug #65889: cryptomount with keyfile fails because of shim lock
 verifier
Message-ID: <20251124135755.7762ac4b@crass-HP-ZBook-15-G2>
In-Reply-To: <20251124103052.cffv43b4eavqscsu@tomti.i.net-space.pl>
References: <d72bf438-2da6-4891-9204-f2dc0c649b73@ingobressler.net>
 <20251124103052.cffv43b4eavqscsu@tomti.i.net-space.pl>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::734;
 envelope-from=development@efficientek.com; helo=mail-qk1-x734.google.com
X-Spam_score_int: 14
X-Spam_score: 1.4
X-Spam_bar: +
X-Spam_report: (1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

T24gTW9uLCAyNCBOb3YgMjAyNSAxMTozMDo1MiArMDEwMApEYW5pZWwgS2lwZXIgPGRraXBlckBu
ZXQtc3BhY2UucGw+IHdyb3RlOgoKPiBIaSwKPiAKPiBBZGRpbmcgSm9obiwgRGVuaXMsIEdsZW5u
IGFuZCBQYXRyaWNrLi4uCj4gCj4gT24gU3VuLCBOb3YgMjMsIDIwMjUgYXQgMTA6Mjc6MjBQTSAr
MDEwMCwgSW5nbyBCcmXDn2xlciB3cm90ZToKPiA+IEhpIGdydWIgZGV2ZWxvcGVycywKPiA+Cj4g
PiBJIGZvdW5kIHRoaXMgYnVnIGRlc2NyaXB0aW9uIChodHRwczovL3NhdmFubmFoLmdudS5vcmcv
YnVncy8/ZnVuYz1kZXRhaWxpdGVtJml0ZW1faWQ9NjU4ODkpIHdoaWNoIEkgY2FuIGNvbmZpcm0g
KHdpdGggMi4xNHJjMSkuIEkgYW0gYWxzbyBpbnRlcmVzdGVkIGluIHRoZSBzdWdnZXN0ZWQgbW9k
aWZpY2F0aW9uIGFuZCBJIGFtIHdvbmRlcmluZyBpZiB0aGVyZSBhcmUgYW55IHNlY3VyaXR5IGlt
cGxpY2F0aW9ucyB3aGljaCBzdGFuZCBhZ2FpbnN0IG1ha2luZyB0aGlzIGNoYW5nZT8KPiA+Cj4g
PiBTaW5jZSwgdGhlcmUgaXMgYWxzbyBHUlVCX0ZJTEVfVFlQRV9aRlNfRU5DUllQVElPTl9LRVkg
YWxsb3dlZCBpbiB0aGUgc2FtZSBmaWxlLCBJIGd1ZXNzIHRoZSBvdGhlciBlbmNyeXB0aW9uIGtl
eSBmaWxlIHR5cGVzIHNob3VsZCBiZSBvayB0byBhZGQgYXMgd2VsbD8gVGhlIHN1Z2dlc3RlZCBw
YXRjaCB3b3VsZCBiZToKPiA+Cj4gPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vZWZpL3Ni
LmMgYi9ncnViLWNvcmUva2Vybi9lZmkvc2IuYwo+ID4gaW5kZXggNDQwOWUwM2M1Li5iMmJmMzhh
NTQgMTAwNjQ0Cj4gPiAtLS0gYS9ncnViLWNvcmUva2Vybi9lZmkvc2IuYwo+ID4gKysrIGIvZ3J1
Yi1jb3JlL2tlcm4vZWZpL3NiLmMKPiA+IEBAIC0xNTIsNiArMTUyLDggQEAgc2hpbV9sb2NrX3Zl
cmlmaWVyX2luaXQgKGdydWJfZmlsZV90IGlvIF9fYXR0cmlidXRlX18gKCh1bnVzZWQpKSwKPiA+
ICAgICAgY2FzZSBHUlVCX0ZJTEVfVFlQRV9URVNUTE9BRDoKPiA+ICAgICAgY2FzZSBHUlVCX0ZJ
TEVfVFlQRV9HRVRfU0laRToKPiA+ICAgICAgY2FzZSBHUlVCX0ZJTEVfVFlQRV9aRlNfRU5DUllQ
VElPTl9LRVk6Cj4gPiArICAgIGNhc2UgR1JVQl9GSUxFX1RZUEVfQ1JZUFRPRElTS19FTkNSWVBU
SU9OX0tFWToKPiA+ICsgICAgY2FzZSBHUlVCX0ZJTEVfVFlQRV9DUllQVE9ESVNLX0RFVEFDSEVE
X0hFQURFUjoKPiA+ICAgICAgY2FzZSBHUlVCX0ZJTEVfVFlQRV9DQVQ6Cj4gPiAgICAgIGNhc2Ug
R1JVQl9GSUxFX1RZUEVfSEVYQ0FUOgo+ID4gICAgICBjYXNlIEdSVUJfRklMRV9UWVBFX0NNUDoK
PiA+Cj4gPiBQbGVhc2UgbGV0IHVzIGtub3csIHdoYXQgY29uc2lkZXJhdGlvbnMgd291bGQgZGlz
Y291cmFnZSB0aGUgYWNjZXB0aW5nIHRoZSBwYXRjaC4KPiAKPiBJIGNhbm5vdCBzZWUgYW55IHBy
b2JsZW1zIHdpdGggdGhlc2UgZmlsZSB0eXBlcyBidXQgSSB3YW50IHRvIGhlYXIgZnJvbQo+IGZv
bGtzIG1lbnRpb25lZCBhYm92ZSB3aGF0IHRoZXkgdGhpbmsgYWJvdXQgdGhlbSB0b28uIFNvLCBw
bGVhc2UgcHJlcGFyZQo+IGEgcGF0Y2ggdGhlbiBzZW5kIGl0IHRvIGdydWItZGV2ZWwgYW5kIEND
IEpvaG4sIERlbmlzLCBHbGVubiBhbmQgUGF0cmljay4KCkkgY29uY3VyLiBJIHRoaW5rIGl0IHdv
dWxkIGJlIG1vcmUgdmFsdWFibGUgdG8gaGVhciBmcm9tIHBlb3BsZSB3ZWxsCnZlcnNlZCBpbiB0
aGUgaW50cmljYWNpZXMgb2YgU2VjdXJlQm9vdC4gV2hhdCBpbXBsaWNhdGlvbnMgZG9lcyB0aGlz
CmNoYW5nZSBoYXZlIGZyb20gYSBzZWN1cml0eSBzdGFuZHBvaW50PyBJIGRvbid0IHNlZSBhbnks
IGJ1dCBJJ20gbm90CmFuIGV4cGVydCBpbiBTZWN1cmVCb290LiBGcm9tIGEgZnVuY3Rpb25hbGl0
eSBzdGFuZHBvaW50LCBJJ2QgdmVyeSBtdWNoCmxpa2Ugc29tZXRoaW5nIGxpa2UgdGhpcyB0byBh
bGxvdyB1c2luZyBTZWN1cmVCb290IHRvIGJvb3QgZnJvbQprZXlmaWxlcyBhbmQgZGV0YWNoZWQg
aGVhZGVycy4KCkdsZW5uCgo+IAo+ID4gVGhhbmsgeW91IHZlcnkgbXVjaCBhbmQgYmVzdCByZWdh
cmRzIQo+ID4gSW5nbwo+ID4KPiA+ID4gSGkuIEkgaGF2ZSBwb3N0ZWQgYSBidWcgaGVyZSBhbmQg
ZGVzY3JpYmVkIGl0IC4KPiA+ID4KPiA+ID4gSSByZXZpZXdlZCBzb3VyY2UgY29kZSBhbmQgZmlu
ZCBvdXQgdGhlIGNhdXNlOgo+ID4gPgo+ID4gPiB0eXBlICJHUlVCX0ZJTEVfVFlQRV9DUllQVE9E
SVNLX0VOQ1JZUFRJT05fS0VZIiB3aGljaCBpcyBkZWZpbmVkIGluIGZpbGUgImdydWItY29yZS9k
aXNrL2NyeXB0b2Rpc2suYyIgaXMgbm90IGluY2x1ZGVkIGluICJncnViLWNvcmUva2Vybi9lZmkv
c2IuYyIgaW4gInNoaW1fbG9ja192ZXJpZmllcl9pbml0IiAuIGJlY2F1c2Ugb2YgdGhhdCBncnVi
IHdpbGwgZGVueSBsb2FkaW5nIGtleWZpbGUgYW5kIHNheXMgImVycm9yOiBwcm9oaWJpdGVkIGJ5
IHNlY3VyZSBib290IHBvbGljeSIgLiBTbyBpbiBvcmRlciB0byBmaXggdGhhdCwgd2Ugc2hvdWxk
IHNpbXBseSBhZGQgdHdvIGxpbmVzIG9mIGJlbG93IGluIHN3aXRjaCBjYXNlIHN0YXRlbWVudCBv
ZiB0aGUgaW1hZ2UgYXR0YWNobWVudDoKPiA+ID4KPiA+ID4gMSAgY2FzZSBHUlVCX0ZJTEVfVFlQ
RV9DUllQVE9ESVNLX0VOQ1JZUFRJT05fS0VZOgo+ID4gPiAyICBjYXNlIEdSVUJfRklMRV9UWVBF
X0NSWVBUT0RJU0tfREVUQUNIRURfSEVBREVSOgo+ID4gPgo+ID4gPiBJJ3ZlIGRvbmUgYW5kIGJ1
aWx0IGl0IHdpdGggdGhpcyBtb2RpZmljYXRpb24gYW5kIGl0IHdhcyBPSy4KPiA+ID4KPiA+ID4g
VGhhbmtzLgo+IAo+IERhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0
dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
