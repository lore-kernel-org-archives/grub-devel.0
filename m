Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DEE82C4345F
	for <grub-devel@archiver.kernel.org>; Sat, 27 Apr 2024 19:27:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s0nhB-00066s-6m; Sat, 27 Apr 2024 15:26:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1s0nh9-00066d-Vw
 for grub-devel@gnu.org; Sat, 27 Apr 2024 15:26:48 -0400
Received: from mail-lj1-x233.google.com ([2a00:1450:4864:20::233])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1s0nh7-0008Ft-FB
 for grub-devel@gnu.org; Sat, 27 Apr 2024 15:26:47 -0400
Received: by mail-lj1-x233.google.com with SMTP id
 38308e7fff4ca-2dae975d0dcso45098131fa.1
 for <grub-devel@gnu.org>; Sat, 27 Apr 2024 12:26:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1714246001; x=1714850801; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=DC0CtJ9bHGBNSISZKA+M6Ufscg7fqcF9Fktlrfos6rw=;
 b=nnf+IpYZYcszVv8mLDdT3NJr/Wx/O0blTQ8L33tgXK8vUru+5TWUHryDVD5fj9UAFU
 rRn3h3ekw1iAjXZAu2TolPVzNHqdzdIKzz3DVVinGeaa16vZxjzXq/VMu8R5BOErGZ0X
 q3qP1jjJizR+brnM3umluDyI+CrBTErLWRoxplv9lQw0eBoHoOj6JcGGp964PiSPbhFC
 OO5HMlVhwAiKBHKQOutgH5Z01AErFxOMgrWpxiCbJhEnSWvRMAF+aFUCoikwbCYNGKf/
 zVdIjxvMB0sGfuiQMxJalh1tWahm/iNBwaD3FjPGYxgXSfa4f7YFHoy+9PLhtG+YzP7B
 PeQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1714246001; x=1714850801;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=DC0CtJ9bHGBNSISZKA+M6Ufscg7fqcF9Fktlrfos6rw=;
 b=UAyDrz0iylNPJHxDmZXs4ymYvgvAZFU+tx/ZkF+GtlIdFD9neBCFBlZTCTAJhAAUwt
 vrCXGkNWoJprsuAAFYPQPCgtUnb4pslKlWLHMsvrN4NbBal3ZdLnJDjS+i41lOgNyWET
 k3XxaJKQdfHyi4t8QmkKXUpqzJjAGkrnmg2iZRqoE8epA/u72DLHIYu1j4Z93qTpEHPD
 1ugeMQ7hSJo78L4EC/1BYpqmrJbbsxxAqnZHamRpdlt2A63NgAyLKM25/Mk7lNFYB22T
 Y0Vd58KhRX81MDs5BbC5B0dazvjN87p7fJHkf+CbqnaRxs5QDJA94NArn9wkbwgavMJ0
 v4Ew==
X-Gm-Message-State: AOJu0YxG1vtVyvGGqxIXhOz+8P4ok+4EPWDgwbRpwaPFZQsHeHJt3nGq
 jQ7od4/D9b9Of/8G1oGWFEtnd91BDXByFA3Hls70TOgtABltZ/0AnRDMTbcCWjmLkucnvYdTeL+
 sLxat1E2H/VkQ5tLCYrON4GSYSmA=
X-Google-Smtp-Source: AGHT+IHNuMV68n84bsUF8je9Cu8NEYDY9A5AtJJaolamj6U+N7gW4uWyr/ikPH0MORVBqwbZOaN7R02Ma5Jm3RtFDPQ=
X-Received: by 2002:a05:651c:1058:b0:2de:883d:1aeb with SMTP id
 x24-20020a05651c105800b002de883d1aebmr972075ljm.5.1714246001220; Sat, 27 Apr
 2024 12:26:41 -0700 (PDT)
MIME-Version: 1.0
References: <CAOCpoWfu3biJrC4uk_geGmskepuO4vP4VFGjnu=nvaEFmRqWrA@mail.gmail.com>
 <20240208165700.m4jpgih6wyrnjdae@tomti.i.net-space.pl>
 <CAOCpoWdDozmaN5dzOrj+4-6-O-R0m5299cOUupg3jmnH7Lr56w@mail.gmail.com>
 <20240208200555.cjzwq2fgg4xkkaws@tomti.i.net-space.pl>
 <CAOCpoWcFVojqQ3ju4uEh8VOW7E64MsxXQmh8NzAtNN1wWmO93A@mail.gmail.com>
 <20240426181016.2d96ff4b@crass-HP-ZBook-15-G2>
 <20240426181319.0a89d0f9@crass-HP-ZBook-15-G2>
 <CAOCpoWfN2AeMV8MuyJUEsKwa_MC6HSNO3dztCxh_fS0i-D1Aag@mail.gmail.com>
 <20240427042500.2141a4be@crass-HP-ZBook-15-G2>
In-Reply-To: <20240427042500.2141a4be@crass-HP-ZBook-15-G2>
From: Patrick Plenefisch <simonpatp@gmail.com>
Date: Sat, 27 Apr 2024 15:26:30 -0400
Message-ID: <CAOCpoWe9j7p6D5w316SMHFKU73uD42WwstEyH0av+xp-nh3G4A@mail.gmail.com>
Subject: Re: [PATCH] LVM Cachevol and Integrity volumes break entire LVM VG
To: development@efficientek.com
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::233;
 envelope-from=simonpatp@gmail.com; helo=mail-lj1-x233.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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

T24gU2F0LCBBcHIgMjcsIDIwMjQgYXQgNToyNeKAr0FNIEdsZW5uIFdhc2hidXJuCjxkZXZlbG9w
bWVudEBlZmZpY2llbnRlay5jb20+IHdyb3RlOgo+Cj4gT24gRnJpLCAyNiBBcHIgMjAyNCAyMTow
MjowMyAtMDQwMAo+IFBhdHJpY2sgUGxlbmVmaXNjaCA8c2ltb25wYXRwQGdtYWlsLmNvbT4gd3Jv
dGU6Cj4KPiA+IEFoIHRoYW5rcywgSSBzZW50IHRoZW0gaW4gdHdvIHNlcGFyYXRlIGVtYWlscyB3
aXRoIGdpdCBmb3JtYXQtcGF0Y2gsCj4gPiBob3BlZnVsbHkgY29ycmVjdGx5Pwo+Cj4gSSdtIGNv
bmZ1c2VkIGdpdCBmb3JtYXQtcGF0Y2ggZG9lcyBub3Qgc2VuZCBhbnl0aGluZywgdGhhdCB3b3Vs
ZCBiZSBnaXQKPiBzZW5kLWVtYWlsLiBJIGRvbid0IHNlZSBhbnkgcmVjZW50IHBhdGNoZXMgZnJv
bSB5b3Ugb24gdGhlIGxpc3QsIHNvIEkKPiBkb24ndCB0aGluayB0aGV5IHdlcmUgc2VudC4gQWxz
bywgZm9yIG11bHRpcGxlIHBhdGNoZXMgcGxlYXNlIHVzZSBhCj4gY292ZXItbGV0dGVyICgtLWNv
dmVyLWxldHRlcikgYW5kIHRocmVhZGluZyAoLS10aHJlYWQpLiBBbHNvIG1ha2Ugc3VyZQo+IHRv
IHVzZSBhbiBhcHByb3ByaWF0ZSB2ZXJzaW9uICgtdjIgaW4gdGhpcyBjYXNlKS4gQW5kIENDIERh
bmllbC4KCk5vLCBJIHNhdyBJIGhhZCB0byBjb25maWd1cmUgc210cCBzZXR0aW5ncyBzbyBqdXN0
IHBhc3RlZCB0aGVtIGludG8gbXkKZW1haWwgY2xpZW50IG1hbnVhbGx5LgoKSSB3YXMgY29uY2Vy
bmVkIHRoYXQgdGhleSBkaWRuJ3QgZ28gdGhyb3VnaCwgYnV0IHRoZXkgYXJlIG9uIHRoZSBhcmNo
aXZlOgpodHRwczovL2xpc3RzLmdudS5vcmcvYXJjaGl2ZS9odG1sL2dydWItZGV2ZWwvMjAyNC0w
NC9tc2cwMDE4My5odG1sCmFuZApodHRwczovL2xpc3RzLmdudS5vcmcvYXJjaGl2ZS9odG1sL2dy
dWItZGV2ZWwvMjAyNC0wNC9tc2cwMDE4NC5odG1sCgpUaGFua3MgZm9yIGFsbCB5b3VyIGhlbHAh
ClBhdHJpY2sKCj4KPiBHbGVubgo+Cj4gPgo+ID4gUGF0cmljawo+ID4KPiA+IE9uIEZyaSwgQXBy
IDI2LCAyMDI0IGF0IDc6MTPigK9QTSBHbGVubiBXYXNoYnVybgo+ID4gPGRldmVsb3BtZW50QGVm
ZmljaWVudGVrLmNvbT4gd3JvdGU6Cj4gPiA+Cj4gPiA+IE9uIEZyaSwgMjYgQXByIDIwMjQgMTg6
MTA6MTYgLTA1MDAKPiA+ID4gR2xlbm4gV2FzaGJ1cm4gPGRldmVsb3BtZW50QGVmZmljaWVudGVr
LmNvbT4gd3JvdGU6Cj4gPiA+Cj4gPiA+ID4gT24gU3VuLCAxOCBGZWIgMjAyNCAyMTowMDoxOSAt
MDUwMAo+ID4gPiA+IFBhdHJpY2sgUGxlbmVmaXNjaCA8c2ltb25wYXRwQGdtYWlsLmNvbT4gd3Jv
dGU6Cj4gPiA+ID4KPiA+ID4gPiA+IFRoYW5rZnVsbHksIG5vIGZ1cnRoZXIgY2hhbmdlcyB3ZXJl
IGFjdHVhbGx5IG5lY2Vzc2FyeSwgc28gaGVyZSBpcyBteQo+ID4gPiA+ID4gYXR0ZW1wdCB0byBj
b252ZXJ0IGl0IHRvIHR3byBwYXRjaGVzCj4gPiA+ID4gPgo+ID4gPiA+ID4gSSBhdHRhY2hlZCB0
aGUgZGlmZnMsIGJ1dCBhbHNvIGNvbW1pdHRlZCB0aGVtIHRvCj4gPiA+ID4gPiBodHRwczovL2dp
dGh1Yi5jb20vYnl0ZWl0MTAxL2dydWIyL3RyZWUvZ3J1Yi1sdm1pbnRlZ3JpdHkKPiA+ID4gPgo+
ID4gPiA+IEkgc2F3IHlvdXIgcmVjZW50IGVtYWlsIGFib3V0IHdvbmRlcmluZyB3aGF0IHRoZSBl
eHBlY3RlZCB0aW1lIGZyYW1lCj4gPiA+ID4gc2hvdWxkIGJlIGZvciBzdWJtaXR0ZWQgcGF0Y2hl
cy4gSSB0aGluayB0aGVyZSBoYXMgYmVlbiBubyBmb2xsb3cgdXAgb24KPiA+ID4gPiB0aGlzIGlu
IHBhcnQgYmVjYXVzZSBleHRlcm5hbCBicmFuY2hlcyBhbmQgcmVwb3MgYXJlIGdlbmVyYWxseSBu
b3QKPiA+ID4gPiBsb29rZWQgYXQuIFlvdSBzaG91bGQgc3VibWl0IHRoZSBuZXcgcGF0Y2hlcyBh
cyBhICJ2MiIgYW5kIHlvdSdsbAo+ID4gPiA+IGxpa2VseSBoYXZlIG1vcmUgb2YgYSBjaGFuY2Ug
b2YgaXQgZ2V0dGluZyBsb29rZWQgYXQuIEFsbCBkZXZlbG9wbWVudAo+ID4gPiA+IGhhcHBlbnMg
b24gbGlzdC4gQW5vdGhlciBwcm9ibGVtIGlzIGEgZGVhcnRoIG9mIHJldmlld2Vycy4gVGhlIGRp
c3Rybwo+ID4gPiA+IGd1eXMgcmV2aWV3IHRoZWlyIG93biBzdHVmZiBhbmQgZWFjaCBvdGhlcnMs
IGJ1dCBhcyBhIHJ1bGUgbm90IG11Y2gKPiA+ID4gPiBlbHNlLiBEYW5pZWwgcmV2aWV3cyBldmVy
eXRoaW5nIHRoYXQgdWx0aW1hdGVseSBnZXRzIGFjY2VwdGVkIGFuZCBhCj4gPiA+ID4gZ29vZCBk
ZWFsIHRoYXQgZG9lc24ndCwgYW5kIHNvIGlzIHN0cmV0Y2hlZCB0aGluLiBJZiB5b3UgbWFrZSBo
aXMgbGlmZQo+ID4gPiA+IGVhc2llciAoZWcuIGJ5IHN1Ym1pdHRpbmcgcGF0Y2hlcyBpbmxpbmUg
dG8gdGhlIGxpc3QpLCB5b3UnbGwgaGF2ZSBhCj4gPiA+ID4gYmV0dGVyIGNoYW5jZSBvZiB0aGlu
Z3MgbW92aW5nIG1vcmUgcXVpY2tseSBvciBhdCBhbGwuCj4gPiA+Cj4gPiA+IEFuZCBJIGp1c3Qg
bm90aWNlZCB0aGF0IHlvdSBkaWQgc2VuZCB0aGUgcGF0Y2hlcyBhcyBhdHRhY2htZW50cy4gWW91
Cj4gPiA+IHNob3VsZCBzZW5kIHBhdGNoZXMgd2l0aCBnaXQtZm9ybWF0LXBhdGNoIGFuZCBnaXQt
c2VuZCB3aXRoIGEKPiA+ID4gY292ZXIgbGV0dGVyIGZvciBtdWx0aS1wYXRjaCBzZXJpZXMuIEFs
c28sIGlmIHlvdSBoYXZlbid0IGhlYXJkCj4gPiA+IGFueXRoaW5nIGluIGEgbW9udGgsIHlvdSBj
YW4gcGluZyBEYW5pZWwgb24gdGhlIHRocmVhZCB0byBzZWUgd2hhdCB0aGUKPiA+ID4gc3RhdHVz
IGlzLgo+ID4gPgo+ID4gPiA+Cj4gPiA+ID4gVGhlIHNpdHVhdGlvbiBpcyB1bmZvcnR1bmF0ZSwg
aW4gdGhhdCwgYXMgSSBzZWUgaXQsIEdSVUIgaXMgc3RpbGwgaW4KPiA+ID4gPiB0aGUgc3RvbmUg
YWdlIHdoZW4gaXQgY29tZXMgdG8gdGhlIGRldmVsb3BtZW50IHByb2Nlc3MuIFVzaW5nIGFuIHB1
bGwKPiA+ID4gPiByZXF1ZXN0IC8gcGF0Y2ggdHJhY2tlciB3b3VsZCBiZSBncmVhdCBhbmQgdXNl
ZnVsLCBidXQgdGhlcmUncyBub3QKPiA+ID4gPiBtdWNoIHdpbGwgYXQgdGhlIHRvcCB0byBtb3Zl
IGF3YXkgZnJvbSB0aGUgbGlzdCBhcyB0aGUgc29sZSBtZXRob2Qgb2YKPiA+ID4gPiBjaGFuZ2Ug
c3VibWlzc2lvbi4KPiA+ID4gPgo+ID4gPiA+IEdsZW5uCj4gPiA+ID4KPiA+ID4gPiA+Cj4gPiA+
ID4gPgo+ID4gPiA+ID4gUGF0cmljawo+ID4gPiA+ID4KPiA+ID4gPiA+IE9uIFRodSwgRmViIDgs
IDIwMjQgYXQgMzowNuKAr1BNIERhbmllbCBLaXBlciA8ZGtpcGVyQG5ldC1zcGFjZS5wbD4gd3Jv
dGU6Cj4gPiA+ID4gPiA+Cj4gPiA+ID4gPiA+IE9uIFRodSwgRmViIDA4LCAyMDI0IGF0IDAyOjUy
OjM3UE0gLTA1MDAsIFBhdHJpY2sgUGxlbmVmaXNjaCB3cm90ZToKPiA+ID4gPiA+ID4gPiBIbW0s
IHdoYXQgd291bGQgdGhlIGxvZ2ljYWwgcGFydHMgYmU/IFRoZSBzb2x1dGlvbiBmb3IgYm90aCBj
YWNoZXZvbCBhbmQKPiA+ID4gPiA+ID4gPiBpbnRlZ3JpdHkgaXMgdGhlIHNhbWUuCj4gPiA+ID4g
PiA+Cj4gPiA+ID4gPiA+IEl0IHNlZW1zIHRvIG1lIGF0IGxlYXN0IGNvZGUgcmVmYWN0b3Jpbmcg
d2hpY2ggeW91IGFyZSBkb2luZyBjb3VsZCBiZQo+ID4gPiA+ID4gPiB0YWtlbiBvdXQgdG8gYSBz
ZXBhcmF0ZSBwYXRjaC4gTWF5YmUgc29tZXRoaW5nIGVsc2UuLi4gQW55d2F5LCBpbiBnZW5lcmFs
Cj4gPiA+ID4gPiA+IHNtYWxsZXIgcGF0Y2hlcyBlYXNlIHJldmlld2luZy4uLgo+ID4gPiA+ID4g
Pgo+ID4gPiA+ID4gPiA+IEkgZG8ga25vdyBhbm90aGVyIHBhcnQgbmVlZHMgdG8gYmUgYWRkZWQg
YXMgSSBzdGlsbCBuZWVkIHRvIGludmVzdGlnYXRlIHNvbWUKPiA+ID4gPiA+ID4gPiB3YXJuaW5n
cywgYnV0IEknbGwgbGlrZWx5IG5lZWQgdG8gZG8gdGhhdCB0aGlzIHdlZWtlbmQgd2hlbiBJIGhh
dmUgc29tZSBtb3JlCj4gPiA+ID4gPiA+ID4gdGltZS4KPiA+ID4gPiA+ID4KPiA+ID4gPiA+ID4g
Q29vbCEgVGhhbmtzIQo+ID4gPiA+ID4gPgo+ID4gPiA+ID4gPiBEYW5pZWwKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
