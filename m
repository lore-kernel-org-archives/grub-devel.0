Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C335CC02182
	for <grub-devel@archiver.kernel.org>; Tue, 21 Jan 2025 11:22:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1taCK3-0001hh-5c; Tue, 21 Jan 2025 06:21:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1taCK2-0001hS-9y
 for grub-devel@gnu.org; Tue, 21 Jan 2025 06:21:30 -0500
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1taCJv-00084q-W4
 for grub-devel@gnu.org; Tue, 21 Jan 2025 06:21:30 -0500
Received: by mail-ej1-x634.google.com with SMTP id
 a640c23a62f3a-ab34a170526so799893666b.0
 for <grub-devel@gnu.org>; Tue, 21 Jan 2025 03:21:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1737458481; x=1738063281; darn=gnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:mail-followup-to:message-id:subject:cc:to
 :from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=EAlMpgDUysnM4Jhpv0arMa1IWaBi/z/PxF5xWvoWNCs=;
 b=Z9WBj/aosPPf+qYIboKNOHzKD3GbngM+v67DiJCBHV3G3eVQhP6WfH65vtHLa47CRh
 loiY/8bGWJnt7esm7QirWbMmIGl3BNYZhtJZbNjmyhENeYIHv9ByojqF97HiJorP6vka
 9DD3xsY0jMThUfXH64LBgYznrjkoksKZ+Su2vsIQtOUZ5JILqvDwviX49DxaY5n9cPsV
 fPAk3h7y+kXbngJu+Hjfp988ag31m64s/vqVIuVH2gfPGsqBRAUR9N+tfzdqVb2n63i2
 6Jt/dLmIcWKPTEkmBr8gWXHk+KDrVW5s3dkWQQuqRc5g9H1TbDL7pXWldEw5njkb3cg/
 eMOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1737458481; x=1738063281;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:mail-followup-to:message-id:subject:cc:to
 :from:date:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=EAlMpgDUysnM4Jhpv0arMa1IWaBi/z/PxF5xWvoWNCs=;
 b=TukKtca5Z//+LPfUDlDh04TJG5+6yb3ylVqX33yLNXmFt/gsNy+W9BB90c26sicGyf
 GGIFzYD3wZDcDkks5QVFhn+663S6xArkA4cqkBB5rCgJz2tpVnhwmhwuayaYl9PJF3cm
 D7IwitAmo2RRu00jk3VJPaq7AIBRwy/LGUSX/T7tc1G8FwmXEN5wAn8sNqRvAUdkcPmc
 2jWopUkAw7IhSSBRfj7I4VCD6KIINkh+q1CHaPbpvZayEV1IE+6T+yYa2Lv0WT+Z53Wg
 4nWeVrjYQRKU18QYYTeRxPsKoT7Zupwskuy2OzsDW6/YFLjIqTYp5THyT1PQ4hJL+/0e
 xSvg==
X-Gm-Message-State: AOJu0Yx2TSwRXDNNnil9uxf0Y2bLNLsv/RuD+LorO7T5xP7gmKpxdY8H
 q48YxNugRe0wNtTMKtzvodeMXckWv5KUd8YgRsblTI7YKoiDTFYPrnEJn4tMpDw=
X-Gm-Gg: ASbGncvlMwRUx7x04pUDHtSCdqI9znBiL4Ro14IzwSY5UvSLcfAJmLJOc0sjnUogb/h
 ilwRhVmiY6+pzrJ1KaWGonx5PbhAsjRZc8MpdskXcG6UORR1ASD2hzNaFhYlE250//iThsjnW3L
 iqb6TTAKvxqICYS9xwlSAnBp+tKWxx1JTCu+ueFpT9P/cK1GTBaWOrIuhdgedAuy+kM0P9UqeJB
 f3KbejSvHfzaGsXK+O7Rp1vJU6FsWJNlE2RLVnNV78IOIMvYE3e/Z2dM5i0Krg+V+Ot0M9ZuxR+
 OIfJer41Sp8EOzNnNFhIlU46mjAZXSSGLK4kEXsDIh5lFMTBb6JhzjL2oYCNMA==
X-Google-Smtp-Source: AGHT+IHG4AXzmGAC0ymyU6sVBp28CKvtcQsL6TIdCjJWCZXwGFpxk31eDMiF5kZ8Wbt6fpxLdMiI+g==
X-Received: by 2002:a17:907:7243:b0:aa6:87e8:1d08 with SMTP id
 a640c23a62f3a-ab38b0b9b3amr1485028566b.8.1737458481071; 
 Tue, 21 Jan 2025 03:21:21 -0800 (PST)
Received: from localhost
 (2001-b011-300c-740d-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:740d:7e57:58ff:fec7:948b])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-72dab7f1b6csm9037533b3a.14.2025.01.21.03.21.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 21 Jan 2025 03:21:20 -0800 (PST)
Date: Tue, 21 Jan 2025 19:21:18 +0800
To: Pascal Hambourg <pascal@plouf.fr.eu.org>
Subject: Re: [PATCH RESEND] grub-install: force journal draining to ensure
 data integrity
Message-ID: <zcyvfm5aude4iutymsds5iil4z3n5co67b6em6fyft343s4hlh@hrpumalay4s6>
Mail-Followup-To: Pascal Hambourg <pascal@plouf.fr.eu.org>, 
 The development of GNU GRUB <grub-devel@gnu.org>,
 Anthony Iliopoulos <ailiop@suse.com>
References: <20250121062533.162996-1-mchang@suse.com>
 <575f5dc0-c180-400d-b794-52d371229970@plouf.fr.eu.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <575f5dc0-c180-400d-b794-52d371229970@plouf.fr.eu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::634;
 envelope-from=mchang@suse.com; helo=mail-ej1-x634.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
 The development of GNU GRUB <grub-devel@gnu.org>,
 Anthony Iliopoulos <ailiop@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBKYW4gMjEsIDIwMjUgYXQgMDc6NDE6MDNBTSArMDEwMCwgUGFzY2FsIEhhbWJvdXJn
IHdyb3RlOgo+IExlIDIxLzAxLzIwMjUgw6AgMDc6MjUsIE1pY2hhZWwgQ2hhbmcgdmlhIEdydWIt
ZGV2ZWwgYSDDqWNyaXTCoDoKPiA+IEluIFhGUywgdGhlIHN5c3RlbSB3b3VsZCBlbmQgdXAgaW4g
dW5ib290YWJsZSBzdGF0ZSBpZiBhbiBhYnJ1cHQgcG93ZXIKPiA+IG9mZiBhZnRlciBncnViLWlu
c3RhbGwgaXMgb2NjdXJpbmcuIEl0IGNhbiBiZSBlYXNpbHkgcmVwcm9kdWNlZCB3aXRoLgo+ID4g
Cj4gPiAgICBncnViLWluc3RhbGwgL2Rldi92ZGE7IHJlYm9vdCAtZgo+ID4gCj4gPiBUaGUgZ3J1
YiBlcnJvciB3b3VsZCBzaG93IG1hbnkgZGlmZmVyZW50IGtpbmRzIG9mIGNvcnJ1cHRpb24gaW4K
PiA+IGZpbGVzeXN0ZW0gYW5kIHRoZSBwcm9ibGVtIGJvaWxzIGRvd24gdG8gaW5jb21wbGV0ZWQg
am91cm5hbCB0cmFuc2FjdGlvbgo+ID4gd2hpY2ggd291bGQgbGVhdmUgcGVuZGluZyB3cml0ZXMg
YmVoaW5kIGluIHRoZSBvbi1kaXNrIGpvdXJuYWwuIEl0IGlzCj4gPiB0aGVyZWZvcmUgbmVjZXNz
YXJ5IHRvIHJlY292ZXIgdGhlIHN5c3RlbSB2aWEgcmUtbW91bnRpbmcgdGhlIGZpbGVzeXN0ZW0K
PiA+IGZyb20gbGludXggc3lzdGVtIHRoYXQgYWxsIHBlbmRpbmcgam91cm5hbCBsb2cgY2FuIGJl
IHJlcGxheWVkLgo+IAo+IERvZXNuJ3QgaXQgYWxzbyBoYXBwZW4gYWZ0ZXIgdGhlIHVwZGF0ZSBv
ZiBhbnkgZmlsZXMgR1JVQiByZWFkcywgc3VjaCBhcwo+IGdydWIuY2ZnLCBrZXJuZWwgaW1hZ2Vz
IG9yIGluaXRyZHMgPwoKWWVzLCBidXQgdGhlIGtlcm5lbCBhbmQgaW5pdHJkIHVwZGF0ZXMgYXJl
IGhhbmRsZWQgYnkgYWNjb21wYW55IGRyYWN1dAptb2R1bGVzLCB3aGljaCBhbHNvIGluY29ycG9y
YXRlIGEgc2ltaWxhciBmaXggdG8gc3luY2hyb25pemUgdGhlCmZpbGVzeXN0ZW0gdXNpbmcgZnNm
cmVlemUuIFRoZSBHUlVCIGZpeCBpcyBpbnNwaXJlZCBieSB0aGUgZml4IGluIGRyYWN1dAppbml0
aWFsbHkgYnV0IGZvY3VzZXMgb24gR1JVQiByZWxhdGVkIGZpbGVzLCBzdWNoIGFzIEdSVUIgbW9k
dWxlcyBhbmQKZ3J1Yi5jZmcgdG8gbWFrZSBpdCBjb21wbGV0ZS4KClRoYW5rcywKTWljaGFlbAoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
