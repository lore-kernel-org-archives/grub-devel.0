Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4949AC87FCB
	for <grub-devel@archiver.kernel.org>; Fri,  1 Aug 2025 14:04:43 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uhqMy-0006zJ-3L; Fri, 01 Aug 2025 10:04:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wbx@openadk.org>) id 1uhqMs-0006hH-G0
 for grub-devel@gnu.org; Fri, 01 Aug 2025 10:04:18 -0400
Received: from helium.openadk.org ([89.238.66.15])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wbx@openadk.org>) id 1uhqMq-00070J-34
 for grub-devel@gnu.org; Fri, 01 Aug 2025 10:04:18 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=openadk.org; s=2022;
 t=1754057053; bh=AHMM/q6GdxFbs513+5wttzLsu2EwPu/GF/sIxTjhuwI=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=kSZ5hxC6DI7mTPWahyB6xWaAD0C9jO/Q6A4SsC3gxMucPht65tLknQg3SRMq03E/9
 uJXDunmpN1QBQuGcFqb4OB7im7iy6PBiNlPHEtTxtcdVT75UrT8qyOGpdhLTE0AslQ
 zDHRcHYsH+RVXmEUnxFwqB6IyrkL6EjbG0FC3gjvG0uJNMSIflT/Hg1QVSTwil7j4e
 WitA8chnbVHzNWd5i5LNGNTYCqKHd35iVm3IvlQZ0RMRD8TNU/U8Ho1oBFpfwtTc2o
 6NHebt3EvivO8NnK5ZOCzDxHO2XpQJKi1Or1HYv0q99lC0DYCB9QMdYyaptI0MElZV
 CTKY/n2tu58AQ==
Received: by helium.openadk.org (Postfix, from userid 1000)
 id 43F9035203BE; Fri,  1 Aug 2025 16:04:12 +0200 (CEST)
Date: Fri, 1 Aug 2025 16:04:12 +0200
From: Waldemar Brodkorb <wbx@openadk.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Waldemar Brodkorb <wbx@openadk.org>
Subject: Re: [PATCH 0/7] Support Argon2 KDF
Message-ID: <aIzJXJKlQ837cf9U@waldemar-brodkorb.de>
References: <20250731021923.23144-1-glin@suse.com>
 <aIx8f1PF4sXuFOhi@waldemar-brodkorb.de>
 <4axj3i2rv6ffh3xy4axtdopinh7ldzabgm4rhxtgwa3g3ndbly@26io53viedhy>
 <aIyxYxKsPrQgB6DS@waldemar-brodkorb.de>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <aIyxYxKsPrQgB6DS@waldemar-brodkorb.de>
X-Operating-System: Linux 6.1.0-32-amd64 x86_64
Received-SPF: pass client-ip=89.238.66.15; envelope-from=wbx@openadk.org;
 helo=helium.openadk.org
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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

SGkgR2FyeSwKV2FsZGVtYXIgQnJvZGtvcmIgd3JvdGUsCgo+IEhpIEdhcnksCj4gR2FyeSBMaW4g
d3JvdGUsCj4gCj4gPiBPbiBGcmksIEF1ZyAwMSwgMjAyNSBhdCAxMDozNjoxNUFNICswMjAwLCBX
YWxkZW1hciBCcm9ka29yYiB3cm90ZToKPiA+ID4gSGkgR2FyeSwKPiA+IEhpIFdhbGRlbWFyLAo+
ID4gCj4gPiA+IEdhcnkgTGluIHZpYSBHcnViLWRldmVsIHdyb3RlLAo+ID4gPiAKPiA+ID4gPiBU
aGlzIHBhdGNoIHNlcmllcyBpbXBvcnRzIHRoZSBBcmdvbjIgY29kZSBhbmQgdGVzdHMgZnJvbSBs
aWJnY3J5cHQgYW5kCj4gPiA+ID4gYWRkcyBBcmdvbjIgc3VwcG9ydCB0byBMVUtTMi4KPiA+ID4g
Cj4gPiA+IEkgYW0gdHJ5aW5nIHRvIHVzZSB5b3VyIHBhdGNoIHNlcmllcywgYnV0IGNvbXBpbGF0
aW9uIGlzIGZhaWxpbmcuCj4gPiA+IEkgYW0gdXNpbmcgRGViaWFuIDEyIHdpdGggZ2NjIDEyLgo+
ID4gPiAKPiA+ID4gQXR0YWNoZWQgaXMgdGhlIGxvZ2ZpbGUgb2YgdGhlIG1ha2UgaW52b2NhdGlv
biB3aXRoIHRoZSBmYWlsdXJlcy4KPiA+ID4gCj4gPiA+IEFueSBpZGVhcyB3aHkgaXQgaXMgd29y
a2luZyBmb3IgeW91PyBPbGRlciBnY2M/IE9yIGFyZSB5b3UgdXNpbmcKPiA+ID4gLS1kaXNhYmxl
LXdlcnJvciBpbiB0aGUgY29uZmlndXJlIHN0ZXA/Cj4gPiA+IAo+ID4gSSBkaWRuJ3QgdG91Y2gg
YXJjZm91ci5jLiBBcmUgeW91IHVzaW5nIGdpdCBtYXN0ZXI/IENvdWxkIHlvdSB0cnkgdG8KPiA+
IHJlbW92ZSBncnViLWNvcmUvbGliL2xpYmdjcnlwdC1ncnViLyBhbmQgcnVuICdhdXRvZ2VuLnNo
JyB0byB1cGRhdGUKPiA+IGxpYmdjcnlwdC1ncnViPwo+IAo+IFRoYW5rcyEgVGhhdCBtYWRlIGl0
IHdvcmsuIFNvcnJ5IGZvciB0aGUgbm9pc2UsIEkgZm9yZ290IHRvCj4gYXV0b2dlbi5zaCBhZnRl
ciBwdWxsaW5nIHRoZSBsYXRlc3Qgc3R1ZmYuCj4gQXQgbGVhc3QgSSBzZWUgbm8gcmVncmVzc2lv
biBhZnRlciBpbnN0YWxsaW5nIGdydWIgd2l0aCB5b3VyIHBhdGNoCj4gc2V0LiBOZXh0IEkgdHJ5
IHRvIGNvbnZlcnQgdG8gYXJnb24yLgoKVGhhdCB3b3JrZWQsIHRvby4gWW91IGNhbiBhZGQgbXkg
ClRlc3RlZC1CeTogV2FsZGVtYXIgQnJvZGtvcmIgPHdieEBvcGVuYWRrLm9yZz4KaWYgeW91IHdh
bnQuCgpiZXN0IHJlZ2FyZHMKIFdhbGRlbWFyCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdu
dS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
