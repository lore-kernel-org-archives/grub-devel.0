Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 15420C27C6E
	for <grub-devel@archiver.kernel.org>; Fri, 14 Jun 2024 18:12:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sIBP2-00031B-IL; Fri, 14 Jun 2024 14:11:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sIBP0-0002yv-Fj
 for grub-devel@gnu.org; Fri, 14 Jun 2024 14:11:54 -0400
Received: from mout.gmx.net ([212.227.17.22])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sIBOw-0005Jj-78
 for grub-devel@gnu.org; Fri, 14 Jun 2024 14:11:54 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
 s=s31663417; t=1718388706; x=1718993506; i=scdbackup@gmx.net;
 bh=z5gsc2Dibj9PHeNn6DMvCS+GxSv/DqfOTD9w9hbA6tE=;
 h=X-UI-Sender-Class:Date:From:To:Subject:Content-Type:
 Content-Transfer-Encoding:References:In-Reply-To:Message-Id:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=HublzCZD+OyDht1ICxb0BWS5DXPFYxdtYa5joeBFfIdjTTxLVxySXd+jAFBAVboA
 e70ipbIBcD1XhRV9JbwRbO5gcz90v7Nwvid1VzdLPC28WnZgQ+dTRcMZp5GKP61Bt
 qdnw/MO+mDHOCaWlXHoF/5Za7vp/8baRiUtbNfQKW8VPfnD86zU64it+YezDtSups
 P8mmxFzG3hMfCQBIvmIK318UMIgOyAA7Kl3UJH7hi7A19oRibpt2BPcfaypAZND5y
 LShCTBkgjRFj4JaJol0T5l4MQ1KVvt13ZHxfKY4gchEAm5FZ3zzkc08vwM6DgzxNb
 1kjmwxiMr4MTCjx5yA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from scdbackup.webframe.org ([84.179.232.55]) by mail.gmx.net
 (mrgmx104 [212.227.17.168]) with ESMTPSA (Nemesis) id
 1Ma20q-1rvCSs2x2S-00Z7KX for <grub-devel@gnu.org>; Fri, 14 Jun 2024 20:11:46
 +0200
Date: Fri, 14 Jun 2024 20:12:21 +0200
To: grub-devel@gnu.org
Subject: [Solved] Re: How to test the git clone without "make install" ?
References: <CAEaD8JMSMS=HLfrHnhrZxvUqfpVsab_TKmZ0h_c8GHXEzN8N_Q@mail.gmail.com>
In-Reply-To: <CAEaD8JMSMS=HLfrHnhrZxvUqfpVsab_TKmZ0h_c8GHXEzN8N_Q@mail.gmail.com>
Message-Id: <8406315204409234154@scdbackup.webframe.org>
X-Provags-ID: V03:K1:1JLF2frpzGRowieJKPE/yByeg+tayBvWAesBAGvxl5jIVATqrNt
 1xO/h9vEOuOdG6zRjQr0RBNXVRlUl2JZz9w6EuG8zPeCcnclFuX7+Yo3YAhRoDKjs+Z+OvT
 +l5VSgNhJVs39cimLMJlrvIN+rNap8G8g3gqlmhfP8QjIFsnTOkGoX346F41PjmYXloKp8J
 Shu5HklEjO23iug/Zc9lg==
UI-OutboundReport: notjunk:1;M01:P0:o0byngKBZO0=;4HTfwJkjJBwGpjMv29QaCjngQwF
 BuKMjMJKHZFty7OoTUWh7/T4rHRJEa3cFh75kJX+fO5KLJiWM/+8vOOuFfOBneaYnoup0RyNO
 1Iifc8BaeW/iqEoG6PWQDzPuen4pM1NUwJ4SYTAcw9HFgYviBbNLg919ejj7MDC3IIjctMF9r
 t9esvqO9XCffkRiwTKKNsEqIIfbxkUMOt6UptRV13fGfxQjlKtxeK5hqWJkuMyS7p4KHiJLwK
 PsPnMmOsOOXcDftPhC+bGt1RmwE63DVg49WdEVRDV4bCsJSbLBjsEubPvH6a653j1mLd5mkqy
 aMUkhPszI9jlXVLyu3FCWoCgeBMPfRe83xhKdTRvYPbLPgKL+fgppu4JvPmTSYFni5Ly3cRQS
 MvCkO4zjk2pcr4uSJc9k0+bs4fsMve8bMFAyGHEyuvrLCaCzWEzgCKNvQcgsbGOoZ/cETMjl5
 /gF9GtA09rkdkuwJGbaBfHNf+r0+paJHwIt5DJ7HNNJHL7JT5f49lsP+JOGAFiNsyWdf7jKA7
 1VOHoSflSCrNbDqqc82yvgnRNLlpX8oeHpU5ZO6YUL59teFrBfYM87UX1khLH45zgHYh0Cuka
 y4sWX+SC2lCr1CDMvTTY6HVr4m8n8GRp+RRkH9OB08Rg1hJt4f9zES+zuigG3keDhIMPsHNJC
 hus1MGEq083aPQesPmxJ1Tft7MS9Gji2ttgLX3Yu6hoiWlo5o3tktDcDEQxVuorzWi+cKDVR1
 /NrG+46LcKwSghbJnSTOxA5xmbK8smX5LlG3tsD+N/VXh0q0ZrjY+z6iNuWuNgzUQgzzV2HDF
 4gEpLPGgg7jYEVnELFgqrH2KaIYwFvAiEU3ErBp4+Kj92phn2Zpt9lsdlaqT+XRZgsItYek++
 ATx/teuJJlpypUkz7JZhOnDTgkASNzFNXHFI=
Received-SPF: pass client-ip=212.227.17.22; envelope-from=scdbackup@gmx.net;
 helo=mout.gmx.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
From: Thomas Schmitt via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Thomas Schmitt <scdbackup@gmx.net>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGksCgppIHdyb3RlOgo+ID4gU28gaSB3aWxsIHN0YXJ0IGEgbmV3IHRocmVhZCB3aXRoIHRoZSBx
dWVzdGlvbjoKPiA+IEhvdyBkbyBpIGNvbnZpbmNlIHRoZSBnaXQgY2xvbmUgdG8gcHJvZHVjZSBw
cm9ncmFtcyBhbmQgSVNPIGZvciA2NCBiaXQKPiA+IEVGSS4KClZsYWRpbWlyICdwaGNvZGVyJyBT
ZXJiaW5lbmtvIHdyb3RlOgo+IC4vY29uZmlndXJlIC0td2l0aC1wbGF0Zm9ybT1lZmkgLS10YXJn
ZXQ9eDg2XzY0CgpGYXN0IGFuZCBjb25jaXNlIGFzIGV2ZXIuIDopKQpUaGFua3MsIFZsYWRpbWly
LgoKCkl0IHdvcmtzIGlmIGkgZG8gYmVmb3JlaGFuZAogIG1ha2UgY2xlYW4KCldpdGhvdXQgIm1h
a2UgY2xlYW4iIGkgZ2V0IGZyb20gdGhlIHN1YnNlcXVlbnQgIm1ha2UiOgoKICBzeW1saXN0Lmg6
MzA6MTA6IGZhdGFsIGVycm9yOiAuLi9pbmNsdWRlL2dydWIvbWFjaGluZS9weGUuaDogTm8gc3Vj
aCBmaWxlIG9yIGRpcmVjdG9yeQogICAgIDMwIHwgI2luY2x1ZGUgPC4uL2luY2x1ZGUvZ3J1Yi9t
YWNoaW5lL3B4ZS5oPgoKVHJ5aW5nIHRvIHJldm9rZSB0aGUgY2hhbmdlIGJ5CiAgLi9jb25maWd1
cmUgJiYgbWFrZQp5aWVsZHM6CgogIHN5bWxpc3QuYzogSW4gZnVuY3Rpb24g4oCYZ3J1Yl9yZWdp
c3Rlcl9leHBvcnRlZF9zeW1ib2xz4oCZOgogIHN5bWxpc3QuYzo2NjozMTogZXJyb3I6IOKAmGdy
dWJfYWNwaV9maW5kX2ZhZHTigJkgdW5kZWNsYXJlZCAoZmlyc3QgdXNlIGluIHRoaXMgZnVuY3Rp
b24pCiAgICAgNjYgfCAgICAgICB7ImdydWJfYWNwaV9maW5kX2ZhZHQiLCBncnViX2FjcGlfZmlu
ZF9mYWR0LCAxfSwKCi0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tCgpXZWxsLCBub3cgdGhhdCBpIGtub3cgdGhlIG1h
Z2ljIHdvcmRzLCBpIGZpbmQgdGhlbSBpbiB0aGUgbWFudWFsIHVuZGVyCiI4IFBvcnRpbmciLgpQ
b3NzaWJseSBpdCB3b3VsZCBiZSB3b3J0aHdoaWxlIHRvIHB1dCBzb21lIG9mIHRoaXMgaW50byBh
IG5ldyBjaGFwdGVyCiAgIjEuMSBCdWlsZGluZyBmcm9tIHRoZSBnaXQgY2xvbmUiCnRvZ2V0aGVy
IHdpdGggYSB3YXJuaW5nIGFib3V0IHJlLWNvbmZpZ3VyaW5nIHdpdGhvdXQgY2xlYW4tbWFraW5n
LgoKCkhhdmUgYSBuaWNlIGRheSA6KQoKVGhvbWFzCgoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
