Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C5191C54E58
	for <grub-devel@archiver.kernel.org>; Fri, 15 Mar 2024 20:22:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rlE3U-0003SL-HR; Fri, 15 Mar 2024 16:21:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <arraybolt3@gmail.com>)
 id 1rlE3S-0003R1-Ge
 for grub-devel@gnu.org; Fri, 15 Mar 2024 16:21:26 -0400
Received: from mail-il1-x130.google.com ([2607:f8b0:4864:20::130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <arraybolt3@gmail.com>)
 id 1rlE3O-0002ZP-RY
 for grub-devel@gnu.org; Fri, 15 Mar 2024 16:21:26 -0400
Received: by mail-il1-x130.google.com with SMTP id
 e9e14a558f8ab-3666f792b93so6710715ab.0
 for <grub-devel@gnu.org>; Fri, 15 Mar 2024 13:21:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1710534081; x=1711138881; darn=gnu.org;
 h=content-transfer-encoding:subject:from:content-language:to
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to;
 bh=OuZxQluWYw/Ixjwg4ZC+N1Oh4SIV2DJPPPI0Qf1Thag=;
 b=JEs6v/xFp6/wjOX50vdWB1EBPGbeFNRH7cv7PawIVFlbmtLKUdvQhI3LR7Ia9hX2Oz
 mGNuXF3lLsQULOlW52tkC7fHZTcYNAOFrHbiPHw0RPa5k4xA+c3GQ+sn6LaGar0nLFRX
 6+CMmcg3dDOjtzqo+bSb8BfvvvW+9SZ5vDNhNLBJ2T97dR4Lirq0b1m0Me8jKOck/hty
 +gLgXeU85whUJfW3Lo4Lqk2QJueNcjePtrs/E3C8Uf5CjWuEqQw2SC232fMYsMxhvm7i
 NXSY9Gx6YEyj4k6QGJBSFJP3QsAtrt0pFnUMYSAloXc0dX+Km+2853Q09gJ2N59VRH82
 SIog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1710534081; x=1711138881;
 h=content-transfer-encoding:subject:from:content-language:to
 :user-agent:mime-version:date:message-id:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to;
 bh=OuZxQluWYw/Ixjwg4ZC+N1Oh4SIV2DJPPPI0Qf1Thag=;
 b=RfgdXtZJBNNhYXGK5m14xF/YKpDJa7xVI41b8srcBntQxlkD2nNRyQ4Ev5pDRlBXpv
 l7JGH2QqHHA0lYq6zGVpTtwex/F+QSw4vVhpkKx3IMiB1gDB7zCXTiQtULGj/3X5xnov
 bM2cLQH4ONpEqAEAwb1PKj/J0nLS0jcdX6ryYcGzRiettNDManKxCPvX1O2bNQYpb8sm
 w+0zQVgBPWqGcn7LODPfuoKMxclRiJTAH9XCgFwOC5pCozOypde1YGe+W1vy/h8hiUPE
 HRckrgLxykyAUB0Fyd41mcnSR2sets6MaVIya+qu6obPVqSNJ1oqE1JJ/aBkGTGvubNX
 F8UQ==
X-Gm-Message-State: AOJu0YxWZXo8yKKQEgDrHQupVy7BG9WcG/bWDhhiJ97bldoTA9tRIm34
 T4W1AZQFq+XcgxJcvRy7EOJYaeB4ksUTWIp3wWIIMcHavia7zPfPn8qcpIZcwh8=
X-Google-Smtp-Source: AGHT+IFI+CACWFibDo1izHQ5S5IjMJLAz6AyFiPnjd8pPqo7pyrcw5ktzl3oX86nbiesLRn2AzPqAA==
X-Received: by 2002:a05:6e02:20ea:b0:364:f649:e46e with SMTP id
 q10-20020a056e0220ea00b00364f649e46emr5987945ilv.16.1710534081242; 
 Fri, 15 Mar 2024 13:21:21 -0700 (PDT)
Received: from [192.168.0.192] ([172.58.57.117])
 by smtp.gmail.com with ESMTPSA id
 b20-20020a029a14000000b004772b93a134sm931803jal.3.2024.03.15.13.21.20
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 15 Mar 2024 13:21:20 -0700 (PDT)
Message-ID: <bdfcacef-bc9d-4c3b-9a77-36c9ff6740a9@gmail.com>
Date: Fri, 15 Mar 2024 15:21:19 -0500
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: grub-devel@gnu.org
Content-Language: en-US
From: Aaron Rainbolt <arraybolt3@gmail.com>
Subject: loadenv.c - How to check if a file is writable or not?
Received-SPF: pass client-ip=2607:f8b0:4864:20::130;
 envelope-from=arraybolt3@gmail.com; helo=mail-il1-x130.google.com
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

R29vZCBtb3JuaW5nL2V2ZW5pbmcsIGFuZCB0aGFua3MgZm9yIHlvdXIgdGltZS4KCkknbSBjdXJy
ZW50bHkgYXR0ZW1wdGluZyB0byBpbXBsZW1lbnQgYSBwYXRjaCBpbiB0aGUgR1JVQiB0aGF0IHdp
bGwgCmFsbG93IHRoZSBgbG9hZF9lbnZgIGNvbW1hbmQgdG8gc2V0IGFuIGVudmlyb25tZW50IHZh
cmlhYmxlIGluIHRoZSBldmVudCAKdGhlIGdydWJlbnYgZmlsZSBjYW4gYmUgcmVhZCBmcm9tIGJ1
dCBjYW5ub3QgYmUgd3JpdHRlbiB0byAoZm9yIAppbnN0YW5jZSwgaWYgdGhlIGZpbGUgaXMgb24g
YSBCVFJGUyBmaWxlc3lzdGVtKS4gVGhpcyB3b3VsZCBhbGxvdyB0aGUgCkdSVUIgY29uZmlndXJh
dGlvbiBzY3JpcHQgdG8gcmVhY3QgaW4gZGlmZmVyZW50IHdheXMgZGVwZW5kaW5nIG9uIAp3aGV0
aGVyIG9yIG5vdCB0aGUgZmlsZSBpcyB3cml0YWJsZSBvciBub3QgKGRpc2FibGluZyBmZWF0dXJl
cyB0aGF0IApyZXF1aXJlIHRoZSBhYmlsaXR5IHRvIHdyaXRlIHRvIHRoZSBlbnZpcm9ubWVudCBi
bG9jayBpZiB0aGUgYmxvY2sgaXMgCm5vdCB3cml0YWJsZSwgb3IgZW5hYmxpbmcgZmVhdHVyZXMg
dGhhdCBhcmUgbmVlZGVkIGlmIHRoZSBibG9jayBpcyBub3QgCndyaXRhYmxlKS4gRm9yIHRoaXMg
cHVycG9zZSwgSSdtIGF0dGVtcHRpbmcgdG8gZmlndXJlIG91dCBob3cgdG8gdGVzdCBpZiAKYSBm
aWxlIGNhbiBiZSBvcGVuZWQgZm9yIHdyaXRpbmcuLi4gYW5kIHRoYXQgaXMgcHJvdmluZyB0byBi
ZSBhIGJpdCAKZGlmZmljdWx0LgoKQUZBSUNULCB0aGVyZSBpcyBubyBlYXN5IHdheSB0byAib3Bl
biBhIGZpbGUgZm9yIHdyaXRpbmciIHVuZGVyIEdSVUIuIApUaGUgd2F5IHRoZSBzYXZlX2VudiBj
b21tYW5kIGluIGxvYWRlbnYuYyBkb2VzIGl0IGlzIGJ5IG9wZW5pbmcgdGhlIAplbnZpcm9ubWVu
dCBibG9jayBmaWxlIHdpdGggbW9kZSBHUlVCX0ZJTEVfVFlQRV9TQVZFRU5WLCB0aGVuIGl0IGRv
ZXMgCnNvbWUgdHJpY2t5IHdvcmsgd2l0aCBibG9ja2xpc3RzLiBUaGlzIG1ha2VzIHNlbnNlIHNp
bmNlIEdSVUIgaW4gZ2VuZXJhbCAKaXNuJ3QgbWVhbnQgdG8gd3JpdGUgYW55dGhpbmcgZHVyaW5n
IHRoZSBib290IHByb2Nlc3MgZXhjZXB0IHRoZSAKZW52aXJvbm1lbnQgYmxvY2sgZmlsZSwgYnV0
IGl0IGlzIHByZXNlbnRpbmcgbWUgd2l0aCBhIGNoYWxsZW5nZSAtIGhvdyAKZG8gSSBkZXRlcm1p
bmUgaWYgYSBmaWxlIGlzIHdyaXRhYmxlIG9yIG5vdD8KClNvIGZhciwgZnJvbSBpbnNwZWN0aW5n
IHRoZSBjb2RlLCBteSBndWVzcyBpcyB0aGF0IGlmIGEgZmlsZSBjYW5ub3QgYmUgCndyaXR0ZW4g
dG8sIG9wZW5pbmcgaXQgYXMgR1JVQl9GSUxFX1RZUEVfU0FWRUVOViB3aWxsIGZhaWwgYW5kIApn
cnViX2ZpbGVfb3BlbiB3aWxsIHJldHVybiBhIG51bGwgZmlsZSBoYW5kbGUuIFRoZSBHUlVCIG1h
bnVhbCBub3RlcywgCiJGb3Igc2FmZXR5IHJlYXNvbnMsIHRoaXMgc3RvcmFnZSAodGhlIGVudmly
b25tZW50IGJsb2NrKSBpcyBvbmx5IAphdmFpbGFibGUgd2hlbiBpbnN0YWxsZWQgb24gYSBwbGFp
biBkaXNrIChubyBMVk0gb3IgUkFJRCksIHVzaW5nIGEgCm5vbi1jaGVja3N1bW1pbmcgZmlsZXN5
c3RlbSAobm8gWkZTKSwgYW5kIHVzaW5nIEJJT1Mgb3IgRUZJIGZ1bmN0aW9ucyAKKG5vIEFUQSwg
VVNCIG9yIElFRUUxMjc1KS4iIFRoZXJlZm9yZSBpdCBzZWVtcyBsaWtlIHRyeWluZyB0byBvcGVu
IGEgCmZpbGUgYXMgR1JVQl9GSUxFX1RZUEVfU0FWRUVOViBzaG91bGQgZmFpbCBpZiBhbnkgb2Yg
dGhvc2UgY29uZGl0aW9ucyAKYXJlIG1ldC4gSG93ZXZlciwgZGVzcGl0ZSBhYm91dCBhbiBob3Vy
IG9mIHNlYXJjaGluZywgSSBjYW5ub3QgZmluZCB0aGUgCmNvZGUgdGhhdCB3b3VsZCBjYXVzZSBv
cGVuaW5nIGEgZmlsZSBhcyBHUlVCX0ZJTEVfVFlQRV9TQVZFRU5WIHRvIGZhaWwgCmlmIHRoZSBm
aWxlIGNhbid0IGJlIHdyaXR0ZW4gdG8uIEFsbCBJIHNlZSBpcyB0aGF0IGdydWJfZmlsZV9vcGVu
IHNlbmRzIAp0aGUgZ3J1YiBmaWxlIHR5cGUgcGFyYW1ldGVyIHRvIG9uZSBvciBtb3JlIGZpbHRl
cnMsIGFuZCBzbyBmYXIgdGhvc2UgCmZpbHRlcnMgZWl0aGVyIGFyZSBmb3IgY29tcHJlc3Npb24g
b3IgdmVyaWZpY2F0aW9uLiBUaGUgY29tcHJlc3Npb24gb25lcyAKYXJlIG9idmlvdXNseSBub3Qg
d2hhdCBJJ20gbG9va2luZyBmb3IgKEkgd291bGQgZXhwZWN0IHRvIHNlZSBhIApmaWxlc3lzdGVt
IGRyaXZlciBvciBzb21lIHJlbGF0ZWQgY29kZSBzYXkgImNhbid0IG9wZW4gdGhpcyBmaWxlIGxp
a2UgCnRoYXQiLCBub3QgYSBjb21wcmVzc2lvbiBmaWx0ZXIpLCBhbmQgdGhlIHZlcmlmaWNhdGlv
biBmaWx0ZXJzIGRvbid0IAphcHBlYXIgdG8gaGF2ZSBhbnl0aGluZyBhYm91dCB3aGV0aGVyIGEg
ZmlsZXN5c3RlbSBjYW4gYmUgd3JpdHRlbiB0byBvciBub3QuCgpDb3VsZCBzb21lb25lIHZlcmlm
eSBpZiBJJ20gYXQgbGVhc3QgbW92aW5nIGluIHRoZSByaWdodCBkaXJlY3Rpb24gd2l0aCAKbXkg
aWRlYSBvZiBjaGVja2luZyBmb3IgcmVhZC13cml0ZSBzdXBwb3J0IHVzaW5nIEdSVUJfRklMRV9U
WVBFX1NBVkVFTlYsIAphbmQgcG9zc2libHkgZXhwbGFpbiB3aGVyZSBpbiB0aGUgY29kZSB0aGUg
Y2hlY2sgZm9yIHdyaXRlLWFiaWxpdHkgaXM/CgpUaGFua3MgZm9yIHlvdXIgaGVscCEKCkFhcm9u
CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
