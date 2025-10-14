Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B6FBDCCD187
	for <grub-devel@archiver.kernel.org>; Tue, 14 Oct 2025 04:34:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v8WkK-0001I3-32; Tue, 14 Oct 2025 00:34:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v8WkG-0001Hk-CP
 for grub-devel@gnu.org; Tue, 14 Oct 2025 00:34:44 -0400
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v8WkE-0008GV-CQ
 for grub-devel@gnu.org; Tue, 14 Oct 2025 00:34:44 -0400
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-426edfffc66so247510f8f.1
 for <grub-devel@gnu.org>; Mon, 13 Oct 2025 21:34:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1760416481; x=1761021281; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date:from:to:cc
 :subject:date:message-id:reply-to;
 bh=mFR8O2cvWfFlrMlfj3gxcnwXKT8hr5A5agZwv56xY5U=;
 b=NhMwT6MiZle0auebK9J97uHxJ2EWMz0juxUK5G2bwBRWOy/t4o871+1kq0qXzB7bf2
 x1fX+y6J2nG4Um+WoVJHawaRdXHNuBNwQ9X78zl1C8Q9ou1kXs5YsfkIMNXfr3zF189i
 W4zMI8KUFKOTdBLfmdTq7344+HcqoEfsaoCUlLSaQHiCYFyFHFAMsJPbFRwRe2BlQ9YR
 AvWlHbhNm/XXVJpqlz3dcTM5LXWcog4bGiuqEe1ZTl6w42tGvHkBO1q8SL/sTEKehmmX
 96ikTaLow3OkW4y6En0PuCiXSVazUZYkURXQbBBbCAGbCnVRdmz/fuBIAXGQfc6JK0ND
 NiTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760416481; x=1761021281;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=mFR8O2cvWfFlrMlfj3gxcnwXKT8hr5A5agZwv56xY5U=;
 b=Q7EbEhcYxUwbl5x2nSjOtL2+buRTyLKkSukuiqoZLAE1kfsyoO6Hu3RyUqjTM/eSpI
 608Fgoo3TK5U5whtdU4T8PIk5UuIGPB8SlSx8xQSNKEi57+ao+DrKItpLzIiYMvtbWWt
 WmlTehOOwo8DzrIX5cIHgaJO3l1Lyz6heHG9w5wPnTvJOvP2cS8ak1hj0EkW1NuN0Ryn
 O7nYr8Hkw1m5x5azzdmOCinWzNiGA1pe4Wzjx9M0tdWI11qAncgUVJXMmnwXLOuRywD9
 oUiy4R2bmmXP+aStDz+OuFZmJ54W+JcUBoAkFKERLuGnT9BcAfaVsTFlY4eZq+JwIxr1
 zO9Q==
X-Gm-Message-State: AOJu0Yze4MPEH7jg2tX+D5Q9v7wnAL6MIhkFqEKdFkEP1wkO98aF1RjU
 SK3x9eYALU1/R1GkdJl6Hna1n5IBElp2CwGE4sd7syx/72rpHKeWAUVjAWUpboMXtri39/Ze4hw
 3Qd2H
X-Gm-Gg: ASbGncsOEaSIdUBT3z5eP+upEVD+HEZYJCdgBIucEVUgYcb/qYnJde+wQn9Y3lYFyRr
 cgWZiHIBcZNxpfEU28pscWmWjkcReyoXl1XnFZLofde78hb3MgO3YPrDxc4+Rn6FGZ0CuK3a/mi
 +qyXEeNuDKpsV2GcjtuzZP/owLthsj59qO02XMUAG0ylJ4q+I7EKH9Oz+aWxXZzlKI/qOnPBKqU
 kVyvUBiQjv4xQ/ePaX8QpFO5tG/jqFvLF4YT6n+KqnrEmtMZeMnSw3/T98/H4+cseKIT2Fb/qqa
 Cbm7PIVMyP69+qbjB7lQAJ52rgJ/Ls2wQXag6qbMFpP5SV8cFZTAL8w4MHV9Pola/ZHAaWvn/tO
 NZP1IBOMrveJmop8tPBH1NkK3YYLPOQv291YxIxIeEyS5zGZ2ZGXDYWB/1KvruCc5YezNBiPpX6
 klcOttY8pnB8xuwvcxt3c87tXvoj63x76X1ZCCAgXf/yVA
X-Google-Smtp-Source: AGHT+IFqmxFbxryezSKC1+eyFyi3qxctsIcRHb2UzWUiH5EKXLH3LHM622QVSg04z5fDyvAzJohheg==
X-Received: by 2002:a05:6000:2281:b0:415:24ee:60ac with SMTP id
 ffacd0b85a97d-425829a5a28mr19656634f8f.5.1760416480686; 
 Mon, 13 Oct 2025 21:34:40 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-f1c3-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:f1c3:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-29034f089a3sm150475355ad.76.2025.10.13.21.34.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 13 Oct 2025 21:34:40 -0700 (PDT)
Date: Tue, 14 Oct 2025 12:34:38 +0800
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v4 04/12] util/grub-editenv: add basic structures and
 probe call for external envblk
Message-ID: <cj256eso6apjhri5izdkj6peiodbsudd3bqysjyanbgdoptgmm@sogqc6ua2oiy>
Mail-Followup-To: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org, 
 Neal Gompa <ngompa13@gmail.com>, Marta Lewandowska <mlewando@redhat.com>
References: <20251009071845.318828-1-mchang@suse.com>
 <20251009071845.318828-5-mchang@suse.com>
 <20251013113937.fhtx7y4h2di4vgbe@tomti.i.net-space.pl>
 <20251013123218.3lxvpc223i3m4n2q@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251013123218.3lxvpc223i3m4n2q@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::430;
 envelope-from=mchang@suse.com; helo=mail-wr1-x430.google.com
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
Cc: Michael Chang <mchang@suse.com>, grub-devel@gnu.org,
 Neal Gompa <ngompa13@gmail.com>, Marta Lewandowska <mlewando@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBPY3QgMTMsIDIwMjUgYXQgMDI6MzI6MThQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIE1vbiwgT2N0IDEzLCAyMDI1IGF0IDAxOjM5OjM3UE0gKzAyMDAsIERhbmllbCBL
aXBlciB3cm90ZToKPiA+IE9uIFRodSwgT2N0IDA5LCAyMDI1IGF0IDAzOjE4OjM3UE0gKzA4MDAs
IE1pY2hhZWwgQ2hhbmcgdmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gPiA+IFRoaXMgcGF0Y2ggcHJl
cGFyZXMgZm9yIHVzaW5nIGFuIGVudmlyb25tZW50IGJsb2NrIHN0b3JlZCBpbiBhIHJlc2VydmVk
Cj4gPiA+IGFyZWEgb2YgdGhlIGZpbGVzeXN0ZW0uIEl0IHVzZXMgY29uc3RhbnQgR1JVQl9FTlZf
QlRSRlNfT0ZGU0VUIGF0IDI1Ngo+ID4gPiBLaUIgaW4gdGhlIEJ0cmZzIGhlYWRlci4gSXQgYWxz
byBpbnRyb2R1Y2VzIHRoZSBmc19lbnZibGtfc3BlYyBhbmQKPiA+ID4gZnNfZW52YmxrIHN0cnVj
dHVyZXMgdG9nZXRoZXIgd2l0aCB0aGUgcHJvYmVfZnNfZW52YmxrIGZ1bmN0aW9uIHRvCj4gPiA+
IGlkZW50aWZ5IHRoZSByb290IGZpbGVzeXN0ZW0gYW5kIHRvIGF2b2lkIGNvbmZpZ3VyYXRpb25z
IHRoYXQgaW52b2x2ZQo+ID4gPiBkaXNrZmlsdGVyIG9yIGNyeXB0b2Rpc2suCj4gPiA+Cj4gPiA+
IFRoZSBwcm9iZSBpcyBvbmx5IGludm9rZWQgd2hlbiBncnViLWVkaXRlbnYgaXMgd29ya2luZyBv
biB0aGUgZGVmYXVsdAo+ID4gPiBlbnZpcm9ubWVudCBmaWxlIHBhdGguIFRoaXMgcmVzdHJpY3Rp
b24gZW5zdXJlcyB0aGF0IHByb2JpbmcgYW5kCj4gPiA+IHBvc3NpYmxlIHJhdyBkZXZpY2UgYWNj
ZXNzIGFyZSBub3QgdHJpZ2dlcmVkIGZvciBhcmJpdHJhcnkgdXNlciBzdXBwbGllZAo+ID4gPiBw
YXRocywgYnV0IG9ubHkgZm9yIHRoZSBzdGFuZGFyZCBncnViZW52IGZpbGUuIEluIHRoYXQgY2Fz
ZSB0aGUgY29kZQo+ID4gPiBjaGVja3MgaWYgdGhlIGZpbGVuYW1lIGVxdWFscyBERUZBVUxUX0VO
VkJMS19QQVRIIGFuZCB0aGVuIGNhbGxzCj4gPiA+IHByb2JlX2ZzX2VudmJsayB3aXRoIGZzX2Vu
dmJsa19zcGVjLiBUaGUgcmVzdWx0IGlzIHN0b3JlZCBpbiB0aGUgZ2xvYmFsCj4gPiA+IGZzX2Vu
dmJsayBoYW5kbGUuIEF0IHRoaXMgc3RhZ2UgdGhlIGV4dGVybmFsIGVudmlyb25tZW50IGJsb2Nr
IGlzIG9ubHkKPiA+ID4gZGV0ZWN0ZWQgYW5kIHJlY29yZGVkLCBhbmQgdGhlIGJlaGF2aW9yIG9m
IGdydWItZWRpdGVudiBpcyB1bmNoYW5nZWQuCj4gPiA+Cj4gPiA+IFNpZ25lZC1vZmYtYnk6IE1p
Y2hhZWwgQ2hhbmcgPG1jaGFuZ0BzdXNlLmNvbT4KPiA+ID4gUmV2aWV3ZWQtYnk6IE5lYWwgR29t
cGEgPG5nb21wYTEzQGdtYWlsLmNvbT4KPiA+ID4gUmV2aWV3ZWQtYnk6IEF2bmlzaCBDaG91aGFu
IDxhdm5pc2hAbGludXguaWJtLmNvbT4KPiA+ID4gLS0tCj4gPiA+ICB1dGlsL2dydWItZWRpdGVu
di5jIHwgMTY0ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKystCj4g
PiA+ICAxIGZpbGUgY2hhbmdlZCwgMTYzIGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKPiA+
ID4KPiA+ID4gZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi1lZGl0ZW52LmMgYi91dGlsL2dydWItZWRp
dGVudi5jCj4gPiA+IGluZGV4IGRiNmYxODdjYy4uZTY1MGNiY2QwIDEwMDY0NAo+ID4gPiAtLS0g
YS91dGlsL2dydWItZWRpdGVudi5jCj4gPiA+ICsrKyBiL3V0aWwvZ3J1Yi1lZGl0ZW52LmMKPiA+
ID4gQEAgLTIzLDggKzIzLDExIEBACj4gPiA+ICAjaW5jbHVkZSA8Z3J1Yi91dGlsL21pc2MuaD4K
PiA+ID4gICNpbmNsdWRlIDxncnViL2xpYi9lbnZibGsuaD4KPiA+ID4gICNpbmNsdWRlIDxncnVi
L2kxOG4uaD4KPiA+ID4gLSNpbmNsdWRlIDxncnViL2VtdS9ob3N0ZmlsZS5oPgo+ID4gPiArI2lu
Y2x1ZGUgPGdydWIvZW11L2hvc3RkaXNrLmg+Cj4gPiA+ICAjaW5jbHVkZSA8Z3J1Yi91dGlsL2lu
c3RhbGwuaD4KPiA+ID4gKyNpbmNsdWRlIDxncnViL2VtdS9nZXRyb290Lmg+Cj4gPiA+ICsjaW5j
bHVkZSA8Z3J1Yi9mcy5oPgo+ID4gPiArI2luY2x1ZGUgPGdydWIvY3J5cHRvLmg+Cj4gPiA+Cj4g
PiA+ICAjaW5jbHVkZSA8c3RkaW8uaD4KPiA+ID4gICNpbmNsdWRlIDx1bmlzdGQuaD4KPiA+ID4g
QEAgLTEyMCw2ICsxMjMsMzYgQEAgYmxvY2ssIHVzZSBgcm0gJXMnLiIpLAo+ID4gPiAgICBOVUxM
LCBoZWxwX2ZpbHRlciwgTlVMTAo+ID4gPiAgfTsKPiA+ID4KPiA+ID4gK3N0cnVjdCBmc19lbnZi
bGtfc3BlYyB7Cj4gPiA+ICsgIGNvbnN0IGNoYXIgKmZzX25hbWU7Cj4gPiA+ICsgIG9mZl90IG9m
ZnNldDsKPiA+ID4gKyAgc2l6ZV90IHNpemU7Cj4gPiA+ICt9Owo+ID4gPiArdHlwZWRlZiBzdHJ1
Y3QgZnNfZW52YmxrX3NwZWMgZnNfZW52YmxrX3NwZWNfdDsKPiA+ID4gKwo+ID4gPiArc3RydWN0
IGZzX2VudmJsayB7Cj4gPiA+ICsgIGZzX2VudmJsa19zcGVjX3QgKnNwZWM7Cj4gPiA+ICsgIGNv
bnN0IGNoYXIgKmRldjsKPiA+ID4gK307Cj4gPiA+ICt0eXBlZGVmIHN0cnVjdCBmc19lbnZibGsg
KmZzX2VudmJsa190Owo+ID4gPiArCj4gPiA+ICsvKgo+ID4gPiArICogZnNfZW52YmxrX3NwZWMg
ZGVzY3JpYmVzIHRoZSBmaWxlLXN5c3RlbSBzcGVjaWZpYyBsYXlvdXQgb2YgcmVzZXJ2ZWQgcmF3
Cj4gPiA+ICsgKiBibG9ja3MgdXNlZCBhcyBlbnZpcm9ubWVudCBibG9ja3MuIEF0IHByZXNlbnQg
b25seSBCdHJmcyBpcyBzdXBwb3J0ZWQuIE90aGVyCj4gPiA+ICsgKiBmaWxlLXN5c3RlbXMgbWF5
IGJlIGFkZGVkIGlmIHRoZXkgcHJvdmlkZSBhIHNpbWlsYXIgZmFjaWxpdHkgYW5kIGF2b2lkIHRo
ZQo+ID4gPiArICogbGltaXRhdGlvbiBvZiB3cml0aW5nIHRvIENPVy4KPiA+ID4gKyAqCj4gPiA+
ICsgKiBOb3RlOiBJZiB0aGlzIHRhYmxlIGlzIG1vZGlmaWVkLCBhbHNvIHVwZGF0ZQo+ID4gPiAr
ICogZ3J1Yi1jb3JlL2ZzL2J0cmZzLmM6OmJ0cmZzX2hlYWQsIHdoaWNoIGRlZmluZXMgdGhlIGxh
eW91dCBpbiB0aGUgQnRyZnMKPiA+ID4gKyAqIGhlYWRlciBhbmQgZXhwb3J0cyBHUlVCX0VOVl9C
VFJGU19PRkZTRVQsIHNvIHRoYXQgYm90aCBzdGF5IGNvbnNpc3RlbnQuCj4gPiA+ICsgKi8KPiA+
ID4gK3N0YXRpYyBmc19lbnZibGtfc3BlY190IGZzX2VudmJsa19zcGVjW10gPSB7Cj4gPiA+ICsg
IHsgImJ0cmZzIiwgR1JVQl9FTlZfQlRSRlNfT0ZGU0VULCBHUlVCX0RJU0tfU0VDVE9SX1NJWkUg
fSwKPiA+Cj4gPiBBZ2FpbiwgdGhpcyBjaGFuZ2UgZG9lcyBub3QgYmVsb25nIHRvIHRoaXMgcGF0
Y2guIEl0IHNob3VsZCBiZSBtZXJnZWQKPiA+IHdpdGggcGF0Y2ggIzMuIFRoZW4gdGhlbiBwYXRj
aCAjMyBzaG91bGQgYmUgbW92ZWQgYmVoaW5kIHBhdGNoICM5Lgo+ID4KPiA+IE90aGVyd2lzZSBw
YXRjaCBMR1RNLi4uCj4gCj4gWW91IGNhbiBhZGQgbXkgUkIgdG8gYWxsIHBhdGNoZXMgZXhjZXB0
ICMzIGFuZCB0aGlzIG9uZS4uLgoKT0suIFdpbGwgZG8gaW4gbmV4dCB2ZXJzaW9uLgoKVGhhbmtz
LApNaWNoYWVsCgo+IAo+IERhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
