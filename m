Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 682D3C4345F
	for <grub-devel@archiver.kernel.org>; Fri, 26 Apr 2024 23:13:43 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s0Ul2-0002L7-0E; Fri, 26 Apr 2024 19:13:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1s0Ukz-0002KK-EV
 for grub-devel@gnu.org; Fri, 26 Apr 2024 19:13:29 -0400
Received: from mail-yw1-x112f.google.com ([2607:f8b0:4864:20::112f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1s0Ukw-0006yN-IP
 for grub-devel@gnu.org; Fri, 26 Apr 2024 19:13:28 -0400
Received: by mail-yw1-x112f.google.com with SMTP id
 00721157ae682-61816fc256dso27106247b3.0
 for <grub-devel@gnu.org>; Fri, 26 Apr 2024 16:13:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1714173205;
 x=1714778005; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=kP4FJNKefBdLTxL70UXwEnEM/qqpcl+aGcJyr+TSZ68=;
 b=FjWSz3okk5rqUVsg3WiEjasA8vtPSjn47xTwp7dz2tZnOI50JCGo+Lsz9omYhmtbhi
 q9S+5oQQCh0F64fUiCDGGv69werFn1CRzChor1qVx3aBpwQQ5K+TBUFjZOS3ryyhrEFP
 3N6tyXT0MLcZ9ffXF2y6lHHhN8s52k6R3N80Ho0mo+PsZAClcy6yCfQ6GE9j49sJFj0R
 U49faGsL80VjGN/YbnSUnqleMyR8QTcPmtg32U7Yew+yeKkQ3A848C0xZWMtpyFgiETW
 Wf7H5ywhG1qQqvdIm3rnypoQZwY+vU4I8ghvpRPlkLiYykHJHVwwHC9bLnl9yAHq2Vpd
 e3Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1714173205; x=1714778005;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=kP4FJNKefBdLTxL70UXwEnEM/qqpcl+aGcJyr+TSZ68=;
 b=ExmI7AcuHdUnvM6JIGSaS7dz4z3oD68GXUdWzCjxTboSz53GgvRW1/m/ADp0bh+JQA
 LjymXetiLej0dvGNE8hGFKA2lvKvM8aE9630eQUFvFlF72bHzYYk9RtFBO+aQJUZRpsb
 gGErSJjaDXDNT9qh74sOQmxUHqMVa/9n49MJkR8T26BqZtkEwCMxrApj2pv8bzsg/32w
 1RemGegn7glk+jYhRmii240Zz1Xa/ASr0yCbrK6t0jjwyz5gW4KUm5u7JvLcyimIJEGD
 SHEz7qajTZMtlXZQYv2On/c+jSUCiRaKcUdLPE824L6qvvUMewPE0m0B6Dbx1qCg4obF
 5HZg==
X-Forwarded-Encrypted: i=1;
 AJvYcCXUXu+vEb2KXBloKTFkpfbqRDjdX/5pxBnnXZEO0VwRtJVsj1zvwnXLylPH9lJM5mdc4qUw7S/yLtfE/ycQzQniXWo=
X-Gm-Message-State: AOJu0YyR/1fkYT069V0ya07G6rqw6+m1a/GI3ntQmPSM0Pl5fMxjYHq4
 n22aZmZnSaIM51dnMjmULasDWT2lxe9T31gplSzmqOS8uevOIy4XXehzntAYaQ==
X-Google-Smtp-Source: AGHT+IGwfSA0PHlVlVSAg4Al+uat9INIU4a2UsP5GdMv3pbZJeCfNE7HwfzF7+2iGt5AdxN90WDZ+A==
X-Received: by 2002:a05:690c:e:b0:61b:91e3:f954 with SMTP id
 bc14-20020a05690c000e00b0061b91e3f954mr4661305ywb.8.1714173205377; 
 Fri, 26 Apr 2024 16:13:25 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 j7-20020a81ec07000000b00617e3ac0deesm4289685ywm.86.2024.04.26.16.13.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 26 Apr 2024 16:13:25 -0700 (PDT)
Date: Fri, 26 Apr 2024 18:13:19 -0500
From: Glenn Washburn <development@efficientek.com>
To: Patrick Plenefisch <simonpatp@gmail.com>
Cc: development@efficientek.com, The development of GNU GRUB
 <grub-devel@gnu.org>, Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH] LVM Cachevol and Integrity volumes break entire LVM VG
Message-ID: <20240426181319.0a89d0f9@crass-HP-ZBook-15-G2>
In-Reply-To: <20240426181016.2d96ff4b@crass-HP-ZBook-15-G2>
References: <CAOCpoWfu3biJrC4uk_geGmskepuO4vP4VFGjnu=nvaEFmRqWrA@mail.gmail.com>
 <20240208165700.m4jpgih6wyrnjdae@tomti.i.net-space.pl>
 <CAOCpoWdDozmaN5dzOrj+4-6-O-R0m5299cOUupg3jmnH7Lr56w@mail.gmail.com>
 <20240208200555.cjzwq2fgg4xkkaws@tomti.i.net-space.pl>
 <CAOCpoWcFVojqQ3ju4uEh8VOW7E64MsxXQmh8NzAtNN1wWmO93A@mail.gmail.com>
 <20240426181016.2d96ff4b@crass-HP-ZBook-15-G2>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::112f;
 envelope-from=development@efficientek.com; helo=mail-yw1-x112f.google.com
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

T24gRnJpLCAyNiBBcHIgMjAyNCAxODoxMDoxNiAtMDUwMApHbGVubiBXYXNoYnVybiA8ZGV2ZWxv
cG1lbnRAZWZmaWNpZW50ZWsuY29tPiB3cm90ZToKCj4gT24gU3VuLCAxOCBGZWIgMjAyNCAyMTow
MDoxOSAtMDUwMAo+IFBhdHJpY2sgUGxlbmVmaXNjaCA8c2ltb25wYXRwQGdtYWlsLmNvbT4gd3Jv
dGU6Cj4gCj4gPiBUaGFua2Z1bGx5LCBubyBmdXJ0aGVyIGNoYW5nZXMgd2VyZSBhY3R1YWxseSBu
ZWNlc3NhcnksIHNvIGhlcmUgaXMgbXkKPiA+IGF0dGVtcHQgdG8gY29udmVydCBpdCB0byB0d28g
cGF0Y2hlcwo+ID4gCj4gPiBJIGF0dGFjaGVkIHRoZSBkaWZmcywgYnV0IGFsc28gY29tbWl0dGVk
IHRoZW0gdG8KPiA+IGh0dHBzOi8vZ2l0aHViLmNvbS9ieXRlaXQxMDEvZ3J1YjIvdHJlZS9ncnVi
LWx2bWludGVncml0eQo+IAo+IEkgc2F3IHlvdXIgcmVjZW50IGVtYWlsIGFib3V0IHdvbmRlcmlu
ZyB3aGF0IHRoZSBleHBlY3RlZCB0aW1lIGZyYW1lCj4gc2hvdWxkIGJlIGZvciBzdWJtaXR0ZWQg
cGF0Y2hlcy4gSSB0aGluayB0aGVyZSBoYXMgYmVlbiBubyBmb2xsb3cgdXAgb24KPiB0aGlzIGlu
IHBhcnQgYmVjYXVzZSBleHRlcm5hbCBicmFuY2hlcyBhbmQgcmVwb3MgYXJlIGdlbmVyYWxseSBu
b3QKPiBsb29rZWQgYXQuIFlvdSBzaG91bGQgc3VibWl0IHRoZSBuZXcgcGF0Y2hlcyBhcyBhICJ2
MiIgYW5kIHlvdSdsbAo+IGxpa2VseSBoYXZlIG1vcmUgb2YgYSBjaGFuY2Ugb2YgaXQgZ2V0dGlu
ZyBsb29rZWQgYXQuIEFsbCBkZXZlbG9wbWVudAo+IGhhcHBlbnMgb24gbGlzdC4gQW5vdGhlciBw
cm9ibGVtIGlzIGEgZGVhcnRoIG9mIHJldmlld2Vycy4gVGhlIGRpc3Rybwo+IGd1eXMgcmV2aWV3
IHRoZWlyIG93biBzdHVmZiBhbmQgZWFjaCBvdGhlcnMsIGJ1dCBhcyBhIHJ1bGUgbm90IG11Y2gK
PiBlbHNlLiBEYW5pZWwgcmV2aWV3cyBldmVyeXRoaW5nIHRoYXQgdWx0aW1hdGVseSBnZXRzIGFj
Y2VwdGVkIGFuZCBhCj4gZ29vZCBkZWFsIHRoYXQgZG9lc24ndCwgYW5kIHNvIGlzIHN0cmV0Y2hl
ZCB0aGluLiBJZiB5b3UgbWFrZSBoaXMgbGlmZQo+IGVhc2llciAoZWcuIGJ5IHN1Ym1pdHRpbmcg
cGF0Y2hlcyBpbmxpbmUgdG8gdGhlIGxpc3QpLCB5b3UnbGwgaGF2ZSBhCj4gYmV0dGVyIGNoYW5j
ZSBvZiB0aGluZ3MgbW92aW5nIG1vcmUgcXVpY2tseSBvciBhdCBhbGwuCgpBbmQgSSBqdXN0IG5v
dGljZWQgdGhhdCB5b3UgZGlkIHNlbmQgdGhlIHBhdGNoZXMgYXMgYXR0YWNobWVudHMuIFlvdQpz
aG91bGQgc2VuZCBwYXRjaGVzIHdpdGggZ2l0LWZvcm1hdC1wYXRjaCBhbmQgZ2l0LXNlbmQgd2l0
aCBhCmNvdmVyIGxldHRlciBmb3IgbXVsdGktcGF0Y2ggc2VyaWVzLiBBbHNvLCBpZiB5b3UgaGF2
ZW4ndCBoZWFyZAphbnl0aGluZyBpbiBhIG1vbnRoLCB5b3UgY2FuIHBpbmcgRGFuaWVsIG9uIHRo
ZSB0aHJlYWQgdG8gc2VlIHdoYXQgdGhlCnN0YXR1cyBpcy4KCj4gCj4gVGhlIHNpdHVhdGlvbiBp
cyB1bmZvcnR1bmF0ZSwgaW4gdGhhdCwgYXMgSSBzZWUgaXQsIEdSVUIgaXMgc3RpbGwgaW4KPiB0
aGUgc3RvbmUgYWdlIHdoZW4gaXQgY29tZXMgdG8gdGhlIGRldmVsb3BtZW50IHByb2Nlc3MuIFVz
aW5nIGFuIHB1bGwKPiByZXF1ZXN0IC8gcGF0Y2ggdHJhY2tlciB3b3VsZCBiZSBncmVhdCBhbmQg
dXNlZnVsLCBidXQgdGhlcmUncyBub3QKPiBtdWNoIHdpbGwgYXQgdGhlIHRvcCB0byBtb3ZlIGF3
YXkgZnJvbSB0aGUgbGlzdCBhcyB0aGUgc29sZSBtZXRob2Qgb2YKPiBjaGFuZ2Ugc3VibWlzc2lv
bi4KPiAKPiBHbGVubgo+IAo+ID4gCj4gPiAKPiA+IFBhdHJpY2sKPiA+IAo+ID4gT24gVGh1LCBG
ZWIgOCwgMjAyNCBhdCAzOjA24oCvUE0gRGFuaWVsIEtpcGVyIDxka2lwZXJAbmV0LXNwYWNlLnBs
PiB3cm90ZToKPiA+ID4KPiA+ID4gT24gVGh1LCBGZWIgMDgsIDIwMjQgYXQgMDI6NTI6MzdQTSAt
MDUwMCwgUGF0cmljayBQbGVuZWZpc2NoIHdyb3RlOgo+ID4gPiA+IEhtbSwgd2hhdCB3b3VsZCB0
aGUgbG9naWNhbCBwYXJ0cyBiZT8gVGhlIHNvbHV0aW9uIGZvciBib3RoIGNhY2hldm9sIGFuZAo+
ID4gPiA+IGludGVncml0eSBpcyB0aGUgc2FtZS4KPiA+ID4KPiA+ID4gSXQgc2VlbXMgdG8gbWUg
YXQgbGVhc3QgY29kZSByZWZhY3RvcmluZyB3aGljaCB5b3UgYXJlIGRvaW5nIGNvdWxkIGJlCj4g
PiA+IHRha2VuIG91dCB0byBhIHNlcGFyYXRlIHBhdGNoLiBNYXliZSBzb21ldGhpbmcgZWxzZS4u
LiBBbnl3YXksIGluIGdlbmVyYWwKPiA+ID4gc21hbGxlciBwYXRjaGVzIGVhc2UgcmV2aWV3aW5n
Li4uCj4gPiA+Cj4gPiA+ID4gSSBkbyBrbm93IGFub3RoZXIgcGFydCBuZWVkcyB0byBiZSBhZGRl
ZCBhcyBJIHN0aWxsIG5lZWQgdG8gaW52ZXN0aWdhdGUgc29tZQo+ID4gPiA+IHdhcm5pbmdzLCBi
dXQgSSdsbCBsaWtlbHkgbmVlZCB0byBkbyB0aGF0IHRoaXMgd2Vla2VuZCB3aGVuIEkgaGF2ZSBz
b21lIG1vcmUKPiA+ID4gPiB0aW1lLgo+ID4gPgo+ID4gPiBDb29sISBUaGFua3MhCj4gPiA+Cj4g
PiA+IERhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
