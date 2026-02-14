Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7AC59EF99EA
	for <grub-devel@archiver.kernel.org>; Sat, 14 Feb 2026 01:07:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vr46s-0007ES-KM; Fri, 13 Feb 2026 20:06:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vr46o-0007DI-So
 for grub-devel@gnu.org; Fri, 13 Feb 2026 20:06:06 -0500
Received: from mail-qv1-xf32.google.com ([2607:f8b0:4864:20::f32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vr46m-0004PX-7Q
 for grub-devel@gnu.org; Fri, 13 Feb 2026 20:06:05 -0500
Received: by mail-qv1-xf32.google.com with SMTP id
 6a1803df08f44-896fb37d1f0so29245466d6.2
 for <grub-devel@gnu.org>; Fri, 13 Feb 2026 17:06:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1771031162; x=1771635962; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=sAJ8cZiy5CVZqOSwzPeNDMWNs2fhxNoOBFAtzs7Zyzk=;
 b=N7sZIu1hbQFkfuafLI6xncTkigpobp3l/rgunAGgpa8eJ7AupvEB+lyO5cfSbU/0Ym
 tGkaZGG0EvaVMyNCkNE+4I9a7UGrjjZ3DC3d/Da/07fIAS197okZS6aevN07zTrH9F7z
 3X2UL7owzd3bl7qwkuqzoIKmldBV8b0Kn+G86WzdlWm4+Dil30Uc3sdhWG6k6dkzYR8O
 LxQTQjWf213OKkpsGYGmcXJ74Gt39qQj32tMnqS+WbGfPIUfQltA3W7pR3WvOaidKsK8
 8ZDQIVduWW0c2nl5XDXyLLlsyeSPFCfKRvY/cLutMNB6cKZ2cJC7c+sL7RqPR9pHNf5j
 vHtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1771031162; x=1771635962;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=sAJ8cZiy5CVZqOSwzPeNDMWNs2fhxNoOBFAtzs7Zyzk=;
 b=maH8mkx+MnailbRdbP5mbKQkP9odLbI7AS82wO8KsGR58IIaq+yEBDt6nPVjYMoIPg
 68eBs7JGKApaHND7XtO2qerUlEVmf3ez3Hx0yWoOP3KMTkXwTuy2NDxIgqn7izvwNFMX
 lWFrnvjo+5an8ET3qwNB0B4ifi30wjQsFrg/4KH9kCbbSlwSi3+OkRmeB13FqR3CkxYN
 O6csxQTRe550wGhnlNK27wwdPfYttlyNQZwxVH9jXFjlERQ0ufQyPRiuBw/dJFXqLPz3
 irZLx3rHYTOtPasX5YmqBLTst6AwYgWpRKkcl+lmrN2hkybzO2mPxF7iW6M3Jaki0Jqm
 yGVg==
X-Gm-Message-State: AOJu0Yz+gYLMCq53CRzJwJTsGHIHd5wdL2KoXEwqhGjvHdJpVQn7C1tO
 j0Uf+4YsmlJbb3d3WtL8Y+WoSkpBAhLeu1IUvWdJjc65IdJ8PBAC4b9RmNwlvA==
X-Gm-Gg: AZuq6aJLuP8YysL+srMMeW326NVjVu745TYwf6VNoMfDOt97upeLK4nPkkSEOEgihbg
 ZKyq7vNFzq7QnYyVbNs/axgjcJpnleaWiTmZ+bG8urBAKpELq4R7LoFqDxz5viY91LSSnHLb0jY
 Wt7M7vlF15jTMdrGEvVo1x/uMoKw50OOg3v/v1MFMSmf4OjA8asaNsTM+G1yOBbrRPxT3gK0jLv
 p2Pw/hZQzqTEPOC8y1C91hUwd2gT09HERFCjkfgWN5pjHijm6c/BUUJ4rsMMeYy91oLHsCi9Q3d
 DDme4h21jfmpK6AAtKFkXwl14ngWgPV5UDsL5+N8tcpljlqiNwnFZ/Q8T9pEiE8I8vQzwlvZrGv
 HrIR466kd/YfiqsMUkqW9s1wImaSTQi1xHsaTiwGjKO6AAMvg1RluzYeqFINtQK1lS6FaRhAaDD
 mh0X/sqDzaqvbxpyzsHktK0Ju+peInIdeWHK/n5jwYp4M3gg==
X-Received: by 2002:ac8:5795:0:b0:4ee:19f2:9f1b with SMTP id
 d75a77b69052e-506b3fbe58dmr20545551cf.37.1771031161780; 
 Fri, 13 Feb 2026 17:06:01 -0800 (PST)
Received: from localhost.localdomain ([2602:47:d950:ab00:9e6b:ff:fe52:2d0a])
 by smtp.googlemail.com with ESMTPSA id
 6a1803df08f44-8971cc8247bsm76607966d6.6.2026.02.13.17.06.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 13 Feb 2026 17:06:01 -0800 (PST)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org,
	dkiper@net-space.pl,
	floppym@gentoo.org
Cc: Nicholas Vinson <nvinson234@gmail.com>
Subject: [PATCH v3 6/9] Revert "INSTALL: Add note that the GNU Autoconf
 Archive may be needed"
Date: Fri, 13 Feb 2026 20:05:06 -0500
Message-ID: <4005d0fae57f37c661a5e7ef00df0af8a0a28cb0.1771028573.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1771028573.git.nvinson234@gmail.com>
References: <cover.1771028573.git.nvinson234@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f32;
 envelope-from=nvinson234@gmail.com; helo=mail-qv1-xf32.google.com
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

VGhpcyByZXZlcnRzIGNvbW1pdCBhOTBjY2JhYzY3N2RiNjJmYzBjMTk0MGNkYTQzODgzNzBhYzhh
MDRiLgoKU2lnbmVkLW9mZi1ieTogTmljaG9sYXMgVmluc29uIDxudmluc29uMjM0QGdtYWlsLmNv
bT4KLS0tCiBJTlNUQUxMIHwgMSAtCiAxIGZpbGUgY2hhbmdlZCwgMSBkZWxldGlvbigtKQoKZGlm
ZiAtLWdpdCBhL0lOU1RBTEwgYi9JTlNUQUxMCmluZGV4IDdhYzFjN2NjOC4uN2U1Mzk3ZjU4IDEw
MDY0NAotLS0gYS9JTlNUQUxMCisrKyBiL0lOU1RBTEwKQEAgLTU2LDcgKzU2LDYgQEAgbmVlZCB0
aGUgZm9sbG93aW5nLgogKiBQeXRob24gMyAoTk9URTogcHl0aG9uIDIuNiBzaG91bGQgc3RpbGwg
d29yaywgYnV0IGl0J3Mgbm90IHRlc3RlZCkKICogQXV0b2NvbmYgMi42NCBvciBsYXRlcgogKiBB
dXRvbWFrZSAxLjE0IG9yIGxhdGVyCi0qIEdOVSBBdXRvY29uZiBBcmNoaXZlIChhdXRvY29uZi1h
cmNoaXZlIG9uIERlYmlhbikKIAogWW91ciBkaXN0cm8gbWF5IHBhY2thZ2UgY3Jvc3MtY29tcGls
aW5nIHRvb2xjaGFpbnMgc3VjaCBhcyB0aGUgZm9sbG93aW5nCiBpbmNvbXBsZXRlIGxpc3Qgb24g
RGViaWFuOiBnY2MtYWFyY2g2NC1saW51eC1nbnUsIGdjYy1hcm0tbGludXgtZ251ZWFiaWhmLAot
LSAKMi41My4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
