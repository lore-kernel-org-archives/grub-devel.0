Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2D3A3CCF9E3
	for <grub-devel@archiver.kernel.org>; Tue, 11 Nov 2025 04:20:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vIfrY-0003EF-Qr; Mon, 10 Nov 2025 23:20:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1vIfqH-0001FW-83
 for grub-devel@gnu.org; Mon, 10 Nov 2025 23:19:02 -0500
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1vIfqF-0002I1-Cr
 for grub-devel@gnu.org; Mon, 10 Nov 2025 23:18:53 -0500
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-477770019e4so28635455e9.3
 for <grub-devel@gnu.org>; Mon, 10 Nov 2025 20:18:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1762834729; x=1763439529; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date:from:to:cc
 :subject:date:message-id:reply-to;
 bh=zrs6QHDoKiLYYVFfugJS58Djg5sYNbbV+G+VRZsf8js=;
 b=R6JJYXECdRuQ+YL2xzGryOxEvuZ1YUusYd8O3nYr3PNmXKgE7NUeZ4JTDk7YUlauFC
 3L2UIpHvn399d5hRTg+2SQbXeBTyMehxL9iIqoe9F5cvyqEc5qNbOTgTTsh1B2102S24
 OTK9Gwk/c1JDd+CSNlG+FB7AKGuOD/do3Zp25LGJ+XsHaPw2FGawH6yN8JTHJbY2w8RT
 PUVmqigQHjVE0tGfwjMetUlTI6vPkSqC9pF40rLjb3TaweUjJQEwA0o+OOefGU4szvaC
 I4LrYll8sjHHraFSsXsCX+ZHPnCrx3Q3lmuI0nAT+kneKSzCbquhfBwuw8r/ZdJf2ESh
 ORgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762834729; x=1763439529;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=zrs6QHDoKiLYYVFfugJS58Djg5sYNbbV+G+VRZsf8js=;
 b=JO+IXmvtMu+/k3+vBvrY23f3JCHuzO3nNkG53GP3bdl11xzz1riR6odbk+PXFKNLL4
 QpjtQXJfR3BMQiFyGE6dEPCrRhqPasjGpNUgfuVi4Zkme4QhG5jFV/kss4qMENoLZ1zm
 U7aqmPoMlG/y9rAibKurhgK4BmV/txHgfBBxujQy6t6MJiLbPCtO70cik6FhH5+BXJzn
 FyQ5wYCyjCMfexsvgMCaQ+lYo79pI12fZW16xfyG3uwPN5yzkmK9xL+HM4VcPDfi+BRe
 iXbe1tG8r7D6nzvmyhIneWtB3C1/c4nRfFgYzw83FgwqvNQc5ohso4Xr7OB47yzkKYQ/
 6IUw==
X-Gm-Message-State: AOJu0YxYKu3SHfKzKsJAALH9pwg1o5tF5cn5sZy/OECsLxQM1BYsJ5mv
 PZl/wKEuwtmi3y7RnzDMiT+QT0agvXRZ5S1wohyVyU/+UJRPV3ShYTiCKs3TV0z3ebdVJfs/Ult
 768Pc
X-Gm-Gg: ASbGncuRuPZuH0G/vYjcmWwO6ap/Lph4xgkCvEAQu2joiZHU5smHR7ABeM78rj2CJkE
 Ud0BFPIPr+7nmRqRxHPlXiPuz1ItLlC1h7mu6HRBiZPMtYIV970oy1pXnNEKXOwwAw6qfn29YQC
 lNYGNEW1HDwIupoq2CrEF6jxtNxvbGJ623u8epE7Vx+PEsZ0eGcxLriwjj1k9nU6z0dNf2Lmurb
 VgY3ogzTx0pGyMevKlJZwPbSKj0hwZ/N4yMs7X+A0iSKgeirc/n+37omo3sCjp8P4tvdjN2moDC
 8+UZlyO+pAlHfshejZIl6fUEdDuza6u/oRkq2oNTO2I+hrjp5f+9Q1rKBwJCG/BrNr2yEMUbLaN
 naPOrnrHJG1JztbYoiU6XFzE4wnbECOm99GhTs15DXZ+cd/gHFAb0epXU7uh1eypFHrN7RYV1sP
 UkNuKywuz2NkaBBL0xxn9ZDZw0R/PjUha8rrJcw/953bc6InSbJLfU25wXJHEa41s6WW2Dd0r9E
 Azehiw=
X-Google-Smtp-Source: AGHT+IEvKzCeASJ6AWMDfEMIh8j/dzvO/YdRMKeCPNgIJvowPHPlOUg42cRCeopJtxfPPJvCCy7hIw==
X-Received: by 2002:a05:600c:c4b7:b0:475:e09c:960e with SMTP id
 5b1f17b1804b1-4777327b254mr116504255e9.32.1762834729328; 
 Mon, 10 Nov 2025 20:18:49 -0800 (PST)
Received: from localhost
 (2001-b011-300c-f29d-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:f29d:7e57:58ff:fec7:948b])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-29650c5fadesm163945895ad.41.2025.11.10.20.18.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 10 Nov 2025 20:18:48 -0800 (PST)
Date: Tue, 11 Nov 2025 12:18:45 +0800
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] blsuki: Fix grub_errno leakage in
 blsuki_is_default_entry()
Message-ID: <5qjp5zvzkm64wjtf7wmztwmwepzlneke6k4j7wkynfo66yq6rp@4w66usk2ving>
Mail-Followup-To: The development of GNU GRUB <grub-devel@gnu.org>, 
 Michael Lawnick <michael.lawnick@nokia.com>
References: <20251110073813.20146-1-mchang@suse.com>
 <ac428e84-0c04-47e8-8c65-1c3a9f55ba67@nokia.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ac428e84-0c04-47e8-8c65-1c3a9f55ba67@nokia.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::336;
 envelope-from=mchang@suse.com; helo=mail-wm1-x336.google.com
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
Cc: Michael Chang <mchang@suse.com>,
 Michael Lawnick <michael.lawnick@nokia.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBOb3YgMTAsIDIwMjUgYXQgMDM6NTU6MDNQTSArMDEwMCwgTWljaGFlbCBMYXduaWNr
IHZpYSBHcnViLWRldmVsIHdyb3RlOgo+IAo+IAo+IEFtIDEwLjExLjIwMjUgdW0gMDg6Mzggc2No
cmllYiBNaWNoYWVsIENoYW5nIHZpYSBHcnViLWRldmVsOgo+ID4gVGhlIGdydWJfc3RydG9sKCkg
Y2FsbCBpbiBibHN1a2lfaXNfZGVmYXVsdF9lbnRyeSgpIGNhbiBzZXQgZ3J1Yl9lcnJubwo+ID4g
dG8gR1JVQl9FUlJfQkFEX05VTUJFUiBpZiB0aGUgaW5wdXQgc3RyaW5nIGNhbm5vdCBiZSBjb252
ZXJ0ZWQgaW50byBhbnkKPiA+IHZhbGlkIGRpZ2l0cy4KPiA+IAo+ID4gVGhpcyBlcnJubyB2YWx1
ZSBpcyBjdXJyZW50bHkgbGVmdCB1bmNsZWFyZWQsIHdoaWNoIGNhbiBsZWFkIHRvCj4gPiB1bmV4
cGVjdGVkIGJlaGF2aW9yIGluIHN1YnNlcXVlbnQgbG9naWMgdGhhdCB0ZXN0cyB0aGUgcmVzdWx0
IG9mIGEKPiA+IGZ1bmN0aW9uIGJ5IGNoZWNraW5nIGdydWJfZXJybm8uCj4gPiAKPiA+IENsZWFy
IGdydWJfZXJybm8gYW5kIHJldHVybiBmYWxzZSB3aGVuIEdSVUJfRVJSX0JBRF9OVU1CRVIgaXMg
c2V0LCBhcwo+ID4gdGhpcyBzcGVjaWZpYyBlcnJvciBzaG91bGQgYmUgaWdub3JlZCBpbiB0aGlz
IGNvbnRleHQuCj4gPiAKPiA+IFNpZ25lZC1vZmYtYnk6IE1pY2hhZWwgQ2hhbmcgPG1jaGFuZ0Bz
dXNlLmNvbT4KPiA+IC0tLQo+ID4gIGdydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYyB8IDYgKysr
KysrCj4gPiAgMSBmaWxlIGNoYW5nZWQsIDYgaW5zZXJ0aW9ucygrKQo+ID4gCj4gPiBkaWZmIC0t
Z2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2Jsc3VraS5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2Js
c3VraS5jCj4gPiBpbmRleCAyMWQ3NjdmMDUuLmRmMjViNmZiYyAxMDA2NDQKPiA+IC0tLSBhL2dy
dWItY29yZS9jb21tYW5kcy9ibHN1a2kuYwo+ID4gKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2Js
c3VraS5jCj4gPiBAQCAtMTUxMCw2ICsxNTEwLDEyIEBAIGJsc3VraV9pc19kZWZhdWx0X2VudHJ5
IChjb25zdCBjaGFyICpkZWZfZW50cnksIGdydWJfYmxzdWtpX2VudHJ5X3QgKmVudHJ5LCBpbnQK
PiA+ICAgICAgcmV0dXJuIHRydWU7Cj4gPiAgCj4gPiAgICBkZWZfaWR4ID0gZ3J1Yl9zdHJ0b2wg
KGRlZl9lbnRyeSwgJmRlZl9lbnRyeV9lbmQsIDApOwo+ID4gKyAgaWYgKGdydWJfZXJybm8gPT0g
R1JVQl9FUlJfQkFEX05VTUJFUikKPiA+ICsgICAgewo+ID4gKyAgICAgIGdydWJfZXJybm8gPSBH
UlVCX0VSUl9OT05FOwo+ID4gKyAgICAgIHJldHVybiBmYWxzZTsKPiA+ICsgICAgfQo+ID4gKwo+
ID4gICAgaWYgKCpkZWZfZW50cnlfZW5kICE9ICdcMCcgfHwgZGVmX2lkeCA8IDAgfHwgZGVmX2lk
eCA+IEdSVUJfSU5UX01BWCkKPiA+ICAgICAgcmV0dXJuIGZhbHNlOwo+ID4gIAo+IFRoaXMgd2F5
IHlvdSdsbCBjbGVhciBhIHBvc3NpYmxlIHByZXZpb3VzIEdSVUJfRVJSX0JBRF9OVU1CRVIKPiBT
aG91bGRuJ3QgaXQgYmUgdGhpcyB3YXk6CgpObywgSSB0aGluayB0aGlzIHBhdGNoIGRvZXMgbm90
IGludHJvZHVjZSBzdWNoIGJlaGF2aW9yIGNoYW5nZS4gVGhlCnByZXZpb3VzIGVycm9yIG9mIGFu
eSBraW5kIGlzIG5vdCBjb25zaWRlcmVkIGFuIGlzc3VlLCBhbmQgdGhlcmUgd2FzIG5vCmludGVu
dCB0byBwcmVzZXJ2ZSB0aGVtIHVubGVzcyBncnViX3N0cnRvbCgpIHdhcyBleHBsaWNpdGx5IHN1
cnJvdW5kZWQKYnkgZ3J1Yl9lcnJvcl9wdXNoKCkvZ3J1Yl9lcnJvcl9wb3AoKSwgYnV0IGFwcGFy
YW50bHkgaXQgaXMgbm90IHRoZXJlCmJlZm9yZSB0aGUgcGF0Y2ggaXMgYXBwbGllZC4gVGhlIGVy
cm9yIHJldHVybiBpcyBhbHdheXMgb3ZlcnJpZGRlbiBieQp0aGUgZXJyb3IgcmV0dXJuIGNvZGUg
b2YgZ3J1Yl9zdHJ0b2woKSBpZiB0aGVyZSdzIGFueS4KCj4gICAgICByZXR1cm4gdHJ1ZTsKPiAK
PiArICBvbGRfZXJyID0gZ3J1Yl9lcnJubzsKPiArICBncnViX2Vycm5vID0gR1JVQl9FUlJfTk9O
RTsKPiAgICBkZWZfaWR4ID0gZ3J1Yl9zdHJ0b2wgKGRlZl9lbnRyeSwgJmRlZl9lbnRyeV9lbmQs
IDApOwo+ICsgIGlmIChncnViX2Vycm5vID09IEdSVUJfRVJSX0JBRF9OVU1CRVIpCj4gKyAgICB7
Cj4gKyAgICAgIGdydWJfZXJybm8gPSBvbGRfZXJyOwo+ICsgICAgICByZXR1cm4gZmFsc2U7Cj4g
KyAgICB9Cj4gKyAgICBncnViX2Vycm5vID0gb2xkX2VycjsKPiArCgpJTUhPIHJlc3RvcmluZyB1
bmhhbmRsZWQgZ3J1Yl9lcnJubyBoZXJlIHdvdWxkIHN0aWxsIGJlIGNvbnNpZGVyZWQgYQpidWcu
IEl0IGNvdWxkIHNwcmVhZCB0byBvdGhlciB1bnJlbGF0ZWQgbW9kdWxlcyBvciBmdW5jdGlvbnMg
d2hpY2ggbWlnaHQKaW50ZXJwcmV0IGl0IGFzIGFuIHVuc3BlY2lmaWVkL3Vua25vd24gZXJyb3Ig
YW5kIHRodXMgZGlzcnVwdCB0aGUgYm9vdApwcm9jZXNzIGluIG9uZSB3YXkgb3IgYW5vdGhlci4g
VGhpcyBpcyBleGFjdGx5IHdoYXQgdGhlIHBhdGNoIHRyeWluZyB0bwphdm9pZC4KClRoYW5rcywK
TWljaGFlbAoKCj4gICAgaWYgKCpkZWZfZW50cnlfZW5kICE9ICdcMCcgfHwgZGVmX2lkeCA8IDAg
fHwgZGVmX2lkeCA+IEdSVUJfSU5UX01BWCkKPiAgICAgIHJldHVybiBmYWxzZTsKPiAKPiBKTVRD
Cj4gS1IgTWljaGFlbAo+IAo+IF9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCj4gR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKPiBHcnViLWRldmVsQGdudS5vcmcK
PiBodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
