Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 86F8FCCF9E0
	for <grub-devel@archiver.kernel.org>; Fri, 24 Oct 2025 22:51:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vCQcQ-00085z-0S; Fri, 24 Oct 2025 18:50:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vCQcK-00085L-UB
 for grub-devel@gnu.org; Fri, 24 Oct 2025 18:50:42 -0400
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vCQcJ-0003ab-0n
 for grub-devel@gnu.org; Fri, 24 Oct 2025 18:50:40 -0400
Received: by mail-ej1-x631.google.com with SMTP id
 a640c23a62f3a-b6d78062424so273099066b.1
 for <grub-devel@gnu.org>; Fri, 24 Oct 2025 15:50:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1761346235; x=1761951035; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=9vGTeUXyJkw7HOcjRHIC4Klny0OSn1MsDXalrNncukI=;
 b=b12BR4LG7psvP8eWG8M9V6V7A77Wn24nYL3CJI2EysQxm+vgi/KcNHtALKDqgLoP5A
 VVTk8tCEA2AOUuX2B3JZwjJm+d+oOWktWXZl4KfvKd19LnW0Ruw8fAGGyA1ooWd+o2YD
 9G7cjYETTASp06aoG8VQBt4Fmf3JQdD5H5EAs/xRMbT+j9d3z//sFh4Yf20z3fjemHmk
 RQ1qDV+EQUGoRrY/bFDa7NQz1wgvwc7rkzEUIX9dEb8p9fw2HWFCLGlBXFc5T6oe/b9r
 g71f79KxAIXwZRnZgeWXNmKq3rVcV9r9Wk10qwyE684OnDmbbDo+tFV2CvDjLbdHdlqg
 2UQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1761346235; x=1761951035;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=9vGTeUXyJkw7HOcjRHIC4Klny0OSn1MsDXalrNncukI=;
 b=JD3bEpMAG7vYwo1WJ7HQQfKQa6EhjG5EAHa462dc/WOhrBH0EU+w1snSfkkUrn1aqv
 RlQTcQhoTisABoEjedrDDd4wGsRF32xLENpvOLp/fhUUIvVh+0E/Ph2KMr9BfGopq/8h
 Qz3s5CgvNxoRsuOF4ke3vNLoeXl/tiMeyP8KIDD993qJNbNSrtXqAztIM0+aZX4Q5+pi
 QiGavDzvVHOZDU+0JtQagfLhsGMy0q5evexXzqmSVb7n4uuOqGgvuH8KFAu1/Ai/8WLi
 d8IZGa/71POJL6YUXEyhadpxcWRSNKE6s/rKBZ9fa0ka6Aa0mY9OAafOn5wlNWY+Mg1M
 SdHA==
X-Gm-Message-State: AOJu0Yy8n5h6t7mViIqKgAFhisU5zJIs1pMY1sRpl8IjCd7vmYf+EfjL
 RODGyyj3/x4gb/eIeH0GQgvhUPYmUzsLruI6D/P/J20Y6gSV4IaTVZB8zGv/v2j2tjfHN77Yq/b
 m3mYLs8NL9l4/R5PYTFf2sVG5dYlSovKi6yG0
X-Gm-Gg: ASbGncuZ7imuz98iXCerZeFourzJ/UIlmgrfvfYduJ66ZRHYpXFf8ufu8zz+vCgV8Dn
 MvRZbDGVDHQRK33W2252OloitRHng+d75lRW/zJwBw5iW1SpHtNoP1Mf3zWWP0x8PlXbc9Jr4gz
 Z6/xk60IeqmHc/ZtXXGq1TCJfK171yYkNgbOARy3Nedsl/LrWKISMLHLWUwfo8CGC/5Q6/Zfsl6
 bPZO7oQn9l+2cVs/IOLnoUPWl/iNHCAasFUsb0uyNgy6p1P6GWpt0Mxi/WQ
X-Google-Smtp-Source: AGHT+IE/pQ4heGMgYINbN7JpZisAfXUGEc3vCkE/1cc1nBvU6RV/TLFcerv/F9/z1ym+U+xD5n3mRH03/w46rbpou34=
X-Received: by 2002:a17:907:c0d:b0:b3d:200a:bd6e with SMTP id
 a640c23a62f3a-b647512477cmr3165201166b.47.1761346234486; Fri, 24 Oct 2025
 15:50:34 -0700 (PDT)
MIME-Version: 1.0
References: <20251024205632.15108-1-daniel.kiper@oracle.com>
 <20251024205632.15108-3-daniel.kiper@oracle.com>
In-Reply-To: <20251024205632.15108-3-daniel.kiper@oracle.com>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Fri, 24 Oct 2025 17:50:23 -0500
X-Gm-Features: AS18NWC3yWxvh7BgtvZYVJjvWk81XC8tm16Mp917hJo8Z9cYXaGvXpY1zGuFP1Q
Message-ID: <CA+04=DaAdBy5Y5r2BTHJDCpBvZw5X5ymkjEj7jSmb4tbcDP_xw@mail.gmail.com>
Subject: Re: [PATCH 2/3] lib/xzembed/xz_dec_stream: Replace grub_memcpy() call
 with memcpy()
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, alec.r.brown@oracle.com,
 phcoder@gmail.com, ross.philipson@oracle.com
Received-SPF: pass client-ip=2a00:1450:4864:20::631;
 envelope-from=adhamilt@gmail.com; helo=mail-ej1-x631.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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

TG9va3MgZ29vZCB0byBtZSwgdGhhbmsgeW91LgoKUmV2aWV3ZWQtYnk6IEFuZHJldyBIYW1pbHRv
biA8YWRoYW1pbHRAZ21haWwuY29tPgoKCk9uIEZyaSwgT2N0IDI0LCAyMDI1IGF0IDM6NTjigK9Q
TSBEYW5pZWwgS2lwZXIgdmlhIEdydWItZGV2ZWwKPGdydWItZGV2ZWxAZ251Lm9yZz4gd3JvdGU6
Cj4KPiBNYWtlIHRoZSBjb2RlIGNvbnNpc3RlbnQuCj4KPiBTaWduZWQtb2ZmLWJ5OiBEYW5pZWwg
S2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgo+IC0tLQo+ICBncnViLWNvcmUvbGliL3h6
ZW1iZWQveHpfZGVjX3N0cmVhbS5jIHwgMyArLS0KPiAgMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0
aW9uKCspLCAyIGRlbGV0aW9ucygtKQo+Cj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9saWIveHpl
bWJlZC94el9kZWNfc3RyZWFtLmMgYi9ncnViLWNvcmUvbGliL3h6ZW1iZWQveHpfZGVjX3N0cmVh
bS5jCj4gaW5kZXggZjJkZDQyZGMyLi4xMzY1OGQ0NDggMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3Jl
L2xpYi94emVtYmVkL3h6X2RlY19zdHJlYW0uYwo+ICsrKyBiL2dydWItY29yZS9saWIveHplbWJl
ZC94el9kZWNfc3RyZWFtLmMKPiBAQCAtMzg3LDggKzM4Nyw3IEBAIHN0YXRpYyBlbnVtIHh6X3Jl
dCBoYXNoX3ZhbGlkYXRlKHN0cnVjdCB4el9kZWMgKnMsIHN0cnVjdCB4el9idWYgKmIsCj4gICAg
ICAgICAgICAgICAgICYmIHNpemVvZiAocy0+aGFzaF92YWx1ZSkgPj0gaGFzaC0+bWRsZW4pCj4g
ICAgICAgICB7Cj4gICAgICAgICAgICAgICAgIGhhc2gtPmZpbmFsKGhhc2hfY29udGV4dCk7Cj4g
LSAgICAgICAgICAgICAgIGdydWJfbWVtY3B5IChzLT5oYXNoX3ZhbHVlLCBoYXNoLT5yZWFkKGhh
c2hfY29udGV4dCksCj4gLSAgICAgICAgICAgICAgICAgICAgICAgICAgICBoYXNoLT5tZGxlbik7
Cj4gKyAgICAgICAgICAgICAgIG1lbWNweSAocy0+aGFzaF92YWx1ZSwgaGFzaC0+cmVhZCAoaGFz
aF9jb250ZXh0KSwgaGFzaC0+bWRsZW4pOwo+ICAgICAgICAgICAgICAgICBzLT5oYXZlX2hhc2hf
dmFsdWUgPSAxOwo+ICAgICAgICAgICAgICAgICBpZiAocy0+aGFzaF9pZCA9PSAxIHx8IGNyYzMy
KQo+ICAgICAgICAgICAgICAgICB7Cj4gLS0KPiAyLjExLjAKPgo+Cj4gX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KPiBHcnViLWRldmVsIG1haWxpbmcgbGlz
dAo+IEdydWItZGV2ZWxAZ251Lm9yZwo+IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRw
czovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
