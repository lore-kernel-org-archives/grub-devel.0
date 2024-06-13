Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 08AA1C27C4F
	for <grub-devel@archiver.kernel.org>; Thu, 13 Jun 2024 15:43:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sHmbs-0004YR-I8; Thu, 13 Jun 2024 11:43:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sHmbq-0004QX-Rj
 for grub-devel@gnu.org; Thu, 13 Jun 2024 11:43:30 -0400
Received: from mout.gmx.net ([212.227.17.22])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sHmbo-0003Gl-MS
 for grub-devel@gnu.org; Thu, 13 Jun 2024 11:43:30 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
 s=s31663417; t=1718293397; x=1718898197; i=scdbackup@gmx.net;
 bh=3DtRgk0oOgkczwsvqLJiSZQqK1W9SwWLcaG21PBwnFU=;
 h=X-UI-Sender-Class:Date:From:To:Subject:Content-Type:
 Content-Transfer-Encoding:Cc:References:In-Reply-To:Message-Id:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=tZ9q1Wc0xWMS6WAqIgXfbqgOGr8UlCFWKGgqxyCyq28dpCoVRyHbCoHlAPavsIbR
 ENe3K0Je2XlqIyZUjxrC8/U1rxtOd1nCkCxcuB/pPu8VUFCVdSpZnNmXfSpFwvLI4
 mE6geNqcQzFBUmIsoxYrW3eqhCydDmDnmaPg793zdu54eh0SQLbR9k6q6pVb1i7HR
 PKZyZo0Jlu/ZMAdZ/knRxL1W8Bg0WesoVaOuyNHpOnHRsnJ0MLGaTia1Jgkpga4dJ
 xpy/mTZu6fpIFcjz1eBtKMreHuVjdf/nZopsLwFy4waoIiF1lwq6Qihg9Uja7OO7n
 JEY0U/PAj4jw+75qog==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from scdbackup.webframe.org ([84.179.232.55]) by mail.gmx.net
 (mrgmx105 [212.227.17.168]) with ESMTPSA (Nemesis) id
 1McH9Y-1sq1xh1AlA-00mymG; Thu, 13 Jun 2024 17:43:17 +0200
Date: Thu, 13 Jun 2024 17:43:49 +0200
To: grub-devel@gnu.org
Subject: Re: [PATCH] util/grub-mkrescue: use capitalised paths for removable
 EFI images
References: <e1788c7dd1a99433dddcf3b430586a7f@aosc.io>
In-Reply-To: <e1788c7dd1a99433dddcf3b430586a7f@aosc.io>
Message-Id: <11981315504777302125@scdbackup.webframe.org>
X-Provags-ID: V03:K1:/TbMhMAL8waJt5hocqNZ1fCGX21um595bW9fui7a2MtT8TS5cBX
 Qg4RP6seeUR6sg4o4i1Z6oTdqKmiyN54g0fphrAonyUk+AidXCjLsI2Udye2HBYLJIJ/yOu
 Jz97Q15IU32Eo0oE9kVhix6rtGwppcNDspaMZRNb5oF/R8G8D59Bnt5YjX2nXLwgS9cLSQ+
 gXQZULtK0YONpKn3BnJ6g==
UI-OutboundReport: notjunk:1;M01:P0:LwHl+xK6YLk=;KxYfM7eJj5N3fs3i/AEo6fiZhdm
 HKLU8+9sG1ujzg6LZsfL5Jzfxd+i5+YadYc8vWp6K8CF4WdRLNeTtRJc2QoNhcwCakYIZdzaD
 yqu8kYy6j1FN4LcCVcdCif4yyBcoYc56vFdBW3n82AWteR5yxK8Y+rTBDxjSXd7+grbfm+1Cl
 lwKTHIEW+8myVhljQvk8mhwlt7yz7OwfO2E295eSwf55QEnAz+0OnIVCOeUj4A3+Czfrr59fl
 UlLApRsB3GRAnUMcJhSY305mjdtTBi6Vm2KfZno53YDVnVpJTUYT/dHFcHf0U494t9Xtx0DNP
 edVAWjj3Gl46B34RuuzLl9PtkMbDMk/toJtys4OcnVpIeVASfejbPZEUhvYhYo6NvYnOkjMCz
 LKYYdBcT025DJyDZFiBJrXOc1ZczIJQkQz7Xx2LHhWK8Gx7eQ8hn0JJ7ggDZ5vcPBXdHHQm8g
 uPAMz8zcvmYl1vsbnOXDu5kZF1Urfsxk6CbWnlnyK/w/l4QhWDAoyXGlcMjaSS2C6f/saxr4n
 KVtnv1s7wfuMWp1k6qZ/7/PpGBV5EiFU2P9Xja2Z8hkCXMVkLPmkiLMQi8OaAtkFBwpxqywxL
 0+HKxxV6yNA5RGj2x/cXQjLFh2AOr+YT5jdUF+4UMBgeizIxUH/aSg2BgRTk7RA+rVBgKk4N/
 Xj2iJNFyGAy0VF8msKh2gHxWFl7aYCNzw5HLxdWjKEqG3k1KOpr5wGQZaQnr2pQ1XEz+5PcV1
 mz3v8kLd3fuxKNyKkjc6uQHYntCXiGgCcF0iOpsKJoTOcrJkKcan0Wl95ZKIcwoDXixTcYLcc
 NyJfdDjDCGu2uMdXwQF6qcXlsrOlNvnGLZloDttj8jOG3qoUnhCJhFTURgCEWlGYECAOjH4pM
 1kPjQtX4JxT8JtCSP1zlkMstY6RX8LnBE6cE=
Received-SPF: pass client-ip=212.227.17.22; envelope-from=scdbackup@gmx.net;
 helo=mout.gmx.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
From: Thomas Schmitt via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Thomas Schmitt <scdbackup@gmx.net>, jeffbai@aosc.io
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGksCgpNaW5nY29uZyBCYWkgd3JvdGU6Cj4gSSB3YXMgdGVzdGluZyBmb3IgbG9vbmdhcmNoNjQt
ZWZpLiBBcyBub3RlZCBpbiB0aGUgY29tbWl0IG1lc3NhZ2UsIEkKPiBmb3VuZCB0aGF0IExvb25n
c29uJ3MgZmlybXdhcmUgaW5jYXBhYmxlIG9mIGhhbmRsaW5nIG5vbi11cHBlci1jYXNlIEVGSQo+
IGJvb3QgcGF0aHMKCklmIG5vIHRlc3QgcmVwb3J0cyBlbWVyZ2UgYWJvdXQgb3RoZXIgcGxhdGZv
cm1zLCB0aGVuIGkgd291bGQgY29uc2lkZXIgdG8KcmVkdWNlIHRoZSBwYXRjaCB0byB3aGF0IHdh
cyB0ZXN0ZWQgYW5kIGlzIHJlYWxseSBuZWVkZWQgd2l0aCByZWFsLXdvcmxkCmZpcm13YXJlLgoK
VGhlIHBvdGVudGlhbCB4b3JyaXNvIGZhaWx1cmUgd291bGQgb25seSBzaG93IHVwIHdpdGggeDg2
IHBsYXRmb3Jtcy4KU28gcmVkdWNpbmcgdGhlIHBhdGNoIHRvIHRoZSBzbWFsbGVzdCBuZWVkZWQg
Y2hhbmdlIHdvdWxkIGJlIHRoZSBiZXN0IHdheQp0byBhdm9pZCBzdWNoIG1pc2hhcHMgd2l0aCB1
bnRlc3RlZCBwbGF0Zm9ybXMuCgoKPiB3aXRoIHRoZSBib290LmVmaSBjaGFuZ2UgcmVtb3ZlZCwg
dGhlcmUgc2hvdWxkbid0IGJlIGFueSBtb3JlCj4gZXJyb3IgLSByaWdodD8KCkkgc2VlIG5vIG90
aGVyIGNoYW5nZSBpbiB5b3VyIHBhdGNoIHdoaWNoIHdvdWxkIGluZmx1ZW5jZSB0aGUgSVNPIDk2
NjAKZmlsZXN5c3RlbSB0cmVlIGFuZCB0aGUgcG9zc2libGUgSEZTKyB0cmVlLiBUaHVzIGkgdGhp
bmsgaXQgc2hvdWxkIGJlCnNhZmUuCgpOb3RlIHRoYXQgdGhlIG5hbWUgImJvb3QuZWZpIiBnZXRz
IHVzZWQgZm9yIHR3byBvY2Nhc2lvbnM6IE9uY2UgaXQgZ2V0cwppbnRvIHRoZSBGQVQgZmlsZXN5
c3RlbSBhbmQgb25jZSBpbnRvIHRoZSBJU08gOTY2MCAvIEhGUysgZmlsZXN5c3RlbS4KVGhlIGNv
bW1lbnRzIGluIHRoZSBjb2RlIGFuZCBteSBjb252ZXJzYXRpb25zIHdpdGggVmxhZGltaXIgU2Vy
YmluZW5rbwppbmRpY2F0ZSB0aGF0IGJvdGggdGltZXMgaXQgaXMgZm9yIHg4NiBNYWNzLiBUaG9z
ZSB3aGljaCByZWFkIEhGUysgYXJlCnByb2JhYmx5IHF1aXRlIG9sZC4KVGhlIEZBVCBmaWxlc3lz
dGVtIGltYWdlIGJlY29tZXMgYSBkYXRhIGZpbGUgaW4gdGhlIElTTyBmaWxlc3lzdGVtLgp4b3Jy
aXNvIHdpbGwgbm90IHBlZWsgaW50byB0aGUgRkFUIGZpbGVzeXN0ZW0uIFNvIHJlbmFtaW5nIHRo
ZSAiYm9vdC5lZmkiCndoaWNoIGdvZXMgaW50byBGQVQgd2lsbCBub3QgY2F1c2UgdGhlIG5lZWQg
Zm9yIGNoYW5nZXMgYWJvdXQgdGhlIHhvcnJpc28Kb3B0aW9ucy4KCihGaWxlIG5hbWVzIGluIHRo
ZSBJU08gOTY2MCBmaWxleXN0ZW0gYXJlIGNhc2UtaW5zZW5zaXRpdmUgZm9yIHRoZSBkdWxsCklT
TyBuYW1lcywgYnV0IGNhc2Utc2Vuc2l0aXZlIGZvciB0aGUgUm9jayBSaWRnZSBleHRlbnNpb25z
IHdoaWNoIGF1Z21lbnQKdGhlIElTTyA5NjYwIGZpbGVzeXN0ZW0gdG8gY29tcGx5IHdpdGggWC9P
cGVuIHNwZWNzLiBUaGUgSEZTKyB0cmVlLCB3aGljaApzaGFyZXMgZGF0YSBmaWxlIGNvbnRlbnQg
d2l0aCB0aGUgSVNPIHRyZWUsIGlzIGNhc2UtaW5zZW5zaXRpdmUuClNpbmNlIHRoZSAieG8iIGlu
IHRoZSBuYW1lICJ4b3JyaXNvIiBzdGFuZHMgZm9yIFgvT3BlbiBhbmQgdGhlICJyciIgc3RhbmRz
CmZvciBSb2NrIFJpZGdlLCB4b3JyaXNvIGlzIGNhc2Utc2Vuc2l0aXZlIHdpdGggaXRzIGZpbGUg
cGF0aCBhcmd1bWVudHMuKQoKCj4gPiAtIFRoZSBuZXcgbmFtZSAiQk9PVHg2NC5FRkkiIGlzbid0
IGFjdHVhbGx5IGFsbCB1cHBlcmNhc2UuCgo+IEluZGVlZCwgYnV0IEknbSBubyBvbmUgdG8gYXJn
dWUgd2l0aCB0aGUgc3BlY2lmaWNhdGlvbnMuCgpBdm9pZGluZyB0byBjaGFuZ2UgaXQgd291bGQg
ZWxlZ2FudGx5IGF2b2lkIHRoZSBxdWVzdGlvbiB3aGV0aGVyIHdlIGtub3cKYmV0dGVyIHRoYW4g
dGhlIHNwZWNzLgpFbHNlIHlvdSB3b3VsZCBwb3NzaWJseSBoYXZlIHRvIGNoYW5nZSB0aGUgcGF0
Y2ggdGl0bGUgdG8gc29tZXRoaW5nIGxpa2U6CiAgInVzZSBwYXRocyBmb3IgcmVtb3ZhYmxlIEVG
SSBpbWFnZXMgYXMgcHJlc2NyaWJlZCBieSBVRUZJIgoKCj4gbm9uLXVwcGVyLWNhc2UgRUZJIGJv
b3QgcGF0aHMgKHdoaWNoIGdydWItaW5zdGFsbCBoYXBwZW5zIHRvIGV2YWRlLAo+IGFzIGl0IGNy
ZWF0ZXMgdXBwZXItY2FzZSBwYXRocyBhbmQgZmlsZW5hbWVzIGluIHRoZSBmaXJzdCBwbGFjZSkK
ClNvIHlvdSBjb3VsZCBjYWxsIHRoZSBwYXRjaCBhIHVuaWZpY2F0aW9uIG9mIG5hbWUgaGFiaXRz
IGJldHdlZW4KZ3J1Yi1pbnN0YWxsIGFuZCBncnViLW1rcmVzY3VlLiBNYXliZSB0aGlzIGF0dHJh
Y3RzIG1vcmUgdGVzdGVycyBmb3IKdGhlIG90aGVyIHBsYXRmb3Jtcy4KCgpIYXZlIGEgbmljZSBk
YXkgOikKClRob21hcwoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
