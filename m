Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B04DAC4167B
	for <grub-devel@archiver.kernel.org>; Wed, 29 Nov 2023 12:52:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r8K31-0005so-Uh; Wed, 29 Nov 2023 07:52:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julian.klode@canonical.com>)
 id 1r8K2x-0005sA-Bg
 for grub-devel@gnu.org; Wed, 29 Nov 2023 07:52:08 -0500
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julian.klode@canonical.com>)
 id 1r8K2v-0006j1-PB
 for grub-devel@gnu.org; Wed, 29 Nov 2023 07:52:07 -0500
Received: from mail-lf1-f72.google.com (mail-lf1-f72.google.com
 [209.85.167.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 7B6DC40185
 for <grub-devel@gnu.org>; Wed, 29 Nov 2023 12:52:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1701262323;
 bh=o48Iud6ISwG8Fau66a5RwGzCFvYoMbGR66jTJCNJJDw=;
 h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
 Content-Type:In-Reply-To;
 b=a69Q78oXiLPZp62PI0cF3eHixR/ndyXnyXVHQ4aYn0SP9qRmhcDf5Ma8PeQU5TJ8d
 lcFl3azb7KqghM+WPcDCby+OUGUDdloaSKzsAdxQNgqw//G6QYJ/kEi7Y4GVdo3LrL
 be3Ka4Blh/AaTl4zMvceNqwq98/BZn0pqTRDl48ZayRv2c8FH3M99z8dDSiuRJNcq/
 uU8AKADQHyr5M/r8jhIu5hWyPo91FqGKTjnmBElrY0q+ijyy9tY4R21WfuxF3k59d2
 blycvJWHZDCj5ZVe6ot3UDo5NfGrOAi7UIxvdMFqX5nor04WzcF+aCQUGax7GWU6lE
 AsK8aChEbKNGw==
Received: by mail-lf1-f72.google.com with SMTP id
 2adb3069b0e04-5091368e043so7630885e87.2
 for <grub-devel@gnu.org>; Wed, 29 Nov 2023 04:52:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1701262322; x=1701867122;
 h=in-reply-to:content-disposition:mime-version:references
 :accept-language:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=o48Iud6ISwG8Fau66a5RwGzCFvYoMbGR66jTJCNJJDw=;
 b=IEEYUm7BB6+lbhEpoPO9W7scV+eI2HN+6htuvjUpJAMYaxSu20waxY5h/EbkXhiH16
 d1Cwd662lr32kssYYbkOHLfl9yCffbrR2Um12t0eabhhBkkgoC+L5fxr7UTpLx8AVpx5
 q4vtPrqFV6o31q1sglg/J/K3k6UOuKWR/poxluhT4T0z6lXS00Fh3Akn9lGs0OYKDIj3
 mi8+u3YpFrRJFbHOkYthZ1xrr5ziPMVbNYNgftd3Iw7JHgziNp4/QYSODSOylb4eaycu
 4bQRpJ4BAB/T27EIkg0RAk74BIj9IMzCFrWaLjcrIhalebyDg4XFIm37JHZ188cMCjzv
 gk0Q==
X-Gm-Message-State: AOJu0Yxem7LL36PBzI65YOo5ktaI4Hs4viALK/ELo32Jhin1DdlGLa84
 WwB6wPyJXmct6W0FTysewHFyET1Y07QFL2u2SWeTbVE80bdqaP4GmQ+YViTS3Lsz1jm0D6GPRsK
 S51ZDpAlOki1IQWnLEx+oQx/a22ON+LSKdZWb
X-Received: by 2002:a05:6512:3e0f:b0:50b:c014:3b69 with SMTP id
 i15-20020a0565123e0f00b0050bc0143b69mr3783872lfv.34.1701262321958; 
 Wed, 29 Nov 2023 04:52:01 -0800 (PST)
X-Google-Smtp-Source: AGHT+IH/Du/lArFB8cM6p1tVqB2ZUK94KsqWVusgl7Gq68+Nerw/HNTuJgnyXHTiUYxya/3oP+7/8A==
X-Received: by 2002:a05:6512:3e0f:b0:50b:c014:3b69 with SMTP id
 i15-20020a0565123e0f00b0050bc0143b69mr3783862lfv.34.1701262321610; 
 Wed, 29 Nov 2023 04:52:01 -0800 (PST)
Received: from jak-t14-g3 ([2a02:908:2812:7d20::ca91])
 by smtp.gmail.com with ESMTPSA id
 p5-20020a056402044500b00540ea3a25e6sm7396674edw.72.2023.11.29.04.52.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 29 Nov 2023 04:52:01 -0800 (PST)
Date: Wed, 29 Nov 2023 13:51:59 +0100
From: Julian Andres Klode <julian.klode@canonical.com>
To: grub-devel@gnu.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH] templates: Reinstate unused version comparison functions
 w/ warning
Message-ID: <20231129125159.2kr72yp4mctgwino@jak-t14-g3>
Accept-Language: de-DE, de, en-GB, en-US, en
References: <20231129124255.3819125-1-julian.klode@canonical.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20231129124255.3819125-1-julian.klode@canonical.com>
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=julian.klode@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBOb3YgMjksIDIwMjMgYXQgMDE6NDI6NTVQTSArMDEwMCwgSnVsaWFuIEFuZHJlcyBL
bG9kZSB3cm90ZToKPiBSZXZlcnQgInRlbXBsYXRlczogUmVtb3ZlIHVudXNlZCB2ZXJzaW9uIGNv
bXBhcmlzb24gZnVuY3Rpb25zIgo+IGFuZCBhZGQgYSB3YXJuaW5nIHRvIHRoZSBmdW5jdGlvbnMg
dGhhdCB0aGV5IGFyZSBkZXByZWNhdGVkLgo+IAo+IFJlbW92aW5nIHRoZSBmdW5jdGlvbnMgZGly
ZWN0bHkgY2F1c2VkIGEgbG90IG9mIHVwZ3JhZGUgaXNzdWVzCj4gdy8gY3VzdG9tIHVzZXIgc2Ny
aXB0cyB0aGF0IGNhbGxlZCB0aGUgZnVuY3Rpb25zLiBJbiBEZWJpYW4gYW5kCj4gVWJ1bnR1LCBn
cnViLW1rY29uZmlnIGlzIGludm9rZWQgYXMgYSBwb3N0LWluc3RhbGxhdGlvbiBzY3JpcHQKPiBh
bmQgd291bGQgZmFpbCwgY2F1c2luZyB1cGdyYWRlcyB0byBmYWlsIGhhbGZ3YXkgdGhyb3VnaCBh
bmQKPiBwdXR0aW5nIHRoZSBwYWNrYWdlIG1hbmFnZXIgaW50byBhbiBpbmNvbnNpc3RlbnQgc3Rh
dGUuCgpGV0lXLCB3ZSBnZXQgb25lIGJ1ZyBwZXIgMiB3ZWVrcyBiYXNpY2FsbHksIGZvciBhbiBp
bnRlcmltClVidW50dSByZWxlYXNlIHdoaWNoIGdlbmVyYWxseSBkb2VzIG5vdCByZWNlaXZlIG11
Y2ggdXNhZ2UsCnRoYXQgaXMgYSBoaWdoIG51bWJlci4KClRoZSBwcm9wb3NhbCBpcyB0byBwaWNr
IHRoaXMgZm9yIDIuMTIgYW5kIGRpcmVjdGx5IGFmdGVyCnRoZSByZWxlYXNlIHJlbW92ZSBpdCBh
Z2Fpbi4gVGhlbiB1c2VycyB3aWxsIGhhdmUgdGltZQp0byBmaXggdGhlaXIgc2NyaXB0cyB3aXRo
b3V0IHN5c3RlbXMgYnJlYWtpbmcgaW1tZWRpYXRlbHkuCgoKLS0gCmRlYmlhbiBkZXZlbG9wZXIg
LSBkZWIubGkvamFrIHwgamFrLWxpbnV4Lm9yZyAtIGZyZWUgc29mdHdhcmUgZGV2CnVidW50dSBj
b3JlIGRldmVsb3BlciAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGkgc3BlYWsgZGUsIGVu
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
