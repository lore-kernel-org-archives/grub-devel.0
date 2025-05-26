Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8D665C5AD49
	for <grub-devel@archiver.kernel.org>; Mon, 26 May 2025 16:06:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uJaKr-0003yq-9w; Mon, 26 May 2025 12:05:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uJaJi-00031R-7B
 for grub-devel@gnu.org; Mon, 26 May 2025 12:04:46 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uJaJg-0004bJ-5V
 for grub-devel@gnu.org; Mon, 26 May 2025 12:04:45 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:50840 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S175990AblEZQEg (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 26 May 2025 18:04:36 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 26 May 2025 18:04:33 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Renaud =?iso-8859-1?Q?M=E9trich?= <rmetrich@redhat.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2] grub-probe: detect DDF container similar to IMSM
Message-ID: <20250526160433.jeu6lnvvuun5si4j@tomti.i.net-space.pl>
References: <20250424094328.243639-1-rmetrich@redhat.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250424094328.243639-1-rmetrich@redhat.com>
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

T24gVGh1LCBBcHIgMjQsIDIwMjUgYXQgMTE6NDM6MjhBTSArMDIwMCwgUmVuYXVkIE3DqXRyaWNo
IHZpYSBHcnViLWRldmVsIHdyb3RlOgo+IFNpbWlsYXJseSB0byBJbnRlbCBJTVNNLCB0aGVyZSBh
cmUgQklPUyBhbmQgVUVGSSBpbXBsZW1lbnRhdGlvbnMgdGhhdAo+IHN1cHBvcnQgRERGIGNvbnRh
aW5lcnMgbmF0aXZlbHkuCj4gCj4gRERGIGFuZCBJTVNNIGFyZSB2ZXJ5IHNpbWlsYXIgaW4gaGFu
ZGxpbmcsIGVzcGVjaWFsbHkgdGhlc2Ugc2hvdWxkIG5vdAo+IGJlIGNvbnNpZGVyZWQgYXMgUkFJ
RCBhYnN0cmFjdGlvbi4KPiBUaGlzIGZpeGVzIHRoZSByZXF1aXJlbWVudCBvZiBoYXZpbmcgYSBk
ZXZpY2UgbWFwIHdoZW4gcHJvYmluZyBEREYKPiBjb250YWluZXJzLgo+IAo+IEZpeGVzIGh0dHBz
Oi8vaXNzdWVzLnJlZGhhdC5jb20vYnJvd3NlL1JIRUwtNDQzMzYKPiAKPiBTaWduZWQtb2ZmLWJ5
OiBSZW5hdWQgTcOpdHJpY2ggPHJtZXRyaWNoQHJlZGhhdC5jb20+CgpSZXZpZXdlZC1ieTogRGFu
aWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KCkRhbmllbAoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
