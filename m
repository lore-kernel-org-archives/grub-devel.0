Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2026DC4345F
	for <grub-devel@archiver.kernel.org>; Fri, 26 Apr 2024 23:10:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s0Ui7-0001VX-FG; Fri, 26 Apr 2024 19:10:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1s0Ui4-0001VE-Qk
 for grub-devel@gnu.org; Fri, 26 Apr 2024 19:10:29 -0400
Received: from mail-yb1-xb2b.google.com ([2607:f8b0:4864:20::b2b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1s0Ui1-0006Cv-On
 for grub-devel@gnu.org; Fri, 26 Apr 2024 19:10:28 -0400
Received: by mail-yb1-xb2b.google.com with SMTP id
 3f1490d57ef6-dc6dcd9124bso2692595276.1
 for <grub-devel@gnu.org>; Fri, 26 Apr 2024 16:10:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1714173024;
 x=1714777824; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=J9yYNC+8EcxMvAhD93tYp3LdBYiyUMXTk8WGXigNDZU=;
 b=j/FXPgBibU5olgSerhIok3ucA3nbD2r27jARu4BL8tokHlogVdcUtwOFW8g2U5uZco
 NmeayZVNr2reiOQLeH7Itryw5zAXwbwQAiWLKaCVBMWeO0f8lYOAs+MMYi83TnzuPixq
 BMhkuVqLlHINUqsZuBKxmFn18vr9QnEPuVpiL2LKPts+157oL4uN8AKhgMbEbyDLJdWR
 PHwni+LUMPVuQ1cV7ZKD7xMfIeJ5L6QRAyyd9c/o6Z4PqpIdEgrTbT9DwBu99vd+1jHB
 KgevLPMQ1v68T8dOWVOJw5r3DGnvjt+4A0JxhTjjUFHvHPUfX1h1YWIj3ArWtccwWIrY
 wfGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1714173024; x=1714777824;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=J9yYNC+8EcxMvAhD93tYp3LdBYiyUMXTk8WGXigNDZU=;
 b=jvmEyPhhB69520W2/6JzDJBKw2XtO+B251wlxwzgXZVkbn8gUtOjLuPxL79NeBOUQb
 kagfOO+eMLA6zoYST/aob7myXFpZWDlbR+rQ2yFxj88+WUEitsO3z9nYoVfu2y/Vp9Ch
 N11Gm4qVnNtCgkRSB6wjI7Bi/y0JrmvvEAO5Ndvp5Q23049DrPOcbcLSsZKq+wSBFgqf
 3ErgR82zO4ubH0pDR1yhwefnaeim6pA480s3L23PdmCspuWkj8tGDxDLkjArmcpcjFUc
 f929XGEb5sifesQJQdBPybCDrkQyTJFWHLZ7FVNA6THvBYFDrVv+RI37qq/6B4ySsl/O
 dpKQ==
X-Gm-Message-State: AOJu0YxkFkbsZDA6EZ916hAKMDBC1CmtthropwNvZ0vJwpp4wyj7dn6t
 aGP8HtCng3jyx3DMZQyjxfZezJQv/nUkZqJolCTDgmTmmL0S3LGiWamQun+pRg==
X-Google-Smtp-Source: AGHT+IHI7KuU+6Ce8DdH/5BQ/7R0LQ9Cm1uVWZsRMM6iC04yaahFytNZUTnWhCZkdUwUHQM10kfc+w==
X-Received: by 2002:a25:6942:0:b0:de5:5084:715d with SMTP id
 e63-20020a256942000000b00de55084715dmr4466230ybc.53.1714173022618; 
 Fri, 26 Apr 2024 16:10:22 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 h10-20020a25e20a000000b00de59eb9adf6sm883908ybe.33.2024.04.26.16.10.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 26 Apr 2024 16:10:22 -0700 (PDT)
Date: Fri, 26 Apr 2024 18:10:16 -0500
From: Glenn Washburn <development@efficientek.com>
To: Patrick Plenefisch <simonpatp@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Daniel Kiper
 <dkiper@net-space.pl>
Subject: Re: [PATCH] LVM Cachevol and Integrity volumes break entire LVM VG
Message-ID: <20240426181016.2d96ff4b@crass-HP-ZBook-15-G2>
In-Reply-To: <CAOCpoWcFVojqQ3ju4uEh8VOW7E64MsxXQmh8NzAtNN1wWmO93A@mail.gmail.com>
References: <CAOCpoWfu3biJrC4uk_geGmskepuO4vP4VFGjnu=nvaEFmRqWrA@mail.gmail.com>
 <20240208165700.m4jpgih6wyrnjdae@tomti.i.net-space.pl>
 <CAOCpoWdDozmaN5dzOrj+4-6-O-R0m5299cOUupg3jmnH7Lr56w@mail.gmail.com>
 <20240208200555.cjzwq2fgg4xkkaws@tomti.i.net-space.pl>
 <CAOCpoWcFVojqQ3ju4uEh8VOW7E64MsxXQmh8NzAtNN1wWmO93A@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::b2b;
 envelope-from=development@efficientek.com; helo=mail-yb1-xb2b.google.com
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

T24gU3VuLCAxOCBGZWIgMjAyNCAyMTowMDoxOSAtMDUwMApQYXRyaWNrIFBsZW5lZmlzY2ggPHNp
bW9ucGF0cEBnbWFpbC5jb20+IHdyb3RlOgoKPiBUaGFua2Z1bGx5LCBubyBmdXJ0aGVyIGNoYW5n
ZXMgd2VyZSBhY3R1YWxseSBuZWNlc3NhcnksIHNvIGhlcmUgaXMgbXkKPiBhdHRlbXB0IHRvIGNv
bnZlcnQgaXQgdG8gdHdvIHBhdGNoZXMKPiAKPiBJIGF0dGFjaGVkIHRoZSBkaWZmcywgYnV0IGFs
c28gY29tbWl0dGVkIHRoZW0gdG8KPiBodHRwczovL2dpdGh1Yi5jb20vYnl0ZWl0MTAxL2dydWIy
L3RyZWUvZ3J1Yi1sdm1pbnRlZ3JpdHkKCkkgc2F3IHlvdXIgcmVjZW50IGVtYWlsIGFib3V0IHdv
bmRlcmluZyB3aGF0IHRoZSBleHBlY3RlZCB0aW1lIGZyYW1lCnNob3VsZCBiZSBmb3Igc3VibWl0
dGVkIHBhdGNoZXMuIEkgdGhpbmsgdGhlcmUgaGFzIGJlZW4gbm8gZm9sbG93IHVwIG9uCnRoaXMg
aW4gcGFydCBiZWNhdXNlIGV4dGVybmFsIGJyYW5jaGVzIGFuZCByZXBvcyBhcmUgZ2VuZXJhbGx5
IG5vdApsb29rZWQgYXQuIFlvdSBzaG91bGQgc3VibWl0IHRoZSBuZXcgcGF0Y2hlcyBhcyBhICJ2
MiIgYW5kIHlvdSdsbApsaWtlbHkgaGF2ZSBtb3JlIG9mIGEgY2hhbmNlIG9mIGl0IGdldHRpbmcg
bG9va2VkIGF0LiBBbGwgZGV2ZWxvcG1lbnQKaGFwcGVucyBvbiBsaXN0LiBBbm90aGVyIHByb2Js
ZW0gaXMgYSBkZWFydGggb2YgcmV2aWV3ZXJzLiBUaGUgZGlzdHJvCmd1eXMgcmV2aWV3IHRoZWly
IG93biBzdHVmZiBhbmQgZWFjaCBvdGhlcnMsIGJ1dCBhcyBhIHJ1bGUgbm90IG11Y2gKZWxzZS4g
RGFuaWVsIHJldmlld3MgZXZlcnl0aGluZyB0aGF0IHVsdGltYXRlbHkgZ2V0cyBhY2NlcHRlZCBh
bmQgYQpnb29kIGRlYWwgdGhhdCBkb2Vzbid0LCBhbmQgc28gaXMgc3RyZXRjaGVkIHRoaW4uIElm
IHlvdSBtYWtlIGhpcyBsaWZlCmVhc2llciAoZWcuIGJ5IHN1Ym1pdHRpbmcgcGF0Y2hlcyBpbmxp
bmUgdG8gdGhlIGxpc3QpLCB5b3UnbGwgaGF2ZSBhCmJldHRlciBjaGFuY2Ugb2YgdGhpbmdzIG1v
dmluZyBtb3JlIHF1aWNrbHkgb3IgYXQgYWxsLgoKVGhlIHNpdHVhdGlvbiBpcyB1bmZvcnR1bmF0
ZSwgaW4gdGhhdCwgYXMgSSBzZWUgaXQsIEdSVUIgaXMgc3RpbGwgaW4KdGhlIHN0b25lIGFnZSB3
aGVuIGl0IGNvbWVzIHRvIHRoZSBkZXZlbG9wbWVudCBwcm9jZXNzLiBVc2luZyBhbiBwdWxsCnJl
cXVlc3QgLyBwYXRjaCB0cmFja2VyIHdvdWxkIGJlIGdyZWF0IGFuZCB1c2VmdWwsIGJ1dCB0aGVy
ZSdzIG5vdAptdWNoIHdpbGwgYXQgdGhlIHRvcCB0byBtb3ZlIGF3YXkgZnJvbSB0aGUgbGlzdCBh
cyB0aGUgc29sZSBtZXRob2Qgb2YKY2hhbmdlIHN1Ym1pc3Npb24uCgpHbGVubgoKPiAKPiAKPiBQ
YXRyaWNrCj4gCj4gT24gVGh1LCBGZWIgOCwgMjAyNCBhdCAzOjA24oCvUE0gRGFuaWVsIEtpcGVy
IDxka2lwZXJAbmV0LXNwYWNlLnBsPiB3cm90ZToKPiA+Cj4gPiBPbiBUaHUsIEZlYiAwOCwgMjAy
NCBhdCAwMjo1MjozN1BNIC0wNTAwLCBQYXRyaWNrIFBsZW5lZmlzY2ggd3JvdGU6Cj4gPiA+IEht
bSwgd2hhdCB3b3VsZCB0aGUgbG9naWNhbCBwYXJ0cyBiZT8gVGhlIHNvbHV0aW9uIGZvciBib3Ro
IGNhY2hldm9sIGFuZAo+ID4gPiBpbnRlZ3JpdHkgaXMgdGhlIHNhbWUuCj4gPgo+ID4gSXQgc2Vl
bXMgdG8gbWUgYXQgbGVhc3QgY29kZSByZWZhY3RvcmluZyB3aGljaCB5b3UgYXJlIGRvaW5nIGNv
dWxkIGJlCj4gPiB0YWtlbiBvdXQgdG8gYSBzZXBhcmF0ZSBwYXRjaC4gTWF5YmUgc29tZXRoaW5n
IGVsc2UuLi4gQW55d2F5LCBpbiBnZW5lcmFsCj4gPiBzbWFsbGVyIHBhdGNoZXMgZWFzZSByZXZp
ZXdpbmcuLi4KPiA+Cj4gPiA+IEkgZG8ga25vdyBhbm90aGVyIHBhcnQgbmVlZHMgdG8gYmUgYWRk
ZWQgYXMgSSBzdGlsbCBuZWVkIHRvIGludmVzdGlnYXRlIHNvbWUKPiA+ID4gd2FybmluZ3MsIGJ1
dCBJJ2xsIGxpa2VseSBuZWVkIHRvIGRvIHRoYXQgdGhpcyB3ZWVrZW5kIHdoZW4gSSBoYXZlIHNv
bWUgbW9yZQo+ID4gPiB0aW1lLgo+ID4KPiA+IENvb2whIFRoYW5rcyEKPiA+Cj4gPiBEYW5pZWwK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
