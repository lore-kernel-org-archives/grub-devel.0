Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4BD2ED70DEB
	for <grub-devel@archiver.kernel.org>; Thu, 28 Nov 2024 18:42:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tGjSz-0003Ro-02; Thu, 28 Nov 2024 13:42:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1tGjSy-0003Rg-D7
 for grub-devel@gnu.org; Thu, 28 Nov 2024 13:42:16 -0500
Received: from mail-io1-xd33.google.com ([2607:f8b0:4864:20::d33])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1tGjSw-00072k-Sg
 for grub-devel@gnu.org; Thu, 28 Nov 2024 13:42:16 -0500
Received: by mail-io1-xd33.google.com with SMTP id
 ca18e2360f4ac-84198252db1so33772739f.0
 for <grub-devel@gnu.org>; Thu, 28 Nov 2024 10:42:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1732819331; x=1733424131; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=eoD1XgbM6modNZzpbDGYfWPBtuszhbd5jn+hsh8ArFk=;
 b=VhfGjB3+rul/p9iMBV0GNd778ATb/Y7Es27lEVeJbGTkc33hkxESMpXkdFDnlyqSIz
 EzsljMbxBVZQ5vEBeQDaZzCliP7o7Zz/uXx0tqL9wwY3nZRLl0okOV/XxyRzqK8mikdq
 8z5GRWB8VlbQZoir34V1q75/4GKSfi06iDmjXhv5JV9gwA7FHcRYM4sw8jV5hbQjtBCr
 akHXpCReyTmKZrotHH4fkMaROP+3wqK1odT+MhxveZjUcrpqQ/JhA2pSErl4LF3fGmBj
 gVTlpK0u6ZartFW/2vfzSNGuP9fdr4xYWE/Wqvk8shifWteTAF/Z042YAI5Ei8/nROue
 1z3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1732819331; x=1733424131;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=eoD1XgbM6modNZzpbDGYfWPBtuszhbd5jn+hsh8ArFk=;
 b=lqKzV0/XC8Mk3HmeJzxF412cbG2dfjCJRrpjTGBsejjKRwUoDXq6BifDSg65SUuJ2B
 Kvdhwr8JUQBPOAx5jNN8eqSEm+y4hU6/7lQG0DC91dwsVAU9cYoTTz6ZZM2/XIhfg5Xu
 6TtZ5R+OXQFOA7Tx0FtKPvLgRcgLPVOojI5Uu+WPWdECDEVPOSFixU89wdXubpFAbcEw
 SRMvD8n3dYFjzSc0aV82jNXUtnw4UkO8+Fyq2Rqz2DJ1MlujVJYwcxBN045rNPGJ338c
 Bs+WDwAJnI2MlHle/Mbx15JAVvd8KhgzIsEkZHU3ByctR4AMWNpkhcAY6WshO8fU9e0e
 Cs7Q==
X-Gm-Message-State: AOJu0YyaF9g1VZQoPrSztys+PanUjaXWNEPD3Jf6uCSwJeMHGjHx0cVC
 SO5XlZ9yEFdMr4on0uQcnbK3T4uSV9wsLPIYeY3iufxcYtJInmw3GoHxhacn
X-Gm-Gg: ASbGnctXfWcpnfXjWKFKX6x3ufvI9KX7wB/g1fEac+jcAQVh1UErgvqJcSDNZ4Rb7EE
 MBbzlgkqk/bpk/LatfkgjUpeFMfjZ2w9U0gkatAVitCjKUol3WfKJsHG69FkCN/6y/6t9k0qfAO
 reim7+CpXmo5qNXJgL84vFn+gxpQ4OJ50S22JTsNT98M/W1FDM23YbI6EZP/aXoQHQkDD6P5ojM
 6l5SPpZ0oAm4OnlWolQ4j1cU6WD0/nR22SWGeC60Dzfy5RDg6WN8FFXHpiOuQEUKKVPwbBAJbKc
 GD8jNCFMgGpjSYCJOUWjpHWNzZwrY64ltLYGeAe4/3BJYA==
X-Google-Smtp-Source: AGHT+IGMeVz2U8W7bPQ6wLyTKtVAPQhrSaAfFjePIK4oobXDRNPK3nAyk+nQRkNqAZOLp1j2U1O2Yg==
X-Received: by 2002:a5e:da09:0:b0:835:394a:d784 with SMTP id
 ca18e2360f4ac-844015d376dmr374313739f.7.1732819331497; 
 Thu, 28 Nov 2024 10:42:11 -0800 (PST)
Received: from localhost.localdomain
 (204-144-197-247.cgn.imoncommunications.net. [204.144.197.247])
 by smtp.gmail.com with ESMTPSA id
 8926c6da1cb9f-4e230dcc3fesm391469173.61.2024.11.28.10.42.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 28 Nov 2024 10:42:11 -0800 (PST)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com,
	Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH 0/3] Implement virtio-net Driver Support
Date: Thu, 28 Nov 2024 12:41:39 -0600
Message-Id: <20241128184142.270109-1-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::d33;
 envelope-from=adhamilt@gmail.com; helo=mail-io1-xd33.google.com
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

SW1wbGVtZW50IGEgdmlydGlvLW5ldCBkcml2ZXIgKHVzaW5nIGFuIGluLWJ1aWx0IHZpcnRpby1w
Y2kKZHJpdmVyKSB0byBhbGxvdyBHUlVCIHRvIGhhdmUgbmV0d29yayBzdXBwb3J0IGluIHZpcnR1
YWwgCmVudmlyb25tZW50cyBzdWNoIGFzIFFlbXUgd2l0aG91dCBhIGRlcGVuZGVuY3kgb24gdGhl
IEJJT1MsClVFRkksIGV0Yy4gVGhpcyBwcm92aWRlcyBhIHZpcnRpby1uZXQgZHJpdmVyIGltcGxl
bWVudGF0aW9uCnRhcmdldHRpbmcgdGhlIDEueCB2aXJ0aW8gc3BlY2lmaWNhdGlvbiAodXNpbmcg
anVzdCB0aGUgCm1pbmltYWwgcmVxdWlyZWQgZmVhdHVyZXMgb2YgdGhlIHNwZWNpZmljYXRpb24g
dG8gZ2V0IHRoaXMKd29ya2luZyBpbiBHUlVCKS4KCkFsc28gYWRkIGEgbmV0X2h0dHBfdHJhbnNm
ZXJfdGVzdCB0byBwcm92aWRlIGFuIGludGVncmF0aW9uCnRlc3Qgb2YgdGhlIG5ldyBkcml2ZXIg
cnVubmluZyB1bmRlciBRZW11IGFuZCBhbHNvIGV4ZXJjaXNlCnNvbWUgb2YgdGhlIG5ldHdvcmsg
c3RhY2sgY29kZSBhcyB3ZWxsLgoKUmlnaHQgbm93IHRoaXMgaW1wbGVtZW50YXRpb24gaGFzIGJl
ZW4gdGVzdGVkIG9uIGkzODYtcGMgYW5kCng4Nl82NC1lZmksIHNvIHRoZSBtb2R1bGUgaXMgb25s
eSBidWlsdCBmb3IgdGhvc2UgYXJjaGl0ZWN0dXJlcy4KV2l0aCBhZGRpdGlvbmFsIGFyY2hpdGVj
dHVyZSB0ZXN0aW5nLCB0aGlzIGNhbiBsaWtlbHkgYmUgZW5hYmxlZApvbiBvdGhlciBjb25maWd1
cmF0aW9ucyBhcyB3ZWxsLgoKRm9yIHRoZSB1c2VyIHBlcnNwZWN0aXZlLCB0aGlzIHBhdGNoIHdp
bGwgcHJvdmlkZSBHUlVCIG5ldHdvcmsKY2FwYWJpbGl0eSBpbiBhIHdpZGVyIHZhcmlldHkgb2Yg
dmlydHVhbGl6ZWQgY29uZmlndXJhdGlvbnMuIEl0CndpbGwgYWxzbyBpbXByb3ZlIHRlc3QgY292
ZXJhZ2Ugb2YgdGhlIG5ldHdvcmsgY29kZSBpbiBHUlVCLiBUaGlzCmRyaXZlciBzaG91bGQgcHJv
dmlkZSBhIGJhc2lzIGZvciBidWlsZGluZyB1cG9uIHRoaXMgaW5pdGlhbCBzbWFsbAp0ZXN0IGZv
ciB0aGUgbmV0d29yayBjb2RlIGluIHRoZSBmdXR1cmUuCgpBbmRyZXcgSGFtaWx0b24gKDMpOgog
IGRvY3M6IERvY3VtZW50IE1vZHVsZSB2aXJ0aW9uZXQKICBuZXQ6IEltcGxlbWVudCB2aXJ0aW8t
bmV0IERyaXZlciBmb3IgUWVtdSBpbiBHUlVCCiAgdGVzdHM6IEFkZCBuZXRfaHR0cF90cmFuc2Zl
cl90ZXN0CgogLmdpdGlnbm9yZSAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICB8ICAgIDIg
KwogTWFrZWZpbGUudXRpbC5kZWYgICAgICAgICAgICAgICAgICAgICAgICB8ICAgMTIgKwogZG9j
cy9ncnViLnRleGkgICAgICAgICAgICAgICAgICAgICAgICAgICB8ICAgMTYgKwogZ3J1Yi1jb3Jl
L01ha2VmaWxlLmNvcmUuZGVmICAgICAgICAgICAgICB8ICAgMTIgKwogZ3J1Yi1jb3JlL25ldC9k
cml2ZXJzL3ZpcnRpby92aXJ0aW9uZXQuYyB8IDEwMDAgKysrKysrKysrKysrKysrKysrKysrKwog
dGVzdHMvbmV0X2h0dHBfdHJhbnNmZXJfdGVzdC5pbiAgICAgICAgICB8ICAxMDcgKysrCiB0ZXN0
cy91dGlsL2dydWItc2hlbGwuaW4gICAgICAgICAgICAgICAgIHwgICAgMyArCiB0ZXN0cy91dGls
L3FlbXUtbGlua3VwLmluICAgICAgICAgICAgICAgIHwgICAyMSArCiA4IGZpbGVzIGNoYW5nZWQs
IDExNzMgaW5zZXJ0aW9ucygrKQogY3JlYXRlIG1vZGUgMTAwNjQ0IGdydWItY29yZS9uZXQvZHJp
dmVycy92aXJ0aW8vdmlydGlvbmV0LmMKIGNyZWF0ZSBtb2RlIDEwMDc1NSB0ZXN0cy9uZXRfaHR0
cF90cmFuc2Zlcl90ZXN0LmluCiBjcmVhdGUgbW9kZSAxMDA3NTUgdGVzdHMvdXRpbC9xZW11LWxp
bmt1cC5pbgoKLS0gCjIuMzkuNQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
