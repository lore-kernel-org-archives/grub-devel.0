Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D66DAC46CD2
	for <grub-devel@archiver.kernel.org>; Wed, 24 Jan 2024 05:06:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rSVS8-0007vP-R9; Wed, 24 Jan 2024 00:05:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nchatz314@gmail.com>)
 id 1rSVS7-0007v6-3u
 for grub-devel@gnu.org; Wed, 24 Jan 2024 00:05:31 -0500
Received: from mail-yb1-xb36.google.com ([2607:f8b0:4864:20::b36])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nchatz314@gmail.com>)
 id 1rSVS5-0002rS-6M
 for grub-devel@gnu.org; Wed, 24 Jan 2024 00:05:30 -0500
Received: by mail-yb1-xb36.google.com with SMTP id
 3f1490d57ef6-dc24ead4428so3440169276.1
 for <grub-devel@gnu.org>; Tue, 23 Jan 2024 21:05:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1706072728; x=1706677528; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=+8W1aFSAtvAACwoiAGqdMRf3/DAIqtSV+Lp5z52PMac=;
 b=MDcrZZWUHOKJFoWjXHxAzimMhKfUJ++Oj7hN84I91e86EciGM6OYcnkIjABjC+A08g
 LwI2qqjaAG+UzopMbqNmucywugX6jMkzxQF5+CslbjwYdtGkkfrOQ/c/Iea4+oYJG+5y
 fgDJMbds8UmECjSZD3AnAkH1aLEwkXNElvdlzAIdBaKIZ9d8RzxfGAuzxLnBOBLJqubQ
 i+D4LZQFkh0+iZaJNJtoqL/h1OVYvIFdYF0lixQTgxJih3NAnpjuv+PpmanP2T+7ofo5
 7fDWvjjulgP6GODMnbhdjB+nCAOlc8m0ZLJCW6t+btGs6IIR3WF8zYdlN+cd/VxKI73D
 5xFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1706072728; x=1706677528;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=+8W1aFSAtvAACwoiAGqdMRf3/DAIqtSV+Lp5z52PMac=;
 b=Gm2Fk5kUM5Eb5zxbHBlgNJH/8ZHl7x7spb8Jz5zbPKbILT2u4MbUqfzC9NhupX9LK3
 l9KDAWJXGlM9+sr8dG1hgKhfoBcsdGH4dVg+/RHx6h5SPlhsR7zZ0LMZ/iGuKNLO1Qoa
 Usj59uVPFxGnmmfZB6eqcDhUXDIyiGNpS9L1PG6LASvM5A8uxQl96YFRxPG9H/3RQGgD
 UOhfXW8dN2b/nnDBlQOz0hLhvelKsGOkGLeMrRhsiGPldfkwDTeH6EtIdNRUdIrmnKyj
 GdfOQgXwIRAes9D6kr++d1hX+nQOKpnKgZPfGs4SxClXTIZvTnPOnltHfgRDSb8xIdsl
 Sl3Q==
X-Gm-Message-State: AOJu0YxcIv3gtI7J0UEaFHESKXcW3V9lYzt+xeBvyASKg4F9C1NYTKPI
 qsu6B5MhlZjpXfCODK2hJ0ppTkzV0DKVHOiFRf1sSTvZEFsv1s9A4leAbBbz0/qmqrV29zc6st3
 v+EgV0CiOKTnfT/6Gz5NNqx9XI3o=
X-Google-Smtp-Source: AGHT+IHJM0NBDtyo/9lmeK5wusozQMSZQIwrR742JNa87jpgF6gZOmUdoCrdknpVlRTShBRXQPQuO1pVXL135wthDwo=
X-Received: by 2002:a05:6902:cc3:b0:db7:dacf:6206 with SMTP id
 cq3-20020a0569020cc300b00db7dacf6206mr176243ybb.88.1706072727669; Tue, 23 Jan
 2024 21:05:27 -0800 (PST)
MIME-Version: 1.0
References: <CAAQmekeorYnAVfNrHrEVmZrmqpGix57=Zk+Vf5Oko5jm_OzuFg@mail.gmail.com>
 <ZYZXZ5QHcEoEGCKK@dj3ntoo> <ZZMXBae7ZDiHwcN6@framework>
 <CAAQmekcvJ-7N2_VNLDsCpydfO0NM=XdbgVk5NmnLka1npZUzxw@mail.gmail.com>
 <20240123165757.nkjtebueyyqks3b5@tomti.i.net-space.pl>
In-Reply-To: <20240123165757.nkjtebueyyqks3b5@tomti.i.net-space.pl>
From: Nikolaos Chatzikonstantinou <nchatz314@gmail.com>
Date: Wed, 24 Jan 2024 00:05:16 -0500
Message-ID: <CAAQmekfskS-EbfN9oSapk3eqxVC4zn3DNW0bmzd4KSLCnFYOMg@mail.gmail.com>
Subject: Re: State of Argon2 support
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Patrick Steinhardt <ps@pks.im>, grub-devel@gnu.org,
 Daniel Kiper <daniel.kiper@oracle.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::b36;
 envelope-from=nchatz314@gmail.com; helo=mail-yb1-xb36.google.com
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

T24gVHVlLCBKYW4gMjMsIDIwMjQgYXQgMTE6NTjigK9BTSBEYW5pZWwgS2lwZXIgPGRraXBlckBu
ZXQtc3BhY2UucGw+IHdyb3RlOgo+Cj4gT24gVGh1LCBKYW4gMDQsIDIwMjQgYXQgMTA6NDk6MDZB
TSAtMDUwMCwgTmlrb2xhb3MgQ2hhdHppa29uc3RhbnRpbm91IHdyb3RlOgo+ID4gT24gTW9uLCBK
YW4gMSwgMjAyNCBhdCAyOjQ44oCvUE0gUGF0cmljayBTdGVpbmhhcmR0IDxwc0Bwa3MuaW0+IHdy
b3RlOgo+ID4gPgo+ID4gPiBJbmRlZWQuIFRoZXJlIGFyZSB0d28gZGlmZmVyZW50IHdheXMgdG8g
aW1wbGVtZW50IEFyZ29uMiBzdXBwb3J0IGluCj4gPiA+IEdSVUI6Cj4gPiA+Cj4gPiA+ICAgLSBV
c2UgdGhlIHJlZmVyZW5jZSBpbXBsZW1lbnRhdGlvbiBvZiBBcmdvbjIuCj4gPiA+Cj4gPiA+ICAg
LSBVcGRhdGUgbGliZ2NyeXB0IHRvIGEgbmV3ZXIgdmVyc2lvbi4KPiA+ID4KPiA+ID4gUHJvYmxl
bSBpcyB0aGF0IHVwZ3JhZGluZyB0aGUgYnVuZGxlZCBsaWJnY3J5cHQgbGlicmFyeSBpcyBub3Qg
dHJpdmlhbAo+ID4gPiBhdCBhbGwuIEkndmUgdHJpZWQgbXVsdGlwbGUgdGltZXMsIGFuZCBldmVy
eSBzaW5nbGUgdGltZSBJIHF1aWNrbHkgZ2F2ZQo+ID4gPiB1cC4gVGhlcmUncyBzaW1wbHkgdG9v
IG1hbnkgdGhpbmdzIHRoYXQgaGF2ZSBjaGFuZ2VkLCBhbmQgR1JVQiBkb2VzIGhhdmUKPiA+ID4g
cXVpdGUgYSBsb3Qgb2YgcGF0Y2hlcyBvbiB0b3Agb2YgdGhlIGN1cnJlbnQgYnVuZGxlZCB2ZXJz
aW9uIG9mIHRoZQo+ID4gPiBsaWJyYXJ5LiBSZWdhcmRsZXNzIG9mIHRoYXQgaXQgd291bGQgYmUg
dGhlIHJpZ2h0IHRoaW5nIHRvIGRvLCBiZWNhdXNlCj4gPiA+IGluIHRoZSBsb25nIHJ1biB3ZSBk
byB3YW50IGFuIHVwLXRvLWRhdGUgdmVyc2lvbiBvZiBsaWJncmN5cHQgcmVnYXJkbGVzcwo+ID4g
PiBvZiBBcmdvbjIgc3VwcG9ydCBhbnl3YXkuCj4gPgo+ID4gVGhhdCBpcyBpbnRlcmVzdGluZyEg
TWF5YmUgSSBjYW4gZ2l2ZSBpdCBhIHRyeS4KPiA+Cj4gPiBJdCBzZWVtcyB0byBtZSB0aGF0IG15
IGdhbWUgcGxhbiBpcyB0byBmaW5kIHRoZSB0d28gdmVyc2lvbnMgb2YKPiA+IGxpYmdjcnlwdCAo
b2xkIGFuZCBuZXcpIGFuZCByZWFkIHRoZSBORVdTIGZpbGUgY2FyZWZ1bGx5IGZvciBob3cgdG8K
PiA+IG1pZ3JhdGUuCj4KPiBJZiB5b3UgbWFuYWdlIHRvIGRvIHRoYXQgaXQgd291bGQgYmUgcGVy
ZmVjdC4uLgo+Cj4gSWYgeW91IGhhdmUgYW55IHF1ZXN0aW9ucyBvciBuZWVkIGhlbHAgZHJvcCBt
ZSBhIGxpbmUuCgoKRGVhciBEYW5pZWwsCgpUaGFuayB5b3UgZm9yIG9mZmVyaW5nIHlvdXIgaGVs
cCwgeW91IG1vdGl2YXRlZCBtZSB0byBsb29rIGludG8gdGhpcy4KSSB3b3VsZCBsaWtlIHRvIGFz
aywgd2hlcmUgaXMgdGhlIGxpYmdjcnlwdCBzb3VyY2UgY29kZSBidW5kbGVkIHdpdGgKZ3J1YiBm
cm9tPyBJIGNoZWNrZWQgdGhhdCB0aGUgZmlsZXMgYXJlIG5vdCBmcm9tIHRoZSBsaWJnY3J5cHQK
cmVwb3NpdG9yeSBpbiA8Z2l0Oi8vZ2l0LmdudXBnLm9yZy9saWJnY3J5cHQuZ2l0Pi4gTXkgbWV0
aG9kIHdhcyB0bwpzZWFyY2ggZm9yIHRoZSBzaGEtMSBzdW1zIHdpdGggYGdpdCByZXYtbGlzdGAg
YW5kIGBnaXQgcmV2LXBhcnNlYC4gSQphdXRvbWF0ZWQgdGhlIHRhc2sgYnkgd3JpdGluZyBhIHB5
dGhvbiBzY3JpcHQgd2hpY2ggSSBjYWxsZWQKImdpdHNlYXJjaGRpZ2VzdCIgKHlvdSBjYW4gZ3Jh
YiBpdCBmcm9tCjxodHRwczovL2dpdGh1Yi5jb20vY3JlYXRleW91cnBlcnNvbmFsYWNjb3VudC9n
aXRzZWFyY2hkaWdlc3Q+LikKCldoYXQgSSBkaWQgd2FzIHJ1biB0aGlzIGNvbW1hbmQ6CgogICAg
Y2QgZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQvc3JjCiAgICBmaW5kIC4gLXByaW50MCB8IGdpdHNl
YXJjaGRpZ2VzdCAtQyAvcGF0aC90by9saWJnY3J5cHRfcmVwbwoKSG93ZXZlciBpdCBjYW1lIG91
dCBibGFuaywgd2hpY2gsIGlmIG15IHNjcmlwdCBpcyBjb3JyZWN0LCBtZWFucyB0aGF0CnRoZSBm
aWxlcyB1bmRlciBncnViLWNvcmUvbGliL2xpYmdjcnlwdC9zcmMgZG8gbm90IGV2ZXIgYXBwZWFy
IGluCnRoZWlyIGV4YWN0IGZvcm0gaW4gdGhlIGdpdCByZXBvc2l0b3J5IG9mIGxpYmdjcnlwdC4g
SSBtYWRlIGEgbWFudWFsCnZpc3VhbCBjaGVjayBvbiBDaGFuZ2VMb2ctMjAxMSBhbmQgaXQgYXBw
ZWFyZWQgdG8gYmUgbW9kaWZpZWQuCgpUaHVzIG15IGNvbmNsdXNpb24gaXMgdGhhdCBncnViIGhh
cyBmaWxlcyB0aGF0IG5ldmVyIGFwcGVhcmVkIGluIHRoZQpsaWJnY3J5cHQgcmVwb3NpdG9yeSwg
YW5kIGl0IG1ha2VzIG15IGF0dGVtcHQgdG8gdXBncmFkZSBpdCBtdWNoCmhhcmRlciB1bmxlc3Mg
SSBjYW4gZmluZCBvdXQgd2hlcmUgdGhleSBjYW1lIGZyb20uCgpSZWdhcmRzLApOaWtvbGFvcyBD
aGF0emlrb25zdGFudGlub3UKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRw
czovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
