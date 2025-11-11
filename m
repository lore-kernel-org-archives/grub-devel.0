Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B2954CCFA1E
	for <grub-devel@archiver.kernel.org>; Tue, 11 Nov 2025 04:22:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vIftJ-00062w-Qq; Mon, 10 Nov 2025 23:22:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1vIftI-0005zs-9b
 for grub-devel@gnu.org; Mon, 10 Nov 2025 23:22:00 -0500
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1vIftG-00038r-LR
 for grub-devel@gnu.org; Mon, 10 Nov 2025 23:22:00 -0500
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-42b3ad51fecso1390163f8f.1
 for <grub-devel@gnu.org>; Mon, 10 Nov 2025 20:21:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1762834916; x=1763439716; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=xvKYT1Ex9MjmB1EMC2E9x3CbBwlfbU3UAWhacr+P7xw=;
 b=eXuhRUbOz77myfOM0YbABG8Qk91X5rAw8cBGdgK/AimbnrchjiHF+q0HdOPdGgedRM
 ECwQtPf3S7ScXjv26SnbN0FrNFYAdtvBts+XcvfAOzj+PeH4qXQYoYfKbZgV5C3oKzq0
 eCKxkYBy4HE7K+S39sbsvIV7yyTtuMgurc8fIWeNfEiJNdIq9vOpjiE3K+jCwtvYi3dj
 LhJ0xAMTx3eDliZaz7uY8wkPRYNv66lA3KOwmlEK08CkZuKL+Bg3CQO+vww8FxPYqQ74
 coTvdRBVBud2vBfMoQXeG8yNUIiiLj1RB5TGRMLMQCZzAQyElQu+uftcpjRA9ylCD7Lf
 1O8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762834916; x=1763439716;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=xvKYT1Ex9MjmB1EMC2E9x3CbBwlfbU3UAWhacr+P7xw=;
 b=PQ4JyXGbjHHpaBWvLGAL5Ueyc78ixHDaUedxrsj7NIyeFhf8uUKWdTRar1FTQ9qPv2
 wEdaoY45z50WkPiQeBCBe/3jw0wdNNdqBffjOn5qYGirOjiocexHv352DMYr0SDN4PgH
 hrY/TnJCJZiATx5rD2XwJxXe/D6feOaraGMkrOv8I5ZlnpyIzGLyfUiN5khJEGiMJeqx
 3Cq4DgTHAP1uD7nM1jF/PzEZdpzCGFgchkirL6p0L9ugAKr4YiwYp04gujtCJdh/X7mk
 suSfrfULK0k7mX77FZN44d3FdXgHIm8Z5YEIWOBzsDF3IWdV+LVnwwZNlMtyPBkPRdXh
 CODQ==
X-Gm-Message-State: AOJu0YyXk6bXyaq8xyrW/cQuUs9yhPTdp1flDdl90j78TtQUpLuTP5TH
 qfOweXWie25oTeBN6HAJH0lrMhwcefnndXtJnc95ZX8zMUkoWklaXDoIcAZOa/D4lgz9IuDM3vs
 WhkrJ
X-Gm-Gg: ASbGncvrHQe49QhKhNq/qGhL1779ONu7kmCx45Id79nFm2/behXTccDC3mwPbtFZ384
 45TX+mkuBVBTWFc1QtQk7K9GZ2nF1baDSgRe82A/GOItz0OcY3FaXcVyezQTsrRFZhNh+poNPJG
 pnPjKXpBf36SK1b8u2d8rMrN/HkWr9aasixC3+4sU12jR+3ksxc1G7/O+s9nK+eM42gPGz7nAiz
 uJh2DaCMMucKY1K6as83KZjH6AYnrNeGBh2aCLG/h7D2qh8+Dp+DL55P1Zr98NvGvypHP8xPq4W
 2w2ye3eNHp3Yf+C9x8Oqa6i8b3pTR/NGyYm343nCGN0TzEfvAKGvtCfBJhzsbDQR5A/p152PGCp
 w0Awjj9uK/m83KkdL2uxHazMnZHe3D8CjXAfuqrosM/mmnHFu/Xb4qalpENWVFCFujTOWJvNJzH
 MrwRo3CN4oVGhwcvGcd1iJWhqhtwJb6WOv41+78Yf3bDEhla7CSJU2dg+zdfY5hHvgiL5Wwx3xI
 AOopr4=
X-Google-Smtp-Source: AGHT+IGrglJjFXXWpbV61o+y2lJjk2ertvIc9zWo4pfSnHmV5X+q0DG82TViaHwyR+v59dyqMh0Chw==
X-Received: by 2002:a05:6000:2a07:b0:42b:2fc8:177 with SMTP id
 ffacd0b85a97d-42b2fc80241mr8237093f8f.49.1762834916037; 
 Mon, 10 Nov 2025 20:21:56 -0800 (PST)
Received: from localhost
 (2001-b011-300c-f29d-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:f29d:7e57:58ff:fec7:948b])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ba902c9d0d4sm13774994a12.36.2025.11.10.20.21.55
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 10 Nov 2025 20:21:55 -0800 (PST)
Date: Tue, 11 Nov 2025 12:21:53 +0800
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] blsuki: Fix grub_errno leakage in
 blsuki_is_default_entry()
Message-ID: <5hhm3oxqdxtkt4yd2ow7ufjuv5aymxufgvwekpiztggswzex3q@cezzhutfdssu>
Mail-Followup-To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20251110073813.20146-1-mchang@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251110073813.20146-1-mchang@suse.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::42b;
 envelope-from=mchang@suse.com; helo=mail-wr1-x42b.google.com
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
Cc: Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGksCgpTb3JyeS4gRm9yZ290IHRvIG1lbnRpb24gdGhlIGRvd25zdHJlYW0gYnVnIHJlcG9ydCB3
aGljaCB3YXMgZml4ZWQgYnkKdGhlIHBhdGNoLgoKaHR0cHM6Ly9idWd6aWxsYS5zdXNlLmNvbS9z
aG93X2J1Zy5jZ2k/aWQ9MTI1MzA5NwoKVGhhbmtzLApNaWNoYWVsCgpPbiBNb24sIE5vdiAxMCwg
MjAyNSBhdCAwMzozODoxM1BNICswODAwLCBNaWNoYWVsIENoYW5nIHdyb3RlOgo+IFRoZSBncnVi
X3N0cnRvbCgpIGNhbGwgaW4gYmxzdWtpX2lzX2RlZmF1bHRfZW50cnkoKSBjYW4gc2V0IGdydWJf
ZXJybm8KPiB0byBHUlVCX0VSUl9CQURfTlVNQkVSIGlmIHRoZSBpbnB1dCBzdHJpbmcgY2Fubm90
IGJlIGNvbnZlcnRlZCBpbnRvIGFueQo+IHZhbGlkIGRpZ2l0cy4KPiAKPiBUaGlzIGVycm5vIHZh
bHVlIGlzIGN1cnJlbnRseSBsZWZ0IHVuY2xlYXJlZCwgd2hpY2ggY2FuIGxlYWQgdG8KPiB1bmV4
cGVjdGVkIGJlaGF2aW9yIGluIHN1YnNlcXVlbnQgbG9naWMgdGhhdCB0ZXN0cyB0aGUgcmVzdWx0
IG9mIGEKPiBmdW5jdGlvbiBieSBjaGVja2luZyBncnViX2Vycm5vLgo+IAo+IENsZWFyIGdydWJf
ZXJybm8gYW5kIHJldHVybiBmYWxzZSB3aGVuIEdSVUJfRVJSX0JBRF9OVU1CRVIgaXMgc2V0LCBh
cwo+IHRoaXMgc3BlY2lmaWMgZXJyb3Igc2hvdWxkIGJlIGlnbm9yZWQgaW4gdGhpcyBjb250ZXh0
Lgo+IAo+IFNpZ25lZC1vZmYtYnk6IE1pY2hhZWwgQ2hhbmcgPG1jaGFuZ0BzdXNlLmNvbT4KPiAt
LS0KPiAgZ3J1Yi1jb3JlL2NvbW1hbmRzL2Jsc3VraS5jIHwgNiArKysrKysKPiAgMSBmaWxlIGNo
YW5nZWQsIDYgaW5zZXJ0aW9ucygrKQo+IAo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvY29tbWFu
ZHMvYmxzdWtpLmMgYi9ncnViLWNvcmUvY29tbWFuZHMvYmxzdWtpLmMKPiBpbmRleCAyMWQ3Njdm
MDUuLmRmMjViNmZiYyAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvY29tbWFuZHMvYmxzdWtpLmMK
PiArKysgYi9ncnViLWNvcmUvY29tbWFuZHMvYmxzdWtpLmMKPiBAQCAtMTUxMCw2ICsxNTEwLDEy
IEBAIGJsc3VraV9pc19kZWZhdWx0X2VudHJ5IChjb25zdCBjaGFyICpkZWZfZW50cnksIGdydWJf
YmxzdWtpX2VudHJ5X3QgKmVudHJ5LCBpbnQKPiAgICAgIHJldHVybiB0cnVlOwo+ICAKPiAgICBk
ZWZfaWR4ID0gZ3J1Yl9zdHJ0b2wgKGRlZl9lbnRyeSwgJmRlZl9lbnRyeV9lbmQsIDApOwo+ICsg
IGlmIChncnViX2Vycm5vID09IEdSVUJfRVJSX0JBRF9OVU1CRVIpCj4gKyAgICB7Cj4gKyAgICAg
IGdydWJfZXJybm8gPSBHUlVCX0VSUl9OT05FOwo+ICsgICAgICByZXR1cm4gZmFsc2U7Cj4gKyAg
ICB9Cj4gKwo+ICAgIGlmICgqZGVmX2VudHJ5X2VuZCAhPSAnXDAnIHx8IGRlZl9pZHggPCAwIHx8
IGRlZl9pZHggPiBHUlVCX0lOVF9NQVgpCj4gICAgICByZXR1cm4gZmFsc2U7Cj4gIAo+IC0tIAo+
IDIuNTEuMQo+IAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
