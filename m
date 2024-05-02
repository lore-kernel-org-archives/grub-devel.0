Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 689D4C4345F
	for <grub-devel@archiver.kernel.org>; Thu,  2 May 2024 10:18:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s2TWA-0001ME-En; Thu, 02 May 2024 06:18:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julian.klode@canonical.com>)
 id 1s2TW7-0001Lv-J4
 for grub-devel@gnu.org; Thu, 02 May 2024 06:18:19 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julian.klode@canonical.com>)
 id 1s2TW3-0004Zp-Hv
 for grub-devel@gnu.org; Thu, 02 May 2024 06:18:17 -0400
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id AFAC6411E9
 for <grub-devel@gnu.org>; Thu,  2 May 2024 10:18:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1714645091;
 bh=9usT5tvfBbZcNREfs5fnsJSwubLA3mjoi31ZyJbwiTA=;
 h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
 Content-Type:In-Reply-To;
 b=f+B31YxccJzMem7QRYBtsIAiAo5kiScYuMnjzyZ+Lj1euAc8buCT05iEX/W1OzANG
 mX+psKN6O4m8AIeiU3wmz7RkfWeajKUfrpEH7QxknpTdqJoJlc1b4ahy8hWm2EDO+x
 S1j8Byt9E28LEaeuxcU5UY3TxXHJIMOsh4sIG6vg1PGfT/lUt9t+funFOcBecQ9wMB
 A5hoTNj7AEfXD2DAKHqb0w/x5ez3Y4Kr1YdfxeIPrk3T7KF0TK0tyBLtKhCeK5SLc7
 xJ280od/lfT4D2xR/J52IVdVHLLc26EwYvMXp4BTGz5RDMRl4VtgFQq/jLXSaE+Irk
 HA8WKwDcGr8jA==
Received: by mail-wr1-f69.google.com with SMTP id
 ffacd0b85a97d-349cafdc8f0so4516352f8f.1
 for <grub-devel@gnu.org>; Thu, 02 May 2024 03:18:11 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1714645091; x=1715249891;
 h=in-reply-to:content-disposition:mime-version:references
 :accept-language:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=9usT5tvfBbZcNREfs5fnsJSwubLA3mjoi31ZyJbwiTA=;
 b=DxiNsJgz0/siYRCe1wny/JYkBN0IefS94AiZfg2iwUt+f9efBEN8ve8wVNHn9f1V0+
 L3G+cxqpsG/kNYhqrsoObdQGh9oE9AzjvBNdg8bPJNFVBJy/U1LhZ+gm1JCZxC4hrKa2
 rferZHNdJnEIidbvKk3FLDCZwRevL1Jg2NQSweoTfPkwdCDHh/YQgpbh/DK9RDCHqB1j
 crNrf4iNsHB4OF2h9xQzP26Q3yCoP8KI5PIXY3lD5BZoBHe/evHpcU14Gpwsqlx3hg71
 Z98MDyr/Ay4yypjw+88AXPsRWZPOqQC5ixinZo/MHJbaU7kAtUt9d57eFHhIV0GZ87Ib
 b03g==
X-Gm-Message-State: AOJu0Yxvhv3iav9TcixwMqfGQq0+frj38Ql2UBrRiR2FsvBxqe2FkOor
 tLzGo6P4WDFxvKB5/w1uSea/nUVcOocq5QLKS+13TaD5Tp90Qq3ERZsoYIK8wMRgeTHkAdBj8ve
 jYpmAo9p6SjrCrfzSVMhbhlnBpmlP51LLYJLsGeH46PQ0HUeZFwxkAuX3ycfNMvgJILeoXAJg
X-Received: by 2002:adf:ee91:0:b0:34c:def3:2f82 with SMTP id
 b17-20020adfee91000000b0034cdef32f82mr4210082wro.27.1714645090912; 
 Thu, 02 May 2024 03:18:10 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IEdVQYPtfyXIBRmVoJVmEdAeYOSCMG5vwpeNkWZq9TkZ2/coeDyIS+J5keifdg8fVdQ8agfcw==
X-Received: by 2002:adf:ee91:0:b0:34c:def3:2f82 with SMTP id
 b17-20020adfee91000000b0034cdef32f82mr4210071wro.27.1714645090570; 
 Thu, 02 May 2024 03:18:10 -0700 (PDT)
Received: from jak-t14-g3 ([2a02:908:2812:7d20::5947])
 by smtp.gmail.com with ESMTPSA id
 f3-20020adfb603000000b0034dced2c5bdsm896256wre.80.2024.05.02.03.18.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 02 May 2024 03:18:10 -0700 (PDT)
Date: Thu, 2 May 2024 12:18:08 +0200
From: Julian Andres Klode <julian.klode@canonical.com>
To: Simon Rowe <simon.rowe@nutanix.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Support dropin files for Linux kernel parameters
Message-ID: <z4ra3dnpelxt6krtvafls7nd5syjvzncs6v375i2atcpjvtbae@egoq7h3ies47>
Accept-Language: de-DE, de, en-GB, en-US, en
References: <20240301154350.149056-1-simon.rowe@nutanix.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240301154350.149056-1-simon.rowe@nutanix.com>
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=julian.klode@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -52
X-Spam_score: -5.3
X-Spam_bar: -----
X-Spam_report: (-5.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.897,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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

T24gRnJpLCBNYXIgMDEsIDIwMjQgYXQgMDM6NDM6NTBQTSArMDAwMCwgU2ltb24gUm93ZSB3cm90
ZToKPiBLZXJuZWwgcGFyYW1ldGVycyBhY3R1YWxseSBjb3ZlciBhIHJhbmdlIG9mIHB1cnBvc2Vz
LCBpbmNsdWRpbmcKPiB1c2Vyc3BhY2UgbGlrZSBzeXN0ZW1kLiBUaGV5IGFsc28gbmVlZCBzZXR0
aW5nIGZvciBhIHZhcmlldHkgb2YKPiByZWFzb25zOgo+IAo+ICAgKiBhcyBkaXN0cm8gZGVmYXVs
dHMKPiAgICogdG8gcHJvdmlkZSBjb25maWd1cmF0aW9uIGZvciBhIHBhY2thZ2UKPiAgICogZm9y
IGFuIGFkbWluIHRvIHNldCBkZXNpcmVkIGJlaGF2aW91cgo+IAo+IEhhdmluZyB0aGVzZSBhbGwg
Y29tYmluZWQgaW4gYSBzaW5nbGUgbGluZSAobGlrZSBHUlVCX0NNRExJTkVfTElOVVgpCj4gaXMg
dW53aWVsZHksIGl0IGlzIGhhcmQgdG8gbWFrZSBjaGFuZ2VzIHdpdGhvdXQgaW1wYWN0aW5nIGFu
b3RoZXIKPiB1c2VjYXNlLgo+IAo+IEFkZCBvcHRpb25hbCBzdXBwb3J0IGZvciBkcm9waW4gZmls
ZXMgaW4gdGhlIGRpcmVjdG9yaWVzOgo+IAo+ICAgKiAvdXNyL2xpYi9rZXJuZWwuZC8KPiAgICog
L2V0Yy9rZXJuZWwuZC8KPiAKPiB3aGVyZSB0aGUgY29udGVudHMgb2YgZWFjaCBmaWxlIHdpdGgg
dGhlICcuY29uZicgc3VmZml4IGlzIGV2YWx1YXRlZAo+IChleGNsdWRpbmcgY29tbWVudHMpIGFu
ZCBhcHBlbmRlZCB0byBhbnkgb3RoZXIga2VybmVsIHBhcmFtZXRlcnMKPiBkZWZpbmVkIHZpYSBH
UlVCX0NNRExJTkVfTElOVVggZXRjLiBGaWxlcyBpbiAvZXRjL2tlcm5lbC5kLyBjb21wbGV0ZWx5
Cj4gcmVwbGFjZSB0aG9zZSBvZiB0aGUgc2FtZSBuYW1lIGluIC91c3IvbGliL2tlcm5lbC5kLy4g
VGhpcyBhbGxvd3MgYQo+IGRpc3RybyBvciBpbnN0YWxsZXIgdG8gc2V0IHBhcmFtZXRlcnMgYnV0
IHRoZW4gZm9yIGFuIGFkbWluIHRvCj4gb3ZlcnJpZGUgdGhlbS4KCkknbSAtMSBvbiB0aGlzIHBh
cnRpY3VsYXIgZGVzaWduIGNob2ljZSBnaXZlbiB0aGF0IGl0IGNvbmZsaWN0cyB3aXRoCmV4aXN0
aW5nIGNvbnNlbnN1cyBpbiB0aGUgd2lkZXIgTGludXggd29ybGQgYXJvdW5kIHN0b3JpbmcgdGhl
IGtlcm5lbApjb21tYW5kIGxpbmUgaW4KCi9ldGMva2VybmVsL2NtZGxpbmUsIC91c3IvbGliL2tl
cm5lbC9jbWRsaW5lLCAvcHJvYy9jbWRsaW5lCgoodGhlIGZpcnN0IG9mIHRoZXNlIGZpbGVzIGlz
IHRvIGJlIHVzZWQpCgpBbmQgaXQgaXMgbWlzYWxpZ25lZCB3aXRoIGFscmVhZHkgaGF2aW5nIGEg
L2V0Yy9rZXJuZWwgZGlyZWN0b3J5CmluIHRoZSBmaXJzdCBwbGFjZSwgYSAuZCBzaG91bGQgYmUg
ZXh0ZW5kaW5nIGEgZmlsZS4gSGVuY2UgdGhlCmV4cGVjdGF0aW9uIGhlcmUgaXMgdGhhdCBzdWNo
IGRyb3AtaW5zIHdvdWxkIGdvIGludG8gYSBjbWRsaW5lLmQKZGlyZWN0b3J5LgoKT2YgY291cnNl
LCB5b3UgZmlyc3QgYXJlIGdvaW5nIHRvIGhhdmUgdG8gaW1wbGVtZW50IHJlYWRpbmcKL2V0Yy9r
ZXJuZWwvY21kbGluZSBhbmQgY29vcmRpbmF0ZSB3aXRoIG90aGVyIHVzZXJzIGxpa2UKc3lzdGVt
ZCdzIGtlcm5lbC1pbnN0YWxsIChvciBjYW5vbmljYWwvbnVsbGJvb3QgYWxzbyB1c2VzIGl0KQp0
byBhZGQgc3VwcG9ydCBmb3IgY21kbGluZS5kIHRvIG91ciBrZXJuZWwgaW5zdGFsbGF0aW9uIHNj
cmlwdHMuCgpHZW5lcmFsbHkgc3BlYWtpbmcgd2l0aCBkcm9wLWlucyBoZXJlIEkgd291bGQgZXhw
ZWN0IHRoaXMgdG8Kd29yayBieSBtZXJnaW5nIHRoZSBkcm9waW5zIGZyb20gL2V0YyBhbmQgL3Vz
ciBhbmQgdGhlbiBkb2luZzoKCi0gL2V0Yy9rZXJuZWwvY21kbGluZSBpZiBhdmFpbGFibGUKLSAv
dXNyL2xpYi9rZXJuZWwvY21kbGluZSBpZiBhdmFpbGFibGUKLSBtZXJnZWQgZHJvcC1pbnMKLSAv
cHJvYy9jbWRsaW5lCgppLmUuIC91c3IvbGliL2tlcm5lbC9jbWRsaW5lLmQgd291bGQgYmUgY29t
cGxldGVseSByZXBsYWNlZApieSBjcmVhdGluZyBhbiAvZXRjL2tlcm5lbC9jbWRsaW5lLgoKLS0g
CmRlYmlhbiBkZXZlbG9wZXIgLSBkZWIubGkvamFrIHwgamFrLWxpbnV4Lm9yZyAtIGZyZWUgc29m
dHdhcmUgZGV2CnVidW50dSBjb3JlIGRldmVsb3BlciAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIGkgc3BlYWsgZGUsIGVuCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0
cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
