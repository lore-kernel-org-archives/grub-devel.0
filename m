Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BEB2DCCFA1E
	for <grub-devel@archiver.kernel.org>; Sun,  9 Nov 2025 03:44:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vHwM3-0006Em-RS; Sat, 08 Nov 2025 22:44:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vHwLv-0006Cj-GE
 for grub-devel@gnu.org; Sat, 08 Nov 2025 22:44:36 -0500
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vHwLt-0007ug-GL
 for grub-devel@gnu.org; Sat, 08 Nov 2025 22:44:31 -0500
Received: by mail-ej1-x630.google.com with SMTP id
 a640c23a62f3a-b72cbc24637so357243266b.0
 for <grub-devel@gnu.org>; Sat, 08 Nov 2025 19:44:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1762659867;
 x=1763264667; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=atL9K0ca1/uDk0IoeQHcn1Bi/wfdtDCwf/oogSeainU=;
 b=vOSW8mzvNF1qbETctTJmdSvUB8KDAfCc5e8dnikvKCLAR9mgy6JXhZ1dlNyap5zgpl
 pFEmJ1TOUpJq6Zksy/vcdzS98ztCjHg8dBfiB89Q/D9DjexKT7Q1HhyeETRcp+Iu0KFC
 Mz06QeE7y+AR3qfOLC9pc8C1Vemf/di9wBLLUCKHQYDI7QJ34w8sEqfdOJoc5QFVGpff
 cXYVRu0aqJRdfjX5/SkLNubA5Re0jwMNrphjHmvWWq5/V5/e9D3qREIhducubT19f4DH
 f+IxqhaXBD15SJKyFnVXjEEeXWMwHZCIKxWhdOxRyKE4rT/aeGZZxTXuvchT8PP8+QQc
 3BrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762659868; x=1763264668;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=atL9K0ca1/uDk0IoeQHcn1Bi/wfdtDCwf/oogSeainU=;
 b=pwvoX2kW/s/Y5mbNLfYsTg4Mou0C5bVPiPojMxfFtbDSDz+sH5OGFuf8NLjXDmRVaK
 gzyVSI1ffRsgkK5kM9w1yJTQc4myqNuY4d0NGrRpcMPLdOW28RikYIgr6IxCDolkV4Iq
 d/9NreuxxNHmaZaij0b1r2n22rBECwyUplJ6+XMHHYenxULMvQtgy5rG5uN9f7IuoW74
 AQpU5QAmve82Oldo55zi4qcxpkib9C1GI8VXUmQhnW6BnBZDNp9xmWMTGiGu6ddf6Hfn
 PUig2+2R20jEmk63HH2CGRI4E3cr0mRTNyJDymmB7iArJMZezQY/EQqDqqbUBRsQdDlJ
 umYg==
X-Gm-Message-State: AOJu0YzoITtAOxQ45r2M8EsNAY0ZnazqmfkgtCL7ct5IMFFAdRHZ642L
 CE8QYtd+jrbQ1oPQVwx5+P2qwF7MLpd7yDUJgjEh72w17RJAfgHYAGbdriUhUEKi7rTWos+YIRZ
 b4n0=
X-Gm-Gg: ASbGncvxUcq8wywylHX2WwTfI2HaWBCa0iBq47JjYKA0NzwfY6bj3xBAcYxm6Lz3P4P
 3Q2H/DEJXGg1IeT9K+hUQ/6YDsqj5yue82cTReECvdpW8bgFz5Z/jeLETv7tbvuo19S2/L97o2W
 uLa7oYHBNQoiwrR1LH8dnDd8/nr+b7Xreyzy2XSE4yGfKCAsMb+SjjBzSput04CWpey0ir5RTxK
 akNxySRmpAIf7mQ9HruEl1SJd2qM7MI3Q8c/QhVN7K34oX0NeM9CFEJNJmwfrHUo/H5Inzp4sxi
 QssV8VY2rnKddqidqmu488DNnEGPFVwhNwqcg1W/YagsV8Z/pE4p3hE/XP1oHk5GmW7EjvvQNib
 Fb+8I2nb6W1uyzPyGcvbabLqgHWqyCqLzr+tQBtx5Zziq1HBay2F+d6ptZziRZzMYOJdkMK0KTO
 8QImmtV9Va3sQqziC3SDE=
X-Google-Smtp-Source: AGHT+IFYDdAkoWxaEvZ1bjZeHe418082pTHX1qy1FJ00lyh7WOmG/X8iMN8GijpDa9dwmdxlfHfvQA==
X-Received: by 2002:a17:907:72c1:b0:b70:aa96:6023 with SMTP id
 a640c23a62f3a-b72e033df24mr371460866b.24.1762659867632; 
 Sat, 08 Nov 2025 19:44:27 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-b72bfa112a0sm705136366b.71.2025.11.08.19.44.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 08 Nov 2025 19:44:27 -0800 (PST)
Date: Sat, 8 Nov 2025 21:44:20 -0600
From: Glenn Washburn <development@efficientek.com>
To: Leo Sandoval via Grub-devel <grub-devel@gnu.org>
Cc: development@efficientek.com, Leo Sandoval <lsandova@redhat.com>
Subject: Re: [PATCH 3/3] tests: remove -w param from mkfs.hfsplus
Message-ID: <20251108214420.0ecf3e47@crass-HP-ZBook-15-G2>
In-Reply-To: <20251108213427.4e605df3@crass-HP-ZBook-15-G2>
References: <20250919214516.1693171-1-lsandova@redhat.com>
 <20250919214516.1693171-4-lsandova@redhat.com>
 <20251108213427.4e605df3@crass-HP-ZBook-15-G2>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::630;
 envelope-from=development@efficientek.com; helo=mail-ej1-x630.google.com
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

T24gU2F0LCA4IE5vdiAyMDI1IDIxOjM0OjI3IC0wNjAwCkdsZW5uIFdhc2hidXJuIDxkZXZlbG9w
bWVudEBlZmZpY2llbnRlay5jb20+IHdyb3RlOgoKPiBPbiBGcmksIDE5IFNlcCAyMDI1IDE1OjQ1
OjA1IC0wNjAwCj4gTGVvIFNhbmRvdmFsIHZpYSBHcnViLWRldmVsIDxncnViLWRldmVsQGdudS5v
cmc+IHdyb3RlOgo+IAo+ID4gQXBwYXJlbnRseSB0aGUgbWFuIHBhZ2UgaXMgb3V0ZGF0ZWQgYmVj
YXVzZSB0aGUgb3B0aW9uICctdycgaXMgc2hvd24KPiA+IGJ1dCBub3Qgb24gJ21rZnMuaGZzcGx1
cyAtLXVzYWdlJy4gQWNjb3JkaW5nIHRvIEdlbWluaQo+ID4gCj4gPiAgICAgVGhlIC13IG9wdGlv
biBpcyB1c2VkdG8gYWRkIGFuIEhGUyB3cmFwcGVyIGFyb3VuZCBhbiBIRlMgUGx1cyBmaWxlCj4g
PiAgICAgc3lzdGVtLCB3aGljaCBpcyBzb21ldGltZXMgcmVxdWlyZWQgZm9yIGNvbXBhdGliaWxp
dHkgd2l0aCBvbGRlcgo+ID4gICAgIE1hYyBPUyA5IHN5c3RlbXMuIEhvd2V2ZXIsIHRoaXMgaXMg
bm90IGEgc3RhbmRhcmQgb3IgY29tbW9ubHkgdXNlZAo+ID4gICAgIG9wdGlvbiBhbmQgbWF5IG5v
dCBiZSBhdmFpbGFibGUgaW4gYWxsIHZlcnNpb25zIG9mIHRoZSBoZnNwcm9ncyBwYWNrYWdlLAo+
ID4gICAgIGVzcGVjaWFsbHkgb24gTGludXguCj4gCj4gU28/IFRoaXMgaXMgbm90IGEgcmVhc29u
IHRvIG5vdCB0ZXN0IGZvciBzb21ldGhpbmcuIFRoZSB0ZXN0cyBhcmUgbWVhbnQKPiB0byBfdGVz
dF8gR1JVQiwgbm90IHRvIGJlIG5ldXRlcmVkIHRoZSBsb3dlc3QgY29tbW9uIGRlbm9taW5hdG9y
IHNvCj4gdGhleSBjYW4gYmUgcnVuIHN1Y2Nlc3NmdWxseSBvbiBldmVyeSBPUy4gVW5sZXNzIHNv
bWV0aGluZyBoYXMgY2hhbmdlZAo+IHJlY2VudGx5LCBteSB1bmRlcnN0YW5kaW5nIGlzIHRoYXQg
dGhlIHRlc3RzIGFyZSBvbmx5IG9mZmljaWFsbHkKPiBzdXBwb3J0ZWQgb24gRGViaWFuLiBFdmVu
IG9uIERlYmlhbiB0aGVyZSBhcmUgaXNzdWVzLCBiZWNhdXNlIHRoZXkKPiBuZXV0ZXJlZCB0aGVp
ciBoZnMtcHJvZ3Mgc28gd2UgY2FuJ3QgdGVzdCBoZnMgZnVsbHkgb24gbmV3ZXIgRGViaWFucy4K
PiAKPiA+IAo+ID4gU2lnbmVkLW9mZi1ieTogTGVvIFNhbmRvdmFsIDxsc2FuZG92YUByZWRoYXQu
Y29tPgo+ID4gLS0tCj4gPiAgdGVzdHMvdXRpbC9ncnViLWZzLXRlc3Rlci5pbiB8IDIgKy0KPiA+
ICAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKPiA+IAo+ID4g
ZGlmZiAtLWdpdCBhL3Rlc3RzL3V0aWwvZ3J1Yi1mcy10ZXN0ZXIuaW4gYi90ZXN0cy91dGlsL2dy
dWItZnMtdGVzdGVyLmluCj4gPiBpbmRleCBjYWM1OGRhZmE4Li41OTliNWYxNzYyIDEwMDY0NAo+
ID4gLS0tIGEvdGVzdHMvdXRpbC9ncnViLWZzLXRlc3Rlci5pbgo+ID4gKysrIGIvdGVzdHMvdXRp
bC9ncnViLWZzLXRlc3Rlci5pbgo+ID4gQEAgLTcyNyw3ICs3MjcsNyBAQCBmb3IgTE9HU0VDU0la
RSBpbiAkKHJhbmdlICIkTUlOTE9HU0VDU0laRSIgIiRNQVhMT0dTRUNTSVpFIiAxKTsgZG8KPiA+
ICAJCSAgICAibWtmcy5oZnNwbHVzIiAtYiAkQkxLU0laRSAtdiAiJEZTTEFCRUwiICIke01PVU5U
REVWSUNFfSIKPiA+ICAJCSAgICBkZCBpZj0vZGV2L3VyYW5kb20gb2Y9IiR7TU9VTlRERVZJQ0V9
IiBicz0xIHNlZWs9JCgoMHg0NjgpKSBjb252PW5vdHJ1bmMgY291bnQ9OCA7Owo+ID4gIAkJeCJo
ZnNwbHVzX3dyYXAiKQo+ID4gLQkJICAgICJta2ZzLmhmc3BsdXMiIC13IC1iICRCTEtTSVpFIC12
ICIkRlNMQUJFTCIgIiR7TU9VTlRERVZJQ0V9Igo+ID4gKwkJICAgICJta2ZzLmhmc3BsdXMiIC1i
ICRCTEtTSVpFIC12ICIkRlNMQUJFTCIgIiR7TU9VTlRERVZJQ0V9Igo+IAo+IFRoaXMgaXMgbm90
IGEgZ29vZCBjaGFuZ2UuIE5vdGljZSB0aGF0IG5vdyB0aGUgdGVzdCBpcyB0aGUgc2FtZSBhcyB0
aGUKPiBvbmUgYWJvdmUuIFRoaXMgdGVzdCBzcGVjaWZpY2FsbHkgdGVzdHMgdGhhdCBhbiBIRlMr
IHdyYXBwZWQgbGlrZSB0aGlzCj4gcGFzc2VzIHRoZSBmaWxlc3lzdGVtIHRlc3QuIFRoYXQgaXMg
dGhhdCBHUlVCIHN1cHBvcnRzIHRoZXNlIHR5cGVzIG9mCj4gZmlsZXN5c3RlbXMuIFRoaXMgY2hh
bmdlIGluZGljYXRlcyB0aGF0IHRoZSB0ZXN0cyBhcmUgdGVzdGluZyBzdWNoIGEKPiBzY2VuYXJp
bywgYnV0IGlzIGFjdHVhbGx5IHRlc3Rpbmcgc29tZXRoaW5nIGVsc2UuIFNvIGVpdGhlciB3ZSBy
ZW1vdmUKPiB0aGlzIHRlc3Qgb3Igd2UgY29udGludWUgdGVzdGluZyBmb3IgdGhpcy4gQnV0IGRl
ZmluaXRlbHkgZG8gbm90Cj4gcHJldGVuZCB0byB0ZXN0IGZvciBzb21ldGhpbmcgYW5kIGRvIHNv
bWV0aGluZyBlbHNlLgo+IAo+IEkgYmVsaWV2ZSB0aGlzIHN0aWxsIHdvcmtzIGluIERlYmlhbiwg
c28gcGVyaGFwcyBSZWRoYXQgc2hvdWxkIGluY2x1ZGUKPiBEZWJpYW4ncyBjaGFuZ2VzIHRoYXQg
bWFrZSAtdyB3b3JrLgo+IAo+IE9uZSBpZGVhLCB3aGljaCBoYXMgaXRzIHNob3J0IGNvbWluZ3Ms
IHdvdWxkIGJlIHRvIGNyZWF0ZSBhbiBmcyBpbWFnZQo+IGFuZCB1c2UgdGhhdCwgaW5zdGVhZCBv
ZiByZXF1aXJpbmcgdGVzdGluZyBlbnZpcm9ubWVudHMgdG8gYnVpbGQgdGhlaXIKPiBvd24gaW1h
Z2UuCgpZaWtlcyEgVG9vIGxhdGUsIGFscmVhZHkgYmVlbiBjb21taXR0ZWQuIFRoaXMgc2hvdWxk
IGJlIHJldmVydGVkLCBhcyBpdAp3b3JrcyBvbiBEZWJpYW4gMTEsIHdoaWNoIGlzIG9mZmljaWFs
bHkgc3VwcG9ydGVkLiBJJ2Qgd2VsY29tZSBwYXRjaGVzCnRoYXQgaW1wcm92ZSB0aGlzIGZvciBv
dGhlciBPU2VzL2Rpc3Ryb3MsIHdpdGhvdXQgcmVtb3ZpbmcgdGhlIHRlc3QuCgpHbGVubgoKPiAK
PiA+ICAJCSAgICBkZCBpZj0vZGV2L3VyYW5kb20gb2Y9IiR7TU9VTlRERVZJQ0V9IiBicz0xIHNl
ZWs9JCgoMHg0NjgpKSBjb252PW5vdHJ1bmMgY291bnQ9OAo+ID4gIAkJICAgIE1PVU5URlM9Imhm
c3BsdXMiOzsKPiA+ICAJCXgiaGZzcGx1c19jYXNlc2VucyIpCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnVi
LWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1
Yi1kZXZlbAo=
