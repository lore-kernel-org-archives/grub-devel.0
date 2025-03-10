Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 07E72C282DE
	for <grub-devel@archiver.kernel.org>; Mon, 10 Mar 2025 14:28:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tre7L-00076Q-30; Mon, 10 Mar 2025 10:28:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tre7D-00075g-7T
 for grub-devel@gnu.org; Mon, 10 Mar 2025 10:28:25 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tre7A-00088W-8h
 for grub-devel@gnu.org; Mon, 10 Mar 2025 10:28:21 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:51986 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2264614AblCJO2T (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 10 Mar 2025 15:28:19 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 10 Mar 2025 15:28:18 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] tests/util/grub-shell: Default qemuopts to envvar
 $GRUB_QEMU_OPTS
Message-ID: <20250310142818.z6n2ubtgi4hjgnvj@tomti.i.net-space.pl>
References: <20250306064813.3407223-1-development@efficientek.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250306064813.3407223-1-development@efficientek.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

T24gVGh1LCBNYXIgMDYsIDIwMjUgYXQgMTI6NDg6MTNBTSAtMDYwMCwgR2xlbm4gV2FzaGJ1cm4g
d3JvdGU6Cj4gRml4IGEgcmVncmVzc2lvbiB3aGVyZSBxZW11b3B0cyB3YXMgbWlzdGFrZW5seSBk
ZWZhdWx0ZWQgdG8gdGhlIGVtcHR5Cj4gc3RyaW5nLiBUaGlzIHByZXZlbnRzIHRoZSBzZW5kaW5n
IG9mIGFyYml0cmFyeSBRRU1VIG9wdGlvbnMgdG8gdGVzdHMsCj4gd2hpY2ggbWF5IGJlIGRlc2ly
YWJsZSBmb3Igb3ZlcnJpZGluZyB0aGUgbWFjaGluZSB0eXBlLiBUaGVyZSB3YXMgYQo+IGNvbmNl
cm4gdGhhdCBhbGxvd2luZyB0aGUgdGVzdGVyIHRvIGFjY2VwdCBhcmJpdHJhcnkgb3B0aW9ucyB3
b3VsZCBhZGQKPiBoZWFkYWNoZXMgZm9yIGFub3RoZXIgZGV2ZW9wZXIgdHJ5aW5nIHRvIGRpYWdu
b3NlIHdoeSBhIHRlc3QgZmFpbGVkIG9uCj4gdGhlIHRlc3RlcnMgbWFjaGluZSBiZWNhdXNlIGhl
IGNvdWxkIG5vdCBiZSBzdXJlIGlmIGFueSBhZGRpdGlvbmFsCj4gb3B0aW9ucyB3ZXJlIHBhc3Nl
ZCB0byBtYWtlIHRoZSB0ZXN0IGZhaWwuIEhvd2V2ZXIsIGFsbCB0aGUgb3B0aW9ucyBhcmUKPiBy
ZWNvcmRlZCBpbiB0aGUgcnVuLnNoIGdlbmVyYXRlZCBzY3JpcHQsIHNvIHRoaXMgY29uY2VybiBp
cyB1bndhcnJhbnRlZC4KPgo+IEZpeGVzOiA2ZDcyOWNlZDcwICh0ZXN0cy91dGlsL2dydWItc2hl
bGw6IEFkZCAkR1JVQl9RRU1VX09QVFMgdG8gcnVuLnNoIHRvIGVhc2lseSBzZWUgdW5vZmZpY2lh
bCBRRU1VIGFyZ3VtZW50cykKPiBTaWduZWQtb2ZmLWJ5OiBHbGVubiBXYXNoYnVybiA8ZGV2ZWxv
cG1lbnRAZWZmaWNpZW50ZWsuY29tPgoKUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVs
LmtpcGVyQG9yYWNsZS5jb20+CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
