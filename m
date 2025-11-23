Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B7AC3CFD2F6
	for <grub-devel@archiver.kernel.org>; Sun, 23 Nov 2025 21:46:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vNHuL-0006NI-6q; Sun, 23 Nov 2025 16:46:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dev@ingobressler.net>)
 id 1vNHcI-0000x7-Hi
 for grub-devel@gnu.org; Sun, 23 Nov 2025 16:27:30 -0500
Received: from mout-p-102.mailbox.org ([80.241.56.152])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <dev@ingobressler.net>)
 id 1vNHcG-0005H9-AP
 for grub-devel@gnu.org; Sun, 23 Nov 2025 16:27:30 -0500
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4dF2955nzxz9tpP
 for <grub-devel@gnu.org>; Sun, 23 Nov 2025 22:27:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ingobressler.net;
 s=MBO0001; t=1763933241;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=wbv0/H0ua6yqhKD1HSx1HoFdxFUlR1xFfY5/QpNNZj8=;
 b=svmfZA3y7C+bWGJ7n8ocfO3em0Fp0ERTGiXccH6Bjnx9+ShY1BQBDXz0FO+pQCnsGI/jwM
 WLotGcRBkqXNdRvciVgOYm96sGNgP5byjur/i66VL9aGLOdqh94Fgic9lQLDMLzlKsBT9i
 DfjG2gKdWr92VjucXQNF7ZlD4oFvvzSJt3fRu2GkEgwStpfI0cNa+NDbLCFPx9S68YCW0F
 UL2Cp0h1wvmd81/tqyIGIi/QDCJxtI4fE0/0HCs7JY04bXglW9lFlgbK0fIYO2oh8JkxTj
 AENEblq58a80y/B/6uxHCDof4YzR8P/1mEyZCOMnHQysPX/2Rl/GwFz7hX7/Rw==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of dev@ingobressler.net designates
 2001:67c:2050:b231:465::2 as permitted sender)
 smtp.mailfrom=dev@ingobressler.net
Message-ID: <d72bf438-2da6-4891-9204-f2dc0c649b73@ingobressler.net>
Date: Sun, 23 Nov 2025 22:27:20 +0100
MIME-Version: 1.0
Subject: bug #65889: cryptomount with keyfile fails because of shim lock
 verifier
From: =?UTF-8?Q?Ingo_Bre=C3=9Fler?= <dev@ingobressler.net>
Content-Language: de-DE
To: grub-devel@gnu.org
X-Rspamd-Queue-Id: 4dF2955nzxz9tpP
Received-SPF: pass client-ip=80.241.56.152; envelope-from=dev@ingobressler.net;
 helo=mout-p-102.mailbox.org
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sun, 23 Nov 2025 16:46:03 -0500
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

SGkgZ3J1YiBkZXZlbG9wZXJzLAoKSSBmb3VuZCB0aGlzIGJ1ZyBkZXNjcmlwdGlvbiAoaHR0cHM6
Ly9zYXZhbm5haC5nbnUub3JnL2J1Z3MvP2Z1bmM9ZGV0YWlsaXRlbSZpdGVtX2lkPTY1ODg5KSB3
aGljaCBJIGNhbiBjb25maXJtICh3aXRoIDIuMTRyYzEpLiBJIGFtIGFsc28gaW50ZXJlc3RlZCBp
biB0aGUgc3VnZ2VzdGVkIG1vZGlmaWNhdGlvbiBhbmQgSSBhbSB3b25kZXJpbmcgaWYgdGhlcmUg
YXJlIGFueSBzZWN1cml0eSBpbXBsaWNhdGlvbnMgd2hpY2ggc3RhbmQgYWdhaW5zdCBtYWtpbmcg
dGhpcyBjaGFuZ2U/CgpTaW5jZSwgdGhlcmUgaXMgYWxzbyBHUlVCX0ZJTEVfVFlQRV9aRlNfRU5D
UllQVElPTl9LRVkgYWxsb3dlZCBpbiB0aGUgc2FtZSBmaWxlLCBJIGd1ZXNzIHRoZSBvdGhlciBl
bmNyeXB0aW9uIGtleSBmaWxlIHR5cGVzIHNob3VsZCBiZSBvayB0byBhZGQgYXMgd2VsbD8gVGhl
IHN1Z2dlc3RlZCBwYXRjaCB3b3VsZCBiZToKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9l
Zmkvc2IuYyBiL2dydWItY29yZS9rZXJuL2VmaS9zYi5jCmluZGV4IDQ0MDllMDNjNS4uYjJiZjM4
YTU0IDEwMDY0NAotLS0gYS9ncnViLWNvcmUva2Vybi9lZmkvc2IuYworKysgYi9ncnViLWNvcmUv
a2Vybi9lZmkvc2IuYwpAQCAtMTUyLDYgKzE1Miw4IEBAIHNoaW1fbG9ja192ZXJpZmllcl9pbml0
IChncnViX2ZpbGVfdCBpbyBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSksCiAgICAgIGNhc2UgR1JV
Ql9GSUxFX1RZUEVfVEVTVExPQUQ6CiAgICAgIGNhc2UgR1JVQl9GSUxFX1RZUEVfR0VUX1NJWkU6
CiAgICAgIGNhc2UgR1JVQl9GSUxFX1RZUEVfWkZTX0VOQ1JZUFRJT05fS0VZOgorICAgIGNhc2Ug
R1JVQl9GSUxFX1RZUEVfQ1JZUFRPRElTS19FTkNSWVBUSU9OX0tFWToKKyAgICBjYXNlIEdSVUJf
RklMRV9UWVBFX0NSWVBUT0RJU0tfREVUQUNIRURfSEVBREVSOgogICAgICBjYXNlIEdSVUJfRklM
RV9UWVBFX0NBVDoKICAgICAgY2FzZSBHUlVCX0ZJTEVfVFlQRV9IRVhDQVQ6CiAgICAgIGNhc2Ug
R1JVQl9GSUxFX1RZUEVfQ01QOgoKUGxlYXNlIGxldCB1cyBrbm93LCB3aGF0IGNvbnNpZGVyYXRp
b25zIHdvdWxkIGRpc2NvdXJhZ2UgdGhlIGFjY2VwdGluZyB0aGUgcGF0Y2guCgpUaGFuayB5b3Ug
dmVyeSBtdWNoIGFuZCBiZXN0IHJlZ2FyZHMhCkluZ28KCgo+IEhpLiBJIGhhdmUgcG9zdGVkIGEg
YnVnIGhlcmUgYW5kIGRlc2NyaWJlZCBpdCAuCj4gCj4gCj4gSSByZXZpZXdlZCBzb3VyY2UgY29k
ZSBhbmQgZmluZCBvdXQgdGhlIGNhdXNlOgo+IAo+IHR5cGUgIkdSVUJfRklMRV9UWVBFX0NSWVBU
T0RJU0tfRU5DUllQVElPTl9LRVkiIHdoaWNoIGlzIGRlZmluZWQgaW4gZmlsZSAiZ3J1Yi1jb3Jl
L2Rpc2svY3J5cHRvZGlzay5jIiBpcyBub3QgaW5jbHVkZWQgaW4gImdydWItY29yZS9rZXJuL2Vm
aS9zYi5jIiBpbiAic2hpbV9sb2NrX3ZlcmlmaWVyX2luaXQiIC4gYmVjYXVzZSBvZiB0aGF0IGdy
dWIgd2lsbCBkZW55IGxvYWRpbmcga2V5ZmlsZSBhbmQgc2F5cyAiZXJyb3I6IHByb2hpYml0ZWQg
Ynkgc2VjdXJlIGJvb3QgcG9saWN5IiAuIFNvIGluIG9yZGVyIHRvIGZpeCB0aGF0LCB3ZSBzaG91
bGQgc2ltcGx5IGFkZCB0d28gbGluZXMgb2YgYmVsb3cgaW4gc3dpdGNoIGNhc2Ugc3RhdGVtZW50
IG9mIHRoZSBpbWFnZSBhdHRhY2htZW50Ogo+IAo+IAo+IDEgIGNhc2UgR1JVQl9GSUxFX1RZUEVf
Q1JZUFRPRElTS19FTkNSWVBUSU9OX0tFWToKPiAyICBjYXNlIEdSVUJfRklMRV9UWVBFX0NSWVBU
T0RJU0tfREVUQUNIRURfSEVBREVSOgo+IAo+IAo+IEkndmUgZG9uZSBhbmQgYnVpbHQgaXQgd2l0
aCB0aGlzIG1vZGlmaWNhdGlvbiBhbmQgaXQgd2FzIE9LLgo+IAo+IAo+IFRoYW5rcy4KCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
