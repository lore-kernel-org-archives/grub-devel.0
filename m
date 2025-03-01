Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E113BC021B8
	for <grub-devel@archiver.kernel.org>; Sat,  1 Mar 2025 22:43:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1toVYT-0002ho-Cs; Sat, 01 Mar 2025 17:43:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1toVYQ-0002gC-NO
 for grub-devel@gnu.org; Sat, 01 Mar 2025 17:43:30 -0500
Received: from mail-qv1-xf33.google.com ([2607:f8b0:4864:20::f33])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1toVYO-0007nc-Fx
 for grub-devel@gnu.org; Sat, 01 Mar 2025 17:43:30 -0500
Received: by mail-qv1-xf33.google.com with SMTP id
 6a1803df08f44-6e88d1a9721so37053196d6.1
 for <grub-devel@gnu.org>; Sat, 01 Mar 2025 14:43:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1740869007;
 x=1741473807; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=hOMBO/f1/J8Ti59x8ISv52eARGzfAg82TUaqjjLUOo8=;
 b=e+AgkNEogz/uxqN0gxAo/6T48CMtOgkK4Mf9uvPg20NZ/RdGEGptLEtgcY7DUqG2tb
 sOBtU05v05aRNbvlv5KSma+bnQP4Qu7XSwD6YHWZX0rq3syqjQRBD6Yxgv5zHW/wsj5t
 AekypTgQmJIkegedqcHLSEZ5eQCjmdfxXQ0FTTxihvjq6S9F/iHobw3aQv5AZxlPtPnq
 bTeECpj9ydAn62zr2fcr5BgAYWCEHSktkY0HXN3YA5xKa7GRh+e22ePid83LquTadeWu
 sz8SiFVCovEmILBasLa4Hr4SjKwNIxcda2p7nZEhn6ZSMpzZkcaa0CFt1ktJIzuxd1Qq
 iMXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1740869007; x=1741473807;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=hOMBO/f1/J8Ti59x8ISv52eARGzfAg82TUaqjjLUOo8=;
 b=oKhTomY1ELUZLaNAxhmcpzrb/jESFzobgYqVU4LTBXbvu+uoJ+uML3qw2cI+hdWXpK
 aRINYIIs3gInCWVOC7Iu/HeKxdQ50OQZLi+kx+sSsNvLD9UJdQqKtb3ynm7NPYuJON3x
 ysPk44JyRfQl/74ctZ35wYtgbsJXNKCIUWaj7WyyA1u4n/qST4D9gReLcOu0tcmtn8Ia
 N6XDmuTOapH5lf+bnSspVfWZGegsqwDzdXT4u1yzA+/sAiEHW5etsdtPRdUPdDY0/G30
 9PvbulUCglWHG7CRk6VgWoyxjlM59FOfTFzwsUe9oZ/xEnzwxKQj6QcLndOTXCnpELff
 iQ/g==
X-Gm-Message-State: AOJu0YxKfC1WHKiFkx6YLh59ohAxy/jnxxTPnybRr57ZVq/JB8O18hw7
 FWnLSwNav3dOsv+MsdHYDkXAxJ6/MwmdDZMZNAB0IO85hzBtSmfA83mQ468o2O2zCe9MO+4WBrY
 =
X-Gm-Gg: ASbGncvI2LZjGMXl8by0dljh17WszE/27JmyxbiFiVEoQd/NUxXqGLsmeRhCxA0r8Nf
 SDCb6Eyv0i+z1j6kAqHL5vXqQbSE8Je6yH0mC3o8IwOCXRcozBYhUUMwbPp8Saqd2Pd9cBAnew4
 JfhIUzAPKJuEnBmxGMgK8YOjpE1Twv6KuCcqox/pRABivHMtCOUiW7yAT2YFF65C65spvrtTkCL
 YabP3hB4pPPJCZFD8mGIIepsYkSdSEye4lcvne1PdYRTCB7NoBW9QjNMZjRgrAFkDuyXE6dR9wO
 tl+ch2AMC3I9gmuaJS9trcQNpDBE8NaNay2XXuG3CchX9/6LUc6Df8J1Y04tZeS7
X-Google-Smtp-Source: AGHT+IFX+wBjOF6W0lC4CF/+a/WS66KC5VjSv0K74zKK4aD8uNDqoc162h6TKx+nJjlBBfR4tlxYEA==
X-Received: by 2002:a05:6214:2aad:b0:6e1:715f:cdf5 with SMTP id
 6a1803df08f44-6e8a0d77582mr120105246d6.15.1740869006887; 
 Sat, 01 Mar 2025 14:43:26 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-6e897634b09sm37166046d6.24.2025.03.01.14.43.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 01 Mar 2025 14:43:26 -0800 (PST)
Date: Sat, 1 Mar 2025 16:43:13 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper via Grub-devel <grub-devel@gnu.org>
Cc: b@horn.uk, Andreas Klauer <andreas.klauer@metamorpher.de>, Daniel Kiper
 <daniel.kiper@oracle.com>
Subject: Re: [SECURITY PATCH 18/73] fs/ntfs: Implement attribute verification
Message-ID: <20250301164313.6c2d185f@crass-HP-ZBook-15-G2>
In-Reply-To: <Z8G0c7hYu1tLFjuE@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
 <20250218180119.16617-18-daniel.kiper@oracle.com>
 <Z8GIInpvyPBN5Zwr@memoxo.de>
 <Z8G0c7hYu1tLFjuE@tomti.i.net-space.pl>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f33;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf33.google.com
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

T24gRnJpLCAyOCBGZWIgMjAyNSAxNDowNDo1MSArMDEwMApEYW5pZWwgS2lwZXIgdmlhIEdydWIt
ZGV2ZWwgPGdydWItZGV2ZWxAZ251Lm9yZz4gd3JvdGU6Cgo+IEh1aCEKPiAKPiBCIEhvcm4sIG1h
eSBJIGFzayB5b3UgdG8gdGFrZSBhIGxvb2sgYXQgdGhpcyBhbmQgcHJlcGFyZSBhIGZpeD8KPiAK
PiBBbmRyZWFzLCBwbGVhc2UgaGVscCB3aXRoIHRlc3RpbmcgdGhlIGZpeC4KCk5vdCB0aGF0IGFu
eW9uZSBjYXJlcywgYnV0IHRoaXMgcmVncmVzc2lvbiB3YXMgY2F1Z2h0IGJ5IHRoZSBmaWxlCnN5
c3RlbSB0ZXN0cy4gSXQgY2F1c2VzIGdydWItZnN0ZXN0IHRvIHNlZ2ZhdWx0IG9uIGxpc3Rpbmcg
dGhlCmdlbmVyYXRlZCBudGZzIGltYWdlLiBTZWVtcyBsaWtlIHJ1bm5pbmcgdGhlbSB0aGUgdGVz
dHMgYmVmb3JlCmNvbW1pdHRpbmcgbGFyZ2UgcGF0Y2ggc2VyaWVzLCBsaWtlIHRoaXMgc2VjdXJp
dHkgdXBkYXRlLCBtaWdodCBiZSBhCmdvb2QgaWRlYS4KCkdsZW5uCgo+IERhbmllbAo+IAo+IE9u
IEZyaSwgRmViIDI4LCAyMDI1IGF0IDEwOjU1OjQ2QU0gKzAxMDAsIEFuZHJlYXMgS2xhdWVyIHdy
b3RlOgo+ID4gSGVsbG8sCj4gPgo+ID4gKEknbSBub3Qgb24gdGhpcyBsaXN0OyBob3BlIHRoaXMg
bWVzc2FnZSBmaW5kcyB5b3Ugd2VsbC4pCj4gPgo+ID4gaXQgc2VlbXMgdGhhdCB0aGlzIHBhdGNo
IHRyaWdnZXJzIGFuIGluZmluaXRlIGxvb3Agd2hlbgo+ID4gdHJ5aW5nIHRvIGFjY2VzcyBudGZz
LCBzbyBhbnkgc2VhcmNoIGNvbW1hbmQgdGhhdCBjb21lcwo+ID4gYWNyb3NzIGFueSBudGZzIHBh
cnRpdGlvbiBnZXRzIHN0dWNrLgo+ID4KPiA+IEJhc2ljYWxseSB0aGlzIHdoaWxlLWxvb3AgaW4g
ZmluZF9hdHRyKCkKPiA+Cj4gPiAgIHdoaWxlIChhdC0+YXR0cl9jdXIgPCBtZnRfZW5kICYmICph
dC0+YXR0cl9jdXIgIT0gMHhGRikKPiA+ICAgICB7Cj4gPiAgICAgICBhdC0+YXR0cl9ueHQgPSBu
ZXh0X2F0dHJpYnV0ZSAoYXQtPmF0dHJfY3VyLCBhdC0+ZW5kKTsKPiA+ICAgICAgIGlmICgqYXQt
PmF0dHJfY3VyID09IEdSVUJfTlRGU19BVF9BVFRSSUJVVEVfTElTVCkKPiA+IGF0LT5hdHRyX2Vu
ZCA9IGF0LT5hdHRyX2N1cjsKPiA+ICAgICAgIGlmICgoKmF0LT5hdHRyX2N1ciA9PSBhdHRyKSB8
fCAoYXR0ciA9PSAwKSkKPiA+IHJldHVybiBhdC0+YXR0cl9jdXI7Cj4gPiAgICAgICBhdC0+YXR0
cl9jdXIgPSBhdC0+YXR0cl9ueHQ7Cj4gPiAgICAgfQo+ID4KPiA+IGxvb3BzIGluZGVmaW5pdGVs
eSAoYXQtPmF0dHJfY3VyPTApIGFmdGVyIG5leHRfYXR0cmlidXRlKCkgcmV0dXJucyBOVUxMIGhl
cmU6Cj4gPgo+ID4gICBuZXh0ICs9IHUxNmF0IChjdXJyX2F0dHJpYnV0ZSwgNCk7Cj4gPiAgIGlm
ICh2YWxpZGF0ZV9hdHRyaWJ1dGUgKG5leHQsIGVuZCkgPT0gZmFsc2UpCj4gPiAgICAgcmV0dXJu
IE5VTEw7Cj4gPgo+ID4gYWZ0ZXIgdmFsaWRhdGVfYXR0cmlidXRlKCkgKGludHJvZHVjZWQgaW4g
dGhpcyBwYXRjaCkgcmV0dXJucyBmYWxzZSBoZXJlCj4gPgo+ID4gICAvKiBOb3QgYW4gZXJyb3Ig
Y2FzZSwganVzdCByZWFjaGVkIHRoZSBlbmQgb2YgdGhlIGF0dHJpYnV0ZXMuICovCj4gPiAgIGlm
IChhdHRyX3NpemUgPT0gMCkKPiA+ICAgICByZXR1cm4gZmFsc2U7Cj4gPgo+ID4gU2ltcGx5IGNo
ZWNraW5nIGF0LT5hdHRyX2N1ciBpbiB0aGUgd2hpbGUgbG9vcCBtYWtlcyBpdCB3b3JrIGFnYWlu
Ogo+ID4KPiA+ICAgd2hpbGUgKGF0LT5hdHRyX2N1ciAmJiBhdC0+YXR0cl9jdXIgPCBtZnRfZW5k
ICYmICphdC0+YXR0cl9jdXIgIT0gMHhGRikKPiA+Cj4gPiBidXQgSSBkb24ndCB1bmRlcnN0YW5k
IGhhbGYgb2Ygd2hhdCB0aGF0IGNvZGUgYWN0dWFsbHkgZG9lcywKPiA+IHNvIEkgY2FuJ3Qgdm91
Y2ggZm9yIGNvcnJlY3RuZXNzIChub3Qgc2VuZGluZyBpdCBhcyBhIHBhdGNoKS4KPiA+Cj4gPiBB
bHNvIGZpbGVkIGhlcmUgaHR0cHM6Ly9zYXZhbm5haC5nbnUub3JnL2J1Z3MvaW5kZXgucGhwPzY2
ODU1Cj4gPgo+ID4gYW5kIGhlcmUgaHR0cHM6Ly9naXRsYWIuYXJjaGxpbnV4Lm9yZy9hcmNobGlu
dXgvcGFja2FnaW5nL3BhY2thZ2VzL2dydWIvLS9pc3N1ZXMvMTIKPiA+Cj4gPiBLaW5kIHJlZ2Fy
ZHMsCj4gPiBBbmRyZWFzIEtsYXVlcgo+ID4KPiA+IE9uIFR1ZSwgRmViIDE4LCAyMDI1IGF0IDA3
OjAwOjI0UE0gKzAxMDAsIERhbmllbCBLaXBlciB2aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiA+ID4g
RnJvbTogQiBIb3JuIDxiQGhvcm4udWs+Cj4gPiA+Cj4gPiA+IEl0IHdhcyBwb3NzaWJsZSB0byBy
ZWFkIE9PQiB3aGVuIGFuIGF0dHJpYnV0ZSBoYWQgYSBzaXplIHRoYXQgZXhjZWVkZWQKPiA+ID4g
dGhlIGFsbG9jYXRlZCBidWZmZXIuIFRoaXMgcmVzb2x2ZXMgdGhhdCBieSBtYWtpbmcgc3VyZSBh
bGwgYXR0cmlidXRlcwo+ID4gPiB0aGF0IGdldCByZWFkIGFyZSBmdWxseSBpbiB0aGUgYWxsb2Nh
dGVkIHNwYWNlIGJ5IGltcGxlbWVudGluZwo+ID4gPiBhIGZ1bmN0aW9uIHRvIHZhbGlkYXRlIHRo
ZW0uCj4gPiA+Cj4gPiA+IERlZmluaW5nIHRoZSBvZmZzZXRzIGluIGluY2x1ZGUvZ3J1Yi9udGZz
LmggYnV0IHRoZXkgYXJlIG9ubHkgdXNlZCBpbgo+ID4gPiB0aGUgdmFsaWRhdGlvbiBmdW5jdGlv
biBhbmQgbm90IGFjcm9zcyB0aGUgcmVzdCBvZiB0aGUgTlRGUyBjb2RlLgo+ID4gPgo+ID4gPiBT
aWduZWQtb2ZmLWJ5OiBCIEhvcm4gPGJAaG9ybi51az4KPiA+ID4gUmV2aWV3ZWQtYnk6IERhbmll
bCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Cj4gPiA+IC0tLQo+ID4gPiAgZ3J1Yi1j
b3JlL2ZzL250ZnMuYyB8IDE1MyArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrCj4gPiA+ICBpbmNsdWRlL2dydWIvbnRmcy5oIHwgIDIyICsrKysrKysr
Cj4gPiA+ICAyIGZpbGVzIGNoYW5nZWQsIDE3NSBpbnNlcnRpb25zKCspCj4gCj4gX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KPiBHcnViLWRldmVsIG1haWxp
bmcgbGlzdAo+IEdydWItZGV2ZWxAZ251Lm9yZwo+IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
