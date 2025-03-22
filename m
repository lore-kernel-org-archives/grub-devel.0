Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 696B8C36001
	for <grub-devel@archiver.kernel.org>; Sat, 22 Mar 2025 00:19:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tvma7-0007bc-6e; Fri, 21 Mar 2025 20:19:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1tvma5-0007bS-RW
 for grub-devel@gnu.org; Fri, 21 Mar 2025 20:19:17 -0400
Received: from mail-ej1-x62c.google.com ([2a00:1450:4864:20::62c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1tvma4-0005hD-2T
 for grub-devel@gnu.org; Fri, 21 Mar 2025 20:19:17 -0400
Received: by mail-ej1-x62c.google.com with SMTP id
 a640c23a62f3a-ac28e66c0e1so386743066b.0
 for <grub-devel@gnu.org>; Fri, 21 Mar 2025 17:19:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1742602753; x=1743207553; darn=gnu.org;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=BJoo+kEZxpisJo0gtzwuhQOacJtm2A7S0YU3MIalaKw=;
 b=Eaecfym0P8EvnkXLp62pnWQUVL4AN2wipckDPNLeCik3sS0bxWa2EO7YXab43/fIwC
 d99DmWiFSrpWAb4zOAocgiNvkLN50W45UJKbHU0PYZi7lUX81RIseOaEw6hECQSvkv5y
 l8ua6CKPJOne7pQyuQ7BvCqfa05z/1k+49koOn06Spgd81T5tssJ28/0Vl5CMsBGveTB
 z6BF2zqfS0TBhf6w35Aa0+Georys6Gr+uoLICzbtl6XTaamiH77vukWJPjeGWRQNwgpG
 3Xa2oR05rUw1AWFJ6eDRz/U8txrOwu3dbVfuYcCuRcCIxNmFyuOCR4EYEO7TjMbpU5Mx
 eM6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1742602753; x=1743207553;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=BJoo+kEZxpisJo0gtzwuhQOacJtm2A7S0YU3MIalaKw=;
 b=V9LU4g2jz7zJL/o75ZuVMwG1+xA5TYgZLPbUUZZCMrTTEDyNVi1jxjbf86V/RQ4Rwl
 TYKhaiQOcUXSrxSdHDky2+FELHl7AHfzRSBt82dGG+3Wtp8Myu8zP2rDpRzC9JjGRyHB
 KAr+v5xU5X+3mX/Df5PDMDnfJAuSjTWdWdI8zr1CWa9oytZWXtS+gEtxLvIKD4rPlgvd
 Wl+/a5Dr04vF0jla24sfczh24CwgoBXB2qj2B4reAGxUtDVmUGhhknkgVCElxO1IhTk4
 nJwpxYS9oaftS9h49z0V1QmbWeG6MyvxaswWx5FFcTfKLg6I+VKeRTzXL3pykEkhaMV+
 Cppg==
X-Gm-Message-State: AOJu0YxltFQEiYNR5THX5VHxJ/DHLb7hEv8UvZzpN4tXg9rauW1oF0K1
 zzqOyBc9tpNUAqXOQ6P6YGmsMEC3xBHc/vrU24qWqAnDhG1L2WhuTkZuSNbtziJfNLTQ8k4Olvf
 OL3CJT4KlS1wF1IL03QmO6ybQVVPm+wc1
X-Gm-Gg: ASbGnctwjQZMSSQocCUhWHli85UHDIOQajI3VLpgGb9vfNo4B6CprLPlGvSQwmR5XSR
 PrtFZxm9VQH50TF1XGaXYN/2KLS2RAcOCZy1F9L7/Cpyspl5e4uxnd1JKPVqEkHC2/aR0BwBWal
 UYdd6ayVT+VnrFXft3EulDIHDTk8bg18R6fVc3DXM=
X-Google-Smtp-Source: AGHT+IG/A+kJg9XM7e9QzzjrC9dHfxZ9OE0zDMWVa+SNtT27GkvpcUYaCbuSIPrz0Oxb3lpaCw+C/T+Ch+dDtDuIfyc=
X-Received: by 2002:a17:907:3d8b:b0:ac3:d3e9:b4db with SMTP id
 a640c23a62f3a-ac3f251f301mr479126666b.51.1742602752732; Fri, 21 Mar 2025
 17:19:12 -0700 (PDT)
MIME-Version: 1.0
References: <CAEaD8JPf2yn4CHVz6gogKqr7sbS+rgoDT8AHQ2wkq7oLG-RU3A@mail.gmail.com>
In-Reply-To: <CAEaD8JPf2yn4CHVz6gogKqr7sbS+rgoDT8AHQ2wkq7oLG-RU3A@mail.gmail.com>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Fri, 21 Mar 2025 19:19:01 -0500
X-Gm-Features: AQ5f1JpP0ooAI8-UJ_U7jh1eJJOB6wzt01Kgi0dyeHRC4OS27TV28v0u_cLtxQI
Message-ID: <CA+04=DZ0=uDrB1WjE35FevNGQeRfYJGzFznAb99jixvtGKUD-g@mail.gmail.com>
Subject: Re: [RFC] Rust in GRUB
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::62c;
 envelope-from=adhamilt@gmail.com; helo=mail-ej1-x62c.google.com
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

SGVsbG8sCgpQZXJzb25hbGx5LCBJIHJlYWxseSBsaWtlIHRoaXMgaWRlYS4KCkknbSBub3QgeWV0
IGEgUnVzdCBwcm9ncmFtbWVyIGJ1dCBJIGFtIGhhcHB5IHRvIGxlYXJuLi4uIGFuZCBwZXJoYXBz
CnRoZXJlIGFyZSBvdGhlcnMgbGlrZSBtZSB0aGF0IHdvdWxkIHRha2UgdGhpcyBhcyBhbiBvcHBv
cnR1bml0eSB0bwpsZWFybiB3aGlsZSBkb2luZyBzb21ldGhpbmcgbGlrZSBwb3J0aW5nIGEgR3J1
YiBtb2R1bGUgZnJvbSBDIHRvIFJ1c3QKaWYgd2UgaGFkIHRoYXQgZnJhbWV3b3JrIGluIHBsYWNl
LgoKSXQgc2VlbXMgbGlrZSBhIG5pY2Ugd2F5IHRvIGhvcGVmdWxseSBlbGltaW5hdGUgb3IgcmVk
dWNlIGNlcnRhaW4Ka2luZHMgb2YgYnVncyBhcyB3ZWxsLgoKSXQgbWF5IGFsc28gYmUgYSBuaWNl
IG9wcG9ydHVuaXR5IHRvIG1ha2Ugc29tZSBjb21tb24gcHJvY2Vzc2VzIHdpdGgKdGhlIFJ1c3Qg
Y29tbXVuaXR5IGxpa2UgcGVyaGFwcyB1c2luZyBydXN0Zm10IGFzIHRoZSBjb2Rpbmcgc3RhbmRh
cmQKdG8gcmVkdWNlIGJ1cmRlbiBvbiBkZXZlbG9wZXJzIGFuZCBtYWludGFpbmVycyB0byBkZWFs
IHdpdGggZm9ybWF0dGluZwphbmQgZm9jdXMgb24gZnVuY3Rpb25hbGl0eS4KCkkgbGlrZSB0aGF0
IHlvdSBoYXZlIGEgc21hbGwgZGVtbyBtb2R1bGUgYXMgd2VsbCBpbiB3aGF0IHlvdSBkaWQsIGl0
CnNob3dzIGEgbmljZSBzdGFydGluZyBwb2ludCBmb3IgcGVvcGxlIHdhbnRpbmcgdG8gdGFrZSBv
biBhIG1vZHVsZSBpZgp0aGlzIGdhaW5zIHRyYWN0aW9uIGxpa2UgSSBob3BlIGl0IHdpbGwuCgpU
aGFua3MhCkFuZHJldwoKT24gRnJpLCBNYXIgMjEsIDIwMjUgYXQgMzo1M+KAr1BNIFZsYWRpbWly
ICdwaGNvZGVyJyBTZXJiaW5lbmtvCjxwaGNvZGVyQGdtYWlsLmNvbT4gd3JvdGU6Cj4KPiBIZWxs
bywgSSB3YXMgcGxheWluZyB3aXRoIGFkZGluZyBSdXN0IGVtYmVkZGVkIGluIEdSVUIuIEnigJl2
ZSBwdXNoZWQgcmVzdWx0cyB0byAyIHJlcG9zOgo+IE1vZHVsZSBnb2VzIHRvIGh0dHBzOi8vZ2l0
aHViLmNvbS9waGNvZGVyL2dydWItcnVzdC1oZWxsby90cmVlL21hc3Rlcgo+IENoYW5nZXMgaW4g
R1JVQiBhcmUgZm91bmQgYXQgaHR0cHM6Ly9naXRodWIuY29tL3BoY29kZXIvR1JVQi90cmVlL3J1
c3QKPiBOb3RlcyBvbiBpbXBsZW1lbnRhdGlvbjoKPiBPbmx5IGkzODYtcGMgaXMgaW1wbGVtZW50
ZWQgcmlnaHQgbm93IGJ1dCBpdOKAmXMgbm90IGEgdGVjaG5pY2FsIGxpbWl0LCBqdXN0IG90aGVy
cyBhcmUgbm90IGltcGxlbWVudGVkIHlldC4KPiBJIGNoYW5nZWQgR1JVQiB0byB1c2UgRVRfRFlO
ICguc28pIGJpbmFyaWVzIGFzIG1vZHVsZXMgaW5zdGVhZCBvZiBFVF9SRUwgKC5vKS4KPiBJIGRp
c2FibGVkIG1yZWdwYXJtPTMuIC1aIHJlZ3Bhcm09MyBpbiBSdXN0IGdlbmVyYWxseSB3b3JrcyBi
dXQgdGhlIGNhbGxzIHRvIG1lbWNweSgpIHN0aWxsIHVzZXMgcmVncGFybT0wIGNhbGxpbmcgY29u
dmVudGlvbi4gUGVyaGFwcyBpdOKAmXMgYSBidWcgb24gUnVzdCBzaWRlLCBwZXJoYXBzIHdlIG5l
ZWQgYW4gYWRhcHRlciBvbiBvdXIgc2lkZS4KPiBJdOKAmXMgY29tcGlsZWQgd2l0aCBwYW5pYz1h
Ym9ydC4gVW53aW5kaW5nIHBhbmljcyByZXF1aXJlIHJ1c3RfZWhfcGVyc29uYWxpdHkgdGhhdCBp
c27igJl0IGltcGxlbWVudGVkIHlldC4KPiBzcmMvbGliLnJzIGlzIGFuIGV4YW1wbGUgb2YgaGVs
bG8gd29ybGQgYW5kIGdydWJfbGliLnJzIGlzIGEgZ3J1Yi1ydXN0IGFkYXB0ZXIuIElkZWFsbHkg
dGhleSBzaG91bGQgYmUgaW4gc2VwYXJhdGUgY3JhdGVzCj4gRXZlcnkgbW9kdWxlIG5vdyBwdWxs
cyBpbiBydXN0IHJ1bnRpbWUuIElkayBob3cgdG8gc3dpdGNoIHRvIGEgc2hhcmVkIHJ1bnRpbWUK
PiBDb25zaWRlciBpdCBtb3JlIGFuIGV4cGVyaW1lbnQgYW5kIHJlcXVlc3QgZm9yIGNvbW1lbnRz
IHRoYW4gYSB3b3JraW5nIHByb2R1Y3QuIEkgd291bGQgYmUgaW50ZXJlc3RlZCB0byBoZWFyIGFu
eSBjb21tZW50cy4gRXNwZWNpYWxseSBpdOKAmXMgaW50ZXJlc3RpbmcgdG8gaGVhciBmcm9tIFJ1
c3QgZm9sa3MgYXMgdG8gaG93IHRvIG1ha2UgaXQgbW9yZSBpZGlvbWF0aWMgUnVzdC4KPgo+IF9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCj4gR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKPiBHcnViLWRldmVsQGdudS5vcmcKPiBodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
