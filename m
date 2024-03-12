Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 879A7C54E58
	for <grub-devel@archiver.kernel.org>; Tue, 12 Mar 2024 08:42:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rjxhs-0007w4-15; Tue, 12 Mar 2024 04:41:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rjxhp-0007vf-0T
 for grub-devel@gnu.org; Tue, 12 Mar 2024 04:41:53 -0400
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rjxhm-0004Ok-P1
 for grub-devel@gnu.org; Tue, 12 Mar 2024 04:41:52 -0400
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-33ddd1624beso3106802f8f.1
 for <grub-devel@gnu.org>; Tue, 12 Mar 2024 01:41:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1710232908; x=1710837708; darn=gnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to;
 bh=8BdtHw9+S12QRnUUzeyV6oFkhcnOnD1Adft9N7GzI0c=;
 b=c0efjjxtA8S0vI/BGfngrmNNd6INHs/+tVmOTm12n3JML83TgUJ3RkHIVtPnElFeMN
 +NNTTZJy1E0eZOS47VDbgqmbbOQBeCsEE/46dgKxfSWWkv/zB+2F3YbIa1yUzJIVbEA7
 UqNumU7ixaxPy8+Ogdk2Yzw0+Nk2wVyP3nv5tvg2IZZscjLQf64jtjA0oBxNepn4p1LA
 ZKOeQ9oCDDZrdbXRNL4mRknl8eVGzXHVeEVWAP7AtFrfDYNhQjYFeYak5jDEXl/7N1wa
 KseAxWWEyDaJ+0NNShxh38bmgPA8Xs6aFEA45B4xr4wsLgTt6dy8hQRhnG2c5c23fg3p
 UU2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1710232908; x=1710837708;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=8BdtHw9+S12QRnUUzeyV6oFkhcnOnD1Adft9N7GzI0c=;
 b=UCSZgLUJQJ+Jb0B/Udxg+kKGNbo8e8ZVPkWJFITjiBwvbhsYMP2o3CtrzZJwpQTPXv
 5i0PMM9/R4NDsz+R+74PXEh8HFdV3F88ugX7ZrNEfSpgnC3b+rHPRrvKtuAnjnq38Hf1
 ygtPcXrZ0/ZzwSa/LGnpnTxONAIVUOO54Q2e9nmgSMbJEXHhLMl9Nlq90D2dLw4M2DSX
 Nt6QOTPFCZZrOYPi1qslX9Dlb0a4lXhnS1O89yJ6+/1XFu6mPw4KorNQZwKlOAB4bCvv
 8+MIwCl0H9E1cSpUSVB1RgqgGoMtwuoejmeKcKROjtHETyei/oA+2rJ1OLntQR4ZaJ0b
 SMdg==
X-Gm-Message-State: AOJu0YwMj3WRGP84fZUOq0iYusTfZPPXanfLJE5mdps6/Bqn4cKpgyRJ
 zIoMTQXaGKqHSWkA7BBb6Esh1dhlZH9MTKL7zpXvSLnJQQbg+69jJmS28e4/HN8=
X-Google-Smtp-Source: AGHT+IHu2faeN9SMTOM77pwZugJNlnPVWlBqNypEQdgnUf/9qnBq2T4qf7VUgW0mUefhk0ynpj9MCQ==
X-Received: by 2002:adf:b313:0:b0:33e:9adf:1d60 with SMTP id
 j19-20020adfb313000000b0033e9adf1d60mr3380573wrd.6.1710232908436; 
 Tue, 12 Mar 2024 01:41:48 -0700 (PDT)
Received: from GaryLaptop (111-240-136-38.dynamic-ip.hinet.net.
 [111.240.136.38]) by smtp.gmail.com with ESMTPSA id
 kz16-20020a170902f9d000b001db9c3d6506sm6130117plb.209.2024.03.12.01.41.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 12 Mar 2024 01:41:48 -0700 (PDT)
Date: Tue, 12 Mar 2024 16:41:44 +0800
To: Yong Huang <yong.huang@smartx.com>
Subject: Re: [PATCH RFC 0/2] use confidential computing provisioned secrets
 for disk decryption
Message-ID: <20240312084144.hrrfsnlwuop2rskr@GaryLaptop>
References: <cover.1710208174.git.yong.huang@smartx.com>
 <20240312072825.qpzbxyxxssh4vvxc@GaryLaptop>
 <CAK9dgmbbDaFfNBax6+1MOrjD=Fds3S_zG+Z+iOhjokVc_b29RA@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAK9dgmbbDaFfNBax6+1MOrjD=Fds3S_zG+Z+iOhjokVc_b29RA@mail.gmail.com>
Received-SPF: permerror client-ip=2a00:1450:4864:20::42d;
 envelope-from=glin@suse.com; helo=mail-wr1-x42d.google.com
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
 James Bottomley <jejb@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBNYXIgMTIsIDIwMjQgYXQgMDQ6MDA6MDJQTSArMDgwMCwgWW9uZyBIdWFuZyB3cm90
ZToKPiBPbiBUdWUsIE1hciAxMiwgMjAyNCBhdCAzOjI44oCvUE0gR2FyeSBMaW4gPGdsaW5Ac3Vz
ZS5jb20+IHdyb3RlOgo+IAo+ID4gT24gVHVlLCBNYXIgMTIsIDIwMjQgYXQgMTE6MDM6MTdBTSAr
MDgwMCwgSHltYW4gSHVhbmcgd3JvdGU6Cj4gPiBIaSBIeW1hbiwKPiA+Cj4gPiA+IFRoaXMgcGF0
Y2hzZXQgYWltcyB0byBzdXBwbGVtZW50IEphbWVzJ3MgcHJldmlvdXMgd29yaywgcGxlYXNlIHJl
ZmVyIHRvCj4gPiA+IHRoZSBmb2xsb3dpbmcgbGluayBmb3IgZGV0YWlsczoKPiA+ID4gaHR0cHM6
Ly9saXN0cy5nbnUub3JnL2FyY2hpdmUvaHRtbC9ncnViLWRldmVsLzIwMjAtMTIvbXNnMDAyNTcu
aHRtbAo+ID4gPgo+ID4gPiBUaGUgYWx0ZXJhdGlvbnMgbGlzdGVkIGJlbG93IHdlcmUgbWFkZSBp
biBsaWdodCBvZiBlYXJsaWVyIHJlc2VhcmNoOgo+ID4gPiAxLiBBcyBHbGVubiBhZHZpc2VkLCBy
ZW1vdmUgdGhlIGZpcnN0IGNvbW1pdCAoW1BBVENIIHYzIDEvM10gY3J5cHRvZGlzazoKPiA+ID4g
ICAgbWFrZSB0aGUgcGFzc3dvcmQgZ2V0dGVyIGFuZCBhZGRpdGlvbmFsIGFyZ3VtZW50IHRvIHJl
Y292ZXJfa2V5KSB3aGlsZQo+ID4gPiAgICBtYWludGFpbmluZyB0aGUgb3JpZ2luYWwgcmVjb3Zl
ciBrZXkgZnVuY3Rpb24gZGVjbGFyYXRpb24uCj4gPiA+Cj4gPiA+IDIuIFRvIGRlY3J5cHQgdGhl
IGRpc2ssIHVzZSB0aGUgcGFzc3dvcmQgdGhhdCB3YXMgcmV0cmlldmVkIGZyb20gdGhlIEVGSQo+
ID4gPiAgICBzZWNyZXQgYXJlYSBhbmQgc3RvcmUgaXQgaW4gdGhlIGtleV9kYXRhIGZpZWxkIG9m
IHRoZQo+ID4gPiAgICBncnViX2NyeXB0b21vdW50X2FyZ3NfdC4gVGhlbiwgcGFzcyB0aGUgcGFz
c3dvcmQgdG8gdGhlCj4gPiA+ICAgIGdydWJfY3J5cHRvZGlza19zY2FuX2RldmljZSBmdW5jdGlv
bi4KPiA+ID4KPiA+ID4gMy4gTW9kaWZ5IHRoZSBwdXQgbWV0aG9kJ3MgZnVuY3Rpb24gZGVmaW5p
dGlvbiBpbiBzdHJ1Y3QKPiA+ID4gICAgZ3J1Yl9zZWNyZXRfZW50cnksIGFuZCB1c2UgZ3J1Yl9l
cnJubyB0byBsb2cgbWV0aG9kIGVycm9ycy4KPiA+ID4KPiA+ID4gV2UgdXBsb2FkZWQgdGhpcyBz
ZXJpZXMgd2l0aCB0aGUgaW50ZW50aW9uIG9mIHJlY2VpdmluZyBmZWVkYmFjaywgYXMKPiA+ID4g
dGhlIHRpdGxlIHN1Z2dlc3RzLiBBbnkgc3VnZ2VzdGlvbnMgYW5kIGZlZWRiYWNrIHJlZ2FyZGlu
ZyB0aGlzIHBhdGNoc2V0Cj4gPiA+IGFyZSB3ZWxjb20uCj4gPiA+Cj4gPiBJJ20gd29ya2luZyBv
biBkaXNrIHVubG9ja2luZyB3aXRoIFRQTTIgYW5kIGl0J3MgYSBiaXQgc2ltaWxhciB0byB5b3Vy
Cj4gPiB3b3JrLiBIZXJlIGlzIG15IHY5IHBhdGNoc2V0Ogo+ID4gaHR0cHM6Ly9saXN0cy5nbnUu
b3JnL2FyY2hpdmUvaHRtbC9ncnViLWRldmVsLzIwMjQtMDIvbXNnMDAwMDcuaHRtbAo+ID4KPiA+
IFRoZSBvcmlnaW5hbCBwYXRjaCBhdXRob3IsIEhlcm1hbiwgaW50cm9kdWNlZCB0aGUga2V5IHBy
b3RlY3RvcnMKPiA+IGZyYW1ld29yaywgYW5kIGl0IG1heSBiZSB1c2VmdWwgaW4geW91ciBjYXNl
Ogo+ID4KPiBJIHRha2UgaXQgdGhhdCB0aGUgQU1EIFNFViBzZWNyZXQgaW5qZWN0IGNhbiBiZSBp
bXBsZW1lbnRlZCB1c2luZwo+IHRoZSBrZXkgcHJvdGVjdG9yIGZyYW1ld29yayBmZWF0dXJlIG9u
Y2UgaXQncyByZWFkeT8KPiAKVGhhdCdzIG15IGZpcnN0IGltcHJlc3Npb24uIFRoZSBrZXkgcHJv
dGVjdG9yIGZyYW1ld29yayBnb2VzIHRocm91Z2ggdGhlCnJlZ2lzdGVyZWQgbGlzdCBhbmQgcHJv
dmlkZXMgdGhlIHBhc3N3b3JkIGZyb20gdGhlIHNwZWNpZmllZCBwcm90ZWN0b3IsCmFuZCBpdCBs
b29rcyBzaW1pbGFyIHRvIHlvdXIgcGF0Y2guCgo+ID4KPiA+IC0ga2V5IHByb3RlY3RvcnMgZnJh
bWV3b3JrCj4gPiAgIGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9hcmNoaXZlL2h0bWwvZ3J1Yi1kZXZl
bC8yMDI0LTAyL21zZzAwMDE0Lmh0bWwKPiA+IC0gY3J5cHRvZGlzayBjaGFuZ2UKPiA+ICAgaHR0
cHM6Ly9saXN0cy5nbnUub3JnL2FyY2hpdmUvaHRtbC9ncnViLWRldmVsLzIwMjQtMDIvbXNnMDAw
MTYuaHRtbAo+IAo+IAo+IFNvLCBTaG91bGQgSSBwb3N0IHZlcnNpb24gMiBhbmQgcmViYXNlIG9u
IHRoZSBwYXRjaHNldCB0aGVuPwo+IApJZiB5b3UgZmluZCBpdCdzIHJlYXNvbmFibGUgdG8gdXNl
IHRoZSBrZXkgcHJvdGVjdG9yIGZyYW1ld29yaywgdGhlbiB5ZXMgOikKClRoYW5rcywKCkdhcnkg
TGluCgo+IAo+ID4KPiA+IC0gVFBNMiBrZXkgcHJvdGVjdG9yCj4gPiAgIGh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9hcmNoaXZlL2h0bWwvZ3J1Yi1kZXZlbC8yMDI0LTAyL21zZzAwMDE3Lmh0bWwKPiA+
Cj4gPiBJbiBzaG9ydCwgaXQgdW5sb2NrcyB0aGUgZGlzayB3aXRoIHRoZSBjb21tYW5kcyBsaWtl
IHRoaXM6Cj4gPgo+ID4gICB0cG0yX2tleV9wcm90ZWN0b3JfaW5pdCAtLXRwbTJrZXk9KGhkMCxn
cHQxKS9lZmkvZ3J1YjIvc2VhbGVkLTEudHBtCj4gPiAgIGNyeXB0b21vdW50IC11IDxQQVJUMV9V
VUlEPiAtUCB0cG0yCj4gPgo+ID4gTWF5YmUgd2UgY2FuIHdvcmsgdG9nZXRoZXIgdG8gc3VwcG9y
dCB2YXJpb3VzIGRpc2sgdW5sb2NraW5nIG1lY2hhbmlzbXMuCj4gPgo+IAo+IFN1cmUsIG9mIGNv
dXJzZSwgeWVzLgo+IAo+IAo+ID4gQ2hlZXJzLAo+ID4KPiA+IEdhcnkgTGluCj4gPgo+ID4gPiBU
aGFua3MsCj4gPiA+Cj4gPiA+IFlvbmcKPiA+ID4KPiA+ID4gSHltYW4gSHVhbmcgKDIpOgo+ID4g
PiAgIGNyeXB0b2Rpc2s6IGFkZCBPUyBwcm92aWRlZCBzZWNyZXQgc3VwcG9ydAo+ID4gPiAgIGVm
aTogQWRkIEFQSSBmb3IgcmV0cmlldmluZyB0aGUgRUZJIHNlY3JldCBmb3IgY3J5cHRvZGlzawo+
ID4gPgo+ID4gPiAgZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmICAgIHwgICA4ICsrKwo+ID4g
PiAgZ3J1Yi1jb3JlL2Rpc2svY3J5cHRvZGlzay5jICAgIHwgIDQ5ICsrKysrKysrKysrKy0KPiA+
ID4gIGdydWItY29yZS9kaXNrL2VmaS9lZmlzZWNyZXQuYyB8IDEyMyArKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysKPiA+ID4gIGluY2x1ZGUvZ3J1Yi9jcnlwdG9kaXNrLmggICAgICB8
ICAxNCArKysrCj4gPiA+ICBpbmNsdWRlL2dydWIvZWZpL2FwaS5oICAgICAgICAgfCAgMTUgKysr
Kwo+ID4gPiAgNSBmaWxlcyBjaGFuZ2VkLCAyMDYgaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMo
LSkKPiA+ID4gIGNyZWF0ZSBtb2RlIDEwMDY0NCBncnViLWNvcmUvZGlzay9lZmkvZWZpc2VjcmV0
LmMKPiA+ID4KPiA+ID4gLS0KPiA+ID4gMi4zOS4zCj4gPiA+Cj4gPiA+Cj4gPiA+IF9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCj4gPiA+IEdydWItZGV2ZWwg
bWFpbGluZyBsaXN0Cj4gPiA+IEdydWItZGV2ZWxAZ251Lm9yZwo+ID4gPiBodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCj4gPgo+IAo+IFRoYW5rcyBmb3Ig
dGhlIGNvbW1lbnRzLCA6KQo+IAo+IFlvbmcKPiAKPiAtLSAKPiBCZXN0IHJlZ2FyZHMKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
