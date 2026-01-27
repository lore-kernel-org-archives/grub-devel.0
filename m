Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A162AD2FED9
	for <grub-devel@archiver.kernel.org>; Tue, 27 Jan 2026 19:28:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vkojd-0004pe-7N; Tue, 27 Jan 2026 14:28:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <castilma@uni-bremen.de>)
 id 1vkmsE-00030c-EO
 for grub-devel@gnu.org; Tue, 27 Jan 2026 12:29:06 -0500
Received: from smtp.zfn.uni-bremen.de ([2001:638:708:32::21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <castilma@uni-bremen.de>)
 id 1vkmsC-0000Br-T6
 for grub-devel@gnu.org; Tue, 27 Jan 2026 12:29:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=uni-bremen.de; s=2019;
 t=1769534941; bh=HUnttuk7SB/Jb6w0XrqZ8LenrvgeJCwrYQOlpzJXeO0=;
 h=Date:To:From:Subject;
 b=GkeIlv3+4KtTceKz8QrOlrP656wqdMmffdMANgwWmUfdhMoUldjes/qZJZTDM8DIF
 1JoYT7cbPp+k2fVW9lf0znA/PrfM9wcL0dCyP9vhZwmE7H0jnWO6oHD/euwZPyxevX
 9mB2fHbejp4FFvd5s/1cAjzOHMxoa56YQ/Puqczo3IvQ7RhPeEa3wPYMueuqklw0uG
 4e2SBxpINKEAgRSs/xa5ZQe5lLfxVSDcJi33OVkoOMO10ffuD7sI9SmHk2v7vgHi3u
 bMGErPzlteUzJtMj5kW+tl2P0rteYowILl2ff3EDJANM2kYuhiBmkl5msPR08dIYSG
 /luv9TRCvPzeA==
Received: from [IPV6:2a11:fb80:1072:e00:3b7:c7c:4ba0:780b] (unknown
 [IPv6:2a11:fb80:1072:e00:3b7:c7c:4ba0:780b])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp.zfn.uni-bremen.de (Postfix) with ESMTPSA id 4f0sp54TqNzDCbQ
 for <grub-devel@gnu.org>; Tue, 27 Jan 2026 18:29:01 +0100 (CET)
Message-ID: <04c547a4-6fe3-4f80-a349-cb8154464746@uni-bremen.de>
Date: Tue, 27 Jan 2026 18:29:01 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: de-DE
To: grub-devel@gnu.org
From: Martin Castillo <castilma@uni-bremen.de>
Subject: [PATCH 1/1] grub.texi: remove old notice about unsupported Argon2
X-FromAuthMilter: ok
Received-SPF: pass client-ip=2001:638:708:32::21;
 envelope-from=castilma@uni-bremen.de; helo=smtp.zfn.uni-bremen.de
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 27 Jan 2026 14:28:13 -0500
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

Q29tbWl0IDYwNTJmYzJjZjY4NGRmZmE1MDdhOWQ4MWY5ZjhiNGNiZTE3MGU2YjYgYWRkZWQgc3Vw
cG9ydCBmb3IKQXJnb24yaSBhbmQgQXJnb24yaWQsIHdoaWNoIGlzIGluY2x1ZGVkIGluIFZlcnNp
b24gMi4xNC4KLS0tCiAgZG9jcy9ncnViLnRleGkgfCAzICstLQogIDEgZmlsZSBjaGFuZ2VkLCAx
IGluc2VydGlvbigrKSwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9kb2NzL2dydWIudGV4
aSBiL2RvY3MvZ3J1Yi50ZXhpCmluZGV4IGM5NDhlMWVlNy4uYzI2OWUwNTA4IDEwMDY0NAotLS0g
YS9kb2NzL2dydWIudGV4aQorKysgYi9kb2NzL2dydWIudGV4aQpAQCAtNzIzNiw4ICs3MjM2LDcg
QEAgYWNoaWV2ZSB0aGUgZGVzaXJlZCByZXN1bHQuCgogIEdSVUIgc3VwcG9ydHMgZGV2aWNlcyBl
bmNyeXB0ZWQgdXNpbmcgTFVLUywgTFVLUzIgYW5kIGdlbGkuIE5vdGUgdGhhdCAKbmVjZXNzYXJ5
CiAgbW9kdWxlcyAoQHZhcntsdWtzfSwgQHZhcntsdWtzMn0gYW5kIEB2YXJ7Z2VsaX0pIGhhdmUg
dG8gYmUgbG9hZGVkIAptYW51YWxseQotYmVmb3JlIHRoaXMgY29tbWFuZCBjYW4gYmUgdXNlZC4g
Rm9yIExVS1MyIG9ubHkgdGhlIFBCS0RGMiBrZXkgZGVyaXZhdGlvbgotZnVuY3Rpb24gaXMgc3Vw
cG9ydGVkLCBhcyBBcmdvbjIgaXMgbm90IHlldCBzdXBwb3J0ZWQuCitiZWZvcmUgdGhpcyBjb21t
YW5kIGNhbiBiZSB1c2VkLgoKICBTdWNjZXNzZnVsbHkgZGVjcnlwdGVkIGRpc2tzIGFyZSBuYW1l
ZCBhcyAoY3J5cHRvWCkgYW5kIGhhdmUgCmluY3JlYXNpbmcgbnVtZXJhdGlvbgogIHN1ZmZpeCBm
b3IgZWFjaCBuZXcgZGVjcnlwdGVkIGRpc2suIElmIHRoZSBlbmNyeXB0ZWQgZGlzayBob3N0cyBz
b21lIApoaWdoZXIgbGV2ZWwKLS0gCjIuNTIuMAoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
