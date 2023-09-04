Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4EA73C83F33
	for <grub-devel@archiver.kernel.org>; Mon,  4 Sep 2023 19:31:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qdFI6-0000b1-5c; Mon, 04 Sep 2023 15:31:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qdFHh-0000Zn-Pi
 for grub-devel@gnu.org; Mon, 04 Sep 2023 15:30:56 -0400
Received: from mail-vs1-xe31.google.com ([2607:f8b0:4864:20::e31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qdFHe-0006Le-Rr
 for grub-devel@gnu.org; Mon, 04 Sep 2023 15:30:53 -0400
Received: by mail-vs1-xe31.google.com with SMTP id
 ada2fe7eead31-44d38d91885so696259137.1
 for <grub-devel@gnu.org>; Mon, 04 Sep 2023 12:30:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1693855850;
 x=1694460650; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=0b41vdzGfydoQjnT1Zyv9y5CxdbmvP0vIfFQhEhi32w=;
 b=Z7ETfzO/2Y91xx2cn5egNL6YiCuQIdFx2aK1vM6SDQHRTp0B9TTGoICv51o47r0esN
 73BkWZd5+tDBkP49MQ4nSFK8JnOkDTmblamOZ8JdvSTXDSNJ8Myps2P1uvVFTl3mFt1n
 JZ05WuAZS1LnpKRXa7QoTxNpy13sYYlcy5GjG7TOQSBeUdK1MO2hZDtyOImGY/j5+TVV
 Is+et3sor1EV5tDCIFurwHJijWYdG0EGjR54U0sPNMjEtgYq0onIPn+3HQye54wbtN5x
 cC/m7wCAl4hXpLDxK4g8q1Cq0hk0G2pwsiLudqMFW1vObJh6p86bm1D7cvA0eIjX09tT
 ZrwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1693855850; x=1694460650;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=0b41vdzGfydoQjnT1Zyv9y5CxdbmvP0vIfFQhEhi32w=;
 b=dTNwzGBKkBXWENtWSt997g9W/m/O5PpG0WHTcmuMUhMGj/mp3yQr8u7/YvzH86falH
 2WtVk1DPv1PN3+ooTALgCBzvPFXYnOSaAVzKyQLGBSuKXdCHJbLKy8UG1NgEqbUu/oEw
 PSn7n/foXazDPsFTM/CoCh6xoDuq6XzGxT/ZjtmORsnOWQOFGlRZb7Cst47cKxHlYMQ7
 mW7mX5lnpC+Mk/eFFBE1tS+Xy9JJGTc0LLT3BUQvAvwXabNnq4JkCQabSARhINP8bKcf
 45XiiRfYL6/ejUDSpaJZLMdF3w4MB4C9EdQZabqhsLeL02r+GL4sTYCYmHtIbe/VhrKR
 LMMA==
X-Gm-Message-State: AOJu0YzK0qgmP5iVDPlN6ZQ/tBAGuP7u8SCUpE2jXN1ZDwp7BhwpkRSA
 YmbS/roSpC791MYUiwpi+6b1xA==
X-Google-Smtp-Source: AGHT+IGdrtTRJCElx182kjyVEgxTlS4TuVccYxvlMyh1zvp7NSUo3yfWw19seP/B4kzueQVCwOj7Jg==
X-Received: by 2002:a05:6102:493:b0:44d:f177:279e with SMTP id
 n19-20020a056102049300b0044df177279emr9496781vsa.22.1693855849746; 
 Mon, 04 Sep 2023 12:30:49 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 t1-20020ab05501000000b0079b30fa21f4sm1759844uaa.32.2023.09.04.12.30.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 04 Sep 2023 12:30:49 -0700 (PDT)
Date: Mon, 4 Sep 2023 14:30:43 -0500
From: Glenn Washburn <development@efficientek.com>
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] efi: Change grub_efi_boolean_t from char to enum
Message-ID: <20230904143043.4594e727@crass-HP-ZBook-15-G2>
In-Reply-To: <CAEaD8JMAGe1U1DnNcBOnnDR+3FJ=xBd9=MSuoETw1sUnjxC8ew@mail.gmail.com>
References: <20230814213840.1943084-1-development@efficientek.com>
 <CAEaD8JMAGe1U1DnNcBOnnDR+3FJ=xBd9=MSuoETw1sUnjxC8ew@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::e31;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe31.google.com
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

T24gVGh1LCAzMSBBdWcgMjAyMyAyMDozNjo0MyArMDIwMAoiVmxhZGltaXIgJ3BoY29kZXInIFNl
cmJpbmVua28iIDxwaGNvZGVyQGdtYWlsLmNvbT4gd3JvdGU6Cgo+IEkgc2VlIGxpdHRsZSB2YWx1
ZSBpbiB1c2luZyBlbnVtIGhlcmUgYW5kIHRvbyBtdWNoIGNvbXBpbGVyIHZhcmlhbmNlIGFib3V0
Cj4gaG93IGl0J3MgaGFuZGxlZC4gCgpBcmUgeW91IHNwZWNpZmljYWxseSB0YWxraW5nIGFib3V0
IEdDQywgb3IgdGhlIGRpdmVyc2l0eSBvZiBjb21waWxlcnMKdGhhdCBHUlVCIG1pZ2h0IGJlIGNv
bXBpbGVkIHdpdGg/Cgo+IENvbXBpbGVyIGlzIHByZXR0eSBtdWNoIGFsbG93ZWQgdG8gY2hvb3Nl
IGFueSB0eXBlIGZvciBlbnVtLgoKSWYgeW91J3JlIHRhbGtpbmcgYWJvdXQgR0NDLCB0aGVuIHdp
dGggdGhlIHBhY2tlZCBhdHRyaWJ1dGUgdGhpcwpzdGF0ZW1lbnQgc2VlbXMgZmFsc2VbMV0uCgo+
IElmIHdlIGdvIHRoaXMgcm91dGUgYXQgYWxsIHdlIHNob3VsZCBhdCB2ZXJ5IGxlYXN0IGRvIGEg
Y29tcGlsZSB0aW1lCj4gYXNzZXJ0LgoKU291bmRzIGxpa2UgYSBnb29kIGlkZWEuCgo+IElkZWFs
bHkgSSB3b3VsZCBrZWVwIGl0IGFzLWlzLiBDIHVubGlrZSBDKysgZG9lcyBub3RoaW5nIHRvIGVu
Zm9yY2UKPiBlbnVtLiAKClllcywgdGhpcyBpcyB1bmZvcnR1bmF0ZS4gSSBtYWRlIHRoaXMgY2hh
bmdlIGJlY2F1c2UgSSB0aGluayBpdCBsb29rcwpuaWNlci4gSSB3YXMgdGhpbmtpbmcgdGhhdCB0
aGUgY29tcGlsZXIgbWlnaHQgZG8gb2J2aW91cyBjaGVja2luZyB0bwpmYWlsIGlmIHNheSBhIGxp
dGVyYWwgdmFsdWUgb3V0c2lkZSB0aGUgZW51bSByYW5nZSBpcyBwYXNzZWQgYXMgYQpmdW5jdGlv
biBhcmd1bWVudCB0aGF0IGlzIGFuIGVudW0gdHlwZS4gQnV0IHlvdSdyZSByaWdodCBpdCBkb2Vz
bid0IGRvCnRoYXQuIFVzaW5nIHRoZSBlbnVtIHR5cGUgdGhlbiBvYnNjdXJlcyB0aGUgZmFjdCB0
aGF0IHRoZSBib29sZWFuIHR5cGUKc2hvdWxkIGJlIDggYml0cyBhcyBzcGVjaWZpZWQgYnkgdGhl
IHNwZWMuIFNvIHR5cGVkZWYnaW5nIGFzIGEgY2hhciwKYXMgaXMgY3VycmVudGx5IGRvbmUsIHNl
ZW1zIHRvIGJlIGEgY2xlYXJlciBpbXBsZW1lbnRhdGlvbi4KCkkgd2FzIGFsc28gaG9waW5nIHRo
YXQgdGhpcyBjaGFuZ2Ugd291bGQgcHJvdmlkZSBhIGxpdHRsZSBtb3JlIGRldGFpbApmb3IgYmFj
a3RyYWNlcyBpbiBHREIsIGJ1dCBJJ3ZlIHlldCB0byBjaGVjayB0aGlzLgoKPiBGZWVsIGZyZWUg
dG8gcHV0IEdSVUJfRUZJX1RSVUUgYW5kIEZBTFNFIGludG8gdW5uYW1lZCBlbnVtCgpZZXMsIEkg
ZG8gbGlrZSB0aGlzIGluc3RlYWQgb2YgdGhlIG1hY3Jvcy4gTm93IEknbSBxdWVzdGlvbmluZyBp
ZiBpdHMKd29ydGggdGhlIGNoYW5nZSB0aG91Z2guCgpbMV0gaHR0cHM6Ly9nY2MuZ251Lm9yZy9v
bmxpbmVkb2NzL2djYy9Db21tb24tVHlwZS1BdHRyaWJ1dGVzLmh0bWwKCj4gTGUgbHVuLiAxNCBh
b8O7dCAyMDIzLCAyMzozOSwgR2xlbm4gV2FzaGJ1cm4gPGRldmVsb3BtZW50QGVmZmljaWVudGVr
LmNvbT4gYQo+IMOpY3JpdCA6Cj4gCj4gPiBUaGlzIGFsbG93cyB1c2luZyBHUlVCX0VGSV9UUlVF
IGFuZCBHUlVCX0VGSV9GQUxTRSB3aXRoIHByb3BlciB0eXBlIGFuZAo+ID4gdmFsdWUgY2hlY2tp
bmcuIFRoZSBVRUZJIDIuMTAgc3BlY2lmaWNhdGlvbiwgaW4gc2VjdGlvbiAyLjMuMSwgdGFibGUg
Mi4zLAo+ID4gc2F5cyB0aGUgc2l6ZSBvZiB0aGUgYm9vbGVhbiBpcyAxIGJ5dGUgYW5kIG1heSBv
bmx5IGNvbnRhaW4gdGhlIHZhbHVlcyAwIG9yCj4gPiAxLiBJbiBvcmRlciB0byBoYXZlIHRoZSBl
bnVtIGJlIDEtYnl0ZSBpbiBzaXplIGluc3RlYWQgb2YgdGhlIGRlZmF1bHQKPiA+IGludC1zaXpl
ZCwgYWRkIHRoZSBwYWNrZWQgYXR0cmlidXRlIHRvIHRoZSBlbnVtLgo+ID4KPiA+IFNpZ25lZC1v
ZmYtYnk6IEdsZW5uIFdhc2hidXJuIDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+Cj4gPiAt
LS0KPiA+ICBpbmNsdWRlL2dydWIvZWZpL2FwaS5oIHwgOCArKysrKysrLQo+ID4gIDEgZmlsZSBj
aGFuZ2VkLCA3IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKPiA+Cj4gPiBkaWZmIC0tZ2l0
IGEvaW5jbHVkZS9ncnViL2VmaS9hcGkuaCBiL2luY2x1ZGUvZ3J1Yi9lZmkvYXBpLmgKPiA+IGlu
ZGV4IDU5MzRkYjFjOTkyYi4uYmU3YzEyOGRmYjQyIDEwMDY0NAo+ID4gLS0tIGEvaW5jbHVkZS9n
cnViL2VmaS9hcGkuaAo+ID4gKysrIGIvaW5jbHVkZS9ncnViL2VmaS9hcGkuaAo+ID4gQEAgLTU1
Miw3ICs1NTIsMTMgQEAgZW51bSBncnViX2VmaV9yZXNldF90eXBlCj4gPiAgdHlwZWRlZiBlbnVt
IGdydWJfZWZpX3Jlc2V0X3R5cGUgZ3J1Yl9lZmlfcmVzZXRfdHlwZV90Owo+ID4KPiA+ICAvKiBU
eXBlcy4gICovCj4gPiAtdHlwZWRlZiBjaGFyIGdydWJfZWZpX2Jvb2xlYW5fdDsKPiA+ICtlbnVt
IEdSVUJfUEFDS0VEIGdydWJfZWZpX2Jvb2xlYW4KPiA+ICsgIHsKPiA+ICsgICAgR1JVQl9FRklf
RkFMU0UsCj4gPiArICAgIEdSVUJfRUZJX1RSVUUKPiA+ICsgIH07Cj4gPiArdHlwZWRlZiBlbnVt
IGdydWJfZWZpX2Jvb2xlYW4gZ3J1Yl9lZmlfYm9vbGVhbl90Owo+ID4gKwo+ID4gICNpZiBHUlVC
X0NQVV9TSVpFT0ZfVk9JRF9QID09IDgKPiA+ICB0eXBlZGVmIGdydWJfaW50NjRfdCBncnViX2Vm
aV9pbnRuX3Q7Cj4gPiAgdHlwZWRlZiBncnViX3VpbnQ2NF90IGdydWJfZWZpX3VpbnRuX3Q7Cj4g
PiAtLQo+ID4gMi4zNC4xCj4gPgo+ID4KPiA+IF9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCj4gPiBHcnViLWRldmVsIG1haWxpbmcgbGlzdAo+ID4gR3J1Yi1k
ZXZlbEBnbnUub3JnCj4gPiBodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCj4gPgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
