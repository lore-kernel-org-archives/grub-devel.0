Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D27D3E784A9
	for <grub-devel@archiver.kernel.org>; Thu,  5 Oct 2023 06:08:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qoHWr-00015a-6s; Thu, 05 Oct 2023 02:08:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1qoHWp-0000m7-3v
 for grub-devel@gnu.org; Thu, 05 Oct 2023 02:08:07 -0400
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1qoHWn-000706-DU
 for grub-devel@gnu.org; Thu, 05 Oct 2023 02:08:06 -0400
Received: by mail-pf1-x42c.google.com with SMTP id
 d2e1a72fcca58-690bc3f82a7so516118b3a.0
 for <grub-devel@gnu.org>; Wed, 04 Oct 2023 23:08:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=axtens.net; s=google; t=1696486082; x=1697090882; darn=gnu.org;
 h=message-id:in-reply-to:to:references:date:subject:mime-version
 :content-transfer-encoding:from:from:to:cc:subject:date:message-id
 :reply-to; bh=FmVJuCI0/lUn07JqJY7mEEgvhN52P+sJNBYi4Ls2hU8=;
 b=fNTV7+isKxu6e6Xcb3zo/ZpXQn7zjcleUrduH5fE/MIftXjj/TblUJDohIQPeFYxh/
 Mqm8s9bRj2312uOcQkIUSoawRPK7wqUEYnLV8oXRm7q+mkP+gXBgcdxdTq1ZQ6MWiA4G
 w5q9r0YBIvqjzVXKXFzlzWO2X30K7u9k4YqK8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696486082; x=1697090882;
 h=message-id:in-reply-to:to:references:date:subject:mime-version
 :content-transfer-encoding:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=FmVJuCI0/lUn07JqJY7mEEgvhN52P+sJNBYi4Ls2hU8=;
 b=d4wlnZbHArAva4HSsWraWtxGrvR+ohgeasIQ9mY3m1am+ZHxSxLirhJDLV+FNAqRLG
 u3axkFvGZST35Qhydyj08MgvJrp+VLq+JoPQdMBjq6Ye88uXeGwVXc/r+dt01YZm1nn4
 p/SVr63bQPlvxr5jid/3p5TX4P0RbIr/NdERDcocjtzYTZpH2A3NRPz9bHFA8Z77TlGy
 rQF/4vkjwJ6DxBP3ZXqldoWsN21AcpCwcMgvCJ49oGnper9n1btHSTnyj25YOvl25BnA
 fB3HQqxL8tlgkmmNb+FsunmywLCv8SaERlo6qB19pwDvwm+FeUOOHcpsPYWaXTL3YCoO
 F3Dg==
X-Gm-Message-State: AOJu0Ywkw2R1XK2gwqcEvYhtefNQn54jwh1fNTzVwCBwblo8mqvfqKAc
 E5zsImM264o8ZO9qOztywiMbqXpJX4H4aQ03/Ug=
X-Google-Smtp-Source: AGHT+IEPvxzNEPEIQJrX5aabpBOjyJcm/54M79YvCx9QT0HsIaQb4emqmG2iRImN3kwu8Od1QFqZHw==
X-Received: by 2002:a05:6a21:9986:b0:160:cf09:8019 with SMTP id
 ve6-20020a056a21998600b00160cf098019mr4715034pzb.32.1696486082067; 
 Wed, 04 Oct 2023 23:08:02 -0700 (PDT)
Received: from smtpclient.apple ([2001:4479:e000:e400:d5e1:cfa9:c607:5113])
 by smtp.gmail.com with ESMTPSA id
 f18-20020aa78b12000000b0068fda1db80bsm544949pfd.75.2023.10.04.23.08.00
 for <grub-devel@gnu.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Wed, 04 Oct 2023 23:08:01 -0700 (PDT)
From: Daniel Axtens <dja@axtens.net>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3731.500.231\))
Subject: Re: Module dependencies
Date: Thu, 5 Oct 2023 17:07:47 +1100
References: <CA+bRGFqEZ8hJzH58Yw4vSgmq+8kGXSpa3DF3nm1U6ow+sr3jQw@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <CA+bRGFqEZ8hJzH58Yw4vSgmq+8kGXSpa3DF3nm1U6ow+sr3jQw@mail.gmail.com>
Message-Id: <176B18AB-FFA9-4CA0-BA67-CC69957BC7F5@axtens.net>
X-Mailer: Apple Mail (2.3731.500.231)
Received-SPF: pass client-ip=2607:f8b0:4864:20::42c;
 envelope-from=dja@axtens.net; helo=mail-pf1-x42c.google.com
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

KFVubGVzcyBhbnl0aGluZyBoYXMgY2hhbmdlZCBkcmFtYXRpY2FsbHkgaW4gdGhlIGxhc3QgeWVh
cjopIERlcGVuZGVuY2llcyBhcmUgY2FsY3VsYXRlZCBhdXRvbWF0aWNhbGx5IG9uIHRoZSBiYXNp
cyBvZiBzeW1ib2xzIHRoYXQgeW91IHVzZSBpbiB5b3VyIG1vZHVsZS4gSWYgeW91IGxvb2sgYXQg
Z2VubW9kZGVwLmF3ayBhbmQgd29yayBvdXQgZnJvbSB0aGVyZSB5b3UgY2FuIGdldCBhIGhhbmRs
ZSBvbiB0aGUgcHJvY2Vzcy4gSWYgeW91IG9ubHkgdXNlIHN5bWJvbHMgcHJvdmlkZWQgYnkgdGhl
IOKAmGtlcm5lbOKAmSwgdGhlbiB5b3Ugd29u4oCZdCBoYXZlIGFueSBkZXBlbmRlbmNpZXMuCgpJ
ZiB5b3UgYXJlIHdyaXRpbmcgYSBuZXcgbW9kdWxlLCBtYWtlIHN1cmUgaXTigJlzIHNwZWNpZmll
ZCBpbiBNYWtlZmlsZS5jb3JlLmRlZiBhbmQgeW914oCZdmUgcmVnZW5lcmF0ZWQgdGhlIG5lY2Vz
c2FyeSBmaWxlcy4gKEZyb20gbWVtb3J5IEkgdXNlZCB0byBuZWVkIGEgZnVsbCBib290c3RyYXAg
dG8gZ2V0IGNoYW5nZXMgdG8gcGVyY29sYXRlIHRocm91Z2guKQoKS2luZCByZWdhcmRzLApEYW5p
ZWwKCj4gT24gNCBPY3QgMjAyMywgYXQgODozMSBwbSwgT2xpdmVyIFN0ZWZmZW4gPG9zdGVmZmVu
QHJlZGhhdC5jb20+IHdyb3RlOgo+IAo+IEhpLAo+IAo+IElzIHRoZXJlIGEgd2F5IHRvIHNwZWNp
ZnkgZGVwZW5kZW5jaWVzIGZvciBhIG1vZHVsZT8gQXMgaW4gYSBsaXN0IG9mCj4gb3RoZXIgbW9k
dWxlcyB0aGF0IG5lZWQgdG8gYmUgbG9hZGVkIGJlZm9yZT8KPiAKPiBJIGZvdW5kIGEgbWFjcm8g
bmFtZWQgR1JVQl9NT0RfREVQIGluIGRoLmgsIGJ1dCB3aGVuIEkgdXNlIGl0IGluIHRoZQo+IG1v
ZHVsZSdzIC5jIGZpbGUgSSBnZXQgZXJyb3JzIGFib3V0IGEgbWlzc2luZyAubW9kZGVwcyBzZWN0
aW9uLiBJdCBhbHNvCj4gZG9lcyBub3Qgc2VlbSB0byBiZSBpbiB1c2UgYW55d2hlcmUuCj4gCj4g
SG93IGFyZSBkZXBlbmRlbmNpZXMgaGFuZGxlZD8gSSBsb29rZWQgYXQgbW9kZGVwLmxzdCBhbmQg
aXQgZG9lcyBub3QKPiBzaG93IGFueXRoaW5nIGxpc3RlZCBmb3IgdGhlIG1vZHVsZSBJIGFtIHdv
cmtpbmcgb24sIHdoaWxlIG90aGVyIG1vZHVsZXMKPiBoYXZlIGEgbGlzdCBvZiBkZXBlbmRlbmNp
ZXMuIFdoYXQgYW0gSSBtaXNzaW5nIGhlcmU/Cj4gCj4gVGhhbmtzIGEgbG90LAo+IAo+IE9saXZl
cgo+IAo+IAo+IF9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
Cj4gR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKPiBHcnViLWRldmVsQGdudS5vcmcKPiBodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCgoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
