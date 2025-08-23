Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7A37ACA0EFA
	for <grub-devel@archiver.kernel.org>; Sat, 23 Aug 2025 22:34:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1upwor-0002Bm-SF; Sat, 23 Aug 2025 18:34:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <collin.funk1@gmail.com>)
 id 1upwoq-0002B5-T6
 for grub-devel@gnu.org; Sat, 23 Aug 2025 18:34:40 -0400
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <collin.funk1@gmail.com>)
 id 1upwop-0003oj-5q
 for grub-devel@gnu.org; Sat, 23 Aug 2025 18:34:40 -0400
Received: by mail-pl1-x633.google.com with SMTP id
 d9443c01a7336-2462557ca64so20384065ad.2
 for <grub-devel@gnu.org>; Sat, 23 Aug 2025 15:34:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1755988477; x=1756593277; darn=gnu.org;
 h=mime-version:user-agent:message-id:date:references:in-reply-to
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=F3dZ6wjIIG2tJqv6yLDULf2sPcdZA6WkylVWO/waYI0=;
 b=WOrtxxFVyy66A2nMt0uZVgLTkF+D1YV1HbR+Ebggaf9p5FS1H8O0fO6SG4rhoXDJ9K
 r+7VYRhr4DJ80FrJPmKjnTXrjR3dYEDUHd+eEOS1k/C33vXORFpFtk232xz5xOOYm2dw
 b/5E469VoJ4QEuDN+7kHfAEFBeWfdRu+wQYnRuV5l/7+A2qpU2EzuzMmPG2t9N+nz0kN
 hq533dDXk4ZfV3Js5k74Zvwg6Uvfh4nJkq1ajfwsozgeeX8ShAdH8M52+4xoYv8UE7th
 JIrbqMlzz9L3lGe3jqTZqJjVl6fl52A8eyx+ykXD263emUaq9o3GaqxK9if6wGNVtBXN
 Mrqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1755988477; x=1756593277;
 h=mime-version:user-agent:message-id:date:references:in-reply-to
 :subject:cc:to:from:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=F3dZ6wjIIG2tJqv6yLDULf2sPcdZA6WkylVWO/waYI0=;
 b=RbTF4ZWUWKV+AXJbdZmT9zjoISwhYj+XnnY0FjrvXokZTBG/eLmRjB6yvXJSIpbsOB
 iMBxvNhBle0f6twqeRRRDtqRxG68ZcuFM+CkmjREifvP7c/HRBpEFF0N8JFaT8kaEOXE
 RtbPin6syhpi+Z6Pm1nQRgQupATO2NLpqdeLebmbttwQiuMRxGf2fjIppoCmvC+R2ELk
 D8eYQ6oU/Yb+LLCDeWhDWVyOiAu/PWoWoDeArxyKBKiVAw76Jku6mqBuCD7BnLo+4bud
 nb0iIj+KZH8stLEG0nTmYj4jSm1Sdq/V2+cqmUr5EyipKWwEk7JZ8yzTzJ9L5SLfKB5i
 ZNhg==
X-Gm-Message-State: AOJu0YzZmWKHckHiajN3NRGSXYPNWMCWNlo547GmVvVKpAoWiU7pXdY4
 JY2+yZEZA1k5vv0HCofxGU2AVWIsDsthVRlHr1aQZPVVsQ0YV+M4YUMQ
X-Gm-Gg: ASbGnctKUulD8yGe8oApwOrNtGQ0IqmHyY9VLVXDVOjvsdR+5UgMnlptm6TAnS2AayP
 rN7rOriAWBJOpQam9BgjfTdvi/KY7zr3rqjxPEh2Ex18qInhvc3PJTF0fjp66DzitCdiPNRwzrG
 tN1VXtnbVHGJbcbeEzbR9uGQfXF9hL6D81fvcMn/4T9sshJH9g9KvGNGODdu/QbwvRsemVl1Jwg
 1mK/eyl0OEi24TsIe4FHZtVVGWoZMlzi9DGfIIEsz1Rx2LJCa/mAdJB5vU6tNuynV6muW+OrV8O
 VYk9crKiGl2Qvj6EmI4qUnpOqVlTKXgogIK6Fp7HhUFReYYbzyRrA7Ko5VG8e72QUqoC1nBLE1e
 /7rg=
X-Google-Smtp-Source: AGHT+IHeIgMBTH89ZXHIlv+gGdz0iSrfTw4pRCfSl5PrJRNpLjPWehxiguXNzbB+7pWhTdbd6xnu7g==
X-Received: by 2002:a17:903:185:b0:246:570:2d9b with SMTP id
 d9443c01a7336-2462efc9cbfmr94999895ad.60.1755988476840; 
 Sat, 23 Aug 2025 15:34:36 -0700 (PDT)
Received: from fedora ([2601:646:8081:3770::cccc])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-24668779feesm29951075ad.34.2025.08.23.15.34.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 23 Aug 2025 15:34:36 -0700 (PDT)
From: Collin Funk <collin.funk1@gmail.com>
To: Andrew Hamilton <adhamilt@gmail.com>
Cc: grub-devel@gnu.org,  daniel.kiper@oracle.com,  ghetman@gmail.com
Subject: Re: [PATCH 1/1] bootstrap: Ensure shallow GNULIB clone Works on
 Newer GIT
In-Reply-To: <CA+04=DaFCpYNHn0RGLOSHhUTXa2AfBqAhNSJ=TkvctcSRwrZPw@mail.gmail.com>
References: <20250823212221.61966-1-adhamilt@gmail.com>
 <20250823212221.61966-2-adhamilt@gmail.com> <87o6s5k90q.fsf@gmail.com>
 <CA+04=DaFCpYNHn0RGLOSHhUTXa2AfBqAhNSJ=TkvctcSRwrZPw@mail.gmail.com>
Date: Sat, 23 Aug 2025 15:34:35 -0700
Message-ID: <875xedk6pw.fsf@gmail.com>
User-Agent: Gnus/5.13 (Gnus v5.13)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::633;
 envelope-from=collin.funk1@gmail.com; helo=mail-pl1-x633.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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

QW5kcmV3IEhhbWlsdG9uIDxhZGhhbWlsdEBnbWFpbC5jb20+IHdyaXRlczoKCj4gVGhhbmsgeW91
IGZvciB0aGUgaW5wdXQsIEkgY29uc2lkZXJlZCB1cGRhdGluZyB0aGUgYm9vdHN0cmFwIHNjcmlw
dCBmcm9tCj4gR05VTElCIHRvIGxhdGVzdCBidXQgZGVjaWRlZCBpdCBtYXkgYmUgY29uc2lkZXJl
ZCBhIGhpZ2hlciByaXNrIGNoYW5nZSBmb3IKPiB0aGUgdXBjb21pbmcgMi4xNCByZWxlYXNlLiAg
TWF5YmUgSSBzaG91bGQgaW52ZXN0aWdhdGUgdGhpcyBmdXJ0aGVyLgo+Cj4gRG8geW91IGhhcHBl
biB0byBrbm93IGlmIHRoZXJlIGlzIGFueSBkZXBlbmRlbmN5IGJldHdlZW4gdGhlIG5ld2VyCj4g
Ym9vdHN0cmFwIHNjcmlwdCBhbmQgdGhlIGxhdGVzdCBHTlVMSUIgdmVyc2lvbj8gSWYgbm90LCBJ
IGNhbiBnaXZlIGl0IGEKPiBzaG90IHRvIHB1bGwgaW4gdGhlIGxhdGVzdCBib290c3RyYXAgc2Ny
aXB0IGlmIERhbmllbCB0aGlua3MgdGhhdCBpcyBzdGlsbAo+IHdpdGhpbiBzY29wZSBmb3IgMi4x
NC4KCkkgYW0gbm90IGFjdGl2ZSBpbiBHcnViIGRldmVsb3BtZW50LCBzbyBJIHdpbGwgZGVmZXIg
YW55dGhpbmcgcmVsYXRlZCB0bwp0aGUgcmVsZWFzZSBwcm9jZXNzL3NhZmUgY2hhbmdlcyB0byB0
aGVtLgoKQnV0IEkgYW0gYSBHbnVsaWIgY29tbWl0dGVyLCBzbyB0aGUgcXVlc3Rpb25zIHJlZ2Fy
ZGluZyBib290c3RyYXAgYXJlIGluCm15IHdoZWVsaG91c2UgKHNvbWV3aGF0IDpQKS4gVGhlIGJv
b3RzdHJhcCBzY3JpcHQgaW1wb3J0cyBmaWxlcyBiYXNlZCBvbgphIGdudWxpYiBzdWJtb2R1bGUg
KHNlZSBHTlUgR3JlcCwgQ29yZXV0aWxzLCBldGMuKSBvciwgaW4gR3J1YidzIGNhc2UsCkdOVUxJ
Ql9SRVZJU0lPTiBpbiBib290c3RyYXAuY29uZi4gSXQgZG9lc24ndCBkZXBlbmQgb24gYW55dGhp
bmcgZWxzZSBpbgpHbnVsaWIuIEl0IHNpbXBseSBjbG9uZXMgR251bGliLCBjaGVja3Mtb3V0IHRo
ZSBjb3JyZWN0IGNvbW1pdCwgdGhlbgpydW5zIGF1dG9yZWNvbmYsIGxpYnRvb2xpemUsIGF1dG9w
b2ludCwgb3Igd2hhdGV2ZXIgZWxzZSB0aGUgcGFja2FnZQp1c2VzLgoKR2VuZXJhbGx5IEdOVSBw
YWNrYWdlcyBkbyBub3QgZGlzdHJpYnV0ZSB0aGUgYm9vdHN0cmFwIHNjcmlwdCBpbgp0YXJiYWxs
cyBhcyB0aGV5IHNob3VsZCBjb250YWluIGFsbCBHbnVsaWIgc291cmNlIGZpbGVzIGFuZCB0aGUK
Z2VuZXJhdGVkIGNvbmZpZ3VyZSBzY3JpcHQuIFRoaXMgYWxsb3dzIHNvbWVvbmUgdG8gYnVpbGQg
dGhlIHBhY2thZ2UKd2l0aG91dCBoYXZpbmcgYXV0b2NvbmYsIGF1dG9tYWtlLCBldGMuIGluc3Rh
bGxlZC4KClRoYXQgaXMgdGhlIGxvbmcgd2F5IG9mIGV4cGxhaW5pbmcgdGhhdCB1cGRhdGluZyBi
b290c3RyYXAgc2hvdWxkIG5vdCBiZQpwcm9ibGVtYXRpYy4gOikKCkNvbGxpbgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
