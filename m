Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4CA1FC4345F
	for <grub-devel@archiver.kernel.org>; Sat, 27 Apr 2024 09:25:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s0eJA-0000dv-Ss; Sat, 27 Apr 2024 05:25:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1s0eJ9-0000dl-HG
 for grub-devel@gnu.org; Sat, 27 Apr 2024 05:25:23 -0400
Received: from mail-yw1-x1131.google.com ([2607:f8b0:4864:20::1131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1s0eIu-0003fH-R3
 for grub-devel@gnu.org; Sat, 27 Apr 2024 05:25:23 -0400
Received: by mail-yw1-x1131.google.com with SMTP id
 00721157ae682-61ab31d63edso24380357b3.1
 for <grub-devel@gnu.org>; Sat, 27 Apr 2024 02:25:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1714209906;
 x=1714814706; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=uKwQx7cFmCE50Og2/QvT7tUdVmYOvCmkX1qG5kWi7Fs=;
 b=Y0HwDSrXXFwPh3OPxvZChNrz2hyBKjDo5gUJr+2siEgqbWacSTc8T4wRLA2ZSfOcIa
 UpYtACTWIeLuu8xM1ikvtpe6cSSiIqs8NoJHw87KvyUQq1riMSPG0MA3lnZ8BZJClFAr
 3WBF9siaLG0YsXWtRXQpHhitupXUCABGqDBA/15qe3XT4sy80CirXW/Gh/GUz3ldFnJh
 pw3IESUDybxnVa4gtw0b6BVuY4yD4rjKwkelSuVICY5wTIObTv7KgXaH8T4zd0aVdkn0
 fP7LDqUthn1cFrjet2/VvcMD40IJ/pL8VlHjvnfuj2IJujwz8InspywGGESnDu3B3GmO
 JSDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1714209906; x=1714814706;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=uKwQx7cFmCE50Og2/QvT7tUdVmYOvCmkX1qG5kWi7Fs=;
 b=eJ/VtLJLhiNjpGQXkF83mN4QdbfXbqAgWFguVCs7iHbdlLQlfniffqX/3yTD0yeaLp
 OrwAEj9raeibh6wNIS7mJh2ZCQ1U2D3tKIzhSxxymCAGl/5GrZt1BAeJVhAiWQBO8zK7
 ZScstXMLmO0T3jACKzIXPMA71K+nejNFQgXMHlWmqm+tPTwG0xa63A4l3gjPrZmGn1b3
 Qk6AlLS3gPKoKBoGk87IanaAQIRwdxxGO7/lqiWcGZRmxY+NOhadhRk98/5KKJzwGsua
 RXL8muH7m9zRbFzLH+9Q7PLpnYtfhHyncTWK6N7hXADNPhBwmIRVy6ultaFB2el8a2UT
 xS0Q==
X-Gm-Message-State: AOJu0Yz+uciIGG/MB1wzF8RXIFT6nJH1Gx8x7HSAAHTrU4y/QBXfwOIJ
 kX0+7lGkHDyHW2nOZskIfmfGLptUGBQ47QYCJ8VN3Fd0NbENv7/wzD3YusCrXMCnuUW/845Qpko
 =
X-Google-Smtp-Source: AGHT+IHfPrvqgNYEAh8Ys37yhxY7DGrZAUWGLBTTPp8rQQSnivh53xB0fl6J/o9me97qHLgdbD/TvQ==
X-Received: by 2002:a05:690c:f8f:b0:61a:e323:46e9 with SMTP id
 df15-20020a05690c0f8f00b0061ae32346e9mr3550698ywb.25.1714209906666; 
 Sat, 27 Apr 2024 02:25:06 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 g125-20020a0ddd83000000b0061b06ae1d09sm4470112ywe.29.2024.04.27.02.25.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 27 Apr 2024 02:25:06 -0700 (PDT)
Date: Sat, 27 Apr 2024 04:25:00 -0500
From: Glenn Washburn <development@efficientek.com>
To: Patrick Plenefisch <simonpatp@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Daniel Kiper
 <dkiper@net-space.pl>
Subject: Re: [PATCH] LVM Cachevol and Integrity volumes break entire LVM VG
Message-ID: <20240427042500.2141a4be@crass-HP-ZBook-15-G2>
In-Reply-To: <CAOCpoWfN2AeMV8MuyJUEsKwa_MC6HSNO3dztCxh_fS0i-D1Aag@mail.gmail.com>
References: <CAOCpoWfu3biJrC4uk_geGmskepuO4vP4VFGjnu=nvaEFmRqWrA@mail.gmail.com>
 <20240208165700.m4jpgih6wyrnjdae@tomti.i.net-space.pl>
 <CAOCpoWdDozmaN5dzOrj+4-6-O-R0m5299cOUupg3jmnH7Lr56w@mail.gmail.com>
 <20240208200555.cjzwq2fgg4xkkaws@tomti.i.net-space.pl>
 <CAOCpoWcFVojqQ3ju4uEh8VOW7E64MsxXQmh8NzAtNN1wWmO93A@mail.gmail.com>
 <20240426181016.2d96ff4b@crass-HP-ZBook-15-G2>
 <20240426181319.0a89d0f9@crass-HP-ZBook-15-G2>
 <CAOCpoWfN2AeMV8MuyJUEsKwa_MC6HSNO3dztCxh_fS0i-D1Aag@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1131;
 envelope-from=development@efficientek.com; helo=mail-yw1-x1131.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, SPF_HELO_NONE=0.001,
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

T24gRnJpLCAyNiBBcHIgMjAyNCAyMTowMjowMyAtMDQwMApQYXRyaWNrIFBsZW5lZmlzY2ggPHNp
bW9ucGF0cEBnbWFpbC5jb20+IHdyb3RlOgoKPiBBaCB0aGFua3MsIEkgc2VudCB0aGVtIGluIHR3
byBzZXBhcmF0ZSBlbWFpbHMgd2l0aCBnaXQgZm9ybWF0LXBhdGNoLAo+IGhvcGVmdWxseSBjb3Jy
ZWN0bHk/CgpJJ20gY29uZnVzZWQgZ2l0IGZvcm1hdC1wYXRjaCBkb2VzIG5vdCBzZW5kIGFueXRo
aW5nLCB0aGF0IHdvdWxkIGJlIGdpdApzZW5kLWVtYWlsLiBJIGRvbid0IHNlZSBhbnkgcmVjZW50
IHBhdGNoZXMgZnJvbSB5b3Ugb24gdGhlIGxpc3QsIHNvIEkKZG9uJ3QgdGhpbmsgdGhleSB3ZXJl
IHNlbnQuIEFsc28sIGZvciBtdWx0aXBsZSBwYXRjaGVzIHBsZWFzZSB1c2UgYQpjb3Zlci1sZXR0
ZXIgKC0tY292ZXItbGV0dGVyKSBhbmQgdGhyZWFkaW5nICgtLXRocmVhZCkuIEFsc28gbWFrZSBz
dXJlCnRvIHVzZSBhbiBhcHByb3ByaWF0ZSB2ZXJzaW9uICgtdjIgaW4gdGhpcyBjYXNlKS4gQW5k
IENDIERhbmllbC4KCkdsZW5uCgo+IAo+IFBhdHJpY2sKPiAKPiBPbiBGcmksIEFwciAyNiwgMjAy
NCBhdCA3OjEz4oCvUE0gR2xlbm4gV2FzaGJ1cm4KPiA8ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsu
Y29tPiB3cm90ZToKPiA+Cj4gPiBPbiBGcmksIDI2IEFwciAyMDI0IDE4OjEwOjE2IC0wNTAwCj4g
PiBHbGVubiBXYXNoYnVybiA8ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPiB3cm90ZToKPiA+
Cj4gPiA+IE9uIFN1biwgMTggRmViIDIwMjQgMjE6MDA6MTkgLTA1MDAKPiA+ID4gUGF0cmljayBQ
bGVuZWZpc2NoIDxzaW1vbnBhdHBAZ21haWwuY29tPiB3cm90ZToKPiA+ID4KPiA+ID4gPiBUaGFu
a2Z1bGx5LCBubyBmdXJ0aGVyIGNoYW5nZXMgd2VyZSBhY3R1YWxseSBuZWNlc3NhcnksIHNvIGhl
cmUgaXMgbXkKPiA+ID4gPiBhdHRlbXB0IHRvIGNvbnZlcnQgaXQgdG8gdHdvIHBhdGNoZXMKPiA+
ID4gPgo+ID4gPiA+IEkgYXR0YWNoZWQgdGhlIGRpZmZzLCBidXQgYWxzbyBjb21taXR0ZWQgdGhl
bSB0bwo+ID4gPiA+IGh0dHBzOi8vZ2l0aHViLmNvbS9ieXRlaXQxMDEvZ3J1YjIvdHJlZS9ncnVi
LWx2bWludGVncml0eQo+ID4gPgo+ID4gPiBJIHNhdyB5b3VyIHJlY2VudCBlbWFpbCBhYm91dCB3
b25kZXJpbmcgd2hhdCB0aGUgZXhwZWN0ZWQgdGltZSBmcmFtZQo+ID4gPiBzaG91bGQgYmUgZm9y
IHN1Ym1pdHRlZCBwYXRjaGVzLiBJIHRoaW5rIHRoZXJlIGhhcyBiZWVuIG5vIGZvbGxvdyB1cCBv
bgo+ID4gPiB0aGlzIGluIHBhcnQgYmVjYXVzZSBleHRlcm5hbCBicmFuY2hlcyBhbmQgcmVwb3Mg
YXJlIGdlbmVyYWxseSBub3QKPiA+ID4gbG9va2VkIGF0LiBZb3Ugc2hvdWxkIHN1Ym1pdCB0aGUg
bmV3IHBhdGNoZXMgYXMgYSAidjIiIGFuZCB5b3UnbGwKPiA+ID4gbGlrZWx5IGhhdmUgbW9yZSBv
ZiBhIGNoYW5jZSBvZiBpdCBnZXR0aW5nIGxvb2tlZCBhdC4gQWxsIGRldmVsb3BtZW50Cj4gPiA+
IGhhcHBlbnMgb24gbGlzdC4gQW5vdGhlciBwcm9ibGVtIGlzIGEgZGVhcnRoIG9mIHJldmlld2Vy
cy4gVGhlIGRpc3Rybwo+ID4gPiBndXlzIHJldmlldyB0aGVpciBvd24gc3R1ZmYgYW5kIGVhY2gg
b3RoZXJzLCBidXQgYXMgYSBydWxlIG5vdCBtdWNoCj4gPiA+IGVsc2UuIERhbmllbCByZXZpZXdz
IGV2ZXJ5dGhpbmcgdGhhdCB1bHRpbWF0ZWx5IGdldHMgYWNjZXB0ZWQgYW5kIGEKPiA+ID4gZ29v
ZCBkZWFsIHRoYXQgZG9lc24ndCwgYW5kIHNvIGlzIHN0cmV0Y2hlZCB0aGluLiBJZiB5b3UgbWFr
ZSBoaXMgbGlmZQo+ID4gPiBlYXNpZXIgKGVnLiBieSBzdWJtaXR0aW5nIHBhdGNoZXMgaW5saW5l
IHRvIHRoZSBsaXN0KSwgeW91J2xsIGhhdmUgYQo+ID4gPiBiZXR0ZXIgY2hhbmNlIG9mIHRoaW5n
cyBtb3ZpbmcgbW9yZSBxdWlja2x5IG9yIGF0IGFsbC4KPiA+Cj4gPiBBbmQgSSBqdXN0IG5vdGlj
ZWQgdGhhdCB5b3UgZGlkIHNlbmQgdGhlIHBhdGNoZXMgYXMgYXR0YWNobWVudHMuIFlvdQo+ID4g
c2hvdWxkIHNlbmQgcGF0Y2hlcyB3aXRoIGdpdC1mb3JtYXQtcGF0Y2ggYW5kIGdpdC1zZW5kIHdp
dGggYQo+ID4gY292ZXIgbGV0dGVyIGZvciBtdWx0aS1wYXRjaCBzZXJpZXMuIEFsc28sIGlmIHlv
dSBoYXZlbid0IGhlYXJkCj4gPiBhbnl0aGluZyBpbiBhIG1vbnRoLCB5b3UgY2FuIHBpbmcgRGFu
aWVsIG9uIHRoZSB0aHJlYWQgdG8gc2VlIHdoYXQgdGhlCj4gPiBzdGF0dXMgaXMuCj4gPgo+ID4g
Pgo+ID4gPiBUaGUgc2l0dWF0aW9uIGlzIHVuZm9ydHVuYXRlLCBpbiB0aGF0LCBhcyBJIHNlZSBp
dCwgR1JVQiBpcyBzdGlsbCBpbgo+ID4gPiB0aGUgc3RvbmUgYWdlIHdoZW4gaXQgY29tZXMgdG8g
dGhlIGRldmVsb3BtZW50IHByb2Nlc3MuIFVzaW5nIGFuIHB1bGwKPiA+ID4gcmVxdWVzdCAvIHBh
dGNoIHRyYWNrZXIgd291bGQgYmUgZ3JlYXQgYW5kIHVzZWZ1bCwgYnV0IHRoZXJlJ3Mgbm90Cj4g
PiA+IG11Y2ggd2lsbCBhdCB0aGUgdG9wIHRvIG1vdmUgYXdheSBmcm9tIHRoZSBsaXN0IGFzIHRo
ZSBzb2xlIG1ldGhvZCBvZgo+ID4gPiBjaGFuZ2Ugc3VibWlzc2lvbi4KPiA+ID4KPiA+ID4gR2xl
bm4KPiA+ID4KPiA+ID4gPgo+ID4gPiA+Cj4gPiA+ID4gUGF0cmljawo+ID4gPiA+Cj4gPiA+ID4g
T24gVGh1LCBGZWIgOCwgMjAyNCBhdCAzOjA24oCvUE0gRGFuaWVsIEtpcGVyIDxka2lwZXJAbmV0
LXNwYWNlLnBsPiB3cm90ZToKPiA+ID4gPiA+Cj4gPiA+ID4gPiBPbiBUaHUsIEZlYiAwOCwgMjAy
NCBhdCAwMjo1MjozN1BNIC0wNTAwLCBQYXRyaWNrIFBsZW5lZmlzY2ggd3JvdGU6Cj4gPiA+ID4g
PiA+IEhtbSwgd2hhdCB3b3VsZCB0aGUgbG9naWNhbCBwYXJ0cyBiZT8gVGhlIHNvbHV0aW9uIGZv
ciBib3RoIGNhY2hldm9sIGFuZAo+ID4gPiA+ID4gPiBpbnRlZ3JpdHkgaXMgdGhlIHNhbWUuCj4g
PiA+ID4gPgo+ID4gPiA+ID4gSXQgc2VlbXMgdG8gbWUgYXQgbGVhc3QgY29kZSByZWZhY3Rvcmlu
ZyB3aGljaCB5b3UgYXJlIGRvaW5nIGNvdWxkIGJlCj4gPiA+ID4gPiB0YWtlbiBvdXQgdG8gYSBz
ZXBhcmF0ZSBwYXRjaC4gTWF5YmUgc29tZXRoaW5nIGVsc2UuLi4gQW55d2F5LCBpbiBnZW5lcmFs
Cj4gPiA+ID4gPiBzbWFsbGVyIHBhdGNoZXMgZWFzZSByZXZpZXdpbmcuLi4KPiA+ID4gPiA+Cj4g
PiA+ID4gPiA+IEkgZG8ga25vdyBhbm90aGVyIHBhcnQgbmVlZHMgdG8gYmUgYWRkZWQgYXMgSSBz
dGlsbCBuZWVkIHRvIGludmVzdGlnYXRlIHNvbWUKPiA+ID4gPiA+ID4gd2FybmluZ3MsIGJ1dCBJ
J2xsIGxpa2VseSBuZWVkIHRvIGRvIHRoYXQgdGhpcyB3ZWVrZW5kIHdoZW4gSSBoYXZlIHNvbWUg
bW9yZQo+ID4gPiA+ID4gPiB0aW1lLgo+ID4gPiA+ID4KPiA+ID4gPiA+IENvb2whIFRoYW5rcyEK
PiA+ID4gPiA+Cj4gPiA+ID4gPiBEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
