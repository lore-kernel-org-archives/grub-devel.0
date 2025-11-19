Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9BE59CF58E8
	for <grub-devel@archiver.kernel.org>; Wed, 19 Nov 2025 20:31:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vLopd-0001Yg-3f; Wed, 19 Nov 2025 15:31:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vLopb-0001YD-B2
 for grub-devel@gnu.org; Wed, 19 Nov 2025 15:31:11 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vLopa-0006Sd-4G
 for grub-devel@gnu.org; Wed, 19 Nov 2025 15:31:11 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:38522 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2229814AblKSUbI (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 19 Nov 2025 21:31:08 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 19 Nov 2025 21:31:07 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Alec Brown <alec.r.brown@oracle.com>, daniel.kiper@oracle.com,
 lidong.chen@oracle.com, ross.philipson@oracle.com, phcoder@gmail.com
Subject: Re: [PATCH] lib/relocator: Fix dereference after NULL check
Message-ID: <20251119203107.oxidhgyj5cfy2flq@tomti.i.net-space.pl>
References: <20251119063732.467175-1-alec.r.brown@oracle.com>
 <4C9CF7C7-543D-45C0-9D77-EE0A4BCE6683@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <4C9CF7C7-543D-45C0-9D77-EE0A4BCE6683@linux.ibm.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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

T24gV2VkLCBOb3YgMTksIDIwMjUgYXQgMDQ6MzM6NTlQTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVz
YW15IHdyb3RlOgo+ID4gT24gMTkgTm92IDIwMjUsIGF0IDEyOjA34oCvUE0sIEFsZWMgQnJvd24g
dmlhIEdydWItZGV2ZWwgPGdydWItZGV2ZWxAZ251Lm9yZz4gd3JvdGU6Cj4gPiBJbiB0aGUgZnVu
Y3Rpb24gZnJlZV9zdWJjaHVuaygpLCBhZnRlciBjaGVja2luZyB0aGF0IHN1YmNodS0+cG9zdCBp
c24ndCBOVUxMLAo+ID4gZ3J1Yl9tZW1zZXQoKSBpcyBjYWxsZWQgb24gc3ViY2h1LT5wcmUtPmZy
ZWVieXRlcyBidXQgaXQgc2hvdWxkIGJlIGNhbGxlZCBvbgo+ID4gc3ViY2h1LT5wb3N0LT5mcmVl
Ynl0ZXMuIElmIHN1YmNodS0+cHJlIGlzIE5VTEwgYnV0IHN1YmNodS0+cG9zdCBpc24ndCBOVUxM
LAo+ID4gdGhlbiB0aGlzIGNvdWxkIGxlYWQgdG8gYSBOVUxMIHBvaW50ZXIgZGVyZWZlcmVuY2Uu
Cj4gPgo+ID4gRml4ZXM6IENJRCA0NzM4ODIKPiA+Cj4gPiBTaWduZWQtb2ZmLWJ5OiBWbGFkaW1p
ciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNvbT4KPiA+IFNpZ25lZC1vZmYtYnk6IEFsZWMg
QnJvd24gPGFsZWMuci5icm93bkBvcmFjbGUuY29tPgo+Cj4gUmV2aWV3ZWQtYnk6IFN1ZGhha2Fy
IEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KClJldmlld2VkLWJ5OiBEYW5pZWwg
S2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgoKRGFuaWVsCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
