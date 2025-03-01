Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E230AC282C5
	for <grub-devel@archiver.kernel.org>; Sat,  1 Mar 2025 01:10:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1toBMf-0006LF-Ma; Fri, 28 Feb 2025 20:10:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <b@horn.uk>) id 1toBMW-0006Kd-CQ
 for grub-devel@gnu.org; Fri, 28 Feb 2025 20:09:52 -0500
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <b@horn.uk>) id 1toBMU-0003II-KK
 for grub-devel@gnu.org; Fri, 28 Feb 2025 20:09:52 -0500
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-43989226283so17602045e9.1
 for <grub-devel@gnu.org>; Fri, 28 Feb 2025 17:09:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=horn.uk; s=google; t=1740791388; x=1741396188; darn=gnu.org;
 h=content-transfer-encoding:in-reply-to:cc:autocrypt:from
 :content-language:references:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to;
 bh=CmoghsYDhgxhSXQhAAsOeS2H7wTdDIRKXQFJHeJwXt0=;
 b=LNdJb6zftntJeR7cVkldRbTaJGorExRKc+Nnmeukf+i9j9vdKAzjtwQGiF0EwubDwN
 Wu5F3vrui0ZMBnGgNyyH7QYIm2ZBp3bhXL3HhDGSLGBrJ7Vaj7L6BZVnWgnwguO4ddSY
 T90avo2CdlLw6VHY8MwQGNR9cjB6AJy9ln0YAFUExygfcv7TXcBaWOpMGVQN96q9vL03
 xLq+GSd/tEX8tZi6vcozDFkLPKouIXnUQCMRnTDePHv00yHYsFjxvvIZUm9T/nDgCMNx
 5YZ1cKPo9rGwHrBOU6Rsmz6GMKdFbbcZjGCgOoP0gO81SZsFet8VJlKPO3LmzBapW+fZ
 w1aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1740791388; x=1741396188;
 h=content-transfer-encoding:in-reply-to:cc:autocrypt:from
 :content-language:references:to:subject:user-agent:mime-version:date
 :message-id:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=CmoghsYDhgxhSXQhAAsOeS2H7wTdDIRKXQFJHeJwXt0=;
 b=ICBLn1/OyVBKdSgiOLq3cRicsfMcAcV6Q0jICArgXNDu4ZIaGz/aWzWMaQgVqbccyq
 2q4WWO3D3Jj8wnC7r6quv5Vp+G1GPdi8TlaR38TCFXp2AX+4IKzeaIorZBNZnJS3vD0v
 xQCfmK2DxLetIfLT/g/rO+YoTQBKUIFRZV4X8QLTAn7AR+9IbdZk72pw13rmmIoYHFz0
 cdqs3vFIVdTZHKZBY0UR2gYtXmBMEu82oS0jTTvMfPs2ue3Nz0u3a3OUxx+V8nedYTY9
 2YCa79ktH/WRFe7pnL6RBQg1YMVbWihJWdhBks7i40lHM3t0DMfe4coSLwU7HTxgNAkN
 7WfA==
X-Gm-Message-State: AOJu0YzuS10yvZ2OyGysYWuTBXzT4IQPcEU+f62CjnGy886nuAXHRfCL
 hOF2//sSygKyfm1DTeMvCAUh5XEMuCNCEQgNhB0gR+PWd1jTmh2kXVb+4ObPSKfC9L3Pd8KWxN8
 CF73wNw==
X-Gm-Gg: ASbGncsRM0yQ7jV5uSb+LietIgE4883ujCtkkdgwvVE8e8zKBg6A77wA7p/13hu0CF+
 MLkS3j74ufRwzltUaTI3rFzRIEfdEUblKby9bljlgMdZUZoYxeOVAuw6CCyQqaZ0beS2KLgQ9Db
 YTSXjUDoOo8gmN53wtBTZwY7XJy4XjNT6jze4NmaD4Nhs5ZEPP+2WvNHnGVpmUMq3wpcsTz0bVE
 0mMvBZMX2ec4pcUzSpnvnqiCx4d6rTxPGpzh0RAnTFY7QqUBmwllj7fygsIpKH16s+brBDHR2D1
 9WBjskn6xeuH92PpaSEhEpMgjO41qAWVtvtWHeN1uh7OCBkvJLz1Xkl1cmpRW4MCOYV+q8BWwvs
 hKYefosipDNDlJLT1KImpnQsAnQ==
X-Google-Smtp-Source: AGHT+IExJjhpDCtMMhLku7dWnTeq/PVTrzqHcCLl1ZxKIliICv92wlgjBQiVAh6FQlh5nINGOQuogg==
X-Received: by 2002:a05:600c:1550:b0:439:9f19:72ab with SMTP id
 5b1f17b1804b1-43ba67583ecmr41567795e9.23.1740791387891; 
 Fri, 28 Feb 2025 17:09:47 -0800 (PST)
Received: from [192.168.1.70]
 (host81-135-239-159.range81-135.btcentralplus.com. [81.135.239.159])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-43b7a27b1c6sm74973065e9.27.2025.02.28.17.09.45
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 28 Feb 2025 17:09:46 -0800 (PST)
Message-ID: <84ec51e6-1bf8-4658-8c40-50d54951af47@horn.uk>
Date: Sat, 1 Mar 2025 01:09:43 +0000
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] fs/ntfs: Check at->attr_cur after calling next_attribute()
To: grub-devel@gnu.org
References: <20250228130739.84606-2-b@horn.uk>
 <CAEaD8JOed3Sr2_MQAhnoWkHLFao-y8UyVBc8WK-WzA1F8Kvpaw@mail.gmail.com>
Content-Language: en-GB
From: B Horn <b@horn.uk>
Autocrypt: addr=b@horn.uk; keydata=
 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
Cc: phcoder@gmail.com
In-Reply-To: <CAEaD8JOed3Sr2_MQAhnoWkHLFao-y8UyVBc8WK-WzA1F8Kvpaw@mail.gmail.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::32b; envelope-from=b@horn.uk;
 helo=mail-wm1-x32b.google.com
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Ck9uIDI4LzAyLzIwMjUgMjI6MTcsIFZsYWRpbWlyICdwaGNvZGVyJyBTZXJiaW5lbmtvIHdyb3Rl
Ogo+IFdoeSBkbyB5b3UgcmVtb3ZlIGJvdW5kYXJ5IGNoZWNrPyBNYXliZSBpdCdzIGJldHRlciB0
byBhZGQgdGhlIHNlY29uZCAKPiBib3VuZGFyeSBjaGVjayBmcm9tIGJlbG93CgpUaGUgaXNzdWUg
c3RlbXMgZnJvbSBteSBvcmlnaW5hbCBwYXRjaGVzIGJlaW5nIHJlYmFzZWQgb3ZlciBgZnMvbnRm
czogCkZpeCBvdXQtb2YtYm91bmRzIHJlYWRgLCB3aXRoIGJvdGggbXkgcGF0Y2hlcyBhbmQgdGhh
dCBjb21taXQgZml4aW5nIHRoZSAKc2FtZSBmdXp6ZWQgTlRGUyBpc3N1ZSBpbiB0aGUgd2hpbGUt
bG9vcC4gSSBmZWx0IGl0IHdhcyBiZXR0ZXIgdG8gZ2V0IGl0IAp0byBrbm93biBnb29kIHN0YXRl
IGFzIEkgdmVyaWZpZWQgbXkgb3JpZ2luYWwgcGF0Y2hlcyBhZ2FpbnN0IHF1aXRlIGEgCmZldyBO
VEZTIHZvbHVtZXMgaW5jbHVkaW5nIHNldmVyYWwgdGhhdCBjYXVzZWQgdGhlIG9yaWdpbmFsIE9P
QiByZWFkcy4KCktlZXBpbmcgdGhlIG1mdF9lbmQgY2hlY2tzIGRvZXNuJ3QgaHVydCBhZnRlciBh
ZGRpbmcgdGhlIGF0dHJfY3VyIGNoZWNrIApiYWNrIGluLCBqdXN0IG5vdCBtdWNoIHBvaW50IGFz
IGF0LT5lbmQgc2hvdWxkIGFsd2F5cyBiZSB0aGUgc2FtZSB2YWx1ZS4KCj4gCj4gTGUgdmVuLiAy
OCBmw6l2ci4gMjAyNSwgMTY6MTEsIEIgSG9ybiA8YkBob3JuLnVrIDxtYWlsdG86YkBob3JuLnVr
Pj4gYSAKPiDDqWNyaXTCoDoKPiAKPiAgICAgT24gc29tZSBOVEZTIHZvbHVtZXMgR1JVQiB3b3Vs
ZCBlbnRlciBhbiBpbmZpbml0ZSBsb29wIHdoZW4KPiAgICAgbmV4dF9hdHRyaWJ1dGUoKSByZXR1
cm5lZCBOVUxMLCB3aGljaCBjYW4gaGFwcGVuIGluIG5vcm1hbCBjYXNlcyB3aGVuCj4gICAgIHRo
ZSBlbmQgb2YgdGhlIGF0dHJpYnV0ZSBsaXN0IGlzIHJlYWNoZWQuCj4gICAgIFRoaXMgd291bGQg
dHJpZ2dlciBhIE5VTEwgZGVyZWYsIGJ1dCBhcyB0aGUgbnVsbCBwYWdlIGlzIG1hcHBlZCBvbiB0
aGUKPiAgICAgbWFqb3JpdHkgb2YgZmlybXdhcmUsIGFuIGluZmluaXRlIGxvb3Agd291bGQgb2Nj
dXIgYXMgdGhlIHdoaWxlIGxvb3AKPiAgICAgZGlkbid0IG1ha2UgYW55IHByb2dyZXNzLgo+IAo+
ICAgICBGaXhpbmcgdGhpcyBieSB2ZXJpZnlpbmcgdGhlIHZhbHVlIG9mIGF0LT5hdHRyX2N1ciBv
biB0aGUgbmV4dCBpdGVyYXRpb24KPiAgICAgb2YgdGhlIGxvb3AsIGFmdGVyIGl0IGhhcyBiZWVu
IHNldCB0byB0aGUgcmVzdWx0IG9mIG5leHRfYXR0cmlidXRlKCkuCj4gICAgIEFsc28gcmVtb3Zp
bmcgdGhlIHJlZHVuZGFudCBjaGVjayBhZ2FpbnN0IG1mdF9lbmQgYXMgdGhlCj4gICAgIG5leHRf
YXR0cmlidXRlKCkgc2hvdWxkIGhhbmRsZSB0aGF0IG5vdy4KPiAgICAgQSBwb2ludGVyIHRvIHRo
ZSBlbmQgb2YgdGhlIGJ1ZmZlciBpcyBzdG9yZWQgaW4gYXQtPmVuZCwgd2hpY2ggaXMKPiAgICAg
aW5pdGlhbGl6ZWQgdGhlIHNhbWUgd2F5IGFzIG1mdF9lbmQgd2FzLgo+IAo+ICAgICBGaXhlczog
aHR0cHM6Ly9zYXZhbm5haC5nbnUub3JnL2J1Z3MvaW5kZXgucGhwPzY2ODU1IDxodHRwczovLwo+
ICAgICBzYXZhbm5haC5nbnUub3JnL2J1Z3MvaW5kZXgucGhwPzY2ODU1Pgo+IAo+ICAgICBSZXBv
cnRlZC1ieTogQW5kcmVhcyBLbGF1ZXIgPGFuZHJlYXMua2xhdWVyQG1ldGFtb3JwaGVyLmRlCj4g
ICAgIDxtYWlsdG86YW5kcmVhcy5rbGF1ZXJAbWV0YW1vcnBoZXIuZGU+Pgo+ICAgICBTaWduZWQt
b2ZmLWJ5OiBCIEhvcm4gPGJAaG9ybi51ayA8bWFpbHRvOmJAaG9ybi51az4+Cj4gICAgIC0tLQo+
ICAgICAgwqBncnViLWNvcmUvZnMvbnRmcy5jIHwgNSArLS0tLQo+ICAgICAgwqAxIGZpbGUgY2hh
bmdlZCwgMSBpbnNlcnRpb24oKyksIDQgZGVsZXRpb25zKC0pCj4gCj4gICAgIGRpZmYgLS1naXQg
YS9ncnViLWNvcmUvZnMvbnRmcy5jIGIvZ3J1Yi1jb3JlL2ZzL250ZnMuYwo+ICAgICBpbmRleCA5
NjA4MzNhMzQuLjc3NTMxZTYyNyAxMDA2NDQKPiAgICAgLS0tIGEvZ3J1Yi1jb3JlL2ZzL250ZnMu
Ywo+ICAgICArKysgYi9ncnViLWNvcmUvZnMvbnRmcy5jCj4gICAgIEBAIC0zMTEsOCArMzExLDYg
QEAgZnJlZV9hdHRyIChzdHJ1Y3QgZ3J1Yl9udGZzX2F0dHIgKmF0KQo+ICAgICAgwqBzdGF0aWMg
Z3J1Yl91aW50OF90ICoKPiAgICAgIMKgZmluZF9hdHRyIChzdHJ1Y3QgZ3J1Yl9udGZzX2F0dHIg
KmF0LCBncnViX3VpbnQ4X3QgYXR0cikKPiAgICAgIMKgewo+ICAgICAtwqAgZ3J1Yl91aW50OF90
ICptZnRfZW5kOwo+ICAgICAtCj4gICAgICDCoCDCoGlmIChhdC0+ZmxhZ3MgJiBHUlVCX05URlNf
QUZfQUxTVCkKPiAgICAgIMKgIMKgIMKgewo+ICAgICAgwqAgwqAgwqByZXRyeToKPiAgICAgQEAg
LTM4Niw4ICszODQsNyBAQCBmaW5kX2F0dHIgKHN0cnVjdCBncnViX250ZnNfYXR0ciAqYXQsCj4g
ICAgIGdydWJfdWludDhfdCBhdHRyKQo+ICAgICAgwqAgwqAgwqAgwqByZXR1cm4gTlVMTDsKPiAg
ICAgIMKgIMKgIMKgfQo+ICAgICAgwqAgwqBhdC0+YXR0cl9jdXIgPSBhdC0+YXR0cl9ueHQ7Cj4g
ICAgIC3CoCBtZnRfZW5kID0gYXQtPm1mdC0+YnVmICsgKGF0LT5tZnQtPmRhdGEtPm1mdF9zaXpl
IDw8Cj4gICAgIEdSVUJfTlRGU19CTEtfU0hSKTsKPiAgICAgLcKgIHdoaWxlIChhdC0+YXR0cl9j
dXIgPCBtZnRfZW5kICYmICphdC0+YXR0cl9jdXIgIT0gMHhGRikKPiAgICAgK8KgIHdoaWxlIChh
dC0+YXR0cl9jdXIgJiYgKmF0LT5hdHRyX2N1ciAhPSAweEZGKQo+ICAgICAgwqAgwqAgwqB7Cj4g
ICAgICDCoCDCoCDCoCDCoGF0LT5hdHRyX254dCA9IG5leHRfYXR0cmlidXRlIChhdC0+YXR0cl9j
dXIsIGF0LT5lbmQpOwo+ICAgICAgwqAgwqAgwqAgwqBpZiAoKmF0LT5hdHRyX2N1ciA9PSBHUlVC
X05URlNfQVRfQVRUUklCVVRFX0xJU1QpCj4gICAgIC0tIAo+ICAgICAyLjQ4LjEKPiAKPiAKPiAg
ICAgX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KPiAgICAg
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKPiAgICAgR3J1Yi1kZXZlbEBnbnUub3JnIDxtYWlsdG86
R3J1Yi1kZXZlbEBnbnUub3JnPgo+ICAgICBodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsIDxodHRwczovLwo+ICAgICBsaXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbD4KPiAKPiAKPiBfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwo+IEdydWItZGV2ZWwgbWFpbGluZyBsaXN0Cj4gR3J1Yi1kZXZl
bEBnbnUub3JnCj4gaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
