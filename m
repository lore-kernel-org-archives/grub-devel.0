Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1E939C47DDB
	for <grub-devel@archiver.kernel.org>; Fri, 26 Jan 2024 08:19:43 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rTHQe-0006pG-RD; Fri, 26 Jan 2024 03:19:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nchatz314@gmail.com>)
 id 1rTHQd-0006or-Ko
 for grub-devel@gnu.org; Fri, 26 Jan 2024 03:19:11 -0500
Received: from mail-yb1-xb33.google.com ([2607:f8b0:4864:20::b33])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nchatz314@gmail.com>)
 id 1rTHQc-0002vD-49
 for grub-devel@gnu.org; Fri, 26 Jan 2024 03:19:11 -0500
Received: by mail-yb1-xb33.google.com with SMTP id
 3f1490d57ef6-dc21d7a7042so107486276.2
 for <grub-devel@gnu.org>; Fri, 26 Jan 2024 00:19:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1706257149; x=1706861949; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=6UhKVP9To9GrW4JedsB69dsA0xQi33z7zexuIGmScQw=;
 b=Efnv1VgehRdE6bmt8oi+z4Kxiy6vQyF6Zta+U/bN1Ls6PvzIzSwaVPYB8IVIl3atlF
 5zzdn5g02cUQncB1TZSmOqUuJlTYno/a4IjgoEIwEnNuZo3nokoVFFJl/SXF8lgI1QEu
 P2zo8I1c9qX22SzfNxo4vZ/gGTefKLn4c9lZrA+4wC2wG5Af+EhCf/wZsp8cyaeBr4TX
 pdIOXiDbTcvkvvCvll/DLOe3pMKycOv0vyDG1hj+DsY3HNV6axuHyUybpabVfuQl+nQ3
 F7ah+wJWt7hhMTztNwZoE3cFlH8cOXpZLxYh+JBAp9j4Hq0h0cZSJihuTVOpdZlSHekM
 loZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1706257149; x=1706861949;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=6UhKVP9To9GrW4JedsB69dsA0xQi33z7zexuIGmScQw=;
 b=mnfrIhgyfoCmCBCwQ26jm/Qg/hnRTEj9YVQKkpZHVtsNrSH1/EDTRwGhY50NO4dLEk
 habCBHYzTOx3KcdFGxHlw9nPIUiQIgzrAGxK9rrHqn/Ngfx2knwZYMIyOooxqh/t0s3l
 Y7U5bqRvfXCyxn/keh6OQOV7ERayWrMvNo/OtTjyFz0YmACmIodjarMIVWon8bcBlbi4
 dwLZe4q+K0nOHPfzLdYe6ckFTxexanmNpOUNnqINeElc2NhCodR2mHCRQSCBcfYelKF8
 7PXA22qvIlZi5RU9/NtPBRKT0KUvnNig9NUtq2sArCFXoqQ6BEdROArNhXgz/JtjR9cp
 TJMw==
X-Gm-Message-State: AOJu0YxqjYbQjJSk9fHshnKYIPsOuS2W7RA5Fops/MyMTZ79jdicwVgE
 uXg74gHvZF0P5EDA3HGQ1RvR5cSiRSSoXAK654QQAfUNpoc8XKkIctxpV5d5AZ8Ud4QJULO0Erx
 nY9UVY09udKsXpn7Il69RLjsjVYEC3KighPU=
X-Google-Smtp-Source: AGHT+IH246fSalHHqBmnKYxI7n4EUM43gsiFzxsUPBgqPLqP+xVfNO7+zMbNGwSdO4gaYih6YGcnSu3ZVptkGQhwjXs=
X-Received: by 2002:a25:ae8a:0:b0:db7:dad0:60cb with SMTP id
 b10-20020a25ae8a000000b00db7dad060cbmr814038ybj.88.1706257148634; Fri, 26 Jan
 2024 00:19:08 -0800 (PST)
MIME-Version: 1.0
References: <CAAQmekeorYnAVfNrHrEVmZrmqpGix57=Zk+Vf5Oko5jm_OzuFg@mail.gmail.com>
 <ZYZXZ5QHcEoEGCKK@dj3ntoo> <ZZMXBae7ZDiHwcN6@framework>
 <CAAQmekcvJ-7N2_VNLDsCpydfO0NM=XdbgVk5NmnLka1npZUzxw@mail.gmail.com>
 <20240123165757.nkjtebueyyqks3b5@tomti.i.net-space.pl>
 <CAAQmekfskS-EbfN9oSapk3eqxVC4zn3DNW0bmzd4KSLCnFYOMg@mail.gmail.com>
 <CAAQmekf+BXHXpAgNaGKPNv2e1uyjizts0GzzGq-pxeH6a-hh+w@mail.gmail.com>
 <CAAQmekfLpgjhqphpW6mZ-YrS1qeAMBsz5oGRTHrDVvKPZEP_Qw@mail.gmail.com>
 <20240125181501.ucw4kxn6g4bx7y2l@tomti.i.net-space.pl>
In-Reply-To: <20240125181501.ucw4kxn6g4bx7y2l@tomti.i.net-space.pl>
From: Nikolaos Chatzikonstantinou <nchatz314@gmail.com>
Date: Fri, 26 Jan 2024 03:18:57 -0500
Message-ID: <CAAQmekcwvndw_4R19kwZ76agQp+48dweuYMSYos9B-rytw4==w@mail.gmail.com>
Subject: Re: State of Argon2 support
To: Daniel Kiper <dkiper@net-space.pl>
Cc: phcoder@gmail.com, Patrick Steinhardt <ps@pks.im>, grub-devel@gnu.org
Received-SPF: pass client-ip=2607:f8b0:4864:20::b33;
 envelope-from=nchatz314@gmail.com; helo=mail-yb1-xb33.google.com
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

T24gVGh1LCBKYW4gMjUsIDIwMjQgYXQgMToxNeKAr1BNIERhbmllbCBLaXBlciA8ZGtpcGVyQG5l
dC1zcGFjZS5wbD4gd3JvdGU6Cj4KPiBBZGRpbmcgVmxhZGltaXIgd2hvIGtub3dzIEdSVUIgaGlz
dG9yeSBiZXR0ZXIgdGhhbiBJLi4uCj4KPiBPbiBXZWQsIEphbiAyNCwgMjAyNCBhdCAwMToyMzo1
NUFNIC0wNTAwLCBOaWtvbGFvcyBDaGF0emlrb25zdGFudGlub3Ugd3JvdGU6Cj4KPiBbLi4uXQo+
Cj4gPiBNeSBhcG9sb2dpZXMgZm9yIHRoZSByZXBlYXRlZCBtZXNzYWdlcywgYnV0IEkgY2FtZSB1
cCB3aXRoIGp1c3Qgb25lCj4gPiBtb3JlIHF1ZXN0aW9uIHRoYXQgSSdtIGN1cmlvdXMgYWJvdXQu
IFRvIHN1bW1hcml6ZSBteSBxdWVzdGlvbnM6Cj4gPgo+ID4gMS4gV2hlcmUgaXMgdGhlIGxpYmdj
cnlwdCBidW5kbGUgZnJvbSBncnViIGZyb20/IEkgdGhpbmsgbXkKPiA+IGludmVzdGlnYXRpb24g
aGFzIGxlZCBtZSBhcm91bmQgdmVyc2lvbiAxLjcuMCBvZiBsaWJnY3J5cHQsIGJ1dCBpZiBJCj4g
PiBjYW4gZ2V0IGEgcHJlY2lzZSBjb21taXQgb3IgdmVyc2lvbiwgdGhhdCB3b3VsZCBiZSB1c2Vm
dWwuCj4gPgo+ID4gLi4uIGFuZCBub3cgdG8gbXkgbmV3IHF1ZXN0aW9uOgo+Cj4gVmxhZGltaXIs
IGNvdWxkIHlvdSBoZWxwIHdpdGggdGhhdD8KPgo+ID4gMi4gV2hhdCBpcyB0aGUgcmVhc29uIGxp
YmdjcnlwdCBpcyBidW5kbGVkIGFzIG9wcG9zZWQgdG8gYSByZWd1bGFyIGRlcGVuZGVuY3k/Cj4K
PiBJIGFtIG5vdCBlbnRpcmVseSBzdXJlIEkgdW5kZXJzdGFuZCB0aGUgcXVlc3Rpb24uIENvdWxk
IHlvdSBlbGFib3JhdGU/CgpCeSBidW5kbGluZywgSSBtZWFuIHRoYXQgc29tZW9uZSBjb3BpZWQg
bGliZ2NyeXB0IGZpbGVzIGludG8gdGhlIEdSVUIgcHJvamVjdC4KClRvIGVsYWJvcmF0ZSBmdXJ0
aGVyLCByZWd1bGFyIHByb2dyYW1zIChub3QgbGlrZSBHUlVCIHdoaWNoIGlzIGEKYm9vdGxvYWRl
cikgY2FuIGxpbmsgc3RhdGljYWxseSBvciBkeW5hbWljYWxseSB0byBsaWJyYXJpZXM7IGJ1dCBh
bHNvLAp0aGVyZSdzIGEgdGhpcmQgb3B0aW9uLCB0byBkdW1wIHRoZSBzb3VyY2UgY29kZSBvZiBh
IGxpYnJhcnkgZGlyZWN0bHkKaW50byB0aGUgc291cmNlIHRyZWUgb2YgdGhlIHByb2plY3QuIFRv
IG15IHVuZGVyc3RhbmRpbmcgdGhpcyB0aGlyZApvcHRpb24gKHdoaWNoIGlzIG5vdCByZWFsbHkg
YSB0aGlyZCBsaW5rZXIgb3B0aW9uIGFzIGl0IGlzIG5vdCByZWxhdGVkCnRvIHRoZSBsaW5rZXIp
IGlzIGNob3NlbiB3aGVuIHRoZSBwcm9qZWN0IG5lZWRzIHRvIGluY2x1ZGUgaXRzIG93bgpwYXRj
aCBzZXQgdG8gdGhlIGxpYnJhcnkuIEkgYW0gY3VyaW91cyBpZiBHUlVCIGhhcyBwYXRjaGVkIGxp
YmdjcnlwdApmb3Igc29tZSByZWFzb24sIGFuZCBpcyB0aGF0IHdoeSBsaWJnY3J5cHQgaXMgYnVu
ZGxlZCB3aXRoIEdSVUI/CgpSZWdhcmRzLApOaWtvbGFvcyBDaGF0emlrb25zdGFudGlub3UKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
