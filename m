Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 85F91C47074
	for <grub-devel@archiver.kernel.org>; Thu,  4 Jan 2024 15:49:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rLPyG-0002aG-FD; Thu, 04 Jan 2024 10:49:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nchatz314@gmail.com>)
 id 1rLPyE-0002YX-DI
 for grub-devel@gnu.org; Thu, 04 Jan 2024 10:49:22 -0500
Received: from mail-yb1-xb2d.google.com ([2607:f8b0:4864:20::b2d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nchatz314@gmail.com>)
 id 1rLPyC-00071f-LR
 for grub-devel@gnu.org; Thu, 04 Jan 2024 10:49:22 -0500
Received: by mail-yb1-xb2d.google.com with SMTP id
 3f1490d57ef6-dbd029beef4so1280799276.0
 for <grub-devel@gnu.org>; Thu, 04 Jan 2024 07:49:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1704383358; x=1704988158; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=9tnGj5Sq+bcdqcfdzHDmf9c+iTA4PiyIF4nio0jtfFo=;
 b=hwMoXPjxL/59/dIt1RqFedEM/1qIL3rylfgT7CNvkp2DEn6dZAI/147dVT6lzneDko
 8pOnO5k2yMGKEMI5/X718lVdhj9VpLgX/0ELf0TR0Dh6DxpB9n+32czBmcXn1OzfqZuj
 POqmyuZzXURc+9ziGLC/XlVIBnzh7ENvCEpCbTgL//3MENWGRvf+SZDvgTReSQFNodY1
 DisyWWD1AcFlJMXw5ZLIW8dnA6o8lamZoPwE94+Ce6pXL5CQJbXhhOvkaGSxByjmlVLP
 J2yu6DoKVEKWxCd5R+X3FxFkN2MLvs7/YcPeiH0m0W3ADWQmvcPVckiAPmrsl41/ou+H
 bYuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1704383358; x=1704988158;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=9tnGj5Sq+bcdqcfdzHDmf9c+iTA4PiyIF4nio0jtfFo=;
 b=r9o3JZ+gNfJZ0FOZHJhFcL5T2IcARlIWIGFfqnh1Gjb3yAVc+FDRudQxu14Wz0LWB4
 7Q7zIYN6mqT7/utEJwn/wHBwgMMvwwIUz8QiFTsOOj5jIEedGtx5jpKtgkE3BzJSrCnx
 Ox6T7fyMTwHw/BU/PhRyE943g32EAJYeACYo/tog0Ch3PkTa8kTec8eGG4/RR3h8HEJK
 /qwYQWgzMnby9/j6SnttfkLrc242dnh4M0EZQywtSJL+AZzBVswF7myswmF0dix4DkdN
 JMNhvoBkilMJQD3XkRsS3mEFq/DiBDwsk+12U0h50+1u69miHMk8TXM0DiENQhNtbsG3
 L7oA==
X-Gm-Message-State: AOJu0YyMthc37cmPfCEkV7xhUPmG6i4V2WlirxpR5WrGdvQzsLBxcR7P
 PyTBrRoAFQBJYiuZWbfLms3ty1cBRNelaWDYlpw=
X-Google-Smtp-Source: AGHT+IHR5DFIFXY1WVdWXU8lN6yq2N/5KVP6N+F3zk7UyzszLCVmw04upTxI8Gf5srkC8kUaQ6qEotaaaf/XQW7J/q8=
X-Received: by 2002:a25:b008:0:b0:dbc:d2a6:1c55 with SMTP id
 q8-20020a25b008000000b00dbcd2a61c55mr466224ybf.31.1704383357890; Thu, 04 Jan
 2024 07:49:17 -0800 (PST)
MIME-Version: 1.0
References: <CAAQmekeorYnAVfNrHrEVmZrmqpGix57=Zk+Vf5Oko5jm_OzuFg@mail.gmail.com>
 <ZYZXZ5QHcEoEGCKK@dj3ntoo> <ZZMXBae7ZDiHwcN6@framework>
In-Reply-To: <ZZMXBae7ZDiHwcN6@framework>
From: Nikolaos Chatzikonstantinou <nchatz314@gmail.com>
Date: Thu, 4 Jan 2024 10:49:06 -0500
Message-ID: <CAAQmekcvJ-7N2_VNLDsCpydfO0NM=XdbgVk5NmnLka1npZUzxw@mail.gmail.com>
Subject: Re: State of Argon2 support
To: Patrick Steinhardt <ps@pks.im>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::b2d;
 envelope-from=nchatz314@gmail.com; helo=mail-yb1-xb2d.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBKYW4gMSwgMjAyNCBhdCAyOjQ44oCvUE0gUGF0cmljayBTdGVpbmhhcmR0IDxwc0Bw
a3MuaW0+IHdyb3RlOgo+Cj4gT24gRnJpLCBEZWMgMjIsIDIwMjMgYXQgMDk6NDM6MzVQTSAtMDYw
MCwgT3NrYXJpIFBpcmhvbmVuIHdyb3RlOgo+ID4gT24gRnJpLCBEZWMgMjIsIDIwMjMgYXQgMTI6
Mjk6MjIgLTA1MDAsIE5pa29sYW9zIENoYXR6aWtvbnN0YW50aW5vdSB3cm90ZToKPiA+ID4gMi4g
bGliZ2NyeXB0IGRvZXMgbm90IGhhdmUgc3VwcG9ydCBmb3IgQXJnb24yLiBQb3NzaWJsZSBzb2x1
dGlvbiBpcyB0bwo+ID4gPiB1c2UgdGhlIHJlZmVyZW5jZSBpbXBsZW1lbnRhdGlvbiwgbGljZW5z
ZWQgdW5kZXIgQ0MwLiBUaGlzIGlzIGJyaW5naW5nCj4gPiA+IHVwIGlzc3VlcyAodGhhdCBJIGRv
bid0IGZ1bGx5IHVuZGVyc3RhbmQpLCB3b3VsZCBiZSBwcmVmZXJhYmxlIGlmIHRoZQo+ID4gPiBh
dXRob3JzIHJlbGVhc2VkIHVuZGVyIEdQTHYzLiBIYXMgdGhlcmUgYmVlbiBhIGZvbGxvdy11cCBv
biB0aGlzPwo+ID4gPiA8aHR0cHM6Ly9saXN0cy5nbnUub3JnL2FyY2hpdmUvaHRtbC9ncnViLWRl
dmVsLzIwMjAtMDMvbXNnMDAxNzAuaHRtbD4KPiA+ID4KPiA+Cj4gPiBMaWJnY3J5cHQgc3VwcG9y
dHMgQXJnb24yIGFzIG9mIDEuMTAgKE1hcmNoIDIwMjIpLiBUaGUgdmVyc2lvbiBvZgo+ID4gbGli
Z2NyeXB0IHRoYXQgaXMgYnVuZGxlZCB3aXRoIEdSVUIgaXMgb2xkZXIgdGhhbiB0aGF0Lgo+Cj4g
SW5kZWVkLiBUaGVyZSBhcmUgdHdvIGRpZmZlcmVudCB3YXlzIHRvIGltcGxlbWVudCBBcmdvbjIg
c3VwcG9ydCBpbgo+IEdSVUI6Cj4KPiAgIC0gVXNlIHRoZSByZWZlcmVuY2UgaW1wbGVtZW50YXRp
b24gb2YgQXJnb24yLgo+Cj4gICAtIFVwZGF0ZSBsaWJnY3J5cHQgdG8gYSBuZXdlciB2ZXJzaW9u
Lgo+Cj4gUHJvYmxlbSBpcyB0aGF0IHVwZ3JhZGluZyB0aGUgYnVuZGxlZCBsaWJnY3J5cHQgbGli
cmFyeSBpcyBub3QgdHJpdmlhbAo+IGF0IGFsbC4gSSd2ZSB0cmllZCBtdWx0aXBsZSB0aW1lcywg
YW5kIGV2ZXJ5IHNpbmdsZSB0aW1lIEkgcXVpY2tseSBnYXZlCj4gdXAuIFRoZXJlJ3Mgc2ltcGx5
IHRvbyBtYW55IHRoaW5ncyB0aGF0IGhhdmUgY2hhbmdlZCwgYW5kIEdSVUIgZG9lcyBoYXZlCj4g
cXVpdGUgYSBsb3Qgb2YgcGF0Y2hlcyBvbiB0b3Agb2YgdGhlIGN1cnJlbnQgYnVuZGxlZCB2ZXJz
aW9uIG9mIHRoZQo+IGxpYnJhcnkuIFJlZ2FyZGxlc3Mgb2YgdGhhdCBpdCB3b3VsZCBiZSB0aGUg
cmlnaHQgdGhpbmcgdG8gZG8sIGJlY2F1c2UKPiBpbiB0aGUgbG9uZyBydW4gd2UgZG8gd2FudCBh
biB1cC10by1kYXRlIHZlcnNpb24gb2YgbGliZ3JjeXB0IHJlZ2FyZGxlc3MKPiBvZiBBcmdvbjIg
c3VwcG9ydCBhbnl3YXkuCgpUaGF0IGlzIGludGVyZXN0aW5nISBNYXliZSBJIGNhbiBnaXZlIGl0
IGEgdHJ5LgoKSXQgc2VlbXMgdG8gbWUgdGhhdCBteSBnYW1lIHBsYW4gaXMgdG8gZmluZCB0aGUg
dHdvIHZlcnNpb25zIG9mCmxpYmdjcnlwdCAob2xkIGFuZCBuZXcpIGFuZCByZWFkIHRoZSBORVdT
IGZpbGUgY2FyZWZ1bGx5IGZvciBob3cgdG8KbWlncmF0ZS4KClJlZ2FyZHMsCk5pa29sYW9zIENo
YXR6aWtvbnN0YW50aW5vdQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
