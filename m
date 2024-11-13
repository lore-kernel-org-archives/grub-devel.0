Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 255CED41C07
	for <grub-devel@archiver.kernel.org>; Wed, 13 Nov 2024 06:13:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tB6cS-0006mf-EQ; Wed, 13 Nov 2024 01:12:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tB6cR-0006mU-Bg
 for grub-devel@gnu.org; Wed, 13 Nov 2024 01:12:47 -0500
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tB6cP-0006Qy-IP
 for grub-devel@gnu.org; Wed, 13 Nov 2024 01:12:46 -0500
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-3807dd08cfcso6099542f8f.1
 for <grub-devel@gnu.org>; Tue, 12 Nov 2024 22:12:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1731478363; x=1732083163; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=F7KgqGamqGJvDKevt749a7Vp5aka24wmeE/YKObQXBQ=;
 b=Oq/ahoCfCBI/hKnb/PGaTD5eWSGlFSDaJo0xQy6MJq48IZJ3Ts7F5DodL4mWXBz8ch
 ctzkuKwMbs+N107CAaP76yFVX30Q0qdBmw+peDFMdW1MaRpsUENPdA2PLcnPuKgfwUxg
 Gyl8bDrE4nk5iOjd9Xu19PuKbSXShfv3eBRQdvvC0qWy+AnwTlBTmf+u6rN8ELoFDIZT
 XBh0+/c2/Q+ghsI8rA0t17p520XHQvH2sVEJrAuEY2y8iub/ix2tbfooI2KhAiCTwYGO
 Hl8lAs3eKsdd3E+FnP7LTFrRLQjQTqWBK6gvdNU8ah0Rq7jM0CsbR2D8vP9wJ2nSd6/n
 SVKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1731478363; x=1732083163;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=F7KgqGamqGJvDKevt749a7Vp5aka24wmeE/YKObQXBQ=;
 b=I/sU8Q2pst1fHcB7boLso0okr9baBDyPtpwQG7O+oV7khGi7XvGhXz1L0Su/U7zlSQ
 k8I5R+VYiVCDmmXVvyYz8VHxEJqTcSO7T8DmpFbhSnMNFKI8OWkwHVq8ucWOkga0R4QO
 9n2d6uvWcS9bgHUc2Rhubtmp/7xseXKaQrIVM76dYFrPMcqTgKjWEpCvZOvRQSpySFAy
 /493SpuxvdpneaTnuObEqoUt7+IXiQVG7ykdojhvfPLmSWGXHmfXZwQCO6ZxlcccfZGZ
 0t5GEW9ykfekHZfv01gJ50ZnxYdukWB5NWmmBZbLVyhZ+uYCxKuC/MMJQ+WYgia94jol
 2HHg==
X-Gm-Message-State: AOJu0Yx3tWAsJoDJlneIFRd3c7wNE+a0w2On1yQw/xKVGWLaZZ7LSe2W
 SFbQdn3QAWK5KgHJqRmRnDOiTo2KEG4ah5BDEd3F8xE5pHt30tCSo655rw6xGV6nIW3KJiC2c/R
 y
X-Google-Smtp-Source: AGHT+IF4rXRKjLHkcDewZbCWTc4CsDsNAXP7HZPAuNI0C1NMoxrhwdON+VSYjyCLfxuvsR0y/hxlKg==
X-Received: by 2002:a05:6000:2c5:b0:37d:5359:6753 with SMTP id
 ffacd0b85a97d-381f186bcf3mr20852467f8f.15.1731478363612; 
 Tue, 12 Nov 2024 22:12:43 -0800 (PST)
Received: from GaryLaptop (111-240-136-29.dynamic-ip.hinet.net.
 [111.240.136.29]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-72407a18784sm12622900b3a.145.2024.11.12.22.12.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 12 Nov 2024 22:12:43 -0800 (PST)
Date: Wed, 13 Nov 2024 14:12:39 +0800
To: Stefan Berger <stefanb@linux.ibm.com>
Subject: Re: [PATCH 1/2] tss2: Adjust bit fields for big endian targets
Message-ID: <ukcfy7unhepai5lwlowxcoss5mp7taltnu7t3mvhdear3vvza3@l637k5agjs5s>
References: <20241112180439.758418-1-stefanb@linux.ibm.com>
 <20241112180439.758418-2-stefanb@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20241112180439.758418-2-stefanb@linux.ibm.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::429;
 envelope-from=glin@suse.com; helo=mail-wr1-x429.google.com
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, grub-devel@gnu.org, dkiper@net-space.pl
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBOb3YgMTIsIDIwMjQgYXQgMDE6MDQ6MzhQTSAtMDUwMCwgU3RlZmFuIEJlcmdlciB3
cm90ZToKPiBUaGUgVFBNIGJpdCBmaWVsZHMgbmVlZCB0byBiZSBpbiByZXZlcnNlIG9yZGVyIGZv
ciBiaWcgZW5kaWFuIHRhcmdldHMsCj4gc3VjaCBhcyBpZWVlMTI3NSBQb3dlclBDIHBsYXRmb3Jt
cyB0aGF0IHJ1biBncnViIGluIGJpZyBlbmRpYW4gbW9kZS4KPiAKPiBTaWduZWQtb2ZmLWJ5OiBT
dGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+ClRoYW5rcyBmb3IgZml4aW5nIHRo
ZSBlbmRpYW5uZXNzIG9mIHRoZSBUUE1BIHN0cnVjdHMhCgpSZXZpZXdlZC1ieTogR2FyeSBMaW4g
PGdsaW5Ac3VzZS5jb20+Cgo+IC0tLQo+ICBncnViLWNvcmUvbGliL3RzczIvdHNzMl9zdHJ1Y3Rz
LmggfCAzOCArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrCj4gIDEgZmlsZSBjaGFuZ2Vk
LCAzOCBpbnNlcnRpb25zKCspCj4gCj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9saWIvdHNzMi90
c3MyX3N0cnVjdHMuaCBiL2dydWItY29yZS9saWIvdHNzMi90c3MyX3N0cnVjdHMuaAo+IGluZGV4
IDc5OGNkNDVkZi4uMDU3MmYyYjc2IDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9saWIvdHNzMi90
c3MyX3N0cnVjdHMuaAo+ICsrKyBiL2dydWItY29yZS9saWIvdHNzMi90c3MyX3N0cnVjdHMuaAo+
IEBAIC0xNDcsNiArMTQ3LDE1IEBAIHR5cGVkZWYgVFBNMkJfRElHRVNUX3QgVFBNMkJfTk9OQ0Vf
dDsKPiAgLyogVFBNQV9TRVNTSU9OIFN0cnVjdHVyZSAqLwo+ICBzdHJ1Y3QgVFBNQV9TRVNTSU9O
Cj4gIHsKPiArI2lmZGVmIEdSVUJfVEFSR0VUX1dPUkRTX0JJR0VORElBTgo+ICsgIGdydWJfdWlu
dDhfdCBhdWRpdDoxOwo+ICsgIGdydWJfdWludDhfdCBlbmNyeXB0OjE7Cj4gKyAgZ3J1Yl91aW50
OF90IGRlY3J5cHQ6MTsKPiArICBncnViX3VpbnQ4X3QgcmVzZXJ2ZWQ6MjsKPiArICBncnViX3Vp
bnQ4X3QgYXVkaXRSZXNldDoxOwo+ICsgIGdydWJfdWludDhfdCBhdWRpdEV4Y2x1c2l2ZToxOwo+
ICsgIGdydWJfdWludDhfdCBjb250aW51ZVNlc3Npb246MTsKPiArI2Vsc2UKPiAgICBncnViX3Vp
bnQ4X3QgY29udGludWVTZXNzaW9uOjE7Cj4gICAgZ3J1Yl91aW50OF90IGF1ZGl0RXhjbHVzaXZl
OjE7Cj4gICAgZ3J1Yl91aW50OF90IGF1ZGl0UmVzZXQ6MTsKPiBAQCAtMTU0LDYgKzE2Myw3IEBA
IHN0cnVjdCBUUE1BX1NFU1NJT04KPiAgICBncnViX3VpbnQ4X3QgZGVjcnlwdDoxOwo+ICAgIGdy
dWJfdWludDhfdCBlbmNyeXB0OjE7Cj4gICAgZ3J1Yl91aW50OF90IGF1ZGl0OjE7Cj4gKyNlbmRp
Zgo+ICB9Owo+ICB0eXBlZGVmIHN0cnVjdCBUUE1BX1NFU1NJT04gVFBNQV9TRVNTSU9OX3Q7Cj4g
IAo+IEBAIC0yMDYsNiArMjE2LDI0IEBAIHR5cGVkZWYgc3RydWN0IFRQTTJCX1NFTlNJVElWRV9D
UkVBVEUgVFBNMkJfU0VOU0lUSVZFX0NSRUFURV90Owo+ICAvKiBUUE1BX09CSkVDVCBTdHJ1Y3R1
cmUgKi8KPiAgc3RydWN0IFRQTUFfT0JKRUNUCj4gIHsKPiArI2lmZGVmIEdSVUJfVEFSR0VUX1dP
UkRTX0JJR0VORElBTgo+ICsgIGdydWJfdWludDMyX3QgcmVzZXJ2ZWQ1OjEzOwo+ICsgIGdydWJf
dWludDMyX3Qgc2lnbjoxOwo+ICsgIGdydWJfdWludDMyX3QgZGVjcnlwdDoxOwo+ICsgIGdydWJf
dWludDMyX3QgcmVzdHJpY3RlZDoxOwo+ICsgIGdydWJfdWludDMyX3QgcmVzZXJ2ZWQ0OjQ7Cj4g
KyAgZ3J1Yl91aW50MzJfdCBlbmNyeXB0ZWREdXBsaWNhdGlvbjoxOwo+ICsgIGdydWJfdWludDMy
X3Qgbm9EQToxOwo+ICsgIGdydWJfdWludDMyX3QgcmVzZXJ2ZWQzOjI7Cj4gKyAgZ3J1Yl91aW50
MzJfdCBhZG1pbldpdGhQb2xpY3k6MTsKPiArICBncnViX3VpbnQzMl90IHVzZXJXaXRoQXV0aDox
Owo+ICsgIGdydWJfdWludDMyX3Qgc2Vuc2l0aXZlRGF0YU9yaWdpbjoxOwo+ICsgIGdydWJfdWlu
dDMyX3QgZml4ZWRQYXJlbnQ6MTsKPiArICBncnViX3VpbnQzMl90IHJlc2VydmVkMjoxOwo+ICsg
IGdydWJfdWludDMyX3Qgc3RDbGVhcjoxOwo+ICsgIGdydWJfdWludDMyX3QgZml4ZWRUUE06MTsK
PiArICBncnViX3VpbnQzMl90IHJlc2VydmVkMToxOwo+ICsjZWxzZQo+ICAgIGdydWJfdWludDMy
X3QgcmVzZXJ2ZWQxOjE7Cj4gICAgZ3J1Yl91aW50MzJfdCBmaXhlZFRQTToxOwo+ICAgIGdydWJf
dWludDMyX3Qgc3RDbGVhcjoxOwo+IEBAIC0yMjIsNiArMjUwLDcgQEAgc3RydWN0IFRQTUFfT0JK
RUNUCj4gICAgZ3J1Yl91aW50MzJfdCBkZWNyeXB0OjE7Cj4gICAgZ3J1Yl91aW50MzJfdCBzaWdu
OjE7Cj4gICAgZ3J1Yl91aW50MzJfdCByZXNlcnZlZDU6MTM7Cj4gKyNlbmRpZgo+ICB9Owo+ICB0
eXBlZGVmIHN0cnVjdCBUUE1BX09CSkVDVCBUUE1BX09CSkVDVF90Owo+ICAKPiBAQCAtNTE2LDEy
ICs1NDUsMjEgQEAgdHlwZWRlZiBzdHJ1Y3QgVFBNMkJfREFUQSBUUE0yQl9EQVRBX3Q7Cj4gIC8q
IFRQTUFfTE9DQUxJVFkgU3RydWN0dXJlICovCj4gIHN0cnVjdCBUUE1BX0xPQ0FMSVRZCj4gIHsK
PiArI2lmZGVmIEdSVUJfVEFSR0VUX1dPUkRTX0JJR0VORElBTgo+ICsgIGdydWJfdWludDhfdCBF
eHRlbmRlZDozOwo+ICsgIGdydWJfdWludDhfdCBUUE1fTE9DX0ZPVVI6MTsKPiArICBncnViX3Vp
bnQ4X3QgVFBNX0xPQ19USFJFRToxOwo+ICsgIGdydWJfdWludDhfdCBUUE1fTE9DX1RXTzoxOwo+
ICsgIGdydWJfdWludDhfdCBUUE1fTE9DX09ORToxOwo+ICsgIGdydWJfdWludDhfdCBUUE1fTE9D
X1pFUk86MTsKPiArI2Vsc2UKPiAgICBncnViX3VpbnQ4X3QgVFBNX0xPQ19aRVJPOjE7Cj4gICAg
Z3J1Yl91aW50OF90IFRQTV9MT0NfT05FOjE7Cj4gICAgZ3J1Yl91aW50OF90IFRQTV9MT0NfVFdP
OjE7Cj4gICAgZ3J1Yl91aW50OF90IFRQTV9MT0NfVEhSRUU6MTsKPiAgICBncnViX3VpbnQ4X3Qg
VFBNX0xPQ19GT1VSOjE7Cj4gICAgZ3J1Yl91aW50OF90IEV4dGVuZGVkOjM7Cj4gKyNlbmRpZgo+
ICB9Owo+ICB0eXBlZGVmIHN0cnVjdCBUUE1BX0xPQ0FMSVRZIFRQTUFfTE9DQUxJVFlfdDsKPiAg
Cj4gLS0gCj4gMi4yNS4xCj4gCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0
cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
