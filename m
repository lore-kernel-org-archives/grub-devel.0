Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6B01DC25B7B
	for <grub-devel@archiver.kernel.org>; Fri, 17 May 2024 10:30:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s7uqc-0006iq-DB; Fri, 17 May 2024 06:29:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1s7uqa-0006iR-Q6
 for grub-devel@gnu.org; Fri, 17 May 2024 06:29:56 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1s7uqZ-0005RG-6I
 for grub-devel@gnu.org; Fri, 17 May 2024 06:29:56 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:47340 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2224530AbkEQK3w (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 17 May 2024 12:29:52 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 17 May 2024 12:29:48 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Daniel Axtens <dja@axtens.net>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 0/2] Two small fixes to gzip
Message-ID: <20240517102948.jrij4mbeffrh2xca@tomti.i.net-space.pl>
References: <20240512143209.44357-1-dja@axtens.net>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240512143209.44357-1-dja@axtens.net>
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

T24gTW9uLCBNYXkgMTMsIDIwMjQgYXQgMTI6MzI6MDdBTSArMTAwMCwgRGFuaWVsIEF4dGVucyB3
cm90ZToKPiBJJ3ZlIGJlZW4gZnV6emluZyBnemlwIGEgYml0LiBTbyBmYXIgbm90aGluZyBzdXBl
ciBleGNpdGluZywgYnV0IGl0J3MgaGVscGZ1bAo+IHRvIGFkZCBzb21lIGNvZGUgdG8gYmFpbCBl
YXJseSBvbiBFT0YgKHBhdGNoIDEpIGFuZCB0byBhdm9pZCBzb21lIHVuaW5pdGlhbGlzZWQKPiBk
YXRhIHdhcm5pbmdzIGZyb20gdmFsZ3JpbmQgKHBhdGNoIDIpLiBJJ20gbm90IGF3YXJlIG9mIGFu
eSBzZWN1cml0eSBpbXBsaWNhdGlvbnMKPiBvZiBlaXRoZXIgY2hhbmdlLCBhbmQgdGhlIGd6aXAg
Y29tcHJlc3Npb24gdGVzdCBzdGlsbCBwYXNzZXMuCj4KPiBEYW5pZWwgQXh0ZW5zICgyKToKPiAg
IGd6aW86IGFib3J0IGVhcmx5IHdoZW4gZ2V0X2J5dGUgcmVhZHMgbm90aGluZwo+ICAgZ3ppbzog
UHJvcGVybHkgaW5pdCBhIHRhYmxlCgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwu
a2lwZXJAb3JhY2xlLmNvbT4gZm9yIGJvdGggcGF0Y2hlcy4uLgoKSSBhc3N1bWUgSSBjYW4gYWRk
IHlvdXIgU09CIG9uIHlvdXIgYmVoYWxmLi4uCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
