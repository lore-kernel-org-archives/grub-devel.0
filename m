Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BFA10CCD187
	for <grub-devel@archiver.kernel.org>; Tue, 14 Oct 2025 05:14:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v8XMj-0000Pj-M4; Tue, 14 Oct 2025 01:14:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v8XMi-0000PX-Ns
 for grub-devel@gnu.org; Tue, 14 Oct 2025 01:14:28 -0400
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v8XMg-0004k4-S4
 for grub-devel@gnu.org; Tue, 14 Oct 2025 01:14:28 -0400
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-3f1aff41e7eso3568534f8f.0
 for <grub-devel@gnu.org>; Mon, 13 Oct 2025 22:14:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1760418864; x=1761023664; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date:from:to:cc
 :subject:date:message-id:reply-to;
 bh=jBhtRA5QK5RgDE6J+MfLxd4CX1OzCBQ6OCUQMZEuLXg=;
 b=VS+4AiFOv8cklQEejU0xRJyoaccbznbbMHxYWNCs3jIItuR1/kIdhCGaWjJ2OLSbas
 CHH5f/l890f/Hh56WO2Mkma7TNv7x1gGJugcMxCgAKf3REW6DiOKTAcSrUqLlSjb9UJS
 MC1FaBmc20H+VtborwZqUE+qfMJLv+wIV1+5w0Brv5a9lYN4Z8zLFwxRr4qwUquqdq/v
 MYmZ72rRhDfAvoRwmq9ZW59WLC9OucbSB0qzyhirDe9d5repUkkipk1NwylXtsq+318T
 pCoBlUcUenJcgxX+QRq8ZNeJooCZpNOPDY3ExEkKmXfVW44uKvlJLGLTK4BzNjQFeTiM
 Mjag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760418864; x=1761023664;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=jBhtRA5QK5RgDE6J+MfLxd4CX1OzCBQ6OCUQMZEuLXg=;
 b=Vs1yQe3uV7nuKfTKJbr0IU8R9vWXtQoknTNObs2WqpvhFkOXDvM0t/waYDV1AYV+l/
 W0U6vU9KQnONoIh9qPOEcSm1HVWTCQyvx96/OYHX4VrQv1WgU7PS6v1nL1+HTxVcRDJM
 gF2EkFLNgjtvus/781c1Fg2SF2f0NQHSn5+KoIoVjNb8iuTMxBToVaacnGnVjAxOJPp1
 e9fNntNblXSC4Lrmlk2tl9Dde9+TeL21pW11UQBcg/wuti6kj2hx0SI/PY5AsvvS5Am+
 BEgZTEe4eg8G+H2CAViBRao7YtQbEHzAVTp1i1KjueCeXEYgerXR2s38BOer5HPStC0E
 U9/A==
X-Forwarded-Encrypted: i=1;
 AJvYcCVAoYqYrxBcoCI4Bwn1RBBrTUC3cbLLHaRqdPAoLjyjJ8mM2oiY8nIzwguZcBTZWeMVbrJYktoBWsxg@gnu.org
X-Gm-Message-State: AOJu0Yx1nEkOb12PLu+VleDizk5Un3aEWKtfoc+D73ZNlC/G/uXE8Iri
 a/6xitmISJ6rTSV7f3sKynzEbBGq/R0Y8UUcwMU2FFGe8PgGd+5x5W5SX8DyYWJvpF0=
X-Gm-Gg: ASbGncutvQN2E7Ac72l+ybhoDp3Tiu4YXIOWgDls2W7n8IDnO0CftWvV4fet4+3JMNF
 2lLhbEypTWNs0chHE6u3GbPOLTyJhCauExy3uZ2f3PCFSPyMpOY5MY7FiNgun96yDPx9hVxyp4x
 fP7gEPKrlE5in18o/EJt7aXJlnZQ79tkAZawqEbxRkNf0ust/WARG/6fvVzQ5pqrAuXpEHCNKU1
 zElC3If5KG64e9k1mjaJyh44aocqOveKaSIP7k4clBBjuik5BXMZuSV/ETaET1XqgLnPpMMhIGy
 nWbWKF1OGN6GVQzL2awgHDrTjYOk4jWXhctvD7Gr/OScB/Xg7JaQ/CvW0jQWBVbDi5VDBy7e0Sg
 El9X+KnG3/1BXoNmjxOGov7cghe2cDGwbMGlJspqzFzUkutlu6SDHkPRRMB2Qqxfu8o2h6hrKXk
 gKxYE/TAi55NWD2IzWRx9yw1oXM9KmxPR+n65tBOWZgnBb
X-Google-Smtp-Source: AGHT+IGlVIjxjg68f5Mxh+5a8KmgDyF/ihxaTGCvDflE/7lpIo9H491/LT5ibakeQOwxiSwL6Xc2aw==
X-Received: by 2002:a5d:5c8a:0:b0:3e0:2a95:dc90 with SMTP id
 ffacd0b85a97d-4266e7e1438mr15277290f8f.35.1760418864422; 
 Mon, 13 Oct 2025 22:14:24 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-f1c3-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:f1c3:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-29034f36b67sm151698545ad.90.2025.10.13.22.14.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 13 Oct 2025 22:14:23 -0700 (PDT)
Date: Tue, 14 Oct 2025 13:14:20 +0800
To: Heinrich Schuchardt <xypron.glpk@gmx.de>
Subject: Re: [PATCH v4 01/12] misc: add z length modifier support
Message-ID: <ar7i3zmyvim4jfn37mk7shqoy4h3jd4smldbuubchwhipkrveq@kn2cufnafc5b>
Mail-Followup-To: Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Daniel Kiper <dkiper@net-space.pl>, Neal Gompa <ngompa13@gmail.com>, 
 Marta Lewandowska <mlewando@redhat.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
References: <20251009071845.318828-1-mchang@suse.com>
 <20251009071845.318828-2-mchang@suse.com>
 <20251013135307.h6ko33hcue4i3slw@tomti.i.net-space.pl>
 <9727c7e2-6531-4e21-8b8c-23c3ae6ead99@gmx.de>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <9727c7e2-6531-4e21-8b8c-23c3ae6ead99@gmx.de>
Received-SPF: pass client-ip=2a00:1450:4864:20::42c;
 envelope-from=mchang@suse.com; helo=mail-wr1-x42c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, Daniel Kiper <dkiper@net-space.pl>,
 Neal Gompa <ngompa13@gmail.com>, Marta Lewandowska <mlewando@redhat.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBPY3QgMTMsIDIwMjUgYXQgMDQ6MDM6MjhQTSArMDIwMCwgSGVpbnJpY2ggU2NodWNo
YXJkdCB3cm90ZToKPiBPbiAxMC8xMy8yNSAxNTo1MywgRGFuaWVsIEtpcGVyIHdyb3RlOgo+ID4g
T24gVGh1LCBPY3QgMDksIDIwMjUgYXQgMDM6MTg6MzRQTSArMDgwMCwgTWljaGFlbCBDaGFuZyB2
aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiA+ID4gQWRkIHN1cHBvcnQgZm9yIHRoZSAneicgbGVuZ3Ro
IG1vZGlmaWVyIGluIHRoZSBwcmludGYgY29kZS4gVGhpcyBhbGxvd3MKPiA+ID4gcHJpbnRpbmcg
b2Ygc2l6ZV90IGFuZCBzc2l6ZV90IHZhbHVlcyB1c2luZyAlenUsICV6ZCBhbmQgcmVsYXRlZAo+
ID4gPiBmb3JtYXRzLiBUaGUgcGFyc2VyIG1hcHMgJ3onIHRvIHRoZSBjb3JyZWN0IGludGVnZXIg
d2lkdGggYmFzZWQgb24KPiA+ID4gc2l6ZW9mIChzaXplX3QpLgo+ID4gPiAKPiA+ID4gU2lnbmVk
LW9mZi1ieTogTWljaGFlbCBDaGFuZyA8bWNoYW5nQHN1c2UuY29tPgo+ID4gPiAtLS0KPiA+ID4g
ICBncnViLWNvcmUva2Vybi9taXNjLmMgfCAyMCArKysrKysrKysrKysrKysrKysrKwo+ID4gPiAg
IDEgZmlsZSBjaGFuZ2VkLCAyMCBpbnNlcnRpb25zKCspCj4gPiA+IAo+ID4gPiBkaWZmIC0tZ2l0
IGEvZ3J1Yi1jb3JlL2tlcm4vbWlzYy5jIGIvZ3J1Yi1jb3JlL2tlcm4vbWlzYy5jCj4gPiA+IGlu
ZGV4IDJiNzkyMjM5My4uZmY2MTRhZGQ1IDEwMDY0NAo+ID4gPiAtLS0gYS9ncnViLWNvcmUva2Vy
bi9taXNjLmMKPiA+ID4gKysrIGIvZ3J1Yi1jb3JlL2tlcm4vbWlzYy5jCj4gPiA+IEBAIC0yNiw2
ICsyNiw3IEBACj4gPiA+ICAgI2luY2x1ZGUgPGdydWIvaTE4bi5oPgo+ID4gPiAgICNpbmNsdWRl
IDxncnViL3R5cGVzLmg+Cj4gPiA+ICAgI2luY2x1ZGUgPGdydWIvY2hhcnNldC5oPgo+ID4gPiAr
I2luY2x1ZGUgPHN0ZGRlZi5oPgo+ID4gPiAKPiA+ID4gICB1bmlvbiBwcmludGZfYXJnCj4gPiA+
ICAgewo+ID4gPiBAQCAtNzM5LDYgKzc0MCw5IEBAIHBhcnNlX3ByaW50Zl9hcmdfZm10IChjb25z
dCBjaGFyICpmbXQwLCBzdHJ1Y3QgcHJpbnRmX2FyZ3MgKmFyZ3MsCj4gPiA+ICAgICBDT01QSUxF
X1RJTUVfQVNTRVJUIChzaXplb2YgKGxvbmcpIDw9IHNpemVvZiAobG9uZyBsb25nKSk7Cj4gPiA+
ICAgICBDT01QSUxFX1RJTUVfQVNTRVJUIChzaXplb2YgKGxvbmcgbG9uZykgPT0gc2l6ZW9mICh2
b2lkICopCj4gPiA+ICAgCQkgICAgICAgfHwgc2l6ZW9mIChpbnQpID09IHNpemVvZiAodm9pZCAq
KSk7Cj4gPiA+ICsgIENPTVBJTEVfVElNRV9BU1NFUlQgKHNpemVvZiAoc2l6ZV90KSA9PSBzaXpl
b2YgKHVuc2lnbmVkKQo+ID4gPiArCQkgICAgICAgfHwgc2l6ZW9mIChzaXplX3QpID09IHNpemVv
ZiAodW5zaWduZWQgbG9uZykKPiA+ID4gKwkJICAgICAgIHx8IHNpemVvZiAoc2l6ZV90KSA9PSBz
aXplb2YgKHVuc2lnbmVkIGxvbmcgbG9uZykpOwo+ID4gPiAKPiA+ID4gICAgIGZtdCA9IGZtdDA7
Cj4gPiA+ICAgICB3aGlsZSAoKGMgPSAqZm10KyspICE9IDApCj4gPiA+IEBAIC03NzMsMTEgKzc3
NywxNyBAQCBwYXJzZV9wcmludGZfYXJnX2ZtdCAoY29uc3QgY2hhciAqZm10MCwgc3RydWN0IHBy
aW50Zl9hcmdzICphcmdzLAo+ID4gPiAgIAlmbXQrKzsKPiA+ID4gCj4gPiA+ICAgICAgICAgYyA9
ICpmbXQrKzsKPiA+ID4gKyAgICAgIGlmIChjID09ICd6JykKPiA+ID4gKwl7Cj4gPiA+ICsJICBj
ID0gKmZtdCsrOwo+ID4gPiArCSAgZ290byBkb19jb3VudDsKPiA+ID4gKwl9Cj4gPiA+ICAgICAg
ICAgaWYgKGMgPT0gJ2wnKQo+ID4gPiAgIAljID0gKmZtdCsrOwo+ID4gPiAgICAgICAgIGlmIChj
ID09ICdsJykKPiA+ID4gICAJYyA9ICpmbXQrKzsKPiA+ID4gCj4gPiA+ICsgZG9fY291bnQ6Cj4g
PiA+ICAgICAgICAgc3dpdGNoIChjKQo+ID4gPiAgIAl7Cj4gPiA+ICAgCWNhc2UgJ3AnOgo+ID4g
PiBAQCAtODc0LDYgKzg4NCwxNCBAQCBwYXJzZV9wcmludGZfYXJnX2ZtdCAoY29uc3QgY2hhciAq
Zm10MCwgc3RydWN0IHByaW50Zl9hcmdzICphcmdzLAo+ID4gPiAgIAkgIGNvbnRpbnVlOwo+ID4g
PiAgIAl9Cj4gPiA+IAo+ID4gPiArICAgICAgaWYgKGMgPT0gJ3onKQo+ID4gPiArCXsKPiA+ID4g
KwkgIGMgPSAqZm10Kys7Cj4gPiA+ICsJICBpZiAoc2l6ZW9mIChzaXplX3QpID09IHNpemVvZiAo
dW5zaWduZWQgbG9uZykpCj4gPiAKPiA+IFRoaXMuLi4KPiA+IAo+ID4gPiArCSAgICBsb25nZm10
ID0gMTsKPiA+ID4gKwkgIGVsc2UgaWYgKHNpemVvZiAoc2l6ZV90KSA9PSBzaXplb2YgKHVuc2ln
bmVkIGxvbmcgbG9uZykpCj4gPiAKPiA+IC4uLiBhbmQgdGhpcyBzaG91bGQgYmUgYnVpbGQgdGlt
ZSBjaGVjay4uLgo+IAo+IEhlbGxvIERhbmllbCwKPiAKPiBUaGUgY29tcGlsZXIgd2lsbCBldmFs
dWF0ZSB0aGUgY3VycmVudCBpZnMgYXQgYnVpbGQgdGltZSBpZiB5b3UgZG9uJ3QgYnVpbGQKPiB3
aXRoIE8wLgo+IAo+IERvIHlvdSBwcmVmZXIgdXNpbmcgI2lmIHRvIGlmPwo+IAo+IE90aGVyIHBy
b2plY3RzIGdvIHRoZSBvcHBvc2l0ZSB3YXkuIEluIFUtQm9vdCB3ZSB0cnkgdG8gcmVwbGFjZSAj
aWYgYnkgaWYKPiB3aGVyZSBwb3NzaWJsZSB0byBlbnN1cmUgdGhhdCBldmVuIGlmIGEgYnVpbGQg
dGltZSBjaGVjayBpcyBtYWRlIHRoZSBjb2RlIGluCj4gdGhlIHVudXNlZCBicmFuY2ggaXMgc3lu
dGF4IGNoZWNrZWQuCgpUaGFua3MgYSBsb3QgZm9yIHRoZSBjbGFyaWZpY2F0aW9uLgoKQWN0dWFs
bHkgSSB3YXMgYWxzbyB0aGlua2luZyBhYm91dCB1c2luZyB0aGUgI2lmIHByZXByb2Nlc3NvciBk
aXJlY3RpdmUKYXQgdGhlIGJlZ2lubmluZywgYnV0IGl0IGRvZXMgbm90IHdvcmsgd2l0aCB0aGUg
c2l6ZW9mKCkgb3BlcmF0b3IKYmVjYXVzZSB0aGF0IGlzIGV2YWx1YXRlZCBieSB0aGUgY29tcGls
ZXIsIG5vdCB0aGUgcHJlcHJvY2Vzc29yLiBJCnByZWZlciB1c2luZyBzaXplb2YoKSBpbnN0ZWFk
IG9mIGEgY29uc3RhbnQgbGlrZSBTSVpFX01BWCwgc2luY2UgaXQgaXMKYWxyZWFkeSB1c2VkIGlu
IENPTVBJTEVfVElNRV9BU1NFUlQgYW5kIGxvb2tzIG1vcmUgY29uc2lzdGVudC4gSSBhbHNvCmhh
dmUgZmFpdGggaW4gdGhlIGNvbXBpbGVyIHNob3VsZCBvcHRpbWl6ZSBpdCBhd2F5IHNvIHRoZXJl
IHdpbGwgYmUgbm8KcnVudGltZSBicmFuY2guCgpUaGFua3MsCk1pY2hhZWwKCj4gCj4gQmVzdCBy
ZWdhcmRzCj4gCj4gSGVpbnJpY2gKPiAKPiA+IAo+ID4gPiArCSAgICBsb25nZm10ID0gMjsKPiA+
ID4gKwl9Cj4gPiAKPiA+IERhbmllbAo+ID4gCj4gPiBfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwo+ID4gR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKPiA+IEdy
dWItZGV2ZWxAZ251Lm9yZwo+ID4gaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo+IAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
