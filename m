Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BA957C2BBCA
	for <grub-devel@archiver.kernel.org>; Fri, 28 Jun 2024 08:21:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sN6qO-0005bh-5O; Fri, 28 Jun 2024 04:20:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sN6qC-0005Bo-Ni
 for grub-devel@gnu.org; Fri, 28 Jun 2024 04:20:24 -0400
Received: from mail-lj1-x22a.google.com ([2a00:1450:4864:20::22a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sN6qA-0000Y2-Hy
 for grub-devel@gnu.org; Fri, 28 Jun 2024 04:20:20 -0400
Received: by mail-lj1-x22a.google.com with SMTP id
 38308e7fff4ca-2eaafda3b5cso2705681fa.3
 for <grub-devel@gnu.org>; Fri, 28 Jun 2024 01:20:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1719562816; x=1720167616; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=dkql/hhGHgtckHBkBKuaLPxZCk3Lcz7RsJpnnglpKs4=;
 b=Z3ampOJOrAKx7QTkEaVqyRaFFS9kHI6wCjqHSGH3gU57hCw9fRxVom3m7aOQqqoMrL
 0efqcoETdbYBATN2vldrEszWCyd179Wzv1U9W1eDhI5BEQNO7mfd38qX/ZaBr1Y3zwuV
 SR9C3BLFSl6bGmc8KbFkeXuRUUq8ito7Cw8UuIgzLLF6443Ik0Pimbnha3SAjKMJtwpw
 3StM3mt97kRsyNyz8LKG6bgG4aQsU+sC5sgTfy8GhWY9FYrf8fyxZWS1MT7cZh5vv1D2
 jVlSQdot35km+CoqbvtTtSHKEggBfipVPQ9fKSX8vXpQUcrDlPg3Jvi69YEgAZI0V35+
 0tzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1719562816; x=1720167616;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=dkql/hhGHgtckHBkBKuaLPxZCk3Lcz7RsJpnnglpKs4=;
 b=lBYL88IAyTkNUZCVgZDNFUZI0YTdxr/tdgILN6jJmiDAqfLOeMCimhjIlaxzIighov
 g0c9GvRtveGFv7MJVom78EXUsvD6KbzSKv2NU4B2pinvDfaROe9xJXcObHbrO/s9mOZz
 a/insgrzOJs2K68g9ol1+f+N+5/dJtDd1EkcadgOYrvQ/egb8PgcQ+u1uLQpkfkwoGm0
 m5TSsnZkO7HQViK0v5N/hg00mpm5iI5sXjvWZHly6KHquT8xZfGDjoFIjiReczea1fJn
 880fd61dxCH1V5OGCHeBj6zBPdoZedK6iE5tUnRTu+AlVlZT38BMYWNshIBjEv9t7HEX
 l5MQ==
X-Gm-Message-State: AOJu0YyMv75mG3vRZqbIv9dLHpPzW9xgr1S7u4X9p4WyN0HT1ipeJ5t6
 HPDjzGUXZcgYEPiL1xCKakouUYABLwk7TJjxzWNAKQgVb1Q1D3H2C+5m5zScz8NZrW/E7kRifiw
 V
X-Google-Smtp-Source: AGHT+IGytuZRd+NpvujrSXdbHUpEnFjmXHydCKA5Ug8oLHF+jOhbeBD4ntFFxtW2yMWi6Q0QIC1vyg==
X-Received: by 2002:a2e:bc86:0:b0:2ee:4c2e:3d35 with SMTP id
 38308e7fff4ca-2ee4c2e3e7amr28123821fa.23.1719562816185; 
 Fri, 28 Jun 2024 01:20:16 -0700 (PDT)
Received: from localhost (111-240-133-1.dynamic-ip.hinet.net. [111.240.133.1])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-708045a9f52sm1021826b3a.177.2024.06.28.01.20.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 28 Jun 2024 01:20:15 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v18 23/25] diskfilter: look up cryptodisk devices first
Date: Fri, 28 Jun 2024 16:19:06 +0800
Message-Id: <20240628081908.32502-24-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240628081908.32502-1-glin@suse.com>
References: <20240628081908.32502-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::22a;
 envelope-from=glin@suse.com; helo=mail-lj1-x22a.google.com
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>, Fabian Vogt <fvogt@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

V2hlbiB1c2luZyBkaXNrIGF1dG8tdW5sb2NraW5nIHdpdGggVFBNIDIuMCwgdGhlIHR5cGljYWwg
Z3J1Yi5jZmcgbWF5Cmxvb2sgbGlrZSB0aGlzOgoKICB0cG0yX2tleV9wcm90ZWN0b3JfaW5pdCAt
LXRwbTJrZXk9KGhkMCxncHQxKS9ib290L2dydWIyL3NlYWxlZC50cG0KICBjcnlwdG9tb3VudCAt
dSA8UEFSVC1VVUlEPiAtUCB0cG0yCiAgc2VhcmNoIC0tZnMtdXVpZCAtLXNldD1yb290IDxGUy1V
VUlEPgoKU2luY2UgdGhlIGRpc2sgc2VhcmNoIG9yZGVyIGlzIGJhc2VkIG9uIHRoZSBvcmRlciBv
ZiBtb2R1bGUgbG9hZGluZywgdGhlCmF0dGFja2VyIGNvdWxkIGluc2VydCBhIG1hbGljaW91cyBk
aXNrIHdpdGggdGhlIHNhbWUgRlMtVVVJRCByb290IHRvCnRyaWNrIGdydWIyIHRvIGJvb3QgaW50
byB0aGUgbWFsaWNpb3VzIHJvb3QgYW5kIGZ1cnRoZXIgZHVtcCBtZW1vcnkgdG8Kc3RlYWwgdGhl
IHVuc2VhbGVkIGtleS4KCkRvIGRlZmVuZCBhZ2FpbnN0IHN1Y2ggYW4gYXR0YWNrLCB3ZSBjYW4g
c3BlY2lmeSB0aGUgaGludCBwcm92aWRlZCBieQonZ3J1Yi1wcm9iZScgdG8gc2VhcmNoIHRoZSBl
bmNyeXB0ZWQgcGFydGl0aW9uIGZpcnN0OgoKc2VhcmNoIC0tZnMtdXVpZCAtLXNldD1yb290IC0t
aGludD0nY3J5cHRvdXVpZC88UEFSVC1VVUlEPicgPEZTLVVVSUQ+CgpIb3dldmVyLCBmb3IgTFZN
IG9uIGFuIGVuY3J5cHRlZCBwYXJ0aXRpb24sIHRoZSBzZWFyY2ggaGludCBwcm92aWRlZCBieQon
Z3J1Yi1wcm9iZScgaXM6CgogIC0taGludD0nbHZtaWQvPFZHLVVVSUQ+LzxMVi1VVUlEPicKCkl0
IGRvZXNuJ3QgZ3VhcmFudGVlIHRvIGxvb2sgdXAgdGhlIGxvZ2ljYWwgdm9sdW1lIGZyb20gdGhl
IGVuY3J5cHRlZApwYXJ0aXRpb24sIHNvIHRoZSBhdHRhY2tlciBtYXkgaGF2ZSB0aGUgY2hhbmNl
IHRvIGZvb2wgZ3J1YjIgdG8gYm9vdAppbnRvIHRoZSBtYWxpY2lvdXMgZGlzay4KClRvIG1pbmlt
aXplIHRoZSBhdHRhY2sgc3VyZmFjZSwgdGhpcyBjb21taXQgdHdlYWtzIHRoZSBkaXNrIGRldmlj
ZSBzZWFyY2gKaW4gZGlza2ZpbHRlciB0byBsb29rIHVwIGNyeXB0b2Rpc2sgZGV2aWNlcyBmaXJz
dCBhbmQgdGhlbiBvdGhlcnMsIHNvCnRoYXQgdGhlIGF1dG8tdW5sb2NrZWQgZGlzayB3aWxsIGJl
IGZvdW5kIGZpcnN0LCBub3QgdGhlIGF0dGFja2VyJ3MgZGlzay4KCkNjOiBGYWJpYW4gVm9ndCA8
ZnZvZ3RAc3VzZS5jb20+ClNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgpS
ZXZpZXdlZC1ieTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgotLS0KIGdy
dWItY29yZS9kaXNrL2Rpc2tmaWx0ZXIuYyB8IDM1ICsrKysrKysrKysrKysrKysrKysrKysrKysr
LS0tLS0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgMjYgaW5zZXJ0aW9ucygrKSwgOSBkZWxldGlvbnMo
LSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvZGlzay9kaXNrZmlsdGVyLmMgYi9ncnViLWNvcmUv
ZGlzay9kaXNrZmlsdGVyLmMKaW5kZXggMjFlMjM5NTExLi5kZjE5OTIzMDUgMTAwNjQ0Ci0tLSBh
L2dydWItY29yZS9kaXNrL2Rpc2tmaWx0ZXIuYworKysgYi9ncnViLWNvcmUvZGlzay9kaXNrZmls
dGVyLmMKQEAgLTIyNiwxNSArMjI2LDMyIEBAIHNjYW5fZGV2aWNlcyAoY29uc3QgY2hhciAqYXJu
YW1lKQogICBpbnQgbmVlZF9yZXNjYW47CiAKICAgZm9yIChwdWxsID0gMDsgcHVsbCA8IEdSVUJf
RElTS19QVUxMX01BWDsgcHVsbCsrKQotICAgIGZvciAocCA9IGdydWJfZGlza19kZXZfbGlzdDsg
cDsgcCA9IHAtPm5leHQpCi0gICAgICBpZiAocC0+aWQgIT0gR1JVQl9ESVNLX0RFVklDRV9ESVNL
RklMVEVSX0lECi0JICAmJiBwLT5kaXNrX2l0ZXJhdGUpCi0JewotCSAgaWYgKChwLT5kaXNrX2l0
ZXJhdGUpIChzY2FuX2Rpc2tfaG9vaywgTlVMTCwgcHVsbCkpCi0JICAgIHJldHVybjsKLQkgIGlm
IChhcm5hbWUgJiYgaXNfbHZfcmVhZGFibGUgKGZpbmRfbHYgKGFybmFtZSksIDEpKQotCSAgICBy
ZXR1cm47Ci0JfQorICAgIHsKKyAgICAgIC8qIGxvb2sgdXAgdGhlIGNyeXRvZGlzayBkZXZpY2Vz
IGZpcnN0ICovCisgICAgICBmb3IgKHAgPSBncnViX2Rpc2tfZGV2X2xpc3Q7IHA7IHAgPSBwLT5u
ZXh0KQorCWlmIChwLT5pZCA9PSBHUlVCX0RJU0tfREVWSUNFX0NSWVBUT0RJU0tfSUQKKwkgICAg
JiYgcC0+ZGlza19pdGVyYXRlKQorCSAgeworCSAgICBpZiAoKHAtPmRpc2tfaXRlcmF0ZSkgKHNj
YW5fZGlza19ob29rLCBOVUxMLCBwdWxsKSkKKwkgICAgICByZXR1cm47CisJICAgIGlmIChhcm5h
bWUgJiYgaXNfbHZfcmVhZGFibGUgKGZpbmRfbHYgKGFybmFtZSksIDEpKQorCSAgICAgIHJldHVy
bjsKKwkgICAgYnJlYWs7CisJICB9CisKKyAgICAgIC8qIGNoZWNrIHRoZSBkZXZpY2VzIG90aGVy
IHRoYW4gY3J5dG9kaXNrICovCisgICAgICBmb3IgKHAgPSBncnViX2Rpc2tfZGV2X2xpc3Q7IHA7
IHAgPSBwLT5uZXh0KQorCWlmIChwLT5pZCA9PSBHUlVCX0RJU0tfREVWSUNFX0NSWVBUT0RJU0tf
SUQpCisJICBjb250aW51ZTsKKwllbHNlIGlmIChwLT5pZCAhPSBHUlVCX0RJU0tfREVWSUNFX0RJ
U0tGSUxURVJfSUQKKwkgICAgJiYgcC0+ZGlza19pdGVyYXRlKQorCSAgeworCSAgICBpZiAoKHAt
PmRpc2tfaXRlcmF0ZSkgKHNjYW5fZGlza19ob29rLCBOVUxMLCBwdWxsKSkKKwkgICAgICByZXR1
cm47CisJICAgIGlmIChhcm5hbWUgJiYgaXNfbHZfcmVhZGFibGUgKGZpbmRfbHYgKGFybmFtZSks
IDEpKQorCSAgICAgIHJldHVybjsKKwkgIH0KKyAgICB9CiAKICAgc2Nhbl9kZXB0aCA9IDA7CiAg
IG5lZWRfcmVzY2FuID0gMTsKLS0gCjIuMzUuMwoKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
