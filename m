Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8F85EE95A67
	for <grub-devel@archiver.kernel.org>; Sun,  8 Oct 2023 14:00:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qpUKK-00051W-0x; Sun, 08 Oct 2023 10:00:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qpUKB-0004xR-BN
 for grub-devel@gnu.org; Sun, 08 Oct 2023 10:00:06 -0400
Received: from mail-oo1-xc33.google.com ([2607:f8b0:4864:20::c33])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qpUK9-0001bO-5Q
 for grub-devel@gnu.org; Sun, 08 Oct 2023 10:00:02 -0400
Received: by mail-oo1-xc33.google.com with SMTP id
 006d021491bc7-57bab4e9e1aso2256919eaf.3
 for <grub-devel@gnu.org>; Sun, 08 Oct 2023 07:00:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1696773599; x=1697378399; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=sJGpNLRnPX7S5tWVMnat015/p/V2oQynw41OgbZpxfU=;
 b=S5AOwqFRacEnqTG62ZRC4gQVTuHagBzWXRD3gIonXEc61lOSUo7m/hQROoPBQIvbyP
 GKH/zfPeDXWeHPp7wv3uvM4UdSRDfVL7LTD7GNMD4lCRLqXUSk1EYkighU0otPaERras
 H4k4Y7CTpjLLYiIID6b9PTGngATgBpe9+vQRBjezvNrc27NESUprMArkJtD9L3flf7OH
 +7cNaVUEv6FsUH90a3Ya3V65DCT4YoULrzYj11SxkQxfG0W3wp302KqaxvZslcnLsRk+
 8qSP4n8jW9sEiV7yVndhsKOQNusKAjUxEhNSZIBjjrXoobu2aUPTdB/Dlbk+XOQ55yxQ
 G4iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696773599; x=1697378399;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=sJGpNLRnPX7S5tWVMnat015/p/V2oQynw41OgbZpxfU=;
 b=M+ESvxW78ZkTww5KmjFw65W+W3HU+mCN3oTECWXSGEfNbHbzXx7ch/v7MAvLAk5KH4
 FhdbbF/N4ETVK/25mKFPVa6GOfMbqShDRuaO6boyaHWiYCkJaC0FrXEUq7QpG68jrQDm
 1j0uuHyOR5b4vDkUGEseOXvjSDgqtBvuLBwVXvbqoe+Wfgy3vIi1fdUzDLGii2FDnShJ
 9KY6L4JMZdoujXl5+n48ZpFIJOTtsH/aOA1WI909Gkx/3WdzESBJtvUb+Ch4no/VCWjM
 IOF0wj2E/i7Bfud+vm+jdSwn5Tf18tpJH+p2bmg90iQAXbeYYCqjM+oLUkfabNir74lQ
 iX9w==
X-Gm-Message-State: AOJu0YzPjG82ONKsfecIv2KEdtnWKoq2hb6ONbhjIHXOTaP5YqGWHpdW
 eW+WVH8/ML29QzKtZkgh+xmReVGU5xsPnpKZJXAm4vy4Rj6EVw==
X-Google-Smtp-Source: AGHT+IE8P/Q9jM/uLOWvURO+E8VUQKs06AakWjJoIvj9C3r0MabVRHaqGI+T36zxOXp3to0/0ivqnb/iGOxhNDxjnIs=
X-Received: by 2002:a05:6358:4414:b0:145:6fdf:9c86 with SMTP id
 z20-20020a056358441400b001456fdf9c86mr11362767rwc.13.1696773599281; Sun, 08
 Oct 2023 06:59:59 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 8 Oct 2023 15:59:46 +0200
Message-ID: <CAEaD8JOiD7LbTMhfKhCSR3Mh=rkue3Jxw_0L5EF_hd2Nnhb-9A@mail.gmail.com>
Subject: [PATCH 07/13] gnulib: Tolerate always_inline attribute being ignored.
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="000000000000a725cc060734e38a"
Received-SPF: pass client-ip=2607:f8b0:4864:20::c33;
 envelope-from=phcoder@gmail.com; helo=mail-oo1-xc33.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--000000000000a725cc060734e38a
Content-Type: multipart/alternative; boundary="000000000000a725cb060734e388"

--000000000000a725cb060734e388
Content-Type: text/plain; charset="UTF-8"



--000000000000a725cb060734e388
Content-Type: text/html; charset="UTF-8"

<div dir="auto"></div>

--000000000000a725cb060734e388--

--000000000000a725cc060734e38a
Content-Type: text/x-diff; charset="US-ASCII"; 
	name="0007-gnulib-Tolerate-always_inline-attribute-being-ignore.patch"
Content-Disposition: attachment; 
	filename="0007-gnulib-Tolerate-always_inline-attribute-being-ignore.patch"
Content-Transfer-Encoding: base64
Content-ID: <18b0f9638de96e524181>
X-Attachment-Id: 18b0f9638de96e524181

RnJvbSBhYzQzMTQ3Yzg5MWRhMjNkMmE4NTFiNWNlYWViY2VjYjIwMThhZGEzIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogVGh1LCAyNCBBdWcgMjAyMyAyMjo0NTo1MyArMDIwMApTdWJqZWN0OiBbUEFUQ0gg
MDcvMTNdIGdudWxpYjogVG9sZXJhdGUgYWx3YXlzX2lubGluZSBhdHRyaWJ1dGUgYmVpbmcgaWdu
b3JlZC4KCkl0J3Mgbm90IGNyaXRpY2FsLCBXZXJyb3Igb24gaXQgaXMgaW5hcHByb3ByaWF0ZS4K
LS0tCiBjb25mL01ha2VmaWxlLmNvbW1vbiB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2Vy
dGlvbigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2NvbmYvTWFrZWZpbGUuY29tbW9u
IGIvY29uZi9NYWtlZmlsZS5jb21tb24KaW5kZXggZjhmYWE5MmU5Li5iOGYyMTZmNmMgMTAwNjQ0
Ci0tLSBhL2NvbmYvTWFrZWZpbGUuY29tbW9uCisrKyBiL2NvbmYvTWFrZWZpbGUuY29tbW9uCkBA
IC03NSw3ICs3NSw3IEBAIGdydWJjb25mZGlyID0gJChzeXNjb25mZGlyKS9ncnViLmQKIHBsYXRm
b3JtZGlyID0gJChwa2dsaWJkaXIpLyQodGFyZ2V0X2NwdSktJChwbGF0Zm9ybSkKIHN0YXJmaWVs
ZGRpciA9ICQocGtnZGF0YWRpcikvdGhlbWVzL3N0YXJmaWVsZAogCi1DRkxBR1NfR05VTElCID0g
LVduby11bmRlZiAtV25vLXNpZ24tY29tcGFyZSAtV25vLXVudXNlZCAtV25vLXVudXNlZC1wYXJh
bWV0ZXIgLVduby1yZWR1bmRhbnQtZGVjbHMgLVduby11bnJlYWNoYWJsZS1jb2RlIC1Xbm8tY29u
dmVyc2lvbgorQ0ZMQUdTX0dOVUxJQiA9IC1Xbm8tdW5kZWYgLVduby1zaWduLWNvbXBhcmUgLVdu
by11bnVzZWQgLVduby11bnVzZWQtcGFyYW1ldGVyIC1Xbm8tcmVkdW5kYW50LWRlY2xzIC1Xbm8t
dW5yZWFjaGFibGUtY29kZSAtV25vLWNvbnZlcnNpb24gLVduby1lcnJvcj1hdHRyaWJ1dGVzCiBD
UFBGTEFHU19HTlVMSUIgPSAtSSQodG9wX2J1aWxkZGlyKS9ncnViLWNvcmUvbGliL2dudWxpYiAt
SSQodG9wX3NyY2RpcikvZ3J1Yi1jb3JlL2xpYi9nbnVsaWIKIAogQ0ZMQUdTX1BPU0lYID0gLWZu
by1idWlsdGluCi0tIAoyLjQyLjAKCg==
--000000000000a725cc060734e38a
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--000000000000a725cc060734e38a--

