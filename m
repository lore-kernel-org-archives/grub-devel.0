Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E99DFC27C75
	for <grub-devel@archiver.kernel.org>; Thu, 13 Jun 2024 07:40:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sHf4G-0008QP-7A; Thu, 13 Jun 2024 03:40:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jeffbai@aosc.io>) id 1sHf4D-0008Pf-QZ
 for grub-devel@gnu.org; Thu, 13 Jun 2024 03:40:17 -0400
Received: from relay2.mymailcheap.com ([151.80.165.199])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jeffbai@aosc.io>) id 1sHf4C-0003pW-48
 for grub-devel@gnu.org; Thu, 13 Jun 2024 03:40:17 -0400
Received: from nf1.mymailcheap.com (nf1.mymailcheap.com [51.75.14.91])
 by relay2.mymailcheap.com (Postfix) with ESMTPS id BEF903E8B9;
 Thu, 13 Jun 2024 09:40:12 +0200 (CEST)
Received: from mail20.mymailcheap.com (mail20.mymailcheap.com [51.83.111.147])
 by nf1.mymailcheap.com (Postfix) with ESMTPSA id 4DF4140085;
 Thu, 13 Jun 2024 07:40:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=aosc.io; s=default;
 t=1718264412; bh=Xbr9j48YLdRO6wVjcnDiQU+Z77k1yZVqpx3AviPFtDM=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
 b=S/HpfhOMFiznDEskU3foKGoR2zYZkYntAmYAp1Y1fHhEe3bYLeUeMXshcQkoyLgpr
 +szX1TyE8/2uNqBZxBisvbpHU/fsGj4v65M88SUpSrwwWO0IkZcmOHZJfvmCgUOXRe
 8r07ENUS54E8a6mXjbRoe6Vj645FSiJM3L4dfvMU=
Received: from mail20.mymailcheap.com (mail20.mymailcheap.com [51.83.111.147])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mail20.mymailcheap.com (Postfix) with ESMTPSA id A3BA042A26;
 Thu, 13 Jun 2024 07:40:11 +0000 (UTC)
MIME-Version: 1.0
Date: Thu, 13 Jun 2024 15:40:11 +0800
From: Mingcong Bai <jeffbai@aosc.io>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Thomas Schmitt <scdbackup@gmx.net>
Subject: Re: [PATCH] util/grub-mkrescue: use capitalised paths for removable
 EFI images
In-Reply-To: <5023315470804520899@scdbackup.webframe.org>
References: <cec6a1bd5304062a2ca4a288b07e02da@aosc.io>
 <5023315470804520899@scdbackup.webframe.org>
Message-ID: <58ab6ea0482798fe0dab79ed28685764@aosc.io>
X-Sender: jeffbai@aosc.io
Organization: Anthon Open Source Community
X-Rspamd-Server: nf1.mymailcheap.com
X-Rspamd-Queue-Id: 4DF4140085
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-0.10 / 10.00]; MIME_GOOD(-0.10)[text/plain];
 RCVD_VIA_SMTP_AUTH(0.00)[]; MID_RHS_MATCH_FROM(0.00)[];
 RCVD_TLS_ALL(0.00)[]; ARC_NA(0.00)[]; RCVD_COUNT_ONE(0.00)[1];
 ASN(0.00)[asn:16276, ipnet:51.83.0.0/16, country:FR];
 MIME_TRACE(0.00)[0:+]; MISSING_XM_UA(0.00)[];
 RCPT_COUNT_TWO(0.00)[2]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 FROM_HAS_DN(0.00)[]; TO_DN_ALL(0.00)[];
 FROM_EQ_ENVFROM(0.00)[]; FREEMAIL_CC(0.00)[gmx.net];
 FREEMAIL_ENVRCPT(0.00)[gmx.net]; HAS_ORG_HEADER(0.00)[]
Received-SPF: pass client-ip=151.80.165.199; envelope-from=jeffbai@aosc.io;
 helo=relay2.mymailcheap.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

5ZyoIDIwMjQtMDYtMTIgMDI6MzXvvIxUaG9tYXMgU2NobWl0dCB2aWEgR3J1Yi1kZXZlbCDlhpnp
gZPvvJoKPiBIaSwKPiAKPiBNaW5nY29uZyBCYWkgd3JvdGU6Cj4+IFdoaWxlIEZBVCA8IDMyIGZp
bGVzeXN0ZW1zIGFyZSBub3QgY2FzZSBzZW5zaXRpdmUgKHdoaWNoIGdydWItbWtyZXNjdWUKPj4g
Y3JlYXRlcwo+PiBhcyBhIEZBVDEyIGltYWdlIHZpYSBtZm9ybWF0IHdpdGggYSBzaXplIG9mIDIu
ODhNaUIpLCBpdCBzZWVtcyB0aGF0Cj4+IHNvbWUgb2YgTG9vbmdzb24ncyBMb29uZ0FyY2gtYmFz
ZWQgZmlybXdhcmUgKG5hbWVseSB0aG9zZSBmb3VuZCBvbiAKPj4gdGhlaXIKPj4gbGF0ZXN0IFhB
NjEyMDAgYm9hcmRzKSBzZWVtcyB0byB0cmVhdCB0aGlzIGZpbGUgc3lzdGVtIGFzCj4+IGNhc2Ut
c2Vuc2l0aXZlLgo+PiBbLi4uXQo+PiAgICAgICAgIGlmIChzb3VyY2VfZGlyc1tHUlVCX0lOU1RB
TExfUExBVEZPUk1fSTM4Nl9FRkldCj4+ICAgICAgICAgICB8fCBzb3VyY2VfZGlyc1tHUlVCX0lO
U1RBTExfUExBVEZPUk1fWDg2XzY0X0VGSV0pCj4+IC0gICAgICAgaW1nX21hYyA9IGdydWJfdXRp
bF9wYXRoX2NvbmNhdCAoMiwgY29yZV9zZXJ2aWNlcywgCj4+ICJib290LmVmaSIpOwo+PiArICAg
ICAgIGltZ19tYWMgPSBncnViX3V0aWxfcGF0aF9jb25jYXQgKDIsIGNvcmVfc2VydmljZXMsIAo+
PiAiQk9PVC5FRkkiKTsKPj4gCj4+ICAgICAgICAgaWYgKHNvdXJjZV9kaXJzW0dSVUJfSU5TVEFM
TF9QTEFURk9STV9JMzg2X0VGSV0KPj4gICAgICAgICAgICYmIHNvdXJjZV9kaXJzW0dSVUJfSU5T
VEFMTF9QTEFURk9STV9YODZfNjRfRUZJXSkKPiAKPiBJIHRoaW5rIHRoYXQgdGhpcyBuYW1lIGRv
ZXMgbm90IGVuZCB1cCBpbiBhIEZBVCBmaWxlc3lzdGVtIGJ1dCByYXRoZXIKPiBpbiBIRlMrLCB3
aGVyZSBpdCBnZXRzIGJsZXNzZWQuIChJdCBhbHNvIGVuZHMgdXAgaW4gSVNPIDk2NjAuKQo+IAo+
IDcwNzogICAgICAgY29yZV9zZXJ2aWNlcyA9IGdydWJfdXRpbF9wYXRoX2NvbmNhdCAoNCwgaXNv
OTY2MF9kaXIsIAo+ICJTeXN0ZW0iLCAiTGlicmFyeSIsICJDb3JlU2VydmljZXMiKTsKPiAKPiA3
NTM6ICAgICAgICAgICAgICB4b3JyaXNvX3B1c2ggKCItaGZzLWJsZXNzLWJ5Iik7Cj4gNzU0OiAg
ICAgICAgICAgICAgeG9ycmlzb19wdXNoICgiaSIpOwo+IDc1NTogICAgICAgICAgICAgIHhvcnJp
c29fcHVzaCAKPiAoIi9TeXN0ZW0vTGlicmFyeS9Db3JlU2VydmljZXMvYm9vdC5lZmkiKTsKPiAK
PiBUaGlzIHhvcnJpc29mcyBvcHRpb24gd291bGQgbm90IHJlYWNoIGEgZmlsZSBpbiB0aGUgRUZJ
IGJvb3QgaW1hZ2UuCj4gCj4gCj4gSGF2ZSBhIG5pY2UgZGF5IDopCj4gCj4gVGhvbWFzCj4gCj4g
Cj4gX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KPiBHcnVi
LWRldmVsIG1haWxpbmcgbGlzdAo+IEdydWItZGV2ZWxAZ251Lm9yZwo+IGh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwKCkhpIFRob21hcyEKClRoYW5rcyBm
b3IgeW91ciByZXZpZXcuIEkgd2lsbCBub3cgc3VibWl0IHYyLgoKQmVzdCBSZWdhcmRzLApNaW5n
Y29uZyBCYWkKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
