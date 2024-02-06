Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B5BADC48286
	for <grub-devel@archiver.kernel.org>; Tue,  6 Feb 2024 06:12:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rXEgx-0001ln-4I; Tue, 06 Feb 2024 01:12:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rXEgv-0001lR-Q0
 for grub-devel@gnu.org; Tue, 06 Feb 2024 01:12:21 -0500
Received: from mail-lj1-x235.google.com ([2a00:1450:4864:20::235])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rXEgt-0003DO-1E
 for grub-devel@gnu.org; Tue, 06 Feb 2024 01:12:21 -0500
Received: by mail-lj1-x235.google.com with SMTP id
 38308e7fff4ca-2d073b54359so65693281fa.0
 for <grub-devel@gnu.org>; Mon, 05 Feb 2024 22:12:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1707199936; x=1707804736; darn=gnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to;
 bh=BHiSRk0H7yEPr6Hhfo6jkKkVkkM4alBNll5R0wZF1eQ=;
 b=N3bDKFzMc3Vf4IodhZzaIjF153oKIEZftZD6KpgQ3s7hqnas5a23gFUdEP85e0D/x8
 GhA1eVC7ua6ck9EJIi2I674Hjs+iHR+5Le+8Nsx4x7KZ4WVE5bIG5XJwaHytUNPOhAcM
 L8YRmIJvt55C1p2TwYkb5SHrib7m9nFk03afC3k2FyvmUc3z2lxDMlZMQWGFzGCArUMF
 Ak4XRK8olDCMjIqQ12d8filAKgOIsNGkA1D+L0rTcSTyQ+3XYF4qjHGSiAtTctAldxrQ
 NvevvR2jhm6Dnn2r6mU1opntvO2IynfNpTNViZzm9tjqovzrEOVzy8FFfyFXJ12L5NnJ
 DRqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1707199936; x=1707804736;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=BHiSRk0H7yEPr6Hhfo6jkKkVkkM4alBNll5R0wZF1eQ=;
 b=XNKSz+2dd5GLUQccwz42cNXlWkst4zA2alHMT+yBZDcp0C3gaf5Z717GvD3AhdjRa7
 rElV1qnRCyMzTjG0ERYzAfdPG3EXndE5A0JW5sxiepAGmdRNZ+fo6KthAUhumDpwXrAk
 yiHnCMooaar+IeQnbqhJFgCobN8vctcyKPAdOF1UOSiCnup5legjutUIewS++kstPHHU
 DqpiB4o0yFjkK9b0RBJK2Le9IQ9qGkQ0YNEhbW6xffaIlRTRecO49Ag3khlbaLL6kM2Z
 MJPNZm/uIKIH3dcmmis20R0cKr4pdrcRyRH6xMHJeuqICIfu+yr4e1IdBYms7eZwyoM2
 CpBg==
X-Gm-Message-State: AOJu0YwmV0VfydJ0zNJJmpz8zrtmJG15ucnevUVtc983oi6Vv6OoULAa
 khdC+Oa8vTCEaXvgf6ZvwzMvO0KCPF13PQoqxXDxDDK763gumj5Puz8tiUEkMFE=
X-Google-Smtp-Source: AGHT+IHQkOJiShAv1jIvvS9zbHwGMUvP5sj+QQpAv1ix1qZVaHj6qCSgj+yJb4uV/OPLcB9piO3q/w==
X-Received: by 2002:a05:651c:388:b0:2d0:7b53:9330 with SMTP id
 e8-20020a05651c038800b002d07b539330mr656747ljp.14.1707199936280; 
 Mon, 05 Feb 2024 22:12:16 -0800 (PST)
X-Forwarded-Encrypted: i=0;
 AJvYcCV/rkGFHzq/DnH2N0/WIb7EQFtEHoHfx+HicFfeK+OO/EOq3XgqzsUcfk77pRDg1shaMphAOJWvWIYIP4uzyslQugZz/9LgGnDhSJM8rtIiEgnaMMyjbK0B+GTjLmchPPjx5i6f3JIqjoPvMKXy/Z8X1fPiu1iSa9SuxBBPUouS9vfPRqGlC7mFDZoO/2PrnukXd4c+RQFqqYGH//Hlcq/mzLlxb2I4hte43bF2wg34qBWW13uso2rRg4ALJZ4ytlYArPZ+yelopyOAiXPE92YebLMRc53itvmZCUyabe0D/wcdM40hhqYPasd93nFmId2WAyeterG51dQIx4G5fIvJd8rx+wU4XfaICUuTTydLbd5Hhavh6uAKK+yEo/9WWSc0vxQPvHvF
Received: from GaryLaptop (111-240-129-65.dynamic-ip.hinet.net.
 [111.240.129.65]) by smtp.gmail.com with ESMTPSA id
 mm12-20020a1709030a0c00b001d8ceaa1a5bsm943228plb.304.2024.02.05.22.12.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 05 Feb 2024 22:12:15 -0800 (PST)
Date: Tue, 6 Feb 2024 14:12:11 +0800
To: James Bottomley <jejb@linux.ibm.com>
Subject: Re: [PATCH v8 16/22] tpm2: Support authorized policy
Message-ID: <20240206061211.nmri5s6vcjdceh7i@GaryLaptop>
References: <20240116092100.1221-1-glin@suse.com>
 <20240116092100.1221-17-glin@suse.com>
 <65d37bd6431cd8b7071cc92b2ff83d551b221745.camel@linux.ibm.com>
 <20240117081317.rw5cfvgg5yf6joz4@GaryLaptop>
 <20240205072703.fxbqwylzxmp7ejlg@GaryLaptop>
 <88c375f40e90947ee8f345726419fed65eab0842.camel@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <88c375f40e90947ee8f345726419fed65eab0842.camel@linux.ibm.com>
Received-SPF: permerror client-ip=2a00:1450:4864:20::235;
 envelope-from=glin@suse.com; helo=mail-lj1-x235.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, The development of GNU GRUB <grub-devel@gnu.org>,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 Daniel Kiper <daniel.kiper@oracle.com>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com, development@efficientek.com,
 mchang@suse.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBGZWIgMDUsIDIwMjQgYXQgMDg6NDg6NTNBTSArMDAwMCwgSmFtZXMgQm90dG9tbGV5
IHdyb3RlOgo+IE9uIE1vbiwgMjAyNC0wMi0wNSBhdCAxNToyNyArMDgwMCwgR2FyeSBMaW4gdmlh
IEdydWItZGV2ZWwgd3JvdGU6Cj4gPiBPbiBXZWQsIEphbiAxNywgMjAyNCBhdCAwNDoxMzoxN1BN
ICswODAwLCBHYXJ5IExpbiB3cm90ZToKPiA+ID4gT24gVHVlLCBKYW4gMTYsIDIwMjQgYXQgMTA6
Mzk6NDVBTSAtMDUwMCwgSmFtZXMgQm90dG9tbGV5IHdyb3RlOgo+ID4gPiA+IE9uIFR1ZSwgMjAy
NC0wMS0xNiBhdCAxNzoyMCArMDgwMCwgR2FyeSBMaW4gdmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4g
PiA+ID4gWy4uLl0KPiA+ID4gPiA+ICgqMSkKPiA+ID4gPiA+IGh0dHBzOi8vd3d3LmhhbnNlbnBh
cnRuZXJzaGlwLmNvbS9kcmFmdC1ib3R0b21sZXktdHBtMi1rZXlzLmh0bWwKPiA+ID4gPiA+ICgq
MikgaHR0cHM6Ly9naXRodWIuY29tL29raXJjaC9wY3Itb3JhY2xlCj4gPiA+ID4gCj4gPiA+ID4g
SnVzdCBhIGN1cmlvc2l0eSBxdWVzdGlvbiwgYnV0IGhhdmUgeW91IHRlc3RlZCB0aGUKPiA+ID4g
PiBpbnRlcm9wZXJhYmlsaXR5IG9mCj4gPiA+ID4gcGNyLW9yYWNsZSBrZXlzP8KgIEl0IGxvb2tz
IGxpa2UgeW91IGdvdCB0aGUgQVNOIGhlYWRlciBzdHJhaWdodAo+ID4gPiA+IGZyb20KPiA+ID4g
PiBvcGVuc3NsX3RwbTJfZW5naW5lLCBzbyBpdCBzaG91bGQgYWxsIGp1c3Qgd29yaywgYnV0IHZl
cmlmeWluZwo+ID4gPiA+IHRoYXQgdGhlCj4gPiA+ID4gc2VhbC91bnNlYWwgYW5kIHNpZ25fdHBt
Ml9wb2xpY3kgY29tbWFuZHMgZnJvbQo+ID4gPiA+IG9wZW5zc2xfdHBtMl9lbmdpbmU6Cj4gPiA+
ID4gCj4gPiA+ID4gaHR0cHM6Ly9idWlsZC5vcGVuc3VzZS5vcmcvcGFja2FnZS9zaG93L3NlY3Vy
aXR5OnRscy9vcGVuc3NsX3RwbTJfZW5naW5lCj4gPiA+ID4gCj4gPiA+ID4gY2FuIGJlIHVzZWQg
dG8gY3JlYXRlIHNlYWxlZCBrZXlzIGZvciB0aGlzIGNvZGUgd291bGQgbmljZWx5Cj4gPiA+ID4g
dmVyaWZ5Cj4gPiA+ID4gdGhhdC4KPiA+ID4gPiAKPiA+ID4gSSBoYXZlIHRvIGFkbWl0IHRoYXQg
dGhlIGludGVyb3BlcmFiaWxpdHkgaXMgbm90IGNvbnNpZGVyZWQgc2luY2UKPiA+ID4gdGhlCj4g
PiA+IHNlYWxlZCBrZXkgaXMgZGVzaWduZWQgdG8gYmUgb25seSB2YWxpZCBpbiBhIHNob3J0IHdp
bmRvdyBhbmQKPiA+ID4gY2FwcGVkCj4gPiA+IGFmdGVyIGxvYWQgbGludXgga2VybmVsLiBIb3dl
dmVyLCBpdCdkIGJlIG5pY2UgdG8gdmVyaWZ5IHRoZSBmb3JtYXQKPiA+ID4gd2l0aAo+ID4gPiBv
dGhlciBwcm9ncmFtcyBsaWtlIG9wZW5zc2xfdHBtMl9lbmdpbmUuCj4gPiA+IAo+ID4gPiBNeSBw
bGF5Z3JvdW5kIG9mIGdydWIyIGlzIGFuIG9wZW5TVVNFIFR1bWJsZXdlZWQgVk0gYW5kCj4gPiA+
IG9wZW5zc2xfdHBtMl9lbmdpbmUgaXMgYXZhaWxhYmxlLiBXaWxsIGNoZWNrIGlmIHRoZSBrZXkg
ZmlsZSBmcm9tCj4gPiA+IHBjci1vcmFjbGUgd29ya3MgZm9yIG9wZW5zc2xfdHBtMl9lbmdpbmUu
Cj4gPiA+IAo+ID4gSSBkaWQgcXVpY2sgY2hlY2ssIGFuZCB0aGUgbWFqb3IgZGlmZmVyZW5jZSBi
ZXR3ZWVuIHBjci1vcmFjbGUgYW5kCj4gPiBvcGVuc3NsX3RwbTJfZW5naW5lIGlzIHRoZSBhc3N1
bXB0aW9uIG9mIFNSSy4gcGNyLW9yYWNsZSBjaG9vc2UgUlNBCj4gPiAyMDQ4IG9yIGFib3ZlIGZv
ciB0aGUgU1JLIHRlbXBsYXRlIHdoaWxlIG9wZW5zc2xfdHBtMl9lbmdpbmUgYXNzdW1lcwo+ID4g
RUNDIHRvIGJlIHVzZWQgYXMgU1JLLAo+IAo+IFJpZ2h0IHRoYXQncyBiZWNhdXNlIHRoZSBzdGFu
ZGFyZCBzYXlzIHlvdSBoYXZlIHRvIChpbiBzZWN0aW9uIDMuMS42KToKPiAKPiAgICBJZiBhIHBl
cm1hbmVudCBoYW5kbGUgKE1TTyAweDQwKSBpcyBzcGVjaWZpZWQgdGhlbiB0aGUKPiAgICBpbXBs
ZW1lbnRhdGlvbiBNVVNUIHJ1biBUUE0yX0NyZWF0ZVByaW1hcnkgb24gdGhlIGhhbmRsZSB1c2lu
ZyB0aGUKPiAgICBUQ0cgc3BlY2lmaWVkIEVsbGlwdGljIEN1cnZlIHRlbXBsYXRlIFtUQ0ctUHJv
dmlzaW9uXSAoc2VjdGlvbiA3LjUuMQo+ICAgIGZvciB0aGUgU3RvcmFnZSBhbmQgb3RoZXIgc2Vl
ZHMgb3IgNy40LjEgZm9yIHRoZSBlbmRvcnNlbWVudCBzZWVkKQo+ICAgIGZvciB0aGUgTklTVCBQ
LTI1NiBjdXJ2ZSBhbmQgdXNlIHRoZSBwcmltYXJ5IGtleSBzbyBnZW5lcmF0ZWQgYXMgdGhlCj4g
ICAgcGFyZW50Lgo+IApIbW1tLCBJIG92ZXJsb29rZWQgdGhpcyBwYXJ0LgoKPiBJdCB3YXMgZm9y
IHR3byByZWFzb25zOiAxKSBzbyB3ZSBhbGwgZGVyaXZlIHRoZSBzYW1lIHBhcmVudCBmb3IKPiBp
bnRlcm9wZXJhYmlsaXR5IGFuZCAyKSBiZWNhdXNlIHNvbWUgVFBNcyB0YWtlIGZvcmV2ZXIgdG8g
ZGVyaXZlIGFuIFJTQQo+IHByaW1hcnkgKG15IGN1cnJlbnQgb25lIHRha2VzIDdzIGFuZCBteSBw
cmV2aW91cyBvbmUgdG9vayA1MHMpCj4gClRoZSBkZWZhdWx0IHRlbXBsYXRlIG9mIFNSSyBpcyBp
bmhlcml0ZWQgZnJvbSB0aGUgb3JpZ2luYWwgVFBNIHBhdGNoZXMuCkJlc2lkZXMsIHdlIGdvdCBz
b21lIG9waW5pb25zIGFnYWluc3QgRUNDIGR1cmluZyBpbnRlcm5hbCByZXZpZXcsIHNvIFJTQQpy
ZW1haW5zIGRlZmF1bHQuIEFzIGZvciBncnViMiwgdGhlcmUgaXMgYW4gb3B0aW9uIGZvciB0aGUg
U1JLIGFsZ29yaXRobToKCmh0dHBzOi8vZ2l0aHViLmNvbS9sY3AvZ3J1YjIvYmxvYi90cG0yLXVu
bG9jay12OS9ncnViLWNvcmUvdHBtMi9tb2R1bGUuYyNMMTM0LUwxNDUKaHR0cHM6Ly9naXRodWIu
Y29tL2xjcC9ncnViMi9ibG9iL3RwbTItdW5sb2NrLXY5L2dydWItY29yZS90cG0yL2FyZ3MuYyNM
NzktTDEzOAoKU28gdGhhdCB0aGUgdXNlciBjYW4gY2hvb3NlIHRoZSBwcmVmZXJyZWQgU1JLIGFs
Z29yaXRobSBsaWtlIHRoaXM6Cgp0cG0yX2tleV9wcm90ZWN0b3JfaW5pdCAtYSBFQ0NfTklTVF9Q
MjU2IC1UIHNlYWxlZC50cG0KCkFsdGhvdWdoIHRoZSB1c2VyIHN0aWxsIGNhbiBzcGVjaWZ5IHRo
ZSBTUksgdGVtcGxhdGUgd2l0aCB0aGUgcGVyc2lzdGVudApoYW5kbGVzLCBJJ2QgdHJ5IG5vdCB0
byBvY2N1cHkgdGhvc2UgaGFuZGxlcyBzaW5jZSB0aG9zZSBhcmUgbGltaXRlZApyZXNvdXJjZXMu
IElzIGl0IHBvc3NpYmxlIHRvIHJlbGF4IHRoZSBzdGFuZGFyZCBhIGJpdCB0byBhbGxvdyB0aGUg
U1JLIAphbGdvcml0aG0gdG8gYmUgY2hvc2VuPwoKVGhhbmtzLAoKR2FyeSBMaW4KCj4gPiAgYW5k
IG9wZW5zc2xfdHBtMl9lbmdpbmUgZmFpbGVkIHRvIHVuc2VhbCB0aGUga2V5IGZpbGUKPiA+IGNy
ZWF0ZWQgYnkgcGNyLW9yYWNsZS4gQW55d2F5LCBhdCBsZWFzdCAnc2lnbmVkX3RwbTJfcG9saWN5
JyBjYW4gbGlzdAo+ID4gdGhlIHNpZ25lZCBwb2xpY2VzIGluIHRoZSBrZXkuCj4gCj4gQnVzIGlz
IHRoZXJlIGEgcmVhc29uIHdlIHNob3VsZG4ndCBiZSBmdWxseSBpbnRlcm9wZXJhYmxlPwo+IAo+
IEphbWVzCj4gCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
