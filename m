Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1ADDBCCD185
	for <grub-devel@archiver.kernel.org>; Tue, 14 Oct 2025 02:18:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v8UbV-0000Qf-5H; Mon, 13 Oct 2025 22:17:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1v8UbT-0000QW-GK
 for grub-devel@gnu.org; Mon, 13 Oct 2025 22:17:31 -0400
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1v8UbQ-0004eC-Mk
 for grub-devel@gnu.org; Mon, 13 Oct 2025 22:17:31 -0400
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-3ee1381b835so2966587f8f.1
 for <grub-devel@gnu.org>; Mon, 13 Oct 2025 19:17:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1760408243; x=1761013043; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=Oe0IRwp3h6kXDCNlmmHgA0oNlvE3JnliN/+GozXrgBQ=;
 b=ArePkkWgNRQNVMB6NCY7seRFugqA6kaTuv7bHPfpdq1ax7uPq+EEGLLK8ijyubj2K6
 6H8HzJI2x1jPpovTiGkPpVwdmizyGjuscT5G4OSfw1FWUYqHl4okRUvIO0ByTw9fsNsT
 2N/YtCn7bEtya8oUk67a7fWuUKaxsRSQEw+HnnbMi24lgv5QHa68LtwC5hXxfQO19bOg
 +TaCbSV4QtvmW47LBiLJny+KjAlZLOoVFPZRqfCGlxgBS45OEwW8MmtXA7YEq/xLUalw
 bbzsIpYpcwb2w4UD83O7q9RVhNrq2mzA9KYWjSqbSpFfsAfuMgUBoBxVCxKbYufjtu+K
 IOtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760408243; x=1761013043;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Oe0IRwp3h6kXDCNlmmHgA0oNlvE3JnliN/+GozXrgBQ=;
 b=vpoKIad56VvHkYElvtlmL83u9wxm3jbqnLOYcwhaqypd0mu/CAXLejJ6OaAybeCusI
 99kzm+9H2MxgWrAsrJeHylULHxZdOL/DQEJ/qkI2Sp5v53vKi1Fy0AtZm31K5VP4VFRr
 xqvltkO7y7x0q0CXtVbyvfw0urkql8Eug58O6MNKZe+F5zMUR57HGH9EOEnzTKkiPCGs
 igGrrjebzc31f/HXULQPz/Xeejawa29cMH26qpYLzov/8NyujGgVJrT8/HsWFoj7xyTB
 Aok2HR4s4tgn+MOMUOjPbbrNrxxEfflUJFTvO2hNDEv+Ijmb3DdV0WZYzPlqM79tM3U0
 knBQ==
X-Gm-Message-State: AOJu0YwUoMHOqrQxCicOqDU2iptcohlQQrQnRPWrdOU8tEzEDQj1klkN
 hQbq6Guz2LuaFlNTpGoRz96niMQG7ZBOqKM0wwKmHlk4IVvMYJGyp1xoERPoLk8Ex+I=
X-Gm-Gg: ASbGncuQMxJHHPwTECONyIx+fIDYlgLy9CIBKjo8mFVy3T2mlnQn0zgTKEi2BUu0aOU
 u8C7qYmUq/Aspm8AO6In922oXxBfrPWxsIK1akeO/jYXQwcqVlUGQPR3PWZvfF5ctkMLiAXtL84
 Z+rM7cFhSDiVR3AphyWR+g+hbDjgo6tu+hZpbtlf6ZYPk5zIxojx+JMquBf0jdn8X9xnefbYfi7
 7WPrMcY+JOLU0Poz2Zq2AzeUrgXTMCe8+UWE0ez8jsW7FqIiSdQZmee4GM4lBInjeeyGQ+Ap/ks
 q0DakM0qeN5Uh5MgfFvwPNzoaX2MJreiHjQHIZ7Kc0O6J2t0/LbV5vOc3o6ghx9Yol+KXxRZSNn
 oWgC/GE+3n1NfYc/QwNMI7bROx8+1f1SAfqOVMr4C1IeSxcel1hp+L056jkNrBB7ZFQIcEmmN
X-Google-Smtp-Source: AGHT+IEOkN2b7esgzkU3WG4zBgBCllH6CfoMAV57ij36RsnfFc8rMlJx25w4vQ2MtuW3eiti/dUhbA==
X-Received: by 2002:a05:6000:2382:b0:3e0:34f4:3225 with SMTP id
 ffacd0b85a97d-42672425b9bmr16793807f8f.45.1760408243097; 
 Mon, 13 Oct 2025 19:17:23 -0700 (PDT)
Received: from GaryLaptop (111-240-155-173.dynamic-ip.hinet.net.
 [111.240.155.173]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-29034e45100sm146374605ad.53.2025.10.13.19.17.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 13 Oct 2025 19:17:22 -0700 (PDT)
Date: Tue, 14 Oct 2025 10:17:12 +0800
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v4 02/13] crypto: Update crypto.h for libgcrypt KDF
 functions
Message-ID: <nl6gbtmcs7ou3ohfiwgsdhzis7ccjakzuke4m5y3zkjwupq53v@3cyffe52aoyb>
References: <20250902071805.2584-1-glin@suse.com>
 <20250902071805.2584-3-glin@suse.com>
 <20251013140816.zxo7tzdw6tvjnczi@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251013140816.zxo7tzdw6tvjnczi@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::430;
 envelope-from=glin@suse.com; helo=mail-wr1-x430.google.com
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
Cc: Gary Lin <glin@suse.com>, grub-devel@gnu.org,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>, Michael Chang <mchang@suse.com>,
 Waldemar Brodkorb <wbx@openadk.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBPY3QgMTMsIDIwMjUgYXQgMDQ6MDg6MTZQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIFR1ZSwgU2VwIDAyLCAyMDI1IGF0IDAzOjE3OjU0UE0gKzA4MDAsIEdhcnkgTGlu
IHZpYSBHcnViLWRldmVsIHdyb3RlOgo+ID4gQWRkIHRoZSBmb2xsb3dpbmcgaXRlbXMgdG8gY3J5
cHRvLmgKSSBzaG91bGQgYWRkIG1vcmUgZGV0YWlscy4KCj4gPiAtIG1vcmUgR1BHIGVycm9yIHR5
cGVzCmxpYmdjcnlwdC9jaXBoZXIva2RmLmMgdXNlcyBzZXZlcmFsIEdQRyBlcnJvciB0eXBlcyBu
b3QgZGVmaW5lZCBpbgpjcnlwdG8uaC4gSGVyZSB3ZSBhZGQgdGhvc2UgbWlzc2luZyB0eXBlcy4K
Cj4gPiAtIF9nY3J5X2RpZ2VzdF9zcGVjX2JsYWtlMmJfNTEyIGZvciBBcmdvbjIKVG8gY2FsY3Vs
YXRlIHRoZSBCbGFrZTJiIDUxMiBkaWdlc3QsIHdlIG5lZWQgdGhlIG1kIHNwZWMgZm9yIEJsYWtl
MmIKNTEyLCBpLmUuIF9nY3J5X2RpZ2VzdF9zcGVjX2JsYWtlMmJfNTEyIHRvIGJlIGRlY2xhcmVk
IGluIGNyeXB0by5oLgoKPiA+IC0gS0RGIGFsZ29yaXRobSBJRHMgZm9yIEFyZ29uMgpUaG9zZSBL
REYgYWxnb3JpdGhtIElEcyB3aWxsIGJlIHVzZWQgaW4gX2djcnlfa2RmX29wZW4oKS4KCj4gPiAt
IHByb3RvdHlwZXMgb2YgJ19nY3J5X2tkZl8qJyBmdW5jdGlvbnMKSGVyZSBJIGludHJvZHVjZSB0
aGUgZ2VuZXJpYyBfZ2NyeV9rZGZfKiBmdW5jdGlvbnMgYWx0aG91Z2ggdGhleQpjdXJyZW50bHkg
b25seSBzdXBwb3J0IEFyZ29uMi4gSW4gdGhlIGZ1dHVyZSwgd2UgY2FuIHR3ZWFrCmltcG9ydF9n
Y3J5LnB5IHRvIGFkZCBtb3JlIEtERnMgaWYgbmVjZXNzYXJ5LgoKR2FyeSBMaW4KCj4gV2h5Pwo+
IAo+IERhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
