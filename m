Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DD0F0C5AE59
	for <grub-devel@archiver.kernel.org>; Sat, 31 May 2025 16:05:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uLOht-0007Do-5J; Sat, 31 May 2025 12:05:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uLOhr-0007D4-Ko
 for grub-devel@gnu.org; Sat, 31 May 2025 12:05:11 -0400
Received: from mail-io1-xd36.google.com ([2607:f8b0:4864:20::d36])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uLOhp-0002mH-VC
 for grub-devel@gnu.org; Sat, 31 May 2025 12:05:11 -0400
Received: by mail-io1-xd36.google.com with SMTP id
 ca18e2360f4ac-85b3f92c8f8so251349839f.1
 for <grub-devel@gnu.org>; Sat, 31 May 2025 09:05:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1748707508; x=1749312308; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=x7vDh44Xw2BYlTVGcE+WCutMVh5UW0OWX0DUdcvrDCA=;
 b=jME4Di+gyg4IrugH12Fj6GMihoSdHYfPqv6rSNXnHxQ6HeYgde6qnhB7F/eH42chkm
 kSWikncf87tYpvZSRNSHY/IXgVVDs8NHgrSze0VgjxHf9C/0MoEbEmZMU/1n+QDN8Eet
 k+lxMVLHcY2rvMpUqTVf/ieGxpmkRsrpIPOleCgrr1skaIRVG+mPrT3VhtYO4rfjZEaw
 1tLeCHs1bKmihWGjcQz8Bj31KQ3aay70A4YXHsXe61hUUUF49OSm775F6HnA8WrztObu
 c6GQTzRGFs4ZSLIuVEVsWFivOX+96J7pT91MvmT0a1d0twYOI5hX94gIC0585fkYUXIw
 GuHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1748707508; x=1749312308;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=x7vDh44Xw2BYlTVGcE+WCutMVh5UW0OWX0DUdcvrDCA=;
 b=mPjfzpN93uSmN5ldBcCw7LvrtNBda5eKLwks6+0/7IoL2caEIjJnBTD/sNxZZ7JzGd
 eqVIElKXfZmUj6xhPiqAXhqxMkqPmjRNSvtde7rdfiowDI8D6AcUK8sPdiIOpeZhjHbW
 aYi4+lO02WeHAIUpLBgzfcQDOqL2cmrosCrFoIC403l2Va2FuB+v8c/atYIW595FkiZN
 RoDPjkoBaM/DA6KYmIZyrZ37PUaAqroW+h10zTKPG39noGTosj32ru+t2fFVclpZquTw
 ux5atbh8gOx16XqSMY1FOeXUAxRrYJYbv83Zg1xhzlKCgYGeicZ0jGTnGOBy8zfxgLnQ
 27fA==
X-Gm-Message-State: AOJu0YyMKoW/HI4V+gUyF6oLfZMWyeCKs4whn68kaYfQuoZ5BB+GXwYQ
 wS6rrD4MdZaf9V8hIeHchPmSIrfEuWJGLM6YHPe8WfcZm1x9PQbbPr3dNhaobm6n
X-Gm-Gg: ASbGncvOcnV+NkuRwpMeD68rgS5G257ad0pRUNsOCJar6+CQNaQL678+GfF3rx3tz6G
 hB0pVMXbRVE3xnh+XdBmis6TXnQ7hI4rUyMV/37/kHaktCHSZTj3Ueu7k54uEHrydGYVa+nvKIM
 u7xBkBQadIu+SA4TXacgFHjBxdA+/HRD3dQRORnmJsmhXZaLNs1h5kx/39Pj5Zm/4zNtuUTnSpQ
 GmvCDqPrvsjIpBmnMV3wsDp8VA0vDxPLkDUE6IGO5sRTABUn/hfkM1/jv3Q8qdK139OThdKu4Sc
 DPeTZsBsGhg2EWz7DEHRflN9gLL2GEf6KqpCi1rDpkRleKqRRYxASkarun1mAS98T4mlY1qOFhK
 AqWofT5Sx3bMgj/5uENcwbt7ldykyvjDq5+5lsUGFtFRpJDEttiH0PWtWmM6AGQ==
X-Google-Smtp-Source: AGHT+IE6NxaXig+jRf4KjsuZWWtAWWPxtxMdsCbUfYUkWbiZjY1PchG6TpbGHjWFyO8MF2TOiPncpQ==
X-Received: by 2002:a05:6e02:1c04:b0:3db:754c:63b with SMTP id
 e9e14a558f8ab-3dd99c144cemr93702195ab.12.1748707507712; 
 Sat, 31 May 2025 09:05:07 -0700 (PDT)
Received: from localhost.localdomain
 (204-144-197-247.cgn.imoncommunications.net. [204.144.197.247])
 by smtp.gmail.com with ESMTPSA id
 8926c6da1cb9f-4fdd7dfe4a5sm947507173.16.2025.05.31.09.05.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 31 May 2025 09:05:06 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, rudi@heitbaum.com, phcoder@gmail.com,
 Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH 0/2] Correct Build Failures with GCC-15 and CLANG
Date: Sat, 31 May 2025 11:04:56 -0500
Message-Id: <20250531160458.484804-1-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::d36;
 envelope-from=adhamilt@gmail.com; helo=mail-io1-xd36.google.com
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

MS4gQ29ycmVjdCBHUlVCIGJ1aWxkIHdpdGggR0NDID49IDE1IGR1ZSB0byBuZXcgR05VTElCIGNv
bXBpbGUKd2FybmluZyBkZXRlY3RlZCBieSBHQ0MuCgpQdWxsIGluIGdudWxpYiBmaXggdG8gYWxs
b3cgYmFzZTY0LmMgdG8gY29tcGlsZSB1c2luZyBHQ0MgMTUgb3IgbmV3ZXIuCgpQdWxsZWQgZnJv
bTogR05VTElCIGNvbW1pdCAyNWRmNmRjNDI1MzQ4MGEzNDNkZGUzMzc2Y2U2ZmQ5OWMzMTZhNTMy
IAoKR0NDIDE1IGFkZHMgYSBuZXcgY29tcGlsZXIgd2FybmluZyAiLVd1bnRlcm1pbmF0ZWQtc3Ry
aW5nLWluaXRpYWxpemF0aW9uIgp0aGF0IHdpbGwgdHJpZ2dlciB3aGF0IGlzIGNvbnNpZGVyZWQg
YSBmYWxzZS1wb3NpdGl2ZSBpbiBiYXNlNjQuYyBhcyB0aGlzCmFycmF5IGlzIG5vdCB0cmVhdGVk
IGFzIGEgc3RyaW5nIGJ1dCBhbiBhcnJheSBvZiBjaGFyYWN0ZXJzIHNvIHRoZSBsYWNrCm9mIE5V
TEwgc3RyaW5nIHRlcm1pbmF0b3IgaXMgZXhwZWN0ZWQuCgpHQ0MgdGVhbSBoYXMgYWRkZWQgYWJp
bGl0eSB0byBmbGFnIHN1Y2ggaW5zdGFuY2VzIG9mIGFycmF5cyB0aGF0IHRoZQpjb21waWxlciBt
YXkgdGhpbmsgYXJlIHN0cmluZ3MgYXMgIm5vbnN0cmluZyIgYXJyYXlzIHRvIGF2b2lkIHRoaXMK
d2FybmluZzogX2F0dHJpYnV0ZV8oKG5vbnN0cmluZykpLiBSZWZlcmVuY2UgdGhpcyBHQ0MgZGlz
Y3Vzc2lvbgpmb3IgbW9yZSBkZXRhaWxzOgpodHRwczovL2djYy5nbnUub3JnL2J1Z3ppbGxhL3No
b3dfYnVnLmNnaT9pZD0xMTcxNzgKClRlc3RlZCB0aGF0IHRoZSBjb21waWxlIG5vdyBzdWNjZWVk
cyB1c2luZyBjdXJyZW50IG1haW5saW5lIGRldmVsb3BtZW50CkdDQywgYnVpbGQgc3RpbGwgd29y
a3Mgd2l0aCBHQ0MgMTIuMi4wLCBhbmQgYnVpbGQgc3RpbGwgd29ya3Mgd2l0aCBDTEFORwoxNC4w
LjYuCgpGaXhlczogaHR0cHM6Ly9zYXZhbm5haC5nbnUub3JnL2J1Z3MvPzY2NDcwCgoyLiBDb3Jy
ZWN0IEdSVUIgYnVpbGQgd2l0aCBDTEFORyBkdWUgdG8gYSByZWdyZXNzaW9uIGluIGdydWItcHJv
dGVjdC5jCgp1dGlsL2dydWItcHJvdGVjdDogQ29ycmVjdCB1bmluaXQgJ2VycicgVmFyaWFibGUK
CkluIGZ1bmN0aW9uIHByb3RlY3RfdHBtMl9leHBvcnRfdHBtMmtleSwgdGhlICdlcnInIHZhcmlh
YmxlCmlzIHVuaW5pdGlhbGl6ZWQgaW4gdGhlIG5vcm1hbCAoZXJyb3IgZnJlZSkgcGF0aCwgc28g
ZW5zdXJlIHRoaXMgCmRlZmF1bHRzIHRvIEdSVUJfRVJSX05PTkUuCgpUaGlzIGNhdXNlcyB0aGUg
R1JVQiBidWlsZCB0byBmYWlsIHdpdGggY2xhbmcgKG9ic2VydmVkIHdpdGgKY2xhbmctMTQpLgoK
Rml4ZXM6IAk1OTM0YmY1MWMgKHV0aWwvZ3J1Yi1wcm90ZWN0OiBTdXBwb3J0IE5WIGluZGV4IG1v
ZGUpCgpBbmRyZXcgSGFtaWx0b24gKDIpOgogIGdudWxpYjogQWRkIHBhdGNoIHRvIGFsbG93IEdS
VUIgdy9HQ0MtMTUgY29tcGlsZQogIHV0aWwvZ3J1Yi1wcm90ZWN0OiBDb3JyZWN0IHVuaW5pdCAn
ZXJyJyBWYXJpYWJsZQoKIGJvb3RzdHJhcC5jb25mICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgIHwgIDEgKwogZ3J1Yi1jb3JlL2xpYi9nbnVsaWItcGF0Y2hlcy9nY2MtMTUt
Y29tcGlsZS1maXgucGF0Y2ggfCAxMSArKysrKysrKysrKwogdXRpbC9ncnViLXByb3RlY3QuYyAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgfCAgMiArLQogMyBmaWxlcyBjaGFuZ2Vk
LCAxMyBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCiBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1
Yi1jb3JlL2xpYi9nbnVsaWItcGF0Y2hlcy9nY2MtMTUtY29tcGlsZS1maXgucGF0Y2gKCi0tIAoy
LjM5LjUKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
