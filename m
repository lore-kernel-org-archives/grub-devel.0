Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0FEB8C27C79
	for <grub-devel@archiver.kernel.org>; Thu, 20 Jun 2024 07:13:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sKByO-0003mB-R3; Thu, 20 Jun 2024 03:12:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1sKByN-0003lz-7B
 for grub-devel@gnu.org; Thu, 20 Jun 2024 03:12:43 -0400
Received: from mail-lj1-x231.google.com ([2a00:1450:4864:20::231])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1sKByK-0000NV-So
 for grub-devel@gnu.org; Thu, 20 Jun 2024 03:12:42 -0400
Received: by mail-lj1-x231.google.com with SMTP id
 38308e7fff4ca-2eaa89464a3so6151121fa.3
 for <grub-devel@gnu.org>; Thu, 20 Jun 2024 00:12:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1718867557; x=1719472357; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=NUZlLTbuYDfF0r+lgI/uWRA4tIRDR2o6fuuQLyYDkgI=;
 b=M6jwX9opteaO3V9gw8FW3C6yNwQUYNtSvJrPTyKBXEc4oToefKfJRcME4hnn0DVJUW
 PhJ/pJTynh8KVHLOFSx2RmHnsUU0wu5a/YKqf8ty3PW70ba2iRedNq4lZ+LEeJb5dY6C
 kg2SRdNdYERCKtVMnowTTv0bR2Wa2ZQxoVk3DN3Gl8P7oJDpL1nC7qsZ9M8InHKRx/vP
 STJnXRmcUxo4yBg5Gh0r6fZIAoyJ/jxGFrbJnGI98jzMHFSqOC1Zjfeugwa1X3o+kI8k
 z5jdOztCYW3sYzb4luNffKcpfu9yZK8Qz6W3JWAs3/Iqr4kUr4vvcxpPPuzVMrBmSXAs
 i9Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1718867557; x=1719472357;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=NUZlLTbuYDfF0r+lgI/uWRA4tIRDR2o6fuuQLyYDkgI=;
 b=mAEe7HWjzzgO9URbbVP8XZz4av89ItgyHW7+K+e8Zy8a20YZNdtxfVRw9D1+QUTOy1
 k91HSEuMMGCmxIm+PUXk5oIcvCDV3TVRnUKlks51iq74Pjm4zGD7zbwLnS42mCekb9P/
 4HLQZCmmVpum+dKNgw6YcxoptVkmtkUXbBwRhjseP4UbsUfX/jqDs5YcEyZ6jY9vKrxW
 TaJP7tzXdaKNhX6YJsf1TRk2m+2kTwggzxP78i9I7X+HlmvkvtEXT42VJs5RJPyWOyvU
 rG33zSpXtMtV2L8x4F74s7Q0heSiis6SdUyfJQGolNc2dXWFiP9bky1yGnEt+b1uFKGr
 DXpQ==
X-Gm-Message-State: AOJu0YyIvZ/CqrG9AKrBrOGlt1lanWXV3t5rh9cOzAWc1GWgQWwXG4ac
 mcU+S4gCI93vYZCKDWTv6cDtCBRPaqsJchC2ryfYVGZLl23JHKZNjqQCLxoNlT2np8MDBm/YEVN
 k
X-Google-Smtp-Source: AGHT+IHFk7gIQJSQ3NOlGAuvMka+ZThtwOKANYEYzyTTJ23V2zHOng+BHjRBNsLuveHbuBiWZeXj8A==
X-Received: by 2002:a05:651c:1057:b0:2eb:fcd0:5192 with SMTP id
 38308e7fff4ca-2ec3cea1063mr30081761fa.23.1718867557567; 
 Thu, 20 Jun 2024 00:12:37 -0700 (PDT)
Received: from localhost (118-168-150-11.dynamic-ip.hinet.net.
 [118.168.150.11]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-705ccb6b9c9sm11739804b3a.160.2024.06.20.00.12.36
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 20 Jun 2024 00:12:37 -0700 (PDT)
Date: Thu, 20 Jun 2024 15:12:33 +0800
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Fix screen coud be filled with leftover artifacts
Message-ID: <bylepfpzccehr3f6gn7audumoajlnwjh3bbqxp3t4sxojnn4gb@h3htioup3vkx>
References: <20240620064855.1871-1-mchang@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240620064855.1871-1-mchang@suse.com>
Received-SPF: permerror client-ip=2a00:1450:4864:20::231;
 envelope-from=mchang@suse.com; helo=mail-lj1-x231.google.com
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBKdW4gMjAsIDIwMjQgYXQgMDI6NDg6NTVQTSBHTVQsIE1pY2hhZWwgQ2hhbmcgd3Jv
dGU6Cj4gQSByZWdyZXNzaW9uIGluIGdydWIgMi4xMiBjYXVzZXMgdGhlIGdydWIgc2NyZWVuIHRv
IGJlY29tZSBjbHV0dGVyZWQKPiB3aXRoIGFydGlmYWN0cyBmcm9tIHRoZSBwcmV2aW91cyBzY3Jl
ZW4sIHdoZXRoZXIgaXQncyB0aGUgVUVGSSBwb3N0IHVpLAo+IFVFRkkgc2hlbGwsIG9yIGFueSBn
cmFwaGljYWwgVUkgcnVubmluZyBiZWZvcmUgZ3J1Yi4gdGhpcyBpc3N1ZSBvY2N1cnMKPiBpbiBz
aXR1YXRpb25zIGxpa2UgYm9vdGluZyBncnViIGZyb20gdGhlIFVFRkkgc2hlbGwgYW5kIGdvaW5n
IHN0cmFpZ2h0Cj4gdG8gdGhlIHJlc2N1ZSBvciBjb21tYW5kIHNoZWxsLCBjYXVzaW5nIHZpc3Vh
bCBkaXNjb21mb3J0LgoKSGVyZSB0aGUgY2FwdHVyZWQgc2NyZWVuIHRvIHRoZSBpc3N1ZSBoYXBw
ZW5lZDoKCmh0dHBzOi8vcGFzdGUub3BlbnN1c2Uub3JnL3Bhc3Rlcy9jYmVmMTg1ZWQ1NWMKClRo
YW5rcywKTWljaGFlbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
