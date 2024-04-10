Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7BCD9CD128A
	for <grub-devel@archiver.kernel.org>; Wed, 10 Apr 2024 11:17:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ruVx6-00018u-0o; Wed, 10 Apr 2024 07:17:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ruVwq-0000p2-1Y
 for grub-devel@gnu.org; Wed, 10 Apr 2024 07:17:05 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ruVwl-0001DM-5n
 for grub-devel@gnu.org; Wed, 10 Apr 2024 07:16:59 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:48742 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S174923AbkDJLQu (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 10 Apr 2024 13:16:50 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 10 Apr 2024 13:16:48 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: [PATCH v2] acpi: Mark MADT entries as packed.
Message-ID: <20240410111648.chzdazy4fdou57bt@tomti.i.net-space.pl>
References: <CAEaD8JM6XnjXsSceTzd0N0L0-L6u5zgSaiAuPb0R7ByQERJVag@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAEaD8JM6XnjXsSceTzd0N0L0-L6u5zgSaiAuPb0R7ByQERJVag@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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

T24gRnJpLCBNYXIgMTUsIDIwMjQgYXQgMTA6MDI6MDdQTSArMDMwMCwgVmxhZGltaXIgJ3BoY29k
ZXInIFNlcmJpbmVua28gd3JvdGU6Cj4gTm8gYWxpZ25tZW50IGlzIGd1YXJhbnRlZWQgYW5kIGlu
IGZhY3Qgb24gbXkgaWE2NCBzYXBpYyBpcyBhbGlnbmVkCj4gdG8gNCBieXRlcyBpbnN0ZWFkIG9m
IDggYW5kIGNhdXNlcyBhIHRyYXAuIEl0IGFmZmVjdHMgb25seSByYXJlbHkgdXNlZAo+IGxzYWNw
aSBjb21tYW5kIGFuZCBzbyB3ZW50IHVubm90aWNlZC4KPgo+IFNpZ25lZC1vZmYtYnk6IFZsYWRp
bWlyIFNlcmJpbmVua28gPHBoY29kZXJAZ21haWwuY29tPgoKUmV2aWV3ZWQtYnk6IERhbmllbCBL
aXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
