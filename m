Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 21218C4829B
	for <grub-devel@archiver.kernel.org>; Sun, 11 Feb 2024 21:02:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rZGxh-0003ko-P7; Sun, 11 Feb 2024 16:02:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nchatz314@gmail.com>)
 id 1rZGxg-0003k1-F6
 for grub-devel@gnu.org; Sun, 11 Feb 2024 16:02:04 -0500
Received: from mail-yw1-x112e.google.com ([2607:f8b0:4864:20::112e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nchatz314@gmail.com>)
 id 1rZGxe-0003MD-LA
 for grub-devel@gnu.org; Sun, 11 Feb 2024 16:02:04 -0500
Received: by mail-yw1-x112e.google.com with SMTP id
 00721157ae682-60491b1fdeaso26585867b3.3
 for <grub-devel@gnu.org>; Sun, 11 Feb 2024 13:02:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1707685321; x=1708290121; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=EdOMrzQma0EWaaUWcqrPny2Nzxo80SS6KGW6BYrIADM=;
 b=au2+co3fKCbEhqwS59YRRl77a9zVKV+25vXFSXgmD2992+GAYWRjNIUlr4VMV/l/nP
 gnYZcRk5wt/h4hau242hG3rE0Pxq9LPNX/ooaNM4LIrS9nSNAYdyKYEBbJ81cqgdgRtM
 4APXc/mKAzipTOxWl4FcUn4tPk2NByWkXRVIhsWLXE5BtLq7TvbYmhHKrAJHYfFekiFR
 ZtrR+rFIRAU+gztO/hYoKPwywtxTVhpRX+Qt6mAO4CKJ9L8+omRgYXwZjt3Ld8Uc7C9c
 qOszKhJ9Q2y7opssI7FuPpYsQr+ncDJnNk09HjTxAPUpXZb+gYJQP+5aBe7n92XvCdRC
 d1uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1707685321; x=1708290121;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=EdOMrzQma0EWaaUWcqrPny2Nzxo80SS6KGW6BYrIADM=;
 b=Uy0BRQWxj9keDUMxVTfEhTOH90U5kra3l7TgIVpSmYPlWe9c/yjSKv3wL3CAl7CPCf
 ws300Yulf/0RD4YhGyhf2+7rGaomnNaCL0kCsNLXWUwdIWDTkvyP4jqOhZSrolKEF60X
 IYxIntwn0RsF/t3s+2xAGhwzLZbItar5Asnen73PPMA50AxW8SuBwDpHN3z9ddXMOCCb
 GAhT0USrfGd2lyGRA3sk4V8/OZIQFsByDC2YVqnQRpDgkZkVla4qWj2tXDzJbugaxbA6
 uQRXdeJ8ex3HK4ajiWV9Alwr5BFrUZMe5bCcgil/aowhCAAaJgwmRu99QF3s/8Qz1Ihc
 3pLw==
X-Gm-Message-State: AOJu0YyLS6ZhXW8fj+i+hYJCm7hnFqLFYLNWTlXY7g+pUkmV8XfJP3dQ
 pR1TWlsg2oU7rpSsiNQLdgHb2dhlYNQgx+m1Nt5f+6UBxri3U/tMMdFiDrY6SW4rFjdBcZbaYVn
 B9ccY9G2NAhvnRrT0xRz4VmImiXI=
X-Google-Smtp-Source: AGHT+IFdo3wBNbmebhP+GP/qqXAVM1jnklV0XGxlzoX80GD2FaVpcrHdU3JXeDnYvj6odkBi+pkQuZPCEodnqyzZ7DU=
X-Received: by 2002:a0d:dd85:0:b0:604:cb07:b37 with SMTP id
 g127-20020a0ddd85000000b00604cb070b37mr3597425ywe.33.1707685320639; Sun, 11
 Feb 2024 13:02:00 -0800 (PST)
MIME-Version: 1.0
References: <CAAQmekcvJ-7N2_VNLDsCpydfO0NM=XdbgVk5NmnLka1npZUzxw@mail.gmail.com>
 <20240123165757.nkjtebueyyqks3b5@tomti.i.net-space.pl>
 <CAAQmekfskS-EbfN9oSapk3eqxVC4zn3DNW0bmzd4KSLCnFYOMg@mail.gmail.com>
 <CAAQmekf+BXHXpAgNaGKPNv2e1uyjizts0GzzGq-pxeH6a-hh+w@mail.gmail.com>
 <CAAQmekfLpgjhqphpW6mZ-YrS1qeAMBsz5oGRTHrDVvKPZEP_Qw@mail.gmail.com>
 <20240125181501.ucw4kxn6g4bx7y2l@tomti.i.net-space.pl>
 <CAAQmekcwvndw_4R19kwZ76agQp+48dweuYMSYos9B-rytw4==w@mail.gmail.com>
 <20240126175008.7nocafpri4ryrcnl@tomti.i.net-space.pl>
 <CAEaD8JMC4fkiN6ep1aoSGC=RfrV6Fg59vKd20B8gwRD=AGvYeQ@mail.gmail.com>
 <CAAQmekeh1-YPC=qqj3h_ZYpcDw48sjOP-cp0VOrO+Qi+-o8Q5w@mail.gmail.com>
 <20240202141014.bxhhcchssi7h4qhc@tomti.i.net-space.pl>
In-Reply-To: <20240202141014.bxhhcchssi7h4qhc@tomti.i.net-space.pl>
From: Nikolaos Chatzikonstantinou <nchatz314@gmail.com>
Date: Sun, 11 Feb 2024 16:01:49 -0500
Message-ID: <CAAQmekcuGU5Ft2=kvUaFa25yTd7Z52=quNbsgb54f2FbLXJDmQ@mail.gmail.com>
Subject: Re: State of Argon2 support
To: Daniel Kiper <dkiper@net-space.pl>
Cc: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>,
 Patrick Steinhardt <ps@pks.im>, 
 The development of GRUB 2 <grub-devel@gnu.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::112e;
 envelope-from=nchatz314@gmail.com; helo=mail-yw1-x112e.google.com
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

T24gRnJpLCBGZWIgMiwgMjAyNCBhdCA5OjEw4oCvQU0gRGFuaWVsIEtpcGVyIDxka2lwZXJAbmV0
LXNwYWNlLnBsPiB3cm90ZToKPgo+IE9uIFR1ZSwgSmFuIDMwLCAyMDI0IGF0IDEwOjE4OjIwQU0g
LTA1MDAsIE5pa29sYW9zIENoYXR6aWtvbnN0YW50aW5vdSB3cm90ZToKPiA+IEkgd2FudCB0byBz
aGFyZSBhIHNtYWxsIHVwZGF0ZToKPiA+Cj4gPiBJJ20gcmVhZGluZyB0aGUgR1JVQiBzb3VyY2Ug
Y29kZSBmb3IgdGhlIG1lbW9yeSBtYW5hZ2VyIHRvIGdldCBhIGJpdAo+ID4gYWNjbGltYXRlZC4g
IEkgd2FzIHN1cnByaXNlZCB0byBzZWUgbGliZ2NyeXB0IGRlcGVuZCBvbiA8c3RkaW8uaD4uCj4K
PiBIbW1tLi4uCj4KPiA+IEFza2luZyBhcm91bmQsIHRoZSBtb25vY3lwaGVyIGxpYnJhcnkgd2Fz
IGJyb3VnaHQgdG8gbXkgYXR0ZW50aW9uLAo+ID4gPGh0dHBzOi8vbW9ub2N5cGhlci5vcmcvPi4g
Tm8gZXh0ZXJuYWwgZGVwZW5kZW5jaWVzLCB0aGUgbGljZW5zZSBpcwo+ID4gY29tcGF0aWJsZSwg
anVzdCB0d28gZmlsZXMgbW9ub2N5cGhlci5jIGFuZCAuaCB0aGF0IGNhbiBiZSBidW5kbGVkLAo+
ID4gc3VwcG9ydHMgYXJnb24yLCBhbmQgaXQncyBhbHJlYWR5IHVzZWQgYnkgc29tZSBib290bG9h
ZGVycy9maXJtd2FyZQo+ID4gKEFyZHVQaWxvdCBQcm9qZWN0LCBKb3VsZXNjb3BlKS4gSXQgaXMg
aG93ZXZlciB3cml0dGVuIGluIHB1cmUgQzk5OyBpdAo+ID4gc2VlbXMgdG8gbWUgdGhhdCBpdCBz
dXBwb3J0cyBhcmNoaXRlY3R1cmVzIHRoYXQgYSBDOTkgY29tcGlsZXIgY2FuCj4gPiB0YXJnZXQu
Cj4gPgo+ID4gV2hpbGUgdGhlIGdvYWwgb2YgdXBncmFkaW5nIGxpYmdjcnlwdCBpcyBub2JsZSwg
aXQgaXMgYSBiaXQgc2NhcnkgYXMKPiA+IGxpYmdjcnlwdCBzZWVtcyBkaWZmaWN1bHQgdG8gbmF2
aWdhdGUgZm9yIG1lLCB0aGUgaW1wb3J0X2djcnkucHkKPiA+IHNjcmlwdCBhbHNvIGJlaW5nIGhh
cmQgdG8gcmVhZC4gU28gSSBoYXZlIHRoZSBmb2xsb3dpbmcgcXVlc3Rpb25zOgo+ID4KPiA+IDEp
IFdoYXQgYXJlIHRoZSBjcnlwdG9ncmFwaGljIHJlcXVpcmVtZW50cyBvZiBHUlVCPyBJLmUuIHdo
aWNoCj4gPiBmZWF0dXJlcyBhbmQgYWxnb3JpdGhtcyBkb2VzIEdSVUIgcmVxdWlyZSByaWdodCBu
b3c/Cj4gPiAyKSBDYW4gd2UgaW5jbHVkZSBtb25vY3lwaGVyIGp1c3QgZm9yIHRoZSBwdXJwb3Nl
IG9mIHVubG9ja2luZwo+ID4gYXJnb24yLWNvbmZpZ3VyZWQgbHVrczIgcGFydGl0aW9ucz8KPiA+
IDMpIElzIGl0IG9mIGludGVyZXN0IHRvIHJlcGxhY2UgbGliZ2NyeXB0IGVudGlyZWx5IChpZiBw
b3NzaWJsZSwgd2l0aAo+ID4gbW9ub2N5cGhlciBlLmcuPykKPgo+IElmIHRoaXMgY2hhbmdlIHdp
bGwgbm90IGJyZWFrIChtdWNoKSBjdXJyZW50bHkgZXhpc3RpbmcgZmVhdHVyZXMgYW5kCj4gc2lt
cGxpZnkgdGhlIGNvZGUgSSBhbSBPSyB3aXRoIGRvaW5nIHRoaXMgZXhwZXJpbWVudC4KPgo+ID4g
SWYgdGhlIGJlc3QgcGxhbiB0byBnbyBhaGVhZCB3aXRoIGlzIHRvIHVwZ3JhZGUgbGliZ2NyeXB0
LCBhcyBJJ3ZlCj4gPiBzYWlkIGJlZm9yZSwgaXQgd291bGQgYmUgZ29vZCB0byBrbm93IHRoZSB2
ZXJzaW9uIGN1cnJlbnRseSBidW5kbGVkCj4gPiB3aXRoIEdSVUIgIChJJ20ganVzdCByZWl0ZXJh
dGluZyB0aGlzIHBvaW50LikgQnV0IGZyb20gbXkgdmlld3BvaW50LAo+Cj4gTGV0IG1lIHBva2Ug
VmxhZGltaXIgb25jZSBhZ2Fpbi4uLgo+Cj4gPiBsaWJnY3J5cHQgaXMgYSB1c2VybGFuZCBsaWJy
YXJ5IHdpdGggYSB3aWRlIHJhbmdlIG9mIGZlYXR1cmVzOyBwZXJoYXBzCj4gPiBub3QgdGhlIG1v
c3QgYXBwcm9wcmlhdGUgZm9yIGEgYm9vdGxvYWRlci4gSSdtIHdvbmRlcmluZyBpZiB0aGUKPiA+
IHJlYXNvbnMgdGhhdCBsZWQgdG8gY2hvb3NpbmcgbGliZ2NyeXB0IGluIHRoZSBwYXN0IGZvciBH
UlVCIGNhbiBiZQo+ID4gcmVldmFsdWF0ZWQgbm93IHRoYXQgdGhlcmUgYXJlIG1vcmUgb3B0aW9u
cyBmb3IgY3J5cHRvZ3JhcGhpYwo+ID4gbGlicmFyaWVzLgo+Cj4gQXMgSSBzYWlkIGFib3ZlLCBJ
IGFtIE9LIHdpdGggcmVldmFsdWF0aW5nIGN1cnJlbnQgbGliZ2NyeXB0IGFwcHJvYWNoLgoKUGlu
ZyBvbiB0aGlzOyBWbGFkaW1pciBpZiB5b3UgYXJlIGJ1c3kgdGhhdCBpcyBvaywganVzdCBnaXZl
IG1lIGEKbGF0ZXIgZGF0ZSBhbmQgSSBjYW4gcGluZyB5b3UgbGF0ZXIuIFlvdSBzYWlkIHNvbWV0
aGluZyBhYm91dCB0aGUgZW5kCm9mIHRoZSB3ZWVrLCBzbyBJIGtlZXAgdGhpbmtpbmcgYWJvdXQg
dGhpcy4uLiBCdXQgZm9yIG1lIGl0J3Mgbm90CnVyZ2VudC4gSWYgeW91IHdhbnQgdG8gcmVzcG9u
ZCBpbiAyIG1vbnRocywgdGhhdCdzIGZpbmUgdG9vLCBidXQganVzdApsZXQgbWUga25vdyBzbyB0
aGF0IEkgY2FuIHB1dCBpdCBwYXN0IG1lIGZvciBub3cuCgpSZWdhcmRzLApOaWtvbGFvcyBDaGF0
emlrb25zdGFudGlub3UKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
