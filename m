Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DDC42CA1005
	for <grub-devel@archiver.kernel.org>; Tue,  2 Sep 2025 06:48:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1utKnC-0004UM-MX; Tue, 02 Sep 2025 02:46:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1utKme-0003yV-Tv
 for grub-devel@gnu.org; Tue, 02 Sep 2025 02:46:26 -0400
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1utKmc-0001HJ-UZ
 for grub-devel@gnu.org; Tue, 02 Sep 2025 02:46:24 -0400
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-3ce4ed7a73fso2536148f8f.1
 for <grub-devel@gnu.org>; Mon, 01 Sep 2025 23:46:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1756795580; x=1757400380; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=qtm9NiFM/uPNU8fAPBE6mPznxkTwV+14BTpqrQByeT0=;
 b=ghCb7YGw/Wx8fvn3EaEA52bEu2Gf7jFHy4e/KT52dlV6B7jf3mzF9ySs3LT7d6hYok
 Ie5yhSLIGf6wFAwOsNQ6gVq7Bybt15hydfrlYoWBOfYfjpSHe/ANY3wuixkDvUGI5lAY
 GZ62BiAS4E4lIdgi/vYQNcAia5O7nX3GsogDbeJ+PrI5iVdkvosphw8F5oNY4JvuQflr
 BAjJEEzU/LrS7g9RDmArvKKqA8L9KYJu8GfPKorcJHt5uORlw/yfgj634EFIayWPKBYO
 LumI2rQMoAdd00VuQQGtQQtawnz9YIDTRrnYFQKs+4V3UzIGeJcvTu8ySG4OfSz8Zfti
 mnbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756795580; x=1757400380;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=qtm9NiFM/uPNU8fAPBE6mPznxkTwV+14BTpqrQByeT0=;
 b=pj9nIhHjSKXu+by9etbL4WzRPo8tlAnde50cfgf2UwVRCCF1qNCO4HA2qh6qDGZxYT
 hKapqDtkMPCT+QqkZWlTrzSPduNhJLuP8D72VRHu6zOc633NlCpZK/wy9jgjeAloSKHZ
 IAPr4i1a169VUI+qpwjFhA4RizDqquuP0jPK5WajRe8i8Uf6KxcR091zsd2yMSCfk15r
 /IBtoNhshJbD5vfsOVFUewsQq5mDBhlyiFICzaXPEibP965tsp8YmV+pk6EXh0MdKUlZ
 bVy3CFr9+DtX2dyWNAkp2JRybj2ZlhyRGEtygTBnLJgexQiV3KM7niHhxcm8LfFudWfg
 8JaA==
X-Gm-Message-State: AOJu0YyIhCxPu9JgDKaK7ITkUHgPPxJ+mMVhLpYOvRfuSqu2SOnvoLEO
 5wfj7OWqzx51+1eS3t554g4bK/mc1pWwz09Q1ykGYkZb0P6jTatA5wX96kOV9hj3zrjA3Y96MHJ
 yAs96
X-Gm-Gg: ASbGncuOMJC57xLx2/U+NQ9iZSZtRjxdMxNS4mNqTz53ZuZlNtv+Ea+BYFfDIpm89rq
 tvVszxJZtadrIN7EeO+JmcWg1kyf6F1q8eRqkbhZTBT69fp67Gd8sNcAlVU7tq9iKvxdzCIvhnN
 nGfzFO6kzWGiQnozBRL9kp+Dpi2f+1b8BDzjx9PgI5vj8z4yv7arwaVreh6PmCR3CpSIVx0EYoV
 0tVGF3QdZ4E6l4XyjfDgMW91KGcg9GSnaRSaOM0vl6XQgo5yXbY/jOFsW9VhIinLGe6pzypTWlw
 4wT/QyRSQcGIHhHCuMa3uBf8ms76Se41tTlt97GbDPkfz1IOEaNIH6zK4AsmXl4mVNtMsgHNY0l
 3AKeBXOG0spJrH2w7VbGodpkpxVrZiU+TwWINoKOr+fyp9eBhkAZGfHl87njI64iz8cfkdX/E5g
 wmVn7MmHQL9vhaIFr/U6zagQPc+g==
X-Google-Smtp-Source: AGHT+IHERyAZULpwpY+vX6ZXBiETSnVS4zbhcHoNa8vRVeYqEL2qP0XFPCtF9JjgAVadwB18VKpXZA==
X-Received: by 2002:a05:6000:1ace:b0:3c7:6c85:63ab with SMTP id
 ffacd0b85a97d-3d1dd81d28emr7029786f8f.7.1756795580177; 
 Mon, 01 Sep 2025 23:46:20 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-f28d-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:f28d:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 41be03b00d2f7-b4cd3670e5csm10947607a12.53.2025.09.01.23.46.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 01 Sep 2025 23:46:19 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 4/8] util/grub-editenv: wire set_variables to optional
 fs_envblk
Date: Tue,  2 Sep 2025 14:46:00 +0800
Message-ID: <20250902064605.206895-5-mchang@suse.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20250902064605.206895-1-mchang@suse.com>
References: <20250902064605.206895-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::429;
 envelope-from=mchang@suse.com; helo=mail-wr1-x429.google.com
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBwYXRjaCBjaGFuZ2VzIHNldF92YXJpYWJsZXMgc28gdGhhdCBpdCBjYW4gdXNlIGFuIGV4
dGVybmFsCmVudmlyb25tZW50IGJsb2NrIHdoZW4gb25lIGlzIHByZXNlbnQuIFRoZSB2YXJpYWJs
ZSBuZXh0X2VudHJ5IGlzCndyaXR0ZW4gaW50byB0aGUgZXh0ZXJuYWwgYmxvY2ssIGVudl9ibG9j
ayBpcyB0cmVhdGVkIGFzIHJlYWQgb25seSwgYW5kCmFsbCBvdGhlciB2YXJpYWJsZXMgYXJlIHdy
aXR0ZW4gaW50byB0aGUgbm9ybWFsIGZpbGUgYmFzZWQgZW52YmxrLgoKQSBjbGVhbnVwIHN0ZXAg
aXMgYWRkZWQgdG8gaGFuZGxlIGNhc2VzIHdoZXJlIEdSVUIgYXQgcnVudGltZSB3cml0ZXMKdmFy
aWFibGVzIGludG8gdGhlIGV4dGVybmFsIGJsb2NrIGJlY2F1c2UgZmlsZSBiYXNlZCB1cGRhdGVz
IGFyZSBub3QKc2FmZSBvbiBhIGNvcHkgb24gd3JpdGUgZmlsZXN5c3RlbSBzdWNoIGFzIEJ0cmZz
LiBGb3IgZXhhbXBsZSwgdGhlCnNhdmVkZWZhdWx0IGNvbW1hbmQgY2FuIHVwZGF0ZSBzYXZlZF9l
bnRyeSwgYW5kIG9uIEJ0cmZzIEdSVUIgd2lsbCBwbGFjZQp0aGF0IHVwZGF0ZSBpbiB0aGUgZXh0
ZXJuYWwgYmxvY2sgaW5zdGVhZCBvZiB0aGUgZmlsZSBlbnZibGsuIElmIGFuCm9sZGVyIGNvcHkg
cmVtYWlucyBpbiB0aGUgZXh0ZXJuYWwgYmxvY2ssIGl0IHdvdWxkIG92ZXJyaWRlIHRoZSBuZXdl
cgp2YWx1ZSBmcm9tIHRoZSBmaWxlIGVudmJsayB3aGVuIEdSVUIgZmlyc3QgbG9hZHMgdGhlIGZp
bGUgYW5kIHRoZW4KYXBwbGllcyB0aGUgZXh0ZXJuYWwgYmxvY2sgb24gdG9wIG9mIGl0LiBUbyBh
dm9pZCB0aGlzLCB3aGVuZXZlciBhCnZhcmlhYmxlIGlzIHVwZGF0ZWQgaW4gdGhlIGZpbGUgZW52
YmxrLCBhbnkgc2FtZSBuYW1lZCBrZXkgaW4gdGhlCmV4dGVybmFsIGJsb2NrIGlzIGRlbGV0ZWQu
CgpTaWduZWQtb2ZmLWJ5OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+ClJldmlld2Vk
LWJ5OiBOZWFsIEdvbXBhIDxuZ29tcGExM0BnbWFpbC5jb20+Ci0tLQogdXRpbC9ncnViLWVkaXRl
bnYuYyB8IDU1ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKystLQog
MSBmaWxlIGNoYW5nZWQsIDUzIGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCgpkaWZmIC0t
Z2l0IGEvdXRpbC9ncnViLWVkaXRlbnYuYyBiL3V0aWwvZ3J1Yi1lZGl0ZW52LmMKaW5kZXggYTMx
OWQwMWI3Li5jYTM3ODdjOTggMTAwNjQ0Ci0tLSBhL3V0aWwvZ3J1Yi1lZGl0ZW52LmMKKysrIGIv
dXRpbC9ncnViLWVkaXRlbnYuYwpAQCAtMzkxLDEyICszOTEsMzMgQEAgZnNfZW52YmxrX3dyaXRl
IChncnViX2VudmJsa190IGVudmJsaykKICAgZmNsb3NlIChmcCk7CiB9CiAKK3N0cnVjdCB2YXJf
bG9va3VwX2N0eCB7CisgIGNvbnN0IGNoYXIgKnZhcm5hbWU7CisgIGludCBmb3VuZDsKK307CisK
K3N0YXRpYyBpbnQKK3Zhcl9sb29rdXBfaXRlciAoY29uc3QgY2hhciAqdmFybmFtZSwgY29uc3Qg
Y2hhciAqdmFsdWUgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpLCB2b2lkICpob29rX2RhdGEpCit7
CisgIHN0cnVjdCB2YXJfbG9va3VwX2N0eCAqY3R4ID0gKHN0cnVjdCB2YXJfbG9va3VwX2N0eCAq
KWhvb2tfZGF0YTsKKyAgaWYgKGdydWJfc3RyY21wIChjdHgtPnZhcm5hbWUsIHZhcm5hbWUpID09
IDApCisgICAgeworICAgICAgY3R4LT5mb3VuZCA9IDE7CisgICAgICByZXR1cm4gMTsKKyAgICB9
CisgIHJldHVybiAwOworfQorCiBzdGF0aWMgdm9pZAogc2V0X3ZhcmlhYmxlcyAoY29uc3QgY2hh
ciAqbmFtZSwgaW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkKIHsKICAgZ3J1Yl9lbnZibGtfdCBlbnZi
bGs7CisgIGdydWJfZW52YmxrX3QgZW52YmxrX2ZzID0gTlVMTDsKIAogICBlbnZibGsgPSBvcGVu
X2VudmJsa19maWxlIChuYW1lKTsKKyAgaWYgKGZzX2VudmJsayAhPSBOVUxMKQorICAgIGVudmJs
a19mcyA9IGZzX2VudmJsay0+b3BzLT5vcGVuIChlbnZibGspOworCiAgIHdoaWxlIChhcmdjKQog
ICAgIHsKICAgICAgIGNoYXIgKnA7CkBAIC00MDcsOCArNDI4LDMyIEBAIHNldF92YXJpYWJsZXMg
KGNvbnN0IGNoYXIgKm5hbWUsIGludCBhcmdjLCBjaGFyICphcmd2W10pCiAKICAgICAgICoocCsr
KSA9IDA7CiAKLSAgICAgIGlmICghIGdydWJfZW52YmxrX3NldCAoZW52YmxrLCBhcmd2WzBdLCBw
KSkKLSAgICAgICAgZ3J1Yl91dGlsX2Vycm9yICgiJXMiLCBfKCJlbnZpcm9ubWVudCBibG9jayB0
b28gc21hbGwiKSk7CisgICAgICBpZiAoKHN0cmNtcCAoYXJndlswXSwgIm5leHRfZW50cnkiKSA9
PSAwKSAmJiBlbnZibGtfZnMpCisJeworCSAgaWYgKCEgZ3J1Yl9lbnZibGtfc2V0IChlbnZibGtf
ZnMsIGFyZ3ZbMF0sIHApKQorCSAgICBncnViX3V0aWxfZXJyb3IgKCIlcyIsIF8oImVudmlyb25t
ZW50IGJsb2NrIHRvbyBzbWFsbCIpKTsKKwl9CisgICAgICBlbHNlIGlmIChzdHJjbXAgKGFyZ3Zb
MF0sICJlbnZfYmxvY2siKSA9PSAwKQorCXsKKwkgIGdydWJfdXRpbF93YXJuIChfKCJjYW4ndCBz
ZXQgZW52X2Jsb2NrIGFzIGl0J3MgcmVhZC1vbmx5IikpOworCX0KKyAgICAgIGVsc2UKKwl7CisJ
ICBpZiAoISBncnViX2VudmJsa19zZXQgKGVudmJsaywgYXJndlswXSwgcCkpCisJICAgIGdydWJf
dXRpbF9lcnJvciAoIiVzIiwgXygiZW52aXJvbm1lbnQgYmxvY2sgdG9vIHNtYWxsIikpOworCisJ
ICBpZiAoZW52YmxrX2ZzKQorCSAgICB7CisJICAgICAgc3RydWN0IHZhcl9sb29rdXBfY3R4IGN0
eCA9IHsKKwkJLnZhcm5hbWUgPSBhcmd2WzBdLAorCQkuZm91bmQgPSAwCisJICAgICAgfTsKKwor
CSAgICAgIGdydWJfZW52YmxrX2l0ZXJhdGUgKGVudmJsa19mcywgJmN0eCwgdmFyX2xvb2t1cF9p
dGVyKTsKKwkgICAgICBpZiAoY3R4LmZvdW5kKQorCQlncnViX2VudmJsa19kZWxldGUgKGVudmJs
a19mcywgYXJndlswXSk7CisJICAgIH0KKwl9CiAKICAgICAgIGFyZ2MtLTsKICAgICAgIGFyZ3Yr
KzsKQEAgLTQxNiw2ICs0NjEsMTIgQEAgc2V0X3ZhcmlhYmxlcyAoY29uc3QgY2hhciAqbmFtZSwg
aW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkKIAogICB3cml0ZV9lbnZibGsgKG5hbWUsIGVudmJsayk7
CiAgIGdydWJfZW52YmxrX2Nsb3NlIChlbnZibGspOworCisgIGlmIChlbnZibGtfZnMpCisgICAg
eworICAgICAgZnNfZW52YmxrLT5vcHMtPndyaXRlIChlbnZibGtfZnMpOworICAgICAgZ3J1Yl9l
bnZibGtfY2xvc2UgKGVudmJsa19mcyk7CisgICAgfQogfQogCiBzdGF0aWMgdm9pZAotLSAKMi41
MC4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
