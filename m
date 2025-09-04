Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D1C6CCA1002
	for <grub-devel@archiver.kernel.org>; Thu,  4 Sep 2025 12:52:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uu9RG-00058J-TC; Thu, 04 Sep 2025 08:51:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tsoome@me.com>) id 1uu7XX-00044H-Pv
 for grub-devel@gnu.org; Thu, 04 Sep 2025 06:50:03 -0400
Received: from p-west2-cluster2-host7-snip4-10.eps.apple.com ([57.103.68.253]
 helo=outbound.mr.icloud.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tsoome@me.com>) id 1uu7XV-0002oz-DF
 for grub-devel@gnu.org; Thu, 04 Sep 2025 06:50:03 -0400
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-west-2a-60-percent-8 (Postfix) with ESMTPS id
 60E0718001C6; Thu,  4 Sep 2025 10:49:54 +0000 (UTC)
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=me.com; s=1a1hai;
 bh=+3yEuBJKvaAzRLxfDtZ6SBoCPIGZbZxh2rQjEIyXNyA=;
 h=Content-Type:Mime-Version:Subject:From:Date:Message-Id:To:x-icloud-hme;
 b=aHPFJTSv+COyk+e9IP4PsIiQA39Iz3gLNp/nROdONVA7aEueE2+dqL6CJb7WmnG3KA7LZqfivC6/TN6GwiHjySHJiWDcFMEGa6Ydci8z1WCmyIZj2iHSWtjh20guLVEqFytkPh8AnTvLYbN8kwVNaVRD/OOBf48tXhy/m1vddeRWUFsfdjIXM6hG/z+wTnh3quzVZudQNxIhHEpqYL2V3SSQ5AlwGHY4BOTsTv/YdIvjpid84ztKg1zpvLbpRGGJEDiu2zEHZxvsPNiHzW7Y2GDpIrvtqleMIQNLa1DJFOV4ui39RNSwzlgj7ROf0rEwgrT3xtkAsS2MFFOvmJygDQ==
Received: from smtpclient.apple (mr-asmtp-me-k8s.p00.prod.me.com
 [17.57.152.38])
 by p00-icloudmta-asmtp-us-west-2a-60-percent-8 (Postfix) with ESMTPSA id
 CA12618001F2; Thu,  4 Sep 2025 10:49:52 +0000 (UTC)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.700.81\))
Subject: Re: BUG: Bisection finished: Re: Cannot boot from IA32 system a 64bit
 x86_64 kernel.
In-Reply-To: <da65d6cb-eee2-43df-8af6-186f78a2b1d6@googlemail.com>
Date: Thu, 4 Sep 2025 13:49:40 +0300
Message-Id: <61B3940B-84BF-485C-BEEC-2CC670B0816C@me.com>
References: <05f4c4e7-6d2e-4c91-b7ba-80ff21b16fdd@googlemail.com>
 <b6fb1de4-1b8e-4e48-a099-67b885813d67@googlemail.com>
 <20250902235516.779ab31a@crass-HP-ZBook-15-G2>
 <98b4d1c4-1927-450b-a3a8-044819fb1a34@googlemail.com>
 <CAAfJHto7_tA-eJzzSUOcYt=to5PGZU19p-k-q107ceTs25g3LQ@mail.gmail.com>
 <da65d6cb-eee2-43df-8af6-186f78a2b1d6@googlemail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3826.700.81)
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTA0MDEwNyBTYWx0ZWRfXwiRiHYeOREKc
 aOAdpPIAM7xV3fxgUkcedIjLj+UUURFmo42o+wo9BmMcG8M3NbJZTWptbIhWu2pgXXZiLQNcgVQ
 JT5QBxnr3LqwfejyogZkyrJVrXIuTUKH/i54ghbk3uKSMW62lPQ9ALXOQdHjS/0BL1JXmRtrvGH
 kmynK5qZ4nOl16JFUkWQTpvNG1iy4BZ9z2fWgJ0DNb+Ve3sRuOn3WOfvi7KTQEJpDVg1I7OdDnF
 LG7ZwnJEhgAk13b9qll4FMKPvzN+KdHbmWYiV4TCBnWRDrZpSeknjgkk4y1BsFQx+pBJTy4YE=
X-Proofpoint-GUID: yyoMnqxFpmnel_l-Is6lcX6ihZ1AH6-t
X-Proofpoint-ORIG-GUID: yyoMnqxFpmnel_l-Is6lcX6ihZ1AH6-t
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-09-04_04,2025-08-28_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 malwarescore=0 mlxscore=0 spamscore=0 adultscore=0
 phishscore=0 bulkscore=0
 mlxlogscore=958 clxscore=1011 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.22.0-2506270000 definitions=main-2509040107
X-JNJ: AAAAAAABInVX4zm71ZM7Q3PZ2YLnHfcJXHnxfM0eCzQZ4Myok/biklhs2w0p+UkDTimGigETtfgMgJ0Ll8C76aW7jTBuZtnyYOlSlroCYiIVbu25o30uWZjACP139oWiSJymBMMkEL04zq3bQFnjc9JNh2qJKSra1lLTfAA5bO5egBbRL491V76gS03WMz1I8W1k12JFO6o3Oj/67lCKdVlYd96lSw/rXk959cN8A0/1faXZDZtpdEFEdoAjTlxshF+NaDVY3ynNbhOX/zwe2VUfKfmZsTfptop6Lkzmf8VRQsLZdm5qqkXwupYsoYjO4PaUR2ltyP5rlQuoxKDy8pGC0UBb/IgGpZARHcmapQTLAPTw+98cYPMvnueJpX32rwHwXubTREXxcnlj4LKpp4ip33q2nc2KZRIGA/KAyeioYK/rVbiqTsgP3RWT7UhMtjwW3cTT8wfdTtQijxUqLEmrfAqeN5HlD5tRROVpbgVOpGeB3CEMrI8kcXwxI8GvkZhjX8Nb04O9gbazXl1qDrT1pM9QyvH6UHgWiMO0aQF9OFwsiFty+BVgzXJSDxnc5MQDtB+Ec3nEqAOMQa/f0ag1RgTdcVTJ6K43X5MmuqYi59KjB/1jhEX1AjqX5L2j8c7ro7pOpBeD
Received-SPF: pass client-ip=57.103.68.253; envelope-from=tsoome@me.com;
 helo=outbound.mr.icloud.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 04 Sep 2025 08:51:41 -0400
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
From: Toomas Soome via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Toomas Soome <tsoome@me.com>, Mate Kukri <mate.kukri@canonical.com>,
 Tobias Powalowski <tobias.powalowski@googlemail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Cgo+IE9uIDQuIFNlcCAyMDI1LCBhdCAxMzowNSwgVG9iaWFzIFBvd2Fsb3dza2kgdmlhIEdydWIt
ZGV2ZWwgPGdydWItZGV2ZWxAZ251Lm9yZz4gd3JvdGU6Cj4gCj4gQW0gMDQuMDkuMjUgdW0gMTE6
NTcgc2NocmllYiBNYXRlIEt1a3JpOgo+PiBBcmUgeW91IHJlYWxseSBydW5uaW5nIG9uIDMyLWJp
dCBJQTMyIFVFRkk/IEJlY2F1c2UgdGhhdCBpcyBsZWdhY3kgYW5kCj4+IGRlcHJlY2F0ZWQgYW5k
IHJ1bnMgd2l0aCBwYWdpbmcgZGlzYWJsZWQgYW5kIG5ldmVyIGhhZCBub3IgZXZlciB3aWxsCj4+
IGhhdmUgTlggc3VwcG9ydC4KPj4gCj4+IFNvIGl0IHNob3VsZCBwcm9iYWJseSBoYXZlIE5YIGNv
bXBpbGVkIG91dCBpbiBHUlVCIGFueXdheXMsIEkgZG9uJ3QKPj4gdGhpbmsgYW55IFVFRkkgZ3J1
YiBtYWludGFpbmVycyB0ZXN0IDMyLWJpdCBJQTMyIFVFRkkgdGhlc2UgZGF5cwo+PiBiZWNhdXNl
IGl0IGlzIGEgZGVhZCBwbGF0Zm9ybS4KPj4gCj4gV2VsbCB0aGVyZSBhcmUgc3RpbGwgc29tZSBv
bGQgIGJvYXJkcyB3aXRoIHN1Y2ggc2V0dXBzIG91dCB0aGVyZS4KPiAKPiBJIGRvbid0IG93biBh
bnkgb2YgdGhvc2UgcGh5c2ljYWxseSwgc28gbXkgb25seSB3YXkgdG8gdGVzdCB0aGlzIGZvciBh
cmNoYm9vdCBpcyB0aGUgcWVtdSB3YXkuCj4gCj4gRURLMiBPVk1GIHdpdGggcWVtdS14ODZfNjQt
c3lzdGVtLiBNeSBwcm9qZWN0IGFuZCBBcmNoIExpbnV4IGl0c2VsZiBzdXBwb3J0cyB4ODZfNjQg
bWFjaGluZXMgZnJvbSAyMDA3IHVwIHRvIG5vdy4KPiAKPiBJIHRoaW5rIHNvbWUgcG9wdWxhciBT
dXJmYWNlIG9yIEludGVsIE1hY3MgaGFkIHRoaXMgY29tYmluYXRpb24gb2YgVUVGSS0zMiBhbmQg
bm90IFVFRkktNjQuCj4gCj4gU3VyZSBpbiB0aGUgZnV0dXJlLCBJJ2xsIHN0cmlwIG91dCB0aGUg
VUVGSSBNSVggTU9ERSBhbmQgSSBkb24ndCBoYXZlIHRvIGNhcmUgYWJvdXQgaXQgYW55bW9yZS4K
PiAKCmZpcnN0IGludGVsIGJhc2VkIG1hY3MgYXJlIHJlcG9ydGVkLCBidXQgYWxzbyBmb3IgZXhh
bXBsZSBsZW5vdm8gTUlJWDMwMCB3aXRoIGludGVsIGF0b20gQ1BVIHdhcyBydW5uaW5nIEVGSTMy
IGFuZCBjcHUgd2FzIGNhcGFibGUgb2YgbG9uZyBtb2RlLiBIb3BlZnVsbHkgaXRzIGFsbCBkZWFk
IGZvciBub3c7KQoKcmdkcywKdG9vbWFzCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
