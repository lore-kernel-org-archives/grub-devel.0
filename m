Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6E00EC4345F
	for <grub-devel@archiver.kernel.org>; Sat, 27 Apr 2024 01:02:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s0WSN-0007zO-Fu; Fri, 26 Apr 2024 21:02:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1s0WSM-0007zE-2d
 for grub-devel@gnu.org; Fri, 26 Apr 2024 21:02:22 -0400
Received: from mail-lj1-x236.google.com ([2a00:1450:4864:20::236])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1s0WSG-0001pj-Q6
 for grub-devel@gnu.org; Fri, 26 Apr 2024 21:02:21 -0400
Received: by mail-lj1-x236.google.com with SMTP id
 38308e7fff4ca-2dd64d6fe94so29992341fa.0
 for <grub-devel@gnu.org>; Fri, 26 Apr 2024 18:02:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1714179735; x=1714784535; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=lBCqmFLzY92MbhpyA7Ktoe5er1blBmu6ANoXiMh7HdM=;
 b=PlNuh6bWLMNMEyNZy6VCsjnxHvl2271WS2tNCFJx88uCtxePvQK5zCyAAHFJV3x0OA
 SPS7F4hd8hmydPHsPRbKb/poJju3QkFYbVH7fTOmDjbtDzVxhtzuiNyBinEkJ+4eWTmJ
 Kwqgj2I2UZpSAeM+xNhlvXxMuw1/PTIicIp/OOMe1qMK7POIGKvc4i/GxeSZMTef2BPH
 ImpAdZViEwyh0iPBYigo5w7vHP0j3zmIwJmsSNmr9qiKkdgH8dty7e26fPhQL7I19DS3
 /JZDWZcx5E9A/g5awomJ9aKbqEJqy5rmv1761DlpcbzVJi1/XCuwtB3JCUcwQpm4mr6S
 YrtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1714179735; x=1714784535;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=lBCqmFLzY92MbhpyA7Ktoe5er1blBmu6ANoXiMh7HdM=;
 b=gU76V/CRG2kSa1pHQehu4cpBUE+cHJcKWm8YKsoM13qejW+M7yBsNLKuoEiklb2PWJ
 vM/cQIS75/6o2/q1WOFTj6kMcHlhz6jH+Kw57qwlRlV0iF/PfXMg3v4lM78tIXJrGLEO
 99SV+U82AbKKw6LY5edXVV637XRZ4JcXV+nXcX4l3oKSPB9QWUqwjTAz/TMmBKobY69X
 Sj2S/b1pK29TVC94LWZw/oISrKhQ/Sw0cOC+8nqkJHm5gXBfqd3fL8KZEW4vvm1BQQIu
 aRa/4whaokUaCgtDq2axK6ggH6kvuZF3lvHpG/PQF43ge2i/mqzH/nj9538XrzBq5Vsd
 yw0g==
X-Gm-Message-State: AOJu0YzDRlznrLEG7XiLvhhfq1x8lwP8b4H+ESIeUdawyhXcsG8G4bEL
 LhD4eODgenmnKluQLnO6WBUGQ7X0Zsmv7DbyC3+6MLFfIwZAxqjCuuV7boxNRLUAPWDTFgDnKQW
 BkycEHiG6rp0mStevozxhA4yo0vI=
X-Google-Smtp-Source: AGHT+IF3CrQqJuoL3and9P1SayCrZydLoa32jaJpJ7hb6bqyVlrUeiQnD+z+sDyimn0+op+cQ6yiraHcSxuiSMRXHw4=
X-Received: by 2002:a2e:2e08:0:b0:2dd:eec6:f36f with SMTP id
 u8-20020a2e2e08000000b002ddeec6f36fmr2480039lju.36.1714179734698; Fri, 26 Apr
 2024 18:02:14 -0700 (PDT)
MIME-Version: 1.0
References: <CAOCpoWfu3biJrC4uk_geGmskepuO4vP4VFGjnu=nvaEFmRqWrA@mail.gmail.com>
 <20240208165700.m4jpgih6wyrnjdae@tomti.i.net-space.pl>
 <CAOCpoWdDozmaN5dzOrj+4-6-O-R0m5299cOUupg3jmnH7Lr56w@mail.gmail.com>
 <20240208200555.cjzwq2fgg4xkkaws@tomti.i.net-space.pl>
 <CAOCpoWcFVojqQ3ju4uEh8VOW7E64MsxXQmh8NzAtNN1wWmO93A@mail.gmail.com>
 <20240426181016.2d96ff4b@crass-HP-ZBook-15-G2>
 <20240426181319.0a89d0f9@crass-HP-ZBook-15-G2>
In-Reply-To: <20240426181319.0a89d0f9@crass-HP-ZBook-15-G2>
From: Patrick Plenefisch <simonpatp@gmail.com>
Date: Fri, 26 Apr 2024 21:02:03 -0400
Message-ID: <CAOCpoWfN2AeMV8MuyJUEsKwa_MC6HSNO3dztCxh_fS0i-D1Aag@mail.gmail.com>
Subject: Re: [PATCH] LVM Cachevol and Integrity volumes break entire LVM VG
To: development@efficientek.com
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::236;
 envelope-from=simonpatp@gmail.com; helo=mail-lj1-x236.google.com
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, FREEMAIL_FROM=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

QWggdGhhbmtzLCBJIHNlbnQgdGhlbSBpbiB0d28gc2VwYXJhdGUgZW1haWxzIHdpdGggZ2l0IGZv
cm1hdC1wYXRjaCwKaG9wZWZ1bGx5IGNvcnJlY3RseT8KClBhdHJpY2sKCk9uIEZyaSwgQXByIDI2
LCAyMDI0IGF0IDc6MTPigK9QTSBHbGVubiBXYXNoYnVybgo8ZGV2ZWxvcG1lbnRAZWZmaWNpZW50
ZWsuY29tPiB3cm90ZToKPgo+IE9uIEZyaSwgMjYgQXByIDIwMjQgMTg6MTA6MTYgLTA1MDAKPiBH
bGVubiBXYXNoYnVybiA8ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPiB3cm90ZToKPgo+ID4g
T24gU3VuLCAxOCBGZWIgMjAyNCAyMTowMDoxOSAtMDUwMAo+ID4gUGF0cmljayBQbGVuZWZpc2No
IDxzaW1vbnBhdHBAZ21haWwuY29tPiB3cm90ZToKPiA+Cj4gPiA+IFRoYW5rZnVsbHksIG5vIGZ1
cnRoZXIgY2hhbmdlcyB3ZXJlIGFjdHVhbGx5IG5lY2Vzc2FyeSwgc28gaGVyZSBpcyBteQo+ID4g
PiBhdHRlbXB0IHRvIGNvbnZlcnQgaXQgdG8gdHdvIHBhdGNoZXMKPiA+ID4KPiA+ID4gSSBhdHRh
Y2hlZCB0aGUgZGlmZnMsIGJ1dCBhbHNvIGNvbW1pdHRlZCB0aGVtIHRvCj4gPiA+IGh0dHBzOi8v
Z2l0aHViLmNvbS9ieXRlaXQxMDEvZ3J1YjIvdHJlZS9ncnViLWx2bWludGVncml0eQo+ID4KPiA+
IEkgc2F3IHlvdXIgcmVjZW50IGVtYWlsIGFib3V0IHdvbmRlcmluZyB3aGF0IHRoZSBleHBlY3Rl
ZCB0aW1lIGZyYW1lCj4gPiBzaG91bGQgYmUgZm9yIHN1Ym1pdHRlZCBwYXRjaGVzLiBJIHRoaW5r
IHRoZXJlIGhhcyBiZWVuIG5vIGZvbGxvdyB1cCBvbgo+ID4gdGhpcyBpbiBwYXJ0IGJlY2F1c2Ug
ZXh0ZXJuYWwgYnJhbmNoZXMgYW5kIHJlcG9zIGFyZSBnZW5lcmFsbHkgbm90Cj4gPiBsb29rZWQg
YXQuIFlvdSBzaG91bGQgc3VibWl0IHRoZSBuZXcgcGF0Y2hlcyBhcyBhICJ2MiIgYW5kIHlvdSds
bAo+ID4gbGlrZWx5IGhhdmUgbW9yZSBvZiBhIGNoYW5jZSBvZiBpdCBnZXR0aW5nIGxvb2tlZCBh
dC4gQWxsIGRldmVsb3BtZW50Cj4gPiBoYXBwZW5zIG9uIGxpc3QuIEFub3RoZXIgcHJvYmxlbSBp
cyBhIGRlYXJ0aCBvZiByZXZpZXdlcnMuIFRoZSBkaXN0cm8KPiA+IGd1eXMgcmV2aWV3IHRoZWly
IG93biBzdHVmZiBhbmQgZWFjaCBvdGhlcnMsIGJ1dCBhcyBhIHJ1bGUgbm90IG11Y2gKPiA+IGVs
c2UuIERhbmllbCByZXZpZXdzIGV2ZXJ5dGhpbmcgdGhhdCB1bHRpbWF0ZWx5IGdldHMgYWNjZXB0
ZWQgYW5kIGEKPiA+IGdvb2QgZGVhbCB0aGF0IGRvZXNuJ3QsIGFuZCBzbyBpcyBzdHJldGNoZWQg
dGhpbi4gSWYgeW91IG1ha2UgaGlzIGxpZmUKPiA+IGVhc2llciAoZWcuIGJ5IHN1Ym1pdHRpbmcg
cGF0Y2hlcyBpbmxpbmUgdG8gdGhlIGxpc3QpLCB5b3UnbGwgaGF2ZSBhCj4gPiBiZXR0ZXIgY2hh
bmNlIG9mIHRoaW5ncyBtb3ZpbmcgbW9yZSBxdWlja2x5IG9yIGF0IGFsbC4KPgo+IEFuZCBJIGp1
c3Qgbm90aWNlZCB0aGF0IHlvdSBkaWQgc2VuZCB0aGUgcGF0Y2hlcyBhcyBhdHRhY2htZW50cy4g
WW91Cj4gc2hvdWxkIHNlbmQgcGF0Y2hlcyB3aXRoIGdpdC1mb3JtYXQtcGF0Y2ggYW5kIGdpdC1z
ZW5kIHdpdGggYQo+IGNvdmVyIGxldHRlciBmb3IgbXVsdGktcGF0Y2ggc2VyaWVzLiBBbHNvLCBp
ZiB5b3UgaGF2ZW4ndCBoZWFyZAo+IGFueXRoaW5nIGluIGEgbW9udGgsIHlvdSBjYW4gcGluZyBE
YW5pZWwgb24gdGhlIHRocmVhZCB0byBzZWUgd2hhdCB0aGUKPiBzdGF0dXMgaXMuCj4KPiA+Cj4g
PiBUaGUgc2l0dWF0aW9uIGlzIHVuZm9ydHVuYXRlLCBpbiB0aGF0LCBhcyBJIHNlZSBpdCwgR1JV
QiBpcyBzdGlsbCBpbgo+ID4gdGhlIHN0b25lIGFnZSB3aGVuIGl0IGNvbWVzIHRvIHRoZSBkZXZl
bG9wbWVudCBwcm9jZXNzLiBVc2luZyBhbiBwdWxsCj4gPiByZXF1ZXN0IC8gcGF0Y2ggdHJhY2tl
ciB3b3VsZCBiZSBncmVhdCBhbmQgdXNlZnVsLCBidXQgdGhlcmUncyBub3QKPiA+IG11Y2ggd2ls
bCBhdCB0aGUgdG9wIHRvIG1vdmUgYXdheSBmcm9tIHRoZSBsaXN0IGFzIHRoZSBzb2xlIG1ldGhv
ZCBvZgo+ID4gY2hhbmdlIHN1Ym1pc3Npb24uCj4gPgo+ID4gR2xlbm4KPiA+Cj4gPiA+Cj4gPiA+
Cj4gPiA+IFBhdHJpY2sKPiA+ID4KPiA+ID4gT24gVGh1LCBGZWIgOCwgMjAyNCBhdCAzOjA24oCv
UE0gRGFuaWVsIEtpcGVyIDxka2lwZXJAbmV0LXNwYWNlLnBsPiB3cm90ZToKPiA+ID4gPgo+ID4g
PiA+IE9uIFRodSwgRmViIDA4LCAyMDI0IGF0IDAyOjUyOjM3UE0gLTA1MDAsIFBhdHJpY2sgUGxl
bmVmaXNjaCB3cm90ZToKPiA+ID4gPiA+IEhtbSwgd2hhdCB3b3VsZCB0aGUgbG9naWNhbCBwYXJ0
cyBiZT8gVGhlIHNvbHV0aW9uIGZvciBib3RoIGNhY2hldm9sIGFuZAo+ID4gPiA+ID4gaW50ZWdy
aXR5IGlzIHRoZSBzYW1lLgo+ID4gPiA+Cj4gPiA+ID4gSXQgc2VlbXMgdG8gbWUgYXQgbGVhc3Qg
Y29kZSByZWZhY3RvcmluZyB3aGljaCB5b3UgYXJlIGRvaW5nIGNvdWxkIGJlCj4gPiA+ID4gdGFr
ZW4gb3V0IHRvIGEgc2VwYXJhdGUgcGF0Y2guIE1heWJlIHNvbWV0aGluZyBlbHNlLi4uIEFueXdh
eSwgaW4gZ2VuZXJhbAo+ID4gPiA+IHNtYWxsZXIgcGF0Y2hlcyBlYXNlIHJldmlld2luZy4uLgo+
ID4gPiA+Cj4gPiA+ID4gPiBJIGRvIGtub3cgYW5vdGhlciBwYXJ0IG5lZWRzIHRvIGJlIGFkZGVk
IGFzIEkgc3RpbGwgbmVlZCB0byBpbnZlc3RpZ2F0ZSBzb21lCj4gPiA+ID4gPiB3YXJuaW5ncywg
YnV0IEknbGwgbGlrZWx5IG5lZWQgdG8gZG8gdGhhdCB0aGlzIHdlZWtlbmQgd2hlbiBJIGhhdmUg
c29tZSBtb3JlCj4gPiA+ID4gPiB0aW1lLgo+ID4gPiA+Cj4gPiA+ID4gQ29vbCEgVGhhbmtzIQo+
ID4gPiA+Cj4gPiA+ID4gRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
