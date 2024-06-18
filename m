Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 86721C27C4F
	for <grub-devel@archiver.kernel.org>; Tue, 18 Jun 2024 07:00:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sJSpB-0002Fn-8O; Tue, 18 Jun 2024 03:00:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sJSp9-0002FG-4O
 for grub-devel@gnu.org; Tue, 18 Jun 2024 03:00:11 -0400
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sJSp6-0003Bx-V2
 for grub-devel@gnu.org; Tue, 18 Jun 2024 03:00:10 -0400
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-35f2c9e23d3so4017042f8f.0
 for <grub-devel@gnu.org>; Tue, 18 Jun 2024 00:00:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1718694007; x=1719298807; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=UrTEoqHQxCe8+KT2ENUltlH/rb1HCl89FHrvwDLrd3M=;
 b=Vw+ydF+3Z3yIfw/Bo6wXv49ZBzS6PTAdkD2HQAbjwa7zVQ14uAo+ZWrv0e9/LmHN7E
 5qjPB9k5b1b5gGCsnu3mbV84lh0gR1r46RqxkELLskmwLzKMs18nZUCn5lxuhor6xHCm
 gad2m7gR6kK4YUKwm6tKIZzld6Ud6iR/np9avIR98rQpJrO/JdhEbXw6deNmFccEItya
 rOEao8nvdt7pUe7g+GYbpfEw9XQbPYvXXVFAUDI8s7AeMGBYoKq7sBgnmS+TC0KMsfUu
 svFLuSMZXU6vFqjwrjgpULQdz2N3lKimPrNyknF3wyR3qTGbgsw//x3PiE7hYH+C/nPX
 ciNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1718694007; x=1719298807;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=UrTEoqHQxCe8+KT2ENUltlH/rb1HCl89FHrvwDLrd3M=;
 b=RBVfgnwgJnnMHrBdV8pWOl55oNZste1acmvTbogLfTr2cJ9uUyDlNnrsNqtmUt8lzD
 TGvEVzQH8sTIlxFZqhrhXp2f5Up6ZdV0bPUaOG9+P/Ec28x4OXcLL885cFjxnAW+gkEa
 VoKQurFKxN1M4dD2AaPUzz7Li+tn3dK8lCDEEjBaKkJiRbLYTB74/rgMZJxrsjdfjZZz
 u2U8fF0eU0bsUmvtay6jcrrm+1f2WHAflmT6G3OBB29f4Vruk4rARG4KzqzqjuTHlajN
 kkxwfFbmUGgy2c56i06Y+rXtX+qty5frj9+PnvvDPC9fsgMu+xSYScKn6V3ZNbyLJ7Cp
 g0Dw==
X-Gm-Message-State: AOJu0YyDkJEuzz8e7tWwwaUS8Id1SgTyyIjiwzfcfGh3Ps38G9r56+Ga
 QCoX1Tbl4VASP/HlE0oNbO3GFs9kA6FdxfuoOK2dLbGtMMg8Dh0+9/jUhFdKLXbfg4LoWiss0tp
 z
X-Google-Smtp-Source: AGHT+IExsqSENWV4WhNVxOCIGsf4F4OfDKARJemyPZzCDkVRgyjOuz9nKw0K5Vn0GiLGDuBg12Yatg==
X-Received: by 2002:a5d:4009:0:b0:362:5f91:901a with SMTP id
 ffacd0b85a97d-3625f91a24amr273328f8f.31.1718694006181; 
 Tue, 18 Jun 2024 00:00:06 -0700 (PDT)
Received: from GaryLaptop (111-240-129-196.dynamic-ip.hinet.net.
 [111.240.129.196]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-1f855f5c56fsm90341995ad.305.2024.06.18.00.00.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 18 Jun 2024 00:00:05 -0700 (PDT)
Date: Tue, 18 Jun 2024 15:00:00 +0800
To: Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH v17 07/20] asn1_test: test module for libtasn1
Message-ID: <20240618070000.6tgtmw2ogxkpzyhn@GaryLaptop>
References: <20240614064553.21614-1-glin@suse.com>
 <20240614064553.21614-8-glin@suse.com>
 <ZnBcjRADkMdAJJ10@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ZnBcjRADkMdAJJ10@tomti.i.net-space.pl>
Received-SPF: permerror client-ip=2a00:1450:4864:20::42c;
 envelope-from=glin@suse.com; helo=mail-wr1-x42c.google.com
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
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBKdW4gMTcsIDIwMjQgYXQgMDU6NTU6NTdQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIEZyaSwgSnVuIDE0LCAyMDI0IGF0IDAyOjQ1OjQwUE0gKzA4MDAsIEdhcnkgTGlu
IHdyb3RlOgo+ID4gRnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+Cj4gPgo+ID4g
SW1wb3J0IHRlc3RzIGZyb20gbGlidGFzbjEgdGhhdCBkb24ndCB1c2UgZnVuY3Rpb25hbGl0eSB3
ZSBkb24ndAo+ID4gaW1wb3J0LiBUaGlzIHRlc3QgbW9kdWxlIGlzIGludGVncmF0ZWQgaW50byBm
dW5jdGlvbmFsX3Rlc3Qgc28gdGhhdCB0aGUKPiA+IHVzZXIgY2FuIHJ1biB0aGUgdGVzdCBpbiBn
cnViIHNoZWxsLgo+ID4KPiA+IFRoaXMgZG9lc24ndCB0ZXN0IHRoZSBmdWxsIGRlY29kZXIgYnV0
IHRoYXQgd2lsbCBiZSBleGVyY2lzZWQgaW4KPiA+IHRlc3Qgc3VpdGVzIGZvciBjb21pbmcgcGF0
Y2ggc2V0cy4KPiA+Cj4gPiBBZGQgdGVzdGNhc2UgdGFyZ2V0IGluIGFjY29yZGFuY2Ugd2l0aAo+
ID4gNWUxMGJlNDhlNSB0ZXN0czogQWRkIGNoZWNrLW5hdGl2ZSBhbmQgY2hlY2stbm9ubmF0aXZl
IG1ha2UgdGFyZ2V0cwo+ID4KPiA+IENjOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdt
YWlsLmNvbT4KPiA+IFNpZ25lZC1vZmYtYnk6IERhbmllbCBBeHRlbnMgPGRqYUBheHRlbnMubmV0
Pgo+ID4gU2lnbmVkLW9mZi1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+Cj4gPiAtLS0KPiA+
ICBNYWtlZmlsZS51dGlsLmRlZiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgfCAgIDYgKwo+
ID4gIGdydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZiAgICAgICAgICAgICAgICAgICB8ICAxNCAr
Kwo+ID4gIC4uLi90ZXN0cy9hc24xL0NWRS0yMDE4LTEwMDA2NTQtMV9hc24xX3RhYi5oICB8ICAz
MiArKysKPiA+ICAuLi4vdGVzdHMvYXNuMS9DVkUtMjAxOC0xMDAwNjU0LTJfYXNuMV90YWIuaCAg
fCAgMzYgKysrCj4gPiAgZ3J1Yi1jb3JlL3Rlc3RzL2FzbjEvQ1ZFLTIwMTgtMTAwMDY1NC5jICAg
ICAgIHwgIDU4ICsrKysrCj4gPiAgZ3J1Yi1jb3JlL3Rlc3RzL2FzbjEvVGVzdF9vdmVyZmxvdy5j
ICAgICAgICAgIHwgMTM0ICsrKysrKysrKysrKwo+ID4gIGdydWItY29yZS90ZXN0cy9hc24xL1Rl
c3Rfc2ltcGxlLmMgICAgICAgICAgICB8IDIwNSArKysrKysrKysrKysrKysrKysKPiA+ICBncnVi
LWNvcmUvdGVzdHMvYXNuMS9UZXN0X3N0cmluZ3MuYyAgICAgICAgICAgfCAxNDIgKysrKysrKysr
KysrCj4gPiAgZ3J1Yi1jb3JlL3Rlc3RzL2FzbjEvYXNuMV90ZXN0LmMgICAgICAgICAgICAgIHwg
IDQ5ICsrKysrCj4gPiAgZ3J1Yi1jb3JlL3Rlc3RzL2FzbjEvYXNuMV90ZXN0LmggICAgICAgICAg
ICAgIHwgIDQ0ICsrKysKPiA+ICBncnViLWNvcmUvdGVzdHMvYXNuMS9vYmplY3QtaWQtZGVjb2Rp
bmcuYyAgICAgfCAxMDkgKysrKysrKysrKwo+ID4gIGdydWItY29yZS90ZXN0cy9hc24xL29iamVj
dC1pZC1lbmNvZGluZy5jICAgICB8IDExNCArKysrKysrKysrCj4gPiAgZ3J1Yi1jb3JlL3Rlc3Rz
L2FzbjEvb2N0ZXQtc3RyaW5nLmMgICAgICAgICAgIHwgMTk5ICsrKysrKysrKysrKysrKysrCj4g
PiAgZ3J1Yi1jb3JlL3Rlc3RzL2FzbjEvcmVwcm9kdWNlcnMuYyAgICAgICAgICAgIHwgIDgwICsr
KysrKysKPiA+ICBncnViLWNvcmUvdGVzdHMvbGliL2Z1bmN0aW9uYWxfdGVzdC5jICAgICAgICAg
fCAgIDEgKwo+ID4gIHRlc3RzL2FzbjFfdGVzdC5pbiAgICAgICAgICAgICAgICAgICAgICAgICAg
ICB8ICAxMSArCj4gCj4gSWYgbW9zdCBvZiB0aGVzZSBmaWxlcyBjb21lIGZyb20gbGlidGFzbjEg
dGhlbiB5b3Ugc2hvdWxkIGFkZCBhIGxpc3Qgb2YKPiBjb21tYW5kcyB3aGljaCBhbGxvd3MgdXMg
cmVjcmVhdGUgdGhlbSBmcm9tIGxpYnRhc24xIHNvdXJjZS4gQW5kIHByb2JhYmx5Cj4gaW50cm9k
dWN0aW9uIG9mIG9yaWdpbmFsIGxpYnRhc24xIHRlc3QgZmlsZXMgc2hvdWxkIGhhcHBlbiBpbiB0
aGUgcGF0Y2ggIzIuCj4gCk9rLCBJJ2xsIGltcG9ydCB0aG9zZSBmaWxlcyBpbiBwYXRjaCAjMiBh
bmQgYWRkIGEgZm9sbG93LXVwIHBhdGNoIGZvcgp0aGUgZ3J1YiBjb21wYXRpYmlsaXR5LgoKR2Fy
eSBMaW4KCj4gWy4uLl0KPiAKPiA+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvdGVzdHMvYXNuMS9U
ZXN0X292ZXJmbG93LmMgYi9ncnViLWNvcmUvdGVzdHMvYXNuMS9UZXN0X292ZXJmbG93LmMKPiA+
IG5ldyBmaWxlIG1vZGUgMTAwNjQ0Cj4gPiBpbmRleCAwMDAwMDAwMDAuLmFmZjZiNDEwYQo+ID4g
LS0tIC9kZXYvbnVsbAo+ID4gKysrIGIvZ3J1Yi1jb3JlL3Rlc3RzL2FzbjEvVGVzdF9vdmVyZmxv
dy5jCj4gPiBAQCAtMCwwICsxLDEzNCBAQAo+ID4gKy8qCj4gPiArICogQ29weXJpZ2h0IChDKSAy
MDEyLTIwMTQgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCj4gPiArICoKPiA+ICsgKiBU
aGlzIGZpbGUgaXMgcGFydCBvZiBMSUJUQVNOMS4KPiA+ICsgKgo+ID4gKyAqIFRoaXMgcHJvZ3Jh
bSBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5
Cj4gPiArICogaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGlj
ZW5zZSBhcyBwdWJsaXNoZWQgYnkKPiA+ICsgKiB0aGUgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9u
LCBlaXRoZXIgdmVyc2lvbiAzIG9mIHRoZSBMaWNlbnNlLCBvcgo+ID4gKyAqIChhdCB5b3VyIG9w
dGlvbikgYW55IGxhdGVyIHZlcnNpb24uCj4gPiArICoKPiA+ICsgKiBUaGlzIHByb2dyYW0gaXMg
ZGlzdHJpYnV0ZWQgaW4gdGhlIGhvcGUgdGhhdCBpdCB3aWxsIGJlIHVzZWZ1bCwKPiA+ICsgKiBi
dXQgV0lUSE9VVCBBTlkgV0FSUkFOVFk7IHdpdGhvdXQgZXZlbiB0aGUgaW1wbGllZCB3YXJyYW50
eSBvZgo+ID4gKyAqIE1FUkNIQU5UQUJJTElUWSBvciBGSVRORVNTIEZPUiBBIFBBUlRJQ1VMQVIg
UFVSUE9TRS4gIFNlZSB0aGUKPiA+ICsgKiBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBmb3Ig
bW9yZSBkZXRhaWxzLgo+ID4gKyAqCj4gPiArICogWW91IHNob3VsZCBoYXZlIHJlY2VpdmVkIGEg
Y29weSBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UKPiA+ICsgKiBhbG9uZyB3aXRo
IHRoaXMgcHJvZ3JhbS4gIElmIG5vdCwgc2VlIDxodHRwOi8vd3d3LmdudS5vcmcvbGljZW5zZXMv
Pi4KPiA+ICsgKgo+ID4gKyAqLwo+ID4gKwo+ID4gKy8qIFdyaXR0ZW4gYnkgU2ltb24gSm9zZWZz
c29uICovCj4gPiArCj4gPiArI2luY2x1ZGUgImFzbjFfdGVzdC5oIgo+ID4gKwo+ID4gK2ludAo+
ID4gK3Rlc3Rfb3ZlcmZsb3codm9pZCkKPiA+ICt7Cj4gPiArICAvKiBUZXN0IHRoYXQgdmFsdWVz
IGxhcmdlciB0aGFuIGxvbmcgYXJlIHJlamVjdGVkLiAgVGhpcyBoYXMgd29ya2VkCj4gPiArICAg
ICBmaW5lIHdpdGggYWxsIHZlcnNpb25zIG9mIGxpYnRhc24xLiAqLwo+ID4gKwo+ID4gKyAgewo+
ID4gKyAgICB1bnNpZ25lZCBjaGFyIGRlcltdID0gIlx4RkZceEZGXHhGRlx4RkZceEZGXHhGRlx4
RkZceEZGXHhGRlx4RkYiOwo+ID4gKyAgICBsb25nIGw7Cj4gPiArICAgIGludCBsZW47Cj4gPiAr
Cj4gPiArICAgIGwgPSBhc24xX2dldF9sZW5ndGhfZGVyIChkZXIsIHNpemVvZiBkZXIsICZsZW4p
Owo+ID4gKwo+ID4gKyAgICBpZiAobCAhPSAtMkwpCj4gPiArICAgICAgewo+ID4gKwlncnViX3By
aW50ZiAoIkVSUk9SOiBhc24xX2dldF9sZW5ndGhfZGVyIGJpZ251bSAobCAlbGQgbGVuICVkKVxu
IiwgbCwgbGVuKTsKPiA+ICsJcmV0dXJuIDE7Cj4gPiArICAgICAgfQo+ID4gKyAgfQo+ID4gKwo+
ID4gKyAgLyogVGVzdCB0aGF0IHZhbHVlcyBsYXJnZXIgdGhhbiBpbnQgYnV0IHNtYWxsZXIgdGhh
biBsb25nIGFyZQo+ID4gKyAgICAgcmVqZWN0ZWQuICBUaGlzIGxpbWl0YXRpb24gd2FzIGludHJv
ZHVjZWQgd2l0aCBsaWJ0YXNuMSAyLjEyLiAqLwo+ID4gKyNpZiAoR1JVQl9MT05HX01BWCA+IEdS
VUJfSU5UX01BWCkKPiAKPiBUaGlzIGNoYW5nZSBzdWdnZXN0cyBpdCBpcyBhIG1peHR1cmUgb2Yg
bGlidGFzbjEgc291cmNlIGFuZCBHUlVCIHNwZWNpZmljCj4gcGF0Y2hlcy4gUGxlYXNlIGRpc2Fn
Z3JlZ2F0ZSB0aGVtLgo+IAo+IERhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
