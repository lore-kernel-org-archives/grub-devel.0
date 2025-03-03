Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C32D9C282C5
	for <grub-devel@archiver.kernel.org>; Mon,  3 Mar 2025 09:32:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tp29w-00084O-RP; Mon, 03 Mar 2025 04:32:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1tp29X-0007xW-Ap
 for grub-devel@gnu.org; Mon, 03 Mar 2025 04:31:59 -0500
Received: from mout.gmx.net ([212.227.15.19])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1tp29V-00087c-2I
 for grub-devel@gnu.org; Mon, 03 Mar 2025 04:31:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
 s=s31663417; t=1740994314; x=1741599114; i=scdbackup@gmx.net;
 bh=usMJ/toL7dtyduGbmLQsgYG2AYUOeNQyzd/lI4XI31w=;
 h=X-UI-Sender-Class:Date:From:To:Subject:Content-Type:
 Content-Transfer-Encoding:Cc:References:In-Reply-To:Message-Id:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=RpOdjnt2sIjeaenWehmHPV1bCk+0wph+my0J7ZUFXUM8fnYq0H4+KyiSXz7t/wPU
 DGlILru256viUJOCY7w6sYoKqIe/QkT50dl2PXS8UpFVh2e8HNpjHocHvKvTcQeX9
 0MzFLc/r5eYsuHmvcqI5o6h/IcLnHlZC/IaAndDkQa+wzF+8pshJDPipxV95yKTQ/
 HSLO0fQky4Q22OUKAWrQlaj2cOAbncKX9YlxnnojtU3U+k6g5oE/D/4J71h24HjM6
 y/co82XumMZy3eAUPvFzvzkRVjWyCGpfJbffqwAqC95l2+2ifTQ+PvDpfzQChQPnM
 TSrmEczk0x81RYyKHg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from scdbackup.webframe.org ([91.8.171.113]) by mail.gmx.net
 (mrgmx004 [212.227.17.190]) with ESMTPSA (Nemesis) id
 1MYvY2-1tkVwH3J0y-00JzIH; Mon, 03 Mar 2025 10:31:53 +0100
Date: Mon, 03 Mar 2025 10:32:37 +0100
To: grub-devel@gnu.org
Subject: Re: [SECURITY PATCH 18/73] fs/ntfs: Implement attribute verification
References: <20250303021725.5d476848@crass-HP-ZBook-15-G2>
In-Reply-To: <20250303021725.5d476848@crass-HP-ZBook-15-G2>
Message-Id: <25141325082121180327@scdbackup.webframe.org>
X-Provags-ID: V03:K1:ESN20lnyreblzmInOdZbKyestDZkIgULHl2vug8wFvBWOljp9M/
 x5QFWlIqCDzv7uHT+YqRxRuVXmgIo/uhwlagj5FbROWdEn+4fJhFXXuxKgaebUexi6v6STD
 tMQNTeaGAC+TOOlUAfavA2+M8TVoZtBaFqt5PJanpa5YTdbp/9gHV9EKV+O7jZ7pAhWCxnE
 QSxeW2biNnTBvb58LCh6w==
UI-OutboundReport: notjunk:1;M01:P0:EWQAmanZZcw=;NvAEbHgfTtk9DUO4KPYhOce7vZq
 3Xxm2XLDpKuYX1bEYIjb6XW516J5YSKUHBf3SdgqZCaGE7HizrP+DmeBVnG5g7wW6OLE2vqg1
 XUGs8fBNIJ3FdHnJZD+oilNY9weYPixs76O6Xi1kBQBeJfjIiQC0xSoKwWpW4xWOQPC0LLL9W
 c08sxuemz6b8DnJkAmx8KcsrkffZJGClh+dJKvJOGFDxTQ40jKiHM/QMDbDixPCo0wCk/FLXy
 PDvhCh/KNVidXLhqQ31zAvcnrFhrbmfr90vQ3Shou5/8+npnbIsytCLdIGNsbDC3HCTU5pnDC
 O4DGIhfbD+tTfINyB5q03063M4KvDqex7NRCH3/TEn1bc4muKXalar5uVvomqy7kRwmx3iNZ+
 /JyE/eLtA9fO78FksTPSIOhyYPvb/RlRvWFFT1IkjirrJPFRF9cA372Hnn9TXkUjp8A+Qq+DY
 kmzsPcQvTtVd3vBVmDhv1O4vRopKg7xZ7uo6Ht2HmJD4PFDlRSZN92GT3qG2x+wxKXKgYqwyB
 Qiq7muxQ3lMO0phvpL7oN+R6KMGNwio6sGLbu/Jn80vYlPZkFbPl+JX6U4qp2PY5qccsCqgNY
 DyE+WL9HstYVVgAi0arDNbpOPiuO3E3E5H3XVghKFR/DIzV2LA/RvdHevyYLUCD1gyGNsi/f+
 PvMqXDxfz9rp/I83sfxzU5AlSEg3AuK3T8qy2b8/7aafvE0EsZn39Owb8pEmq0SRAkfcWg9ao
 P2DhPwhCiCSebLZHMfGtOITVCrpOwtk6nPD2Agjnd5+LufbymhzLwIrp76Y+/CwLPrjfRQVkb
 fBP5XgXxUZe1zT4UTAussW0E7B1gDqTS2IZ203SbmElT0/GMGMQBTO1y8escevs8iuCXLXPVn
 N51ZrRsAyRqHXOJ+8BkcwQuA/Il2Baqb46e7jDVwxgJcQd52TTEO94QxzPbXOD/dYVec3VgtL
 ayy8xn5EYbolkzeXrCoE63TE8aZLRcc/5MYQHZWrlwAe3eET9pHL1O8Vy8czOyNZUn7fkozYf
 T+qOuVaANNdR6nBpjWUZsRpf5iWHeBfx6t6la+n+nWAbkg4AmUo9OzXkafkEEJQpNZsjNZpko
 U1EM4CBAe5J631uEj0hl+Au72IQQmwfa++SmJY/qTH10+0e3u+5NGQYQgGPtXNn7xz4e72iSx
 xPG+zz4uZkAczGzEPj17Ija8SZiGSQw1qybIYFBDftW1gikUKB8AaWmzQ2w71m7L71OAKC82j
 GfAkpxsXm2K59hbmLRqDEONSoLM+5RvoOKWck2r3I+FGzyzKCmgSN7StWlPUzKGNqv/XUFSKk
 WB5l0+3SFHgV4k6ufDKZ4CcosrKLAOzOggtdDMOVJqY2Q2shXjFtDIT/CDGL4XKKtMdH3yTo9
 Emrlx8NmF5DOV/iTn8bzyqNyco8k2VijxZawPTf4iRtTObqdiCcPEyvPJQL/YgYm05q+tYP9L
 qH+r0owuf1EvkjDi7+eTYMrwiunQ=
Received-SPF: pass client-ip=212.227.15.19; envelope-from=scdbackup@gmx.net;
 helo=mout.gmx.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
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
From: Thomas Schmitt via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Thomas Schmitt <scdbackup@gmx.net>, development@efficientek.com
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGksCgppIHdyb3RlOgo+ID4gaXQgaXMgcXVpdGUgc29tZSBodXJkbGUgdGhhdCBzb21lIG9mIHRo
ZSB0ZXN0cyBuZWVkIHRvIGJlIHJ1biBhcwo+ID4gc3VwZXJ1c2VyLgoKR2xlbm4gV2FzaGJ1cm4g
d3JvdGU6Cj4gWWVzLCBub3QgaWRlYWwuIEkgaGF2ZSBzcGVudCBhbiBlbWJhcnJhc3NpbmcgYW1v
dW50IG9mIHRpbWUgZGV2ZWxvcGluZwo+IHNjcmlwdHMgdGhhdCBkbyBhd2F5IHdpdGggd2l0aCBy
b290IHJlcXVpcmVtZW50LCBhbmQgaXQgd29ya3MuIFRoZSB3YXkKPiB0aGV5IGFyZSBhYmxlIHRv
IHJ1biB0aGUgcm9vdCByZXF1aXJlZCB0ZXN0cyBhcyBhbiB1bnByaXZpbGVnZWQgdXNlciBpcwo+
IGJ5IGNvbXBpbGluZyBhIHVzZXIgbW9kZSBsaW51eCBrZXJuZWwgYW5kIHJ1bm5pbmcgdGhlIHRl
c3RzIGluIHRoZSBVTUwKPiBwcm9jZXNzLiBXb3VsZCB5b3UgYmUgaW50ZXJlc3RlZCBpbiB0cnlp
bmcgb3V0IHRoZXNlIHNjcmlwdHM/CgpZZXMsIGlmIHlvdSBjYW4gZGVzY3JpYmUgdGhlIG5lY2Vz
c2FyeSBhY3Rpdml0aWVzIGZvciBhIGR1bW15IHdobyBzZW5kcwphIG1haWwgdHdpY2UgYmVjYXVz
ZSBhIGNvbXBsZXRlbHkgdW5yZWxhdGVkIG1haWwgY2F1c2VkIHByb3Rlc3RzIGJ5CnRoZSBtYWls
IHByb3ZpZGVyLgooSSBzdG9wcGVkIG15c2VsZiBmcm9tIHNlbmRpbmcgYSB0aGlyZCBtYWlsIHdp
dGggYW4gYXBvbG9neS4pCgoKPiA+IEkgd29uZGVyIHdoYXQgaGFwcGVuZWQgdG8gdGhlIGZpeGVz
IGZvciB0aGUgZmlsZSBsZWFrcyBvZgo+ID4gZ3J1Yl9jbWRfY3J5cHRvbW91bnQgd2hpY2ggd2Ug
ZGlzY3Vzc2VkIGluCj4gPiAgIGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9hcmNoaXZlL2h0bWwvZ3J1
Yi1kZXZlbC8yMDI0LTA5L21zZzAwMjIyLmh0bWwKCj4gSSBtZWFudCB0byBzZW5kIGEgdjIsIGJ1
dCBoYWRuJ3QgZ290dGVuIGFyb3VuZCB0byBpdC4gSXQgaXMgbm93IHNlbnQgYW5kCj4gbm93IHRo
YXQgdGhlIHNlY3VyaXR5IHBhdGNoZXMgYXJlIG91dCwgaG9wZWZ1bGx5IERhbmllbCB3aWxsIGJl
IGFibGUgdG8KPiBnZXQgdG8gdGhlbSBzb29uLgoKSSB3aWxsIHRyeSB0byByZW1lbWJlciB3aGF0
IHdlIGRpc2N1c3NlZCBhbmQgaG93IHRoZXNlIHRvcGljcyByZWZsZWN0CmluIHBhdGNoIHYyLgoK
CihJIHdpbGwgYWxzbyBoYXZlIHRvIHJldmlzaXQgbXkgcGF0Y2ggZnJvbSBsYXN0IHN1bW1lciB3
aGljaCB3YXMgbWVhbnQKdG8gbWFrZSBlcnJvciBtZXNzYWdlcyB2aXNpYmxlIGluIHRoZSB0ZXN0
cy4KV2hlbiB0ZXN0aW5nIGl0LCBpIHJhbiBpbnRvIHRoZSBncnViX2NtZF9jcnlwdG9tb3VudCBs
ZWFrcy4KClRoZSBwYXRjaCBpcyBhcmNoaXZlZCBhcwogIFtQQVRDSCAwLzJdIGdydWItZnN0ZXN0
OiBTaG93IGVycm9yIG1lc3NhZ2UgaWYgY29tbWFuZCBjYXVzZXMgZ3J1Yl9lcnJubwogIGh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9hcmNoaXZlL2h0bWwvZ3J1Yi1kZXZlbC8yMDI0LTA2L21zZzAwMTk3
Lmh0bWwKb2Ygd2hpY2ggdGhlIGZpcnN0IG1vdGl2YXRpbmcgcGFyYWdyYXBoIG9mIHRoZSBjb3Zl
ciBsZXR0ZXIgd2FzIGVhdGVuIGJ5CmdpdCBzZW5kLWVtYWlsIGFuZCBsYXRlciBhZGRlZCBieQog
IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9hcmNoaXZlL2h0bWwvZ3J1Yi1kZXZlbC8yMDI0LTA2L21z
ZzAwMjAxLmh0bWwKCkVzcGVjaWFsbHkgaSB3aWxsIGhhdmUgdG8gY29tcGFyZSBpdCB3aXRoIHlv
dXIgcmVjZW50IHBhdGNoIHNldAogIFtQQVRDSCB2NiAwLzZdIE1vcmUgbHMgaW1wcm92ZW1lbnRz
CiAgaHR0cHM6Ly9saXN0cy5nbnUub3JnL2FyY2hpdmUvaHRtbC9ncnViLWRldmVsLzIwMjUtMDMv
bXNnMDAwMTIuaHRtbAphbmQgY2hlY2sgd2hldGhlciBvdXIgcGF0Y2ggc2V0cyBvdmVybGFwLgop
CgoKSGF2ZSBhIG5pY2UgZGF5IDopCgpUaG9tYXMKCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
