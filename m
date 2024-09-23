Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1DE86CF9C72
	for <grub-devel@archiver.kernel.org>; Mon, 23 Sep 2024 16:36:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ssm2w-0004CR-8O; Mon, 23 Sep 2024 12:36:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1ssm2r-00041C-Nz
 for grub-devel@gnu.org; Mon, 23 Sep 2024 12:36:17 -0400
Received: from mout.gmx.net ([212.227.17.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1ssm2p-0002O4-HV
 for grub-devel@gnu.org; Mon, 23 Sep 2024 12:36:17 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
 s=s31663417; t=1727109369; x=1727714169; i=scdbackup@gmx.net;
 bh=hYWQooQ1KAaRU6szm5eokztL+OTLw46YKT9XKbanhw4=;
 h=X-UI-Sender-Class:Date:From:To:Subject:Content-Type:
 Content-Transfer-Encoding:Cc:References:In-Reply-To:Message-Id:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=hiFCv+2xmRq/WctZsHgkbQf3jJ+P2/OOZ0SulGajFRSF/6Xgx9bygfSuGyJ23sbM
 SvgWAOci6h0gl99tl04RrzP04qkEejncs3q66HY6KMSwVTAS16M3fRxZut6dyETcy
 kFdiHtCNk9rqwX/bKIgG5cfxe3jOVMfwvTejVWns3Oz5HNqSNsq+rAebUWeSGq+wC
 15EVMLHN1SGQ1p89exQEbcZQMiYGiIOuJDF1DxRyaAUQxIo+IC/qPqRYsJzkfXb6d
 j52snYkYuPj8UxxiF1YcHtLhV2sLQVmZn04LNjB0ONJfYP3ma9TwOgPnhWWty54Mq
 upZeC0BblXhNga+jbg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from scdbackup.webframe.org ([91.8.171.193]) by mail.gmx.net
 (mrgmx105 [212.227.17.168]) with ESMTPSA (Nemesis) id
 1MFbVu-1sjRId0Lew-005NpW; Mon, 23 Sep 2024 18:36:09 +0200
Date: Mon, 23 Sep 2024 18:36:04 +0200
To: grub-devel@gnu.org
Subject: Re: [PATCH 1/4] tests/util/grub-shell-luks-tester: Add missing line
 to create RET variable in cleanup
References: <0bb35ed0f4793759cffe903955cb59381358ee42.1727070469.git.development@efficientek.com>
In-Reply-To: <0bb35ed0f4793759cffe903955cb59381358ee42.1727070469.git.development@efficientek.com>
Message-Id: <1515930754093681440@scdbackup.webframe.org>
X-Provags-ID: V03:K1:yx+IQWWGTiMy2t5Gz20aJaFUZLpdyeKXAHxsH+G1GK4W42Qj04G
 h6ICJOQItkRuCjftd+SXTQgN4t5LaYQM5VkG0AGHLdoWiJ8R+hRV+XsDojr0mqdWmlqtSvU
 8Jk7W0sSiDa4q5GpEpXDzfSZk/ffi6BlOx9q3Z19+2zrgQD9aig3jOxFFVQzdiG2RdJ0WA2
 u9wkLc+k+lkbvOyo3T51Q==
UI-OutboundReport: notjunk:1;M01:P0:CylLtR2mAcA=;LKFw5PdigOWnrzr0DpnGGhEiXhK
 maKnmkX9KM2ZNJzdQAM9qgoN2Qsazay0AM5XajQgt+A5viMr+yUOVAxGjkRwzL6fy8Qq8YSZc
 9n8guZtOf7spk4oNvn6e/pdVStnJbt8iwjFn3NiqxQyFDXxeRKcg2grVUdrElfNkpfUBQSWBX
 WKxurmsKWDJIgushnsdbT1EUdFsrdeNF81vgRbIhRO+p9/tqHG6vQBppiU0N/fcWNqrWfDq3V
 z5po+QeMUEZuiAyFDFfIPafmTHHb5vfFNYY43YwdbHYr0Ib8qDIqoacaimwdUwZi/8xAqvaJL
 lEdHEq9qNi5fWRrIyo230XmJ8nHrVsP0BxV8sqDEX5/dhCPu+mr6o3QC5f7sQRJkedPpNgBkF
 utZeb8A6gPgeRqxzRjJ8fO4q+uyY5TCVOs9jNE/Psdg9XcRclDF1uxeTpjSkqFlc8Lo3DTitV
 O4unqcL7x6r7YCtfkwalX/FQRDLerg41fLJAasnGpbERqriXzHN5lYOkbbt49uQDZIl0z+vyx
 tOn71DN++BwrH43emnyOWcoBnBvrhJeXQA+IMWFAER+xJteWorSeGL2kNU930tRBtGGtDWldt
 HBmGT2YTCFwKUlhfU2Ad7GW9cfSy7/UUeHMUmnS0rX8NjtHwsDxYveS2AFEYE0t0QucjbzUA/
 4JJ/PjVAJprB80p3lligQuSIOG//RyDynVIXQUO2JAZuEhoWDv7V4rB8Gu8srPvDyhFVs/Gh9
 5fPb38po+BQOhgfnB/Lp0snmuz0nY6+gTMg+qZdSwJkCyhb6PeCJYy1zfP7j5nci/tjSU+M/y
 ItE0ffFqys53ZeA0ib2zv1F41DlNCssRVwIhzEnMt9iHqD5DbJB2aS47FoFq19FWSL/RZMWRf
 +rgjvab8y4x3+pA==
Received-SPF: pass client-ip=212.227.17.21; envelope-from=scdbackup@gmx.net;
 helo=mout.gmx.net
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.928,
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
Cc: Thomas Schmitt <scdbackup@gmx.net>, development@efficientek.com,
 daniel.kiper@oracle.com, phcoder@gmail.com
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGksCgooYWRkaW5nIFZsYWRpbWlyIFNlcmJpbmVua28gdG8gQ2MpCgpHbGVubiBXYXNoYnVybiB3
cm90ZToKPiAtLS0gYS90ZXN0cy91dGlsL2dydWItc2hlbGwtbHVrcy10ZXN0ZXIuaW4KPiArKysg
Yi90ZXN0cy91dGlsL2dydWItc2hlbGwtbHVrcy10ZXN0ZXIuaW4KPiBAQCAtMTQzLDYgKzE0Myw3
IEBAIGZpCj4KPiAgIyBNYWtlIHN1cmUgdGhhdCB0aGUgZG0tY3J5cHRvIGRldmljZSBpcyBzaHV0
ZG93bgo+ICBjbGVhbnVwKCkgewo+ICsgICAgUkVUPSQ/Cj4gICAgICBpZiBbIC1lICIkbHVrc2Rl
diIgXTsgdGhlbgo+ICAgICAgICAgIGNyeXB0c2V0dXAgY2xvc2UgIiRsdWtzZGV2Igo+ICAgICAg
ZmkKClRoZSBjaGFuZ2UgaXRzZWxmIGxvb2tzIGdvb2QgdG8gbWUuCgoKQnV0IGkgdGhpbmsgdGhh
dCB0aGVyZSBpcwogIHNldCAtZQptaXNzaW5nIGluCiAgdGVzdHMvdXRpbC9ncnViLXNoZWxsLWx1
a3MtdGVzdGVyLmluCmFuZCBwb3NzaWJseSBpbgogIHRlc3RzL2dydWJfY21kX2NyeXB0b21vdW50
LmluCgpBdCBsZWFzdCBpbnNlcnRlZCBjb21tYW5kczoKICBlY2hvICJncnViX2NtZF9jcnlwdG9t
b3VudC5pbjogJChzZXQgLW8gfCBncmVwIGVycmV4aXQpIgogIGVjaG8gImdydWItc2hlbGwtbHVr
cy10ZXN0ZXIuaW46ICQoc2V0IC1vIHwgZ3JlcCBlcnJleGl0KSIgPj4vdG1wL2dydWItc2hlbGwt
bHVrcy10ZXN0ZXIuZXJyZXhpdC5sb2cKc2F5IGluIGdydWJfY21kX2NyeXB0b21vdW50LmxvZyBh
bmQgZ3J1Yi1zaGVsbC1sdWtzLXRlc3Rlci5lcnJleGl0LmxvZzoKICBncnViX2NtZF9jcnlwdG9t
b3VudDogZXJyZXhpdCAgICAgICAgICAgb2ZmCiAgZ3J1Yi1zaGVsbC1sdWtzLXRlc3Rlci5pbjog
ZXJyZXhpdCAgICAgICAgICAgICAgb2ZmCgpUaGUgbmVpZ2hib3JzIG9mIGdydWItc2hlbGwtbHVr
cy10ZXN0ZXIuaW4gaGF2ZSBzdWNoIGEgInNldCAtZSI6CiAgdGVzdHMvdXRpbC9ncnViLWZzLXRl
c3Rlci5pbgogIHRlc3RzL3V0aWwvZ3J1Yi1zaGVsbC10ZXN0ZXIuaW4KICB0ZXN0cy91dGlsL2dy
dWItc2hlbGwuaW4KCk1hbnkgdGVzdHMvKi5pbiBoYXZlIGl0IHRvby4gU28gaSBwcm9wb3NlIHRv
IGFkZCBpdCB0bwogIHRlc3RzL2dydWJfY21kX2NyeXB0b21vdW50LmluCmFzIHdlbGwuCgoKSSBj
YW1lIHRvIHRoaXMgd2hpbGUgdHJ5aW5nIHdoZXRoZXIgaXQgaXMgaXQgZ3VhcmFudGVlZCB0aGF0
ICIkPyIgaXMKYWx3YXlzIG1lYW5pbmdmdWwsIGdpdmVuIHRoZSBmYWN0IHRoYXQgY2xlYW51cCgp
IGNhbiBiZSBjYWxsZWQgZnJvbQp2YXJpb3VzIHBsYWNlcyBpbiB0aGUgc2NyaXB0IGJ5CiAgdHJh
cCBjbGVhbnVwIEVYSVQgSU5UIFRFUk0gS0lMTCBRVUlUCgpNeSBleHBlcmltZW50IHdhcyB0byBw
cmVzcyBDdHJsK0Mgd2hpbGUgdGhpcyBzaGVsbCBjb2RlIHdhcyBzbGVlcGluZwoKICBjbGVhbnVw
KCkgewogICAgUkVUPSQ/CiAgICBlY2hvICJSRVQ9JFJFVCIKICB9CiAgdHJhcCBjbGVhbnVwIEVY
SVQgSU5UIFRFUk0gS0lMTCBRVUlUCiAgc2xlZXAgMTAKICBscyAvbm90ZXhpc3RpbmcKCkkgZ290
IHR3byBvdXRwdXQgbGluZXM6CgogIFJFVD0xMzAKICBSRVQ9MgoKU28gd2l0aG91dCAic2V0IC1l
IiBjbGVhbnVwKCkgY2FuIGJlIGNhbGxlZCBtb3JlIHRoYW4gb25jZS4KSSB0aGluayB0aGF0IGdy
dWItc2hlbGwtbHVrcy10ZXN0ZXIuaW4gZG9lcyBub3QgZXhwZWN0cyB0aGlzLgoKCkhhdmUgYSBu
aWNlIGRheSA6KQoKVGhvbWFzCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0
dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
