Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 17DA8D3C93F
	for <grub-devel@archiver.kernel.org>; Mon, 21 Oct 2024 05:52:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t2lLA-0007mg-7B; Mon, 21 Oct 2024 01:52:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1t2lL8-0007lu-Kt
 for grub-devel@gnu.org; Mon, 21 Oct 2024 01:52:26 -0400
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1t2lKw-0004s5-7I
 for grub-devel@gnu.org; Mon, 21 Oct 2024 01:52:18 -0400
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-37d43a9bc03so2794818f8f.2
 for <grub-devel@gnu.org>; Sun, 20 Oct 2024 22:52:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1729489932; x=1730094732; darn=gnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:message-id:subject:to:from:date:from:to:cc
 :subject:date:message-id:reply-to;
 bh=K/HfmTO8UJtv0eOUmOIhm6NNvCOhqFrf+/d9fQPv7M0=;
 b=S/uq13geOYpIzYcrU1vII/PaLuIdEh9UAmN38H+Lw9Uz+W65GzWEVmakGV+jbLVLQv
 dBfRpCtGPmoARo4RBg79/sDNy9IvSz+6bF2fSfQ3qJS5A87wTLFC8WM4h84HsxlEtsdI
 I5fEEli/d0TF4DhbT2JLxKi5CsNT7yRt3R99MoF8RjD+QxSF1sVR2/vaTVK9sZPSSha5
 Ui28Y6QgbJ3m9/osQslQhPaDkyWCAZFgMZxdNiEPoGCnp/tu9c/ThHgi/q1XIcl6/dro
 UNtAVOX5HiNHGBw6a5awFqCfGf+Z8AvOL019YT5UusNXBGTHvJeZEFeLPfP8dQXQTbHN
 pqoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1729489932; x=1730094732;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:message-id:subject:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=K/HfmTO8UJtv0eOUmOIhm6NNvCOhqFrf+/d9fQPv7M0=;
 b=NpeDAPbAzA60stt2kH0TfOngBSnKUG05CDdBfnFwLeqiZbwPso2ya1bpik9JdB5J5P
 6gpMa9rqqhdO0y3KI2LukhDSrkFoxtRHA7akXsda8wmn0otp3iO50+ZU59iO/lcFCc4r
 +zA4NxcHwlRwC43hEctHixR3n/sELbf3bq0CffTwHHkIpQYcvVTYGWR6c5MQ41oV2Ota
 nEbFD1zMUiNfUCSMVoNhE24e8mmfDoolHmxz4lnehKp68O5UJwa25Qxo+idtmP2He7Qx
 dSpvtmfvOnt80DqEEMPvPWZheQQguulHGNA6AlOyX0ElhCCgj5f+yoNyZSVQh0s45z3J
 9c7A==
X-Gm-Message-State: AOJu0Yx4/5EbnQhMe1m3cB6/+rbE8twf3Z0YrnU8+endEBb793FAuIsj
 9EEOLDtlCS/QfQc6UitMybleuXAS7wv4/weDx9TpJE5r1FKxWCFJVSgJ1F7lquzdxuXHai+oZJg
 2
X-Google-Smtp-Source: AGHT+IHSemWHjutD/nXOOxCQdw79hhOlipraV/QMQp8mH2FGq6+WEMzxtV1HH/4z3AHidj/biIx5XQ==
X-Received: by 2002:adf:fb45:0:b0:37d:4ebe:1646 with SMTP id
 ffacd0b85a97d-37eab728744mr6776275f8f.48.1729489931644; 
 Sun, 20 Oct 2024 22:52:11 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-7f39-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:7f39:7e57:58ff:fec7:948b])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-71ec13d74f3sm2038119b3a.130.2024.10.20.22.52.10
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Oct 2024 22:52:10 -0700 (PDT)
Date: Mon, 21 Oct 2024 13:52:08 +0800
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v3 24/29] btrfs: export btrfs_subvol and btrfs_subvolid
Message-ID: <b5y3uwh36fxwj3nutpdjbv6oau6ppjhqtwx6jhljds6btuzk5x@yfydxrfdsjxx>
References: <20241014170815.419662-1-lsandova@redhat.com>
 <20241014170815.419662-9-lsandova@redhat.com>
 <CAEaD8JM4-YTDW3rc-Sy6Y2wOzxFHKqbFLzRbpkn4t33s9qR1sQ@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAEaD8JM4-YTDW3rc-Sy6Y2wOzxFHKqbFLzRbpkn4t33s9qR1sQ@mail.gmail.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::436;
 envelope-from=mchang@suse.com; helo=mail-wr1-x436.google.com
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

T24gU2F0LCBPY3QgMTksIDIwMjQgYXQgMDE6MzI6MTJQTSBHTVQsIFZsYWRpbWlyICdwaGNvZGVy
JyBTZXJiaW5lbmtvIHdyb3RlOgo+IFdoYXQgaWYgSSBwdXQgL2Jvb3QgYW5kIC9ib290L2dydWIg
aW4gZGlmZmVyZW50IHN1YiB2b2x1bWVzPyBIb3cgZG8gSSBzZXQKPiB2YXJpYWJsZXMgdGhlbiBp
biBvcmRlciB0byBjb3JyZWN0bHkgbG9hZCBhZGRpdGlvbmFsIG1vZHVsZXMgZnJvbSAkcHJlZml4
Cj4gYW5kIHlldCBsb2FkIGNvcnJlY3Qga2VybmVscz8gVGhpcyBjb252b3kgaXMgbmVlZGVkIGlu
IG9yZGVyIHRvIGxvYWQKPiBzZXZlcmFsIGxpbnV4ZXMgZnJvbSB0aGUgc2FtZSBidHJmcyAodGhp
bmsgaW5zdGFsbGluZyB2MSB0aGVuIG1ha2luZyBhCj4gY2xvbmUgYW5kIHVwZ3JhZGluZyBvbmUg
b2YgdGhlbSB0byB2MikuCgpUaGUgcHJvYmxlbSBvZiBpbmNvbXBhdGlibGUgbW9kdWxlcyBhbmQg
Y29yZSBpbWFnZXMgZHVlIHRvIGZsb2F0aW5nCiRwcmVmaXggdG8gYW55IHN1YnZvbHVtZSBpcyBt
aXRpZ2F0ZWQgYnkgdXRpbGl6aW5nIG1vbm9saXRoaWMgb3IKc3RhbmRhbG9uZSBpbWFnZXMgbGlr
ZSBVRUZJIFNlY3VyZSBCb290IHRoZXNlIGRheXMuIEZvciBpMzg2LXBjIG9yIGFueQpvdGhlciB1
c2UgY2FzZSB3aGVyZSBlbWJlZGRpbmcgYSBzdGFuZGFsb25lIGltYWdlIGlzIG5vdCBhcHBsaWNh
YmxlIGR1ZQp0byBzaXplIGNvbnN0cmFpbnRzIGV0Yywgd2UgY3JlYXRlIGEgc2VwYXJhdGUgc3Vi
dm9sdW1lIGFuZCBtb3VudCBpdCB0bwovYm9vdC9ncnViMi9pMzg2LXBjLiBBdCBncnViIHJ1bnRp
bWUsIHdlIHVzZSBidHJmcy1tb3VudC1zdWJ2b2wsIHByZXNlbnQKaW4gdGhlIHBhdGNoIFsxXSwg
dG8gcmVtb3VudCBpdCB0byAvYm9vdC9ncnViL2kzODYtcGMsIG1ha2luZyBpdAphY2Nlc3NpYmxl
IGluIHBsYWNlLgoKWzFdIGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9hcmNoaXZlL2h0bWwvZ3J1Yi1k
ZXZlbC8yMDI0LTEwL21zZzAwMDg5Lmh0bWwKClRoYW5rcywKTWljaGFlbAoKPiAKPiBMZSBsdW4u
IDE0IG9jdC4gMjAyNCwgMjA6MDksIExlbyBTYW5kb3ZhbCA8bHNhbmRvdmFAcmVkaGF0LmNvbT4g
YSDDqWNyaXQgOgo+IAo+ID4gRnJvbTogTWljaGFlbCBDaGFuZyA8bWNoYW5nQHN1c2UuY29tPgo+
ID4KPiA+IFdlIHNob3VsZCBleHBvcnQgYnRyZnNfc3Vidm9sIGFuZCBidHJmc19zdWJ2b2xpZCB0
byBoYXZlIGJvdGggdmlzaWJsZQo+ID4gdG8gc3Vic2lkaWFyeSBjb25maWd1cmF0aW9uIGZpbGVz
IGxvYWRlZCB1c2luZyBjb25maWdmaWxlLgo+ID4KPiA+IFNpZ25lZC1vZmYtYnk6IE1pY2hhZWwg
Q2hhbmcgPG1jaGFuZ0BzdXNlLmNvbT4KPiA+IC0tLQo+ID4gIGdydWItY29yZS9mcy9idHJmcy5j
IHwgMiArKwo+ID4gIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKykKPiA+Cj4gPiBkaWZm
IC0tZ2l0IGEvZ3J1Yi1jb3JlL2ZzL2J0cmZzLmMgYi9ncnViLWNvcmUvZnMvYnRyZnMuYwo+ID4g
aW5kZXggOGUyYjFlOWY3Li4xNGUzOGE0ZGYgMTAwNjQ0Cj4gPiAtLS0gYS9ncnViLWNvcmUvZnMv
YnRyZnMuYwo+ID4gKysrIGIvZ3J1Yi1jb3JlL2ZzL2J0cmZzLmMKPiA+IEBAIC0yOTIwLDYgKzI5
MjAsOCBAQCBHUlVCX01PRF9JTklUIChidHJmcykKPiA+ICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgc3Vidm9sX3NldF9lbnYpOwo+ID4gICAgZ3J1Yl9yZWdpc3Rlcl92YXJpYWJsZV9o
b29rICgiYnRyZnNfc3Vidm9saWQiLCBzdWJ2b2xpZF9nZXRfZW52LAo+ID4gICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICBzdWJ2b2xpZF9zZXRfZW52KTsKPiA+ICsgIGdydWJfZW52X2V4
cG9ydCAoImJ0cmZzX3N1YnZvbCIpOwo+ID4gKyAgZ3J1Yl9lbnZfZXhwb3J0ICgiYnRyZnNfc3Vi
dm9saWQiKTsKPiA+ICB9Cj4gPgo+ID4gIEdSVUJfTU9EX0ZJTkkgKGJ0cmZzKQo+ID4gLS0KPiA+
IDIuNDYuMgo+ID4KPiA+Cj4gPiBfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwo+ID4gR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKPiA+IEdydWItZGV2ZWxAZ251
Lm9yZwo+ID4gaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo+ID4KCj4gX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
PiBHcnViLWRldmVsIG1haWxpbmcgbGlzdAo+IEdydWItZGV2ZWxAZ251Lm9yZwo+IGh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwKCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
