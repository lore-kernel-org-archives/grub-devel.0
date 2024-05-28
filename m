Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 38425C25B78
	for <grub-devel@archiver.kernel.org>; Tue, 28 May 2024 05:49:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sBpiF-00048E-Ba; Tue, 28 May 2024 01:49:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sBpiD-00047U-QE
 for grub-devel@gnu.org; Tue, 28 May 2024 01:49:29 -0400
Received: from mail-lj1-x22c.google.com ([2a00:1450:4864:20::22c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sBpiB-0008Ic-Qv
 for grub-devel@gnu.org; Tue, 28 May 2024 01:49:29 -0400
Received: by mail-lj1-x22c.google.com with SMTP id
 38308e7fff4ca-2e724bc46bfso3628111fa.3
 for <grub-devel@gnu.org>; Mon, 27 May 2024 22:49:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1716875364; x=1717480164; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=aTm6wakTgCnk5hEThkWs6BuZy6/WKAlm7K90/DgOYvk=;
 b=Xi6e4ADbPjB4KlLD2eiTtYUQxUOejUb/Qv/Ejh1QGCcsJTeXcg7tXAE1nSBWRuwAk3
 tKRU4OH7TxWbr5BXdWAWWqSWb2Qz73PYzX+4PSMP2+xD8F3pMzucfZDg6AHIId2iPwDa
 /mD/nBcaKHaOoRlSumWghIpWTcVrXt3KKmpq9pGr8w4VzdmSsq2jXnWGgEv2HsvB70Mw
 +3VxrlQ2oAe+ZqljFVAdFLsW1KiBR9BqYm09+KysgdX0ZVpwNpKFA9umIkCASCErxQLX
 mdAnXeZ+B+mOjcakANpi4V9E4OTu66tIoGmyb5mS7cr2NcjxmbaU1Ylsn6ybLQbztfaP
 DVeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1716875364; x=1717480164;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=aTm6wakTgCnk5hEThkWs6BuZy6/WKAlm7K90/DgOYvk=;
 b=BHCv9IyuTp/OZFG2JK4L4x7TV2Hkd/l01VUtpKMovnFfTADxrdz8BfFT7JEN4uUWEi
 rDFm2oISwq5BeRM22dY8UXV9vd8XvVgzgUXG9+aNlUVGi2DP5pNve40Nn2iTroLRBQD7
 lV/b2VFS/4Jvy4q4QAfUuU40Ggwp3P1ihqWLqMJD34h1Gm6QLivJ/vOpZ/IwSU7M35cd
 4Wrkf3WU/oCkuL3VUA69V3tPPLqeHt/Gxv5e6p1gYsl1DSRotDO8E/G0DxUFmMkL6nIs
 Yi3MugTtflnSWi8gm2efDsUxx2OeyeLDSeDwxEa93WVhw1yibsbws3fE3lCv5qGo0VJY
 zomg==
X-Gm-Message-State: AOJu0YwCSkOCKfB3qOSDi3Gp6kt7GNCshfDR2BgTAGuaY2+RS3JKKuYX
 OwStZgfunqJt7uzin7APIfQnv5VSOmJVaDykxuBsYzNrxC9TdodmIHA5I4giLH+4/Jyjxbj5Q++
 p
X-Google-Smtp-Source: AGHT+IGcfKkGQF2wuJrmXy7vRxGOwE1FfQPhGi6RBrap9scHqFNORXo2LMuEom3lg3T3P8DxCHPdAQ==
X-Received: by 2002:a2e:7306:0:b0:2d8:dd28:8748 with SMTP id
 38308e7fff4ca-2e95b03f139mr70249481fa.1.1716875363928; 
 Mon, 27 May 2024 22:49:23 -0700 (PDT)
Received: from GaryLaptop (111-240-145-154.dynamic-ip.hinet.net.
 [111.240.145.154]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-2bfa0222b3fsm4503843a91.30.2024.05.27.22.49.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 27 May 2024 22:49:23 -0700 (PDT)
Date: Tue, 28 May 2024 13:49:19 +0800
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v3 5/5] keccak: Disable acceleration with SSE asm
Message-ID: <20240528054919.zqnotxac7h3zncke@GaryLaptop>
References: <20240524173007.988-1-phcoder@gmail.com>
 <20240524173007.988-5-phcoder@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240524173007.988-5-phcoder@gmail.com>
Received-SPF: permerror client-ip=2a00:1450:4864:20::22c;
 envelope-from=glin@suse.com; helo=mail-lj1-x22c.google.com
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBNYXkgMjQsIDIwMjQgYXQgMDg6MzA6MDZQTSArMDMwMCwgVmxhZGltaXIgU2VyYmlu
ZW5rbyB3cm90ZToKPiAtLS0KPiAgLi4uL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8wMl9rZWNjYWtf
c3NlLmRpZmYgIHwgMTkgKysrKysrKysrKysrKysrKysrKwo+ICAxIGZpbGUgY2hhbmdlZCwgMTkg
aW5zZXJ0aW9ucygrKQo+ICBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL2xpYi9saWJnY3J5
cHQtcGF0Y2hlcy8wMl9rZWNjYWtfc3NlLmRpZmYKPiAKPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3Jl
L2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8wMl9rZWNjYWtfc3NlLmRpZmYgYi9ncnViLWNvcmUvbGli
L2xpYmdjcnlwdC1wYXRjaGVzLzAyX2tlY2Nha19zc2UuZGlmZgo+IG5ldyBmaWxlIG1vZGUgMTAw
NjQ0Cj4gaW5kZXggMDAwMDAwMDAwLi45ODBlYmIyYjcKPiAtLS0gL2Rldi9udWxsCj4gKysrIGIv
Z3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8wMl9rZWNjYWtfc3NlLmRpZmYKPiBAQCAt
MCwwICsxLDE5IEBACj4gK2NvbW1pdCBiMGNmMDYyNzFkYTVmZTIwMzYwOTUzYTUzYTQ3YzY5ZGE4
OTY2OWNkCj4gK0F1dGhvcjogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+
Cj4gK0RhdGU6ICAgU3VuIEFwciA3IDA2OjMzOjExIDIwMjQgKzAzMDAKPiArCj4gKyAgICBrZWNj
YWs6IERpc2FibGUgYWNjZWxlcmF0aW9uIHdpdGggU1NFIGFzbQo+ICsKPiArZGlmZiAtLWdpdCBh
L2dydWItY29yZS9saWIvbGliZ2NyeXB0L2NpcGhlci9rZWNjYWsuYyBiL2dydWItY29yZS9saWIv
bGliZ2NyeXB0L2NpcGhlci9rZWNjYWsuYwpTaW5jZSB0aGlzIHBhdGNoIGZpbGUgaXMgYXBwbGll
ZCBhZnRlciBpbXBvcnRpbmcgbGliZ2NyeXB0IHRvIGxpYmdjcnlwdC1ncnViLAp0aGUgdGFyZ2V0
IGZpbGUgaGFzIHRvIGJlIGxpYmdjcnlwdC1ncnViL2NpcGhlci9rZWNjYWsuYy4KCkdhcnkgTGlu
Cgo+ICtpbmRleCAxMWU2NGIzZTcuLjhiNTcwMjYzYiAxMDA2NDQKPiArLS0tIGEvZ3J1Yi1jb3Jl
L2xpYi9saWJnY3J5cHQvY2lwaGVyL2tlY2Nhay5jCj4gKysrKyBiL2dydWItY29yZS9saWIvbGli
Z2NyeXB0L2NpcGhlci9rZWNjYWsuYwo+ICtAQCAtMjUxLDcgKzI1MSw3IEBAIGtlY2Nha19hYnNv
cmJfbGFuZTMyYmkodTMyICpsYW5lLCB1MzIgeDAsIHUzMiB4MSkKPiArIC8qIENvbnN0cnVjdCBn
ZW5lcmljIDY0LWJpdCBpbXBsZW1lbnRhdGlvbi4gKi8KPiArICNpZmRlZiBVU0VfNjRCSVQKPiAr
IAo+ICstI2lmIF9fR05VQ19fID49IDQgJiYgZGVmaW5lZChfX3g4Nl82NF9fKQo+ICsrI2lmIF9f
R05VQ19fID49IDQgJiYgZGVmaW5lZChfX3g4Nl82NF9fKSAmJiAwCj4gKyAKPiArIHN0YXRpYyBp
bmxpbmUgdm9pZCBhYnNvcmJfbGFuZXM2NF84KHU2NCAqZHN0LCBjb25zdCBieXRlICppbikKPiAr
IHsKPiAtLSAKPiAyLjM5LjIKPiAKPiAKPiBfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwo+IEdydWItZGV2ZWwgbWFpbGluZyBsaXN0Cj4gR3J1Yi1kZXZlbEBn
bnUub3JnCj4gaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
