Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0F4CAC87FCE
	for <grub-devel@archiver.kernel.org>; Fri, 25 Jul 2025 14:32:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ufJSb-0007WD-TS; Fri, 25 Jul 2025 10:31:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <arraybolt3@gmail.com>)
 id 1ufJSY-0007VT-Q0
 for grub-devel@gnu.org; Fri, 25 Jul 2025 10:31:42 -0400
Received: from mail-qt1-x836.google.com ([2607:f8b0:4864:20::836])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <arraybolt3@gmail.com>)
 id 1ufJSX-0000ZB-1Y
 for grub-devel@gnu.org; Fri, 25 Jul 2025 10:31:42 -0400
Received: by mail-qt1-x836.google.com with SMTP id
 d75a77b69052e-4ab04c419afso1710111cf.2
 for <grub-devel@gnu.org>; Fri, 25 Jul 2025 07:31:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1753453899; x=1754058699; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=HE7siJbAOOAXo+PX1EzfiL2V53AGPf15SmwTg/X0HA8=;
 b=RwPZ5d7YMtgwzqKx0k5osfwn5IbjRRM/bX3OMSn0Ko4XCWklgUo5U/+gUsMOfkgdSK
 auGCrRdjYV23+6li01dXHrhHuDWnTsqFyqo5nIvvAoEpy98xAiOZUFqwrsIro2/K12cF
 +AgFQkTzfWgeXSugD3L/Fgm9w6ZsCD+hfZOssJSogK1IHeJ5/oKPlvwZmiMI1Js2FSZk
 TBN4ikeRxF4DP326hbxjmFZuuo1GGX+lfBP/lQfXY1aJi/3+xa2OdZkZv+1tAqgIgXa/
 MM8N/t0pf6Iv5OkgtUfeKBCVHuUVuBCmli0lm3I5PcIDXMs2MGw5ojrfc/8YYenyqUzf
 rv1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1753453899; x=1754058699;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=HE7siJbAOOAXo+PX1EzfiL2V53AGPf15SmwTg/X0HA8=;
 b=wyByU+FkcVixT5BJP3pQtnJ097sLtq0EXSV9TVh6u07vOq5xgTGvABR80ba9DY6FiW
 AL2TyXfKqh8qHz9X0pBKPB/yk6ClIVsx3i5ii64Yr0SMJtnp4Rm7ljjSxzApOA9LlH/S
 sWEWThjPY67AAVLpI9OOrb40k/vJR7zqHAqMoy/cZaQB03BrTcqP7Ku2C69C991JMJaT
 QRplGKRRqZpL0IhC+dpBMDm+xNux7Gl/8/qddidhMa/iTH2pRB2L+yshxzP/GNf/IYRm
 s9PvShJ7g3OokQo4GXPouJ05W+cE+aLHwCJvfidOnaw5t7hMGhJcyDpBbCYYSviyMCd0
 ccYQ==
X-Gm-Message-State: AOJu0YxP5vh/GIarY9WVGLO1Dx+v8vV2W4TrSZjGx/gW+IGZ1qgqHrK+
 5Fto++S2gYyYX9gYp8aEmu+IBe2A0Y15Ln6BnZqh7xhiZTxIrM0B70i6PhrTTfxlQs4ApERnEwp
 mQVAESIk89AMz3H4QQbsZFvUSArMjtrX/ibGM
X-Gm-Gg: ASbGncuuiIoRk80p3GRZTb5789tXOE/xC2yIWGPyjV0lRzPrFfjLlJwCbHv65i/YF8o
 X9NRepWB6mnUbvvXFe7aZVedmJ1BWIxRZvjZ5JSUTCmigFCEq1g33Bf/LvUs2xJ5F+bVyJlET3Q
 JF6bWQxPCLa/xa3waeUPIdVippEyc4/O2ATCBr3DhFzm1tx+HvCnUStX3s6Ab3E8w7VXQv50MMA
 dyH4F+43hC/nhi5L8PHoc8YI/jsDUIil8a2Fqn+lg==
X-Google-Smtp-Source: AGHT+IGiLe8AaswICL4EwAdqTocZl1bGYnGjW7f6OBTs3NRwmP++/dVIPqYBleFpYg7ESC9QKA9PdHHgxic/BsVgIlI=
X-Received: by 2002:a05:622a:5a11:b0:4ab:3cc6:a6a2 with SMTP id
 d75a77b69052e-4ae98472106mr3211501cf.9.1753453899126; Fri, 25 Jul 2025
 07:31:39 -0700 (PDT)
MIME-Version: 1.0
References: <20250721184225.0fdd5913@kf-m2g5>
 <20250725124330.dbefpj3v5vopddcc@tomti.i.net-space.pl>
In-Reply-To: <20250725124330.dbefpj3v5vopddcc@tomti.i.net-space.pl>
From: Aaron Rainbolt <arraybolt3@gmail.com>
Date: Fri, 25 Jul 2025 09:31:28 -0500
X-Gm-Features: Ac12FXywMCpCGi38wNdoTQlfui8HGn4VnPBoMX6KoMn1-x0AmTgqus749pt9_qo
Message-ID: <CAFfBHfZR6+vbB1MTQyc_JW58t=FwLsXr3CCVQ53AWCWpj7sqHw@mail.gmail.com>
Subject: Re: [RESEND PATCH v3 0/1] kern/xen: Add Xen command line parsing
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Received-SPF: pass client-ip=2607:f8b0:4864:20::836;
 envelope-from=arraybolt3@gmail.com; helo=mail-qt1-x836.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBKdWwgMjUsIDIwMjUgYXQgNzo0M+KAr0FNIERhbmllbCBLaXBlciA8ZGtpcGVyQG5l
dC1zcGFjZS5wbD4gd3JvdGU6Cj4KPiBIZXksCj4KPiBJIHdpbGwgcmV2aWV3IHRoaXMgcGF0Y2gg
c2V0IHdoZW4geW91IENDIFhlbi1kZXZlbCBNTC4gSSBoYXZlIGFza2VkCj4gYWJvdXQgdGhpcyBs
YXN0IHRpbWUuLi4KCkhpIERhbmllbCwgdGhlIFYzIHZlcnNpb24gb2YgdGhpcyBwYXRjaCAod2hp
Y2ggaXMgdGhlIHNhbWUgYXMgdGhpcwp2ZXJzaW9uLCBqdXN0IGJhc2VkIG9uIGEgbm93LW9sZGVy
IGNvbW1pdCkgd2FzIGFscmVhZHkgc2VudCB0byB0aGUKWGVuLWRldmVsIE1MLCBhcyBjYW4gYmUg
c2VlbiBhdCBbMV0sIFsyXS4gSSBkaWQgZm9yZ2V0IHRvIHJlc2VuZCB0aGUKcGF0Y2ggdG8gdGhl
IFhlbi1kZXZlbCBNTCB3aGVuIEkgcmVzZW50IGl0IHRvIEdydWItZGV2ZWwsIGJ1dCBpdCBoYXMK
YWxyZWFkeSBoYWQgd2VsbCBvdmVyIGEgbW9udGggdG8gYmUgcmV2aWV3ZWQgYnkgdGhlIFhlbiB0
ZWFtIHdpdGggbm8KcmVzcG9uc2UuIElmIHlvdSB3aXNoIGZvciBtZSB0byByZXNlbmQgaXQgYWdh
aW4sIEkgd2lsbCBkbyBzbyAoYnV0IG5vdApjb3B5IHRoZSBHcnViLWRldmVsIE1MIG9uIGl0IHNv
IGFzIHRvIGF2b2lkIGV4Y2Vzc2l2ZSBub2lzZSkuCgpbMV0gaHR0cHM6Ly9saXN0cy54ZW5wcm9q
ZWN0Lm9yZy9hcmNoaXZlcy9odG1sL3hlbi1kZXZlbC8yMDI1LTA2L21zZzAwMjk4Lmh0bWwKWzJd
IGh0dHBzOi8vbGlzdHMueGVucHJvamVjdC5vcmcvYXJjaGl2ZXMvaHRtbC94ZW4tZGV2ZWwvMjAy
NS0wNi9tc2cwMDI5OS5odG1sCgotLQpBYXJvbgoKPiBEYW5pZWwKPgo+IE9uIE1vbiwgSnVsIDIx
LCAyMDI1IGF0IDA2OjQyOjI1UE0gLTA1MDAsIEFhcm9uIFJhaW5ib2x0IHdyb3RlOgo+ID4gVGhl
IHB1cnBvc2Ugb2YgdGhpcyBwYXRjaCBpcyB0byBhbGxvdyB0aGUgWGVuIGh5cGVydmlzb3IgdG8g
cGFzcyBleHRyYQo+ID4gZGF0YSB0byBHUlVCIGluIHRoZSBmb3JtIG9mIGEga2VybmVsIGNvbW1h
bmQgbGluZSwgYWxsb3dpbmcgdGhlIGhvc3QgdG8KPiA+IGN1c3RvbWl6ZSB0aGUgYm9vdCBwcm9j
ZXNzIG9mIHRoZSBndWVzdC4gVGhlIGNvbW1hbmQgbGluZSBmcm9tIFhlbiBpcwo+ID4gcGFyc2Vk
LCBhbmQgYW55IHZhcmlhYmxlcyB3aXRoaW4gdGhhdCBzdGFydCB3aXRoIHRoZSBzdHJpbmcKPiA+
IGB4ZW5fZ3J1Yl9lbnZfYCBhcmUgZXhwb3NlZCBhcyBlbnZpcm9ubWVudCB2YXJpYWJsZXMuIFRo
ZSBncnViLmNmZwo+ID4gc2NyaXB0IGNhbiB0aGVuIHVzZSB0aG9zZSBlbnZpcm9ubWVudCB2YXJp
YWJsZXMgYXMgaXQgc2VlcyBmaXQuCj4gPgo+ID4gVGhlIG1haW4gcmVhc29uIGZvciBkb2luZyB0
aGlzIGlzIHRvIGFsbG93IGltcGxlbWVudGluZyBib290IG1vZGVzIGluCj4gPiBRdWJlcyBPUyB3
aGlsZSBhbHNvIHVzaW5nIGluLVZNIGtlcm5lbHMuIEZvciBtb3JlIGNvbnRleHQgb24gUXViZXMg
Ym9vdAo+ID4gbW9kZXMsIHNlZSBbMV0uIEluIG9yZGVyIGZvciB0aGlzIHRvIHdvcmsgd2l0aCBp
bi1WTSBrZXJuZWxzLCBpdCBpcwo+ID4gbmVjZXNzYXJ5IGZvciBkb20wIHRvIHBhc3Mga2VybmVs
IHBhcmFtZXRlcnMgdG8gdGhlIGd1ZXN0IHdpdGhvdXQKPiA+IG1vZGlmeWluZyB0aGUgZ3Vlc3Qn
cyBncnViLmNmZyBtYW51YWxseS4gVGhpcyBwYXRjaCBhbGxvd3MgdGhpcyB0byBiZQo+ID4gZG9u
ZSwgYnkgYWxsb3dpbmcgZG9tMCB0byBwYXNzIGtlcm5lbCBwYXJhbWV0ZXJzIHRvIEdSVUIsIHdo
aWNoIHRoZW4KPiA+IHByb3ZpZGVzIHRoZW0gdG8gZ3J1Yi5jZmcgYXMgYW4gZW52aXJvbm1lbnQg
dmFyaWFibGUuIFRoZSBncnViLmNmZwo+ID4gc2NyaXB0IHdpdGhpbiB0aGUgVk0gY2FuIHRoZW4g
YXBwZW5kIHRob3NlIHZhcmlhYmxlcyB0byB0aGUga2VybmVsCj4gPiBjb21tYW5kIGxpbmUuCj4g
Pgo+ID4gVGhlIHBhdGNoJ3MgY29kZSBpcyB1bmNoYW5nZWQgZnJvbSB0aGUgbGFzdCB0aW1lIEkg
c2VudCBpdCBbMl0sIEkndmUKPiA+IHNpbXBseSByZWJhc2VkIGl0IG9uIHRvcCBvZiB0aGUgbGF0
ZXN0IGNvbW1pdCBhdCB0aGUgdGltZSBvZiB0aGlzCj4gPiB3cml0aW5nICgwZTM2Nzc5KS4gSSBo
YXZlIG5vdCBydW4gaXQgdGhyb3VnaCB0aGUgZnVsbCB0ZXN0IHN1aXRlIHVzZWQKPiA+IHByZXZp
b3VzbHksIGJ1dCBJIGhhdmUgZW5zdXJlZCB0aGF0IGJvdGggUFYgYW5kIFBWSCBib290bG9hZGVy
cyBidWlsZAo+ID4gc3VjY2Vzc2Z1bGx5IGFuZCBjYW4gYm9vdCBhbiBBcmNoIExpbnV4IHZpcnR1
YWwgbWFjaGluZSBvbiBhbiBBcmNoCj4gPiBMaW51eCBob3N0LgoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1
Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dy
dWItZGV2ZWwK
