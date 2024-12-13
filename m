Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4DF81E77182
	for <grub-devel@archiver.kernel.org>; Fri, 13 Dec 2024 02:23:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tLvKO-0000w3-TU; Thu, 12 Dec 2024 21:22:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nuxi@vault24.org>) id 1tLvKI-0000nz-DT
 for grub-devel@gnu.org; Thu, 12 Dec 2024 21:22:48 -0500
Received: from pinero.vault24.org ([69.164.212.126])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <nuxi@vault24.org>) id 1tLvK9-0008Mk-R5
 for grub-devel@gnu.org; Thu, 12 Dec 2024 21:22:45 -0500
Received: from feynman.vault24.org (unknown [IPv6:2601:40f:4000:c7d8::14])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by pinero.vault24.org (Postfix) with ESMTPS id 090E260AF;
 Thu, 12 Dec 2024 21:22:30 -0500 (EST)
Received: by feynman.vault24.org (Postfix, from userid 1000)
 id 7C57069C4F; Thu, 12 Dec 2024 21:22:29 -0500 (EST)
Date: Thu, 12 Dec 2024 21:22:29 -0500
From: Jon DeVree <nuxi@vault24.org>
To: Eric Sandeen <sandeen@redhat.com>
Cc: grub-devel@gnu.org,
 "linux-xfs@vger.kernel.org" <linux-xfs@vger.kernel.org>,
 Anthony Iliopoulos <ailiop@suse.com>,
 Marta Lewandowska <mlewando@redhat.com>,
 Andrey Albershteyn <aalbersh@redhat.com>
Subject: Re: [PATCH GRUB] fs/xfs: fix large extent counters incompat feature
 support
Message-ID: <Z1uaZbUUptETLjWH@feynman.vault24.org>
Mail-Followup-To: Eric Sandeen <sandeen@redhat.com>, grub-devel@gnu.org,
 "linux-xfs@vger.kernel.org" <linux-xfs@vger.kernel.org>,
 Anthony Iliopoulos <ailiop@suse.com>,
 Marta Lewandowska <mlewando@redhat.com>,
 Andrey Albershteyn <aalbersh@redhat.com>
References: <985816b8-35e6-4083-994f-ec9138bd35d2@redhat.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <985816b8-35e6-4083-994f-ec9138bd35d2@redhat.com>
Received-SPF: pass client-ip=69.164.212.126; envelope-from=nuxi@vault24.org;
 helo=pinero.vault24.org
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

T24gV2VkLCBEZWMgMDQsIDIwMjQgYXQgMDc6NTA6MjggLTA2MDAsIEVyaWMgU2FuZGVlbiB3cm90
ZToKPiBXaGVuIGxhcmdlIGV4dGVudCBjb3VudGVyIC8gTlJFWFQ2NCBzdXBwb3J0IHdhcyBhZGRl
ZCB0byBncnViLCBpdCBtaXNzZWQKPiBhIGNvdXBsZSBvZiBkaXJlY3QgcmVhZHMgb2YgbmV4dGVu
dHMgd2hpY2ggbmVlZCB0byBiZSBjaGFuZ2VkIHRvIHRoZSBuZXcKPiBOUkVYVDY0LWF3YXJlIGhl
bHBlciBhcyB3ZWxsLiBXaXRob3V0IHRoaXMsIHdlJ2xsIGhhdmUgbWlzLXJlYWRzIG9mIHNvbWUK
PiBkaXJlY3RvcmllcyB3aXRoIHRoaXMgZmVhdHVyZSBlbmFibGVkLgo+IAo+IChUaGUgbGFyZ2Ug
ZXh0ZW50IGNvdW50ZXIgZml4IGxpa2VseSByYWNlZCBvbiBtZXJnZSB3aXRoCj4gMDczMThlZTdl
ICgiZnMveGZzOiBGaXggWEZTIGRpcmVjdG9yeSBleHRlbnQgcGFyc2luZyIpIHdoaWNoIGFkZGVk
IHRoZSBuZXcKPiBkaXJlY3QgbmV4dGVudHMgcmVhZHMganVzdCBwcmlvciwgY2F1c2luZyB0aGlz
IGlzc3VlLikKPiAKPiBGaXhlczogYWE3YzEzMjI2NzFlICgiZnMveGZzOiBBZGQgbGFyZ2UgZXh0
ZW50IGNvdW50ZXJzIGluY29tcGF0IGZlYXR1cmUgc3VwcG9ydCIpCj4gU2lnbmVkLW9mZi1ieTog
RXJpYyBTYW5kZWVuIDxzYW5kZWVuQHJlZGhhdC5jb20+CgpHb29kIGNhdGNoLgoKUmV2aWV3ZWQt
Ynk6IEpvbiBEZVZyZWUgPG51eGlAdmF1bHQyNC5vcmc+CgotLSAKSm9uCkRvZ2UgV3JhbmdsZXIK
WCg3KTogQSBwcm9ncmFtIGZvciBtYW5hZ2luZyB0ZXJtaW5hbCB3aW5kb3dzLiBTZWUgYWxzbyBz
Y3JlZW4oMSkgYW5kIHRtdXgoMSkuCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
