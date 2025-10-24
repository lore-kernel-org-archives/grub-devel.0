Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 57001CCD1BF
	for <grub-devel@archiver.kernel.org>; Fri, 24 Oct 2025 22:51:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vCQcN-00085K-2z; Fri, 24 Oct 2025 18:50:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vCQcJ-000858-9X
 for grub-devel@gnu.org; Fri, 24 Oct 2025 18:50:39 -0400
Received: from mail-ed1-x52b.google.com ([2a00:1450:4864:20::52b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vCQcC-0003a5-VV
 for grub-devel@gnu.org; Fri, 24 Oct 2025 18:50:35 -0400
Received: by mail-ed1-x52b.google.com with SMTP id
 4fb4d7f45d1cf-63c4c346bd9so4994528a12.0
 for <grub-devel@gnu.org>; Fri, 24 Oct 2025 15:50:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1761346227; x=1761951027; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=aE+A9lxkL1XDYILwDMxXs0t4nTizGNhecNJTGkhVqEE=;
 b=AEZ9fQhmK2+DI7T4M7EPYtLSGH4I2hx7uZ7Emb5X4f/0oBFvdYFwM+SmyqEA2ntvfP
 gSHm/Y1KuUm/NGXiALOBsGG+cRgagUamcs8rRhilNBo1V2nFdRVEphofsl/YzuxonG+3
 Np4fppnKIidwxK8313S+BhhW6JXrIFDploG5bF5kANmNyX57PmXARdiPGnrdRl2qosfa
 3EMkVofp4GTR+c1qIJq1iEcqDV+pTOSRVqcE4OswPZNBdmpphzSc6+ViGMGJnHKyBSqX
 ZM9VRRCzun9O0ptysi9u/78hJZjSXM5ErmDQW0lq8I8mMXbsmTfsPa+WhgxNGpaGbVV8
 slKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1761346227; x=1761951027;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=aE+A9lxkL1XDYILwDMxXs0t4nTizGNhecNJTGkhVqEE=;
 b=uS8zbyfbtNzWbjK7dt3NU3mzzya3ka+MAXm9DzP6aUiQdSZouUTPTRzDA70IG0/y08
 2aINoQjyxS/jaGZF+1kJ+uTOKz1k3XnQmzMm6AV78tKuLiV7rRfPb5h2AAQVB/QJVj00
 iYmh+GAov5oVM50C0xmHJQVVZV+1/ObexVltFeGmf/xhNUx4ftlgCeTzH6hztkxGreoH
 1mEv/uXw+tIFM8tBecJ85Tkm7VKyrGIJwS63Ew1pDuWA+3L2EyxNvrBHe2BVwkTGR2vh
 B18iaD68OUxX1eIP4vgzxHwXDpcJ0AGifRaGJAgfi+q4Adj3jAckHkP497xuFG2x+SII
 jIkw==
X-Gm-Message-State: AOJu0YyvJ+rdF3J3u2cLriGXioImMtZ0Xu/YMLeAugN46NY0PkA4pu7l
 ue8xPctgWfAgPuWYWiEoadOKKH8U6ts3RtJKhAI3VFnpOpEmIGzPZhJ2lW0Yh097BgyohxNklB7
 V+A14l1XTveu1bVcnVKXwy7ouuDmKB4qcw8lb
X-Gm-Gg: ASbGncs2/8QOsyqCoVVy9vlTlUrPLdPWl14wkpruElXYS3ZGdMx9hBi7VTBIsjz744i
 P5PDr48GiLaUjRO7nQ0nTR3ploKrk1O506UbHESZh3I5nTxupHVI0VJSr+jqO31kgzJGnm7Hh0N
 CTEbOxqPO2V4sPezwC3exRL4O68yzeL5CSt0fI1hNm3Tx17oeWIok8ogvsXkFpsLrWAP8x3x2hz
 HCVxzerQwKo8PnK6Uo4xLVDgbwVQ5LRjmCFHUaO+csL5tmqNEKQgptvQHxb9RZsYc1uXAA=
X-Google-Smtp-Source: AGHT+IEmb8mwKgnGCr4BynTLEEzXFdpX8KDaH7ylR6uWYT78zlykvod9EiHawhja0sQmYkiTCPeaKkGjKN+AA3VV4WM=
X-Received: by 2002:a17:906:6a05:b0:b6d:675d:5ef8 with SMTP id
 a640c23a62f3a-b6d675d616cmr538105766b.61.1761346226975; Fri, 24 Oct 2025
 15:50:26 -0700 (PDT)
MIME-Version: 1.0
References: <20251024205632.15108-1-daniel.kiper@oracle.com>
 <20251024205632.15108-4-daniel.kiper@oracle.com>
In-Reply-To: <20251024205632.15108-4-daniel.kiper@oracle.com>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Fri, 24 Oct 2025 17:50:15 -0500
X-Gm-Features: AS18NWDhWUhV38diqz7hq4l7kMsPbvJbPyHWMCRmR4U6uF6G1Wgk7eHpcpIk34M
Message-ID: <CA+04=DbMJ-sCnbbfEgRZo1D=S-JwQqu1JguVx5_XwyvBHcT3VA@mail.gmail.com>
Subject: Re: [PATCH 3/3] build: Add appended signatures header file to
 EXTRA_DIST
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, alec.r.brown@oracle.com,
 phcoder@gmail.com, ross.philipson@oracle.com
Received-SPF: pass client-ip=2a00:1450:4864:20::52b;
 envelope-from=adhamilt@gmail.com; helo=mail-ed1-x52b.google.com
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

SGVsbG8sCgpJIG5vdGljZSB0aGF0IHRoZXNlIGZpbGVzIGFyZW4ndCBpbiB0aGUgZGlzdCBhcmNo
aXZlIGN1cnJlbnRseSwgc2hvdWxkCnRoZXkgYmUgYWRkZWQgdG9vPwoKZ3J1Yi1jb3JlL2NvbW1h
bmRzL3RwbTJfa2V5X3Byb3RlY3Rvci90cG0ya2V5LmFzbgpncnViLWNvcmUvbGliL2xpYmdjcnlw
dC1ncnViL21waTogZWMuYwpncnViLWNvcmUvbGliL2xpYmdjcnlwdC1ncnViL21waTogZWMtZWQy
NTUxOS5jCmdydWItY29yZS9saWIvbGliZ2NyeXB0LWdydWIvbXBpOiBlYy1ody1zMzkweC5jCmdy
dWItY29yZS9saWIvbGliZ2NyeXB0LWdydWIvbXBpOiBlYy1uaXN0LmMKZ3J1Yi1jb3JlL2xpYi9s
aWJnY3J5cHQtZ3J1Yi9zcmM6IGNvbnRleHQuYwpncnViLWNvcmUvbGliL2xpYmdjcnlwdC1ncnVi
L3NyYzogZ2VuLW5vdGUtaW50ZWdyaXR5LnNoCmdydWItY29yZS9saWIvbGliZ2NyeXB0LWdydWIv
c3JjOiBod2YtYXJtLmMKZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtZ3J1Yi9zcmM6IGh3Zi1wcGMu
YwpncnViLWNvcmUvbGliL2xpYmdjcnlwdC1ncnViL3NyYzogaHdmLXMzOTB4LmMKZ3J1Yi1jb3Jl
L2xpYi9saWJnY3J5cHQtZ3J1Yi9zcmM6IGh3Zi14ODYuYwpncnViLWNvcmUvbGliL2xpYmdjcnlw
dC1ncnViL3NyYzogbXBpY2FsYy5jCmdydWItY29yZS90ZXN0czogY21kbGluZV9jYXRfdGVzdC5j
CmdydWItY29yZS90ZXN0czogZ2Z4dGVybV9tZW51LmMKClRoZXNlIEkgd2Fzbid0IHN1cmUgaWYg
aXQgd2FzIGludGVudGlvbmFsIHRvIGxlYXZlIHRoZW0gb3V0PwpNQUlOVEFJTkVSUwpTRUNVUklU
WQoudHJhdmlzLnltbAoKVGhhbmtzLApBbmRyZXcKCk9uIEZyaSwgT2N0IDI0LCAyMDI1IGF0IDM6
NTjigK9QTSBEYW5pZWwgS2lwZXIgdmlhIEdydWItZGV2ZWwKPGdydWItZGV2ZWxAZ251Lm9yZz4g
d3JvdGU6Cj4KPiBUaGlzIGZpbGUgd2FzIG5vdCBhZGRlZCB0byBFWFRSQV9ESVNUIGR1cmluZyB0
aGUgYXBwZW5kZWQgc2lnbmF0dXJlcyBtZXJnZS4KPgo+IEZpeGVzOiAzZTRmZjZmZmIgKGFwcGVu
ZGVkIHNpZ25hdHVyZXM6IFBhcnNlIEFTTjEgbm9kZSkKPgo+IFNpZ25lZC1vZmYtYnk6IERhbmll
bCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Cj4gLS0tCj4gIGNvbmYvTWFrZWZpbGUu
ZXh0cmEtZGlzdCB8IDIgKysKPiAgMSBmaWxlIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKQo+Cj4g
ZGlmZiAtLWdpdCBhL2NvbmYvTWFrZWZpbGUuZXh0cmEtZGlzdCBiL2NvbmYvTWFrZWZpbGUuZXh0
cmEtZGlzdAo+IGluZGV4IDg0NmQ0NTM0MS4uZGNiMGJlZDA3IDEwMDY0NAo+IC0tLSBhL2NvbmYv
TWFrZWZpbGUuZXh0cmEtZGlzdAo+ICsrKyBiL2NvbmYvTWFrZWZpbGUuZXh0cmEtZGlzdAo+IEBA
IC03Niw2ICs3Niw4IEBAIEVYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL3Rlc3RzL2FzbjEvYXNuMV90
ZXN0LmgKPiAgRVhUUkFfRElTVCArPSAkKHNoZWxsIGZpbmQgJCh0b3Bfc3JjZGlyKS9ncnViLWNv
cmUvdGVzdHMvYXNuMS90ZXN0cyAtbmFtZSAnKi5oJykKPiAgRVhUUkFfRElTVCArPSAkKHNoZWxs
IGZpbmQgJCh0b3Bfc3JjZGlyKS9ncnViLWNvcmUvY29tbWFuZHMvdHBtMl9rZXlfcHJvdGVjdG9y
IC1uYW1lICcqLmgnKQo+Cj4gK0VYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVu
ZGVkc2lnL2FwcGVuZGVkc2lnLmgKPiArCj4gIEVYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2xpYi9M
em1hRGVjLmMKPgo+ICBFWFRSQV9ESVNUICs9IGdydWItY29yZS9mcy9jcGlvX2NvbW1vbi5jCj4g
LS0KPiAyLjExLjAKPgo+Cj4gX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KPiBHcnViLWRldmVsIG1haWxpbmcgbGlzdAo+IEdydWItZGV2ZWxAZ251Lm9yZwo+
IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
