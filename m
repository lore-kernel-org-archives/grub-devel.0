Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4C4CDC46CD2
	for <grub-devel@archiver.kernel.org>; Wed, 24 Jan 2024 06:24:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rSWgF-0007qd-Ib; Wed, 24 Jan 2024 01:24:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nchatz314@gmail.com>)
 id 1rSWgD-0007qR-PE
 for grub-devel@gnu.org; Wed, 24 Jan 2024 01:24:09 -0500
Received: from mail-yb1-xb2c.google.com ([2607:f8b0:4864:20::b2c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nchatz314@gmail.com>)
 id 1rSWgC-0006Wy-7w
 for grub-devel@gnu.org; Wed, 24 Jan 2024 01:24:09 -0500
Received: by mail-yb1-xb2c.google.com with SMTP id
 3f1490d57ef6-dbe344a6cf4so4538341276.0
 for <grub-devel@gnu.org>; Tue, 23 Jan 2024 22:24:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1706077447; x=1706682247; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=HgwmOPNCAo+zQbxFzUotlEKBlJZKgdYUD/HrS8RDAJw=;
 b=HurH78O0kg6kpo3ex4lZbRCsOJF94e7jFu4J5Rp4nUIwKzd4JIzoPLkDGu0cK+Y51P
 O4yReRdKL2iQVkaIO6SKl+Yfy4j2IFKkb8JGHIHE178qHJOx9wYtqPidombdA0wm6MNH
 GiHDqTtuDitvEv8SsYjPTtvMyDMrKRVgjpBtpdKjrMJC5aw6CQxoMEHYsYNcmo3heQ7l
 rR5QzVtoNczJbrw4Ld8oyDrsLtqC6AbjAD5Ztrrnczj/hPzeBURIAjfdyJvjoQWBYMON
 a4MZ1Q/J9a3sNez1xEC9v7CxYE3ZK0AypEo8YQsTZLhIu0+wkShfjcWzNwzfPX+2iH/x
 neBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1706077447; x=1706682247;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=HgwmOPNCAo+zQbxFzUotlEKBlJZKgdYUD/HrS8RDAJw=;
 b=Frj7CkNo4LqujjfyKQlactx7qKxizklMYJl9wjcGRVP8WJUtMY/P4BJGMjyxEk0Qrw
 WBVUV5pGhI5qMfH/AMYwxf5kr1D5cucpUXAggiYwyZWPE4zwQRkXJRcy3Tm2IS0qVtbq
 u9uSQn22+iW6D9xdfs5yHCvLaVLTL8f+m9xgTvErQe+yozg6aaTb5GFji+SlNb13XeSY
 lgUsFp4Hd4oVuzQ56v2EGQUpktCah192H74akI5vFaPSTCcwdLZevZUjhfyqSWMakmvn
 cJgsrz+78eqt2RWfV2GGajT1sAJ+YNmkIJ7TADNl4pHa05vXFxVn0iHWiKWKiW+BcWKM
 TpkQ==
X-Gm-Message-State: AOJu0YyjJWl55RlmmQk5bbIJu4cZAuW4wh6wJmNvnbtZqrlTG+nb2T/2
 s1/iLmv7qnf3LOQG4X5pGJdvZOhZg8ZOloOOaU+FRf1IKuaebUMTH1b6cyl8q/+081j/IMyNAb+
 TbpaQwh5okwiRwgug1oVmTd+DJ6eJIHSyg6t5Sw==
X-Google-Smtp-Source: AGHT+IG0vEMv/6qgRGZrgQ5ff1xtt0AuoKbJzG2XPScWG4p6c1Q506WtOqASNIq5U+gwBND0GDj8tXp6HYroqNetvDQ=
X-Received: by 2002:a25:ab8c:0:b0:dc1:f71f:9fe9 with SMTP id
 v12-20020a25ab8c000000b00dc1f71f9fe9mr233302ybi.123.1706077446950; Tue, 23
 Jan 2024 22:24:06 -0800 (PST)
MIME-Version: 1.0
References: <CAAQmekeorYnAVfNrHrEVmZrmqpGix57=Zk+Vf5Oko5jm_OzuFg@mail.gmail.com>
 <ZYZXZ5QHcEoEGCKK@dj3ntoo> <ZZMXBae7ZDiHwcN6@framework>
 <CAAQmekcvJ-7N2_VNLDsCpydfO0NM=XdbgVk5NmnLka1npZUzxw@mail.gmail.com>
 <20240123165757.nkjtebueyyqks3b5@tomti.i.net-space.pl>
 <CAAQmekfskS-EbfN9oSapk3eqxVC4zn3DNW0bmzd4KSLCnFYOMg@mail.gmail.com>
 <CAAQmekf+BXHXpAgNaGKPNv2e1uyjizts0GzzGq-pxeH6a-hh+w@mail.gmail.com>
In-Reply-To: <CAAQmekf+BXHXpAgNaGKPNv2e1uyjizts0GzzGq-pxeH6a-hh+w@mail.gmail.com>
From: Nikolaos Chatzikonstantinou <nchatz314@gmail.com>
Date: Wed, 24 Jan 2024 01:23:55 -0500
Message-ID: <CAAQmekfLpgjhqphpW6mZ-YrS1qeAMBsz5oGRTHrDVvKPZEP_Qw@mail.gmail.com>
Subject: Re: State of Argon2 support
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Patrick Steinhardt <ps@pks.im>, grub-devel@gnu.org,
 Daniel Kiper <daniel.kiper@oracle.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::b2c;
 envelope-from=nchatz314@gmail.com; helo=mail-yb1-xb2c.google.com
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

T24gV2VkLCBKYW4gMjQsIDIwMjQgYXQgMTI6NDbigK9BTSBOaWtvbGFvcyBDaGF0emlrb25zdGFu
dGlub3UKPG5jaGF0ejMxNEBnbWFpbC5jb20+IHdyb3RlOgo+Cj4gT24gV2VkLCBKYW4gMjQsIDIw
MjQgYXQgMTI6MDXigK9BTSBOaWtvbGFvcyBDaGF0emlrb25zdGFudGlub3UKPiA8bmNoYXR6MzE0
QGdtYWlsLmNvbT4gd3JvdGU6Cj4gPgo+ID4gT24gVHVlLCBKYW4gMjMsIDIwMjQgYXQgMTE6NTji
gK9BTSBEYW5pZWwgS2lwZXIgPGRraXBlckBuZXQtc3BhY2UucGw+IHdyb3RlOgo+ID4gPgo+ID4g
PiBPbiBUaHUsIEphbiAwNCwgMjAyNCBhdCAxMDo0OTowNkFNIC0wNTAwLCBOaWtvbGFvcyBDaGF0
emlrb25zdGFudGlub3Ugd3JvdGU6Cj4gPiA+ID4gT24gTW9uLCBKYW4gMSwgMjAyNCBhdCAyOjQ4
4oCvUE0gUGF0cmljayBTdGVpbmhhcmR0IDxwc0Bwa3MuaW0+IHdyb3RlOgo+ID4gPiA+ID4KPiA+
ID4gPiA+IEluZGVlZC4gVGhlcmUgYXJlIHR3byBkaWZmZXJlbnQgd2F5cyB0byBpbXBsZW1lbnQg
QXJnb24yIHN1cHBvcnQgaW4KPiA+ID4gPiA+IEdSVUI6Cj4gPiA+ID4gPgo+ID4gPiA+ID4gICAt
IFVzZSB0aGUgcmVmZXJlbmNlIGltcGxlbWVudGF0aW9uIG9mIEFyZ29uMi4KPiA+ID4gPiA+Cj4g
PiA+ID4gPiAgIC0gVXBkYXRlIGxpYmdjcnlwdCB0byBhIG5ld2VyIHZlcnNpb24uCj4gPiA+ID4g
Pgo+ID4gPiA+ID4gUHJvYmxlbSBpcyB0aGF0IHVwZ3JhZGluZyB0aGUgYnVuZGxlZCBsaWJnY3J5
cHQgbGlicmFyeSBpcyBub3QgdHJpdmlhbAo+ID4gPiA+ID4gYXQgYWxsLiBJJ3ZlIHRyaWVkIG11
bHRpcGxlIHRpbWVzLCBhbmQgZXZlcnkgc2luZ2xlIHRpbWUgSSBxdWlja2x5IGdhdmUKPiA+ID4g
PiA+IHVwLiBUaGVyZSdzIHNpbXBseSB0b28gbWFueSB0aGluZ3MgdGhhdCBoYXZlIGNoYW5nZWQs
IGFuZCBHUlVCIGRvZXMgaGF2ZQo+ID4gPiA+ID4gcXVpdGUgYSBsb3Qgb2YgcGF0Y2hlcyBvbiB0
b3Agb2YgdGhlIGN1cnJlbnQgYnVuZGxlZCB2ZXJzaW9uIG9mIHRoZQo+ID4gPiA+ID4gbGlicmFy
eS4gUmVnYXJkbGVzcyBvZiB0aGF0IGl0IHdvdWxkIGJlIHRoZSByaWdodCB0aGluZyB0byBkbywg
YmVjYXVzZQo+ID4gPiA+ID4gaW4gdGhlIGxvbmcgcnVuIHdlIGRvIHdhbnQgYW4gdXAtdG8tZGF0
ZSB2ZXJzaW9uIG9mIGxpYmdyY3lwdCByZWdhcmRsZXNzCj4gPiA+ID4gPiBvZiBBcmdvbjIgc3Vw
cG9ydCBhbnl3YXkuCj4gPiA+ID4KPiA+ID4gPiBUaGF0IGlzIGludGVyZXN0aW5nISBNYXliZSBJ
IGNhbiBnaXZlIGl0IGEgdHJ5Lgo+ID4gPiA+Cj4gPiA+ID4gSXQgc2VlbXMgdG8gbWUgdGhhdCBt
eSBnYW1lIHBsYW4gaXMgdG8gZmluZCB0aGUgdHdvIHZlcnNpb25zIG9mCj4gPiA+ID4gbGliZ2Ny
eXB0IChvbGQgYW5kIG5ldykgYW5kIHJlYWQgdGhlIE5FV1MgZmlsZSBjYXJlZnVsbHkgZm9yIGhv
dyB0bwo+ID4gPiA+IG1pZ3JhdGUuCj4gPiA+Cj4gPiA+IElmIHlvdSBtYW5hZ2UgdG8gZG8gdGhh
dCBpdCB3b3VsZCBiZSBwZXJmZWN0Li4uCj4gPiA+Cj4gPiA+IElmIHlvdSBoYXZlIGFueSBxdWVz
dGlvbnMgb3IgbmVlZCBoZWxwIGRyb3AgbWUgYSBsaW5lLgo+ID4KPiA+Cj4gPiBEZWFyIERhbmll
bCwKPiA+Cj4gPiBUaGFuayB5b3UgZm9yIG9mZmVyaW5nIHlvdXIgaGVscCwgeW91IG1vdGl2YXRl
ZCBtZSB0byBsb29rIGludG8gdGhpcy4KPiA+IEkgd291bGQgbGlrZSB0byBhc2ssIHdoZXJlIGlz
IHRoZSBsaWJnY3J5cHQgc291cmNlIGNvZGUgYnVuZGxlZCB3aXRoCj4gPiBncnViIGZyb20/IEkg
Y2hlY2tlZCB0aGF0IHRoZSBmaWxlcyBhcmUgbm90IGZyb20gdGhlIGxpYmdjcnlwdAo+ID4gcmVw
b3NpdG9yeSBpbiA8Z2l0Oi8vZ2l0LmdudXBnLm9yZy9saWJnY3J5cHQuZ2l0Pi4KPgo+IE9mIGNv
dXJzZSBJIG1pc3VzZWQgbXkgb3duIHRvb2wgYnkgdXNpbmcgaXQgdW5kZXIgdGhlIHdyb25nIENX
RC4gVGhpcyB3b3JrczoKPgo+ICAgICBjZCBncnViLWNvcmUvbGliL2xpYmdjcnlwdCAmJiBmaW5k
IC4gcHJpbnQwIHwgZ2l0c2VhcmNoZGlnZXN0IC1DCj4gL3BhdGgvdG8vbGliZ2NyeXB0X3JlcG8K
Pgo+IFdpdGggc29tZSBmaWRkbGluZyB2aWEgYGdpdCBsb2cgJGNvbW1pdCAtLXByZXR0eT0idGZv
cm1hdDolSCAlY3QiIC0xYAo+IGFuZCBzb3J0aW5nIG9uIHRoZSB1bml4IHRpbWVzdGFtcCBJIGdv
dCB0aGUgbGliZ2NyeXB0IGNvbW1pdCA4OTdjY2QyCj4gZnJvbSBNYXJjaCBvZiAyMDE2IC4gSSBo
YXZlIGEgZGVjZW50IHN0YXJ0aW5nIHBvaW50IG5vdy4KCk15IGFwb2xvZ2llcyBmb3IgdGhlIHJl
cGVhdGVkIG1lc3NhZ2VzLCBidXQgSSBjYW1lIHVwIHdpdGgganVzdCBvbmUKbW9yZSBxdWVzdGlv
biB0aGF0IEknbSBjdXJpb3VzIGFib3V0LiBUbyBzdW1tYXJpemUgbXkgcXVlc3Rpb25zOgoKMS4g
V2hlcmUgaXMgdGhlIGxpYmdjcnlwdCBidW5kbGUgZnJvbSBncnViIGZyb20/IEkgdGhpbmsgbXkK
aW52ZXN0aWdhdGlvbiBoYXMgbGVkIG1lIGFyb3VuZCB2ZXJzaW9uIDEuNy4wIG9mIGxpYmdjcnlw
dCwgYnV0IGlmIEkKY2FuIGdldCBhIHByZWNpc2UgY29tbWl0IG9yIHZlcnNpb24sIHRoYXQgd291
bGQgYmUgdXNlZnVsLgoKLi4uIGFuZCBub3cgdG8gbXkgbmV3IHF1ZXN0aW9uOgoKMi4gV2hhdCBp
cyB0aGUgcmVhc29uIGxpYmdjcnlwdCBpcyBidW5kbGVkIGFzIG9wcG9zZWQgdG8gYSByZWd1bGFy
IGRlcGVuZGVuY3k/CgpUaGFuayB5b3UsCk5pa29sYW9zIENoYXR6aWtvbnN0YW50aW5vdQoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
