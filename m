Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3A93DC52D7C
	for <grub-devel@archiver.kernel.org>; Sun, 18 Aug 2024 20:10:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sfmDj-0001FI-Fd; Sun, 18 Aug 2024 16:09:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sfmDh-0001Er-DJ
 for grub-devel@gnu.org; Sun, 18 Aug 2024 16:09:45 -0400
Received: from mout.gmx.net ([212.227.17.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sfmDf-00066K-GX
 for grub-devel@gnu.org; Sun, 18 Aug 2024 16:09:45 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
 s=s31663417; t=1724011777; x=1724616577; i=scdbackup@gmx.net;
 bh=CqjIDnp/JvMEcTYin85zAy3VpVclEIJiiaEraBen75w=;
 h=X-UI-Sender-Class:Date:From:To:Subject:Content-Type:Cc:
 References:In-Reply-To:Message-Id:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=RjjCJOW9q4PNbx896rmzjLbGoEXKeehkueHXYr5I8HgaoUfxBlAPKww24wjFdY42
 JvxOe0VU6kOGynaqAuoSq2kg4/RhzIj3HVoWK/gKhnxVy8WeGoxvrPwZLRXjnHHHp
 dyvFKgfWUeBjoCgbBFPtIw2IT5vjyOv8Ufo7NY7DQsRBWZnxhma8S/XDaYqH9VV4R
 bJMob2lRk+VqczkZUOAnIpaCHdSp255sN8iLNfXygGLmOZLJ6w+fy7+veqOn6mWaK
 ZWCn3GvkJpD1gN2+q6X/6OcS+nlXtT+DUA3C+Y2d46kL+qV6O9G5CH9G1JgqRTFw/
 qGOL6b7Ke2LV+8zIMw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from scdbackup.webframe.org ([91.8.161.246]) by mail.gmx.net
 (mrgmx105 [212.227.17.168]) with ESMTPSA (Nemesis) id
 1M4b1y-1sgKBS3Xq2-007R7I; Sun, 18 Aug 2024 22:09:36 +0200
Date: Sun, 18 Aug 2024 22:09:32 +0200
To: dkiper@net-space.pl
Subject: Re: [PATCH] tests: Let grub_cmd_cryptomount by default operate in
 /tmp rather than in /
References: <20240814115432.e52bcpw3qtaznhe2@tomti.i.net-space.pl>
In-Reply-To: <20240814115432.e52bcpw3qtaznhe2@tomti.i.net-space.pl>
Message-Id: <1633330877280052563@scdbackup.webframe.org>
X-Provags-ID: V03:K1:rpEuKgpB7kY3Ius1w3mOr/xluSx7DWrIC8tK00fjbM2aIcsMYEq
 dmlGuArUYeKKVFPJ+X7DbeKYGfAE+bp2xmUXW1C4xEpmCqkRyruiZVuTOdjotrwrA3ypx0Q
 sOxme03f8dG+k8lw/lfOnzQfxUK3gD1i7isswoabs6VB6uGg7pG/7R0d1Q1KncBUzXtzGE0
 2aqmlpWcO1J0zLbtD9eYQ==
UI-OutboundReport: notjunk:1;M01:P0:zqtrq/5S4qE=;74ZK64NfihOTtMhvUPD9U35+fds
 0+PpVWFNNwZheEhxpxTrthZKLVljaM/9QM+tUfAeyO0AwCYerSOc75uHav32eIQFkVXHmXnK3
 FAPlYTBaGvmeXuZeQTOqDRSmttIZzrrjPVZLYrqJng6Ro9emZp+26PB0DrDrcThDGlUg2iDeg
 tmxjWAYi8ARvB3boXnXQcOdjvVwX7uOV2y92DxGZsNlrNsLYbo/khnlMfU7dYaILY2qmNBVwn
 kMpsKlW68G/q1tVjaLJmN04IWdA1/HoPs/NEzgST+ycvmwnbGpSbjULybMHhqVFu//li6wdI6
 Wdq7Uo4AqscZmzGH6ULIS9VnBZOGDDX3YUtZSDyu4tN3uWo/sswHcxT0usWdSdvMi+39q6n9i
 g5draF0GNAWYFgG+wBxTNIzHFxA0Cs7hBo5OAvAxIvKAz4VQW5FowxAueSLNRq1gcdoM/gYNN
 FyyLRaiHvqWs+p1H/8SZL1zgGmgycdcs3WvWmVQukfPY4Lx8kHKrXdIFyZSLrCr7OMwkcXxFF
 EwSx5yodC4xznNsaklADCCRblBmCiv0NxMpFJ+HTnfuyEX+Wgs+CZNs/LOlOITbeB5KxI84Wg
 JIdUshGlboqi4QfX8HZ0Dn9WAJvCe3bgGzJVCSK2K6yZd0hhbcht8VRydPgc4TKf+LdD7B8M1
 AnjAEs6CpelJleRk2Zy1X79gfpIOc/PQ15SY7pRU6tV6ueCMM62D13+vcCulZwq4wr0jdK57O
 Sq0Amp5GuykcVtDzZqXqBzuDyhlt9Rdt8qla5RQxm7KzrwzqXHzkYF+18Gt28vPKAxoohfvpc
 Ub2I/TONyOH178WUGAmpq3t5wXuopX5fiETUNYIhje89MJod7wklkKG/zly/uv8D2EWkZTn9+
 xoSvWqIMdZ/RoJg==
Received-SPF: pass client-ip=212.227.17.21; envelope-from=scdbackup@gmx.net;
 helo=mout.gmx.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Cc: Thomas Schmitt <scdbackup@gmx.net>, phcoder@gmail.com,
 development@efficientek.com, grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGksCgp0aGUgc3VibWlzc2lvbiBvZiB2MiBpcyBoYW1wZXJlZCBieSB0aGUgZmFjdCB0aGF0IHRo
ZSBhcnRmdWwgY29tcG9zaXRpb24Kb2YgVE1QRElSIGluIHRlc3RzL2dydWJfY21kX2NyeXB0b21v
dW50LmluIGRvZXMgbm90IGluZmx1ZW5jZSB0aGUgd29ya2VyCnRlc3RzL3V0aWwvZ3J1Yi1zaGVs
bC1sdWtzLXRlc3Rlci5pbiBiZWNhdXNlIFRNUERJUiBpcyBub3QgZXhwb3J0ZWQuCgpTbyBncnVi
LXNoZWxsLWx1a3MtdGVzdGVyIGNyZWF0ZXMgaXRzIHdvcmtkaXJlY3RvcnkgZGlyZWN0bHkgaW4g
L3RtcApyYXRoZXIgdGhhbiBpbiAvdG1wLzE3MjQwMDg5MDYuTFVLUzFfdGVzdF9rZXlfZmlsZV93
aXRoX29mZnNldF9hbmRfc2l6ZS8gLgoKTW9yZSBwcm9ibGVtcyBzaG93IHVwOgotLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tCgpncnViLXNoZWxsLWx1a3MtdGVzdGVyIGRvZXMgX25vdF8gY2xlYW4gdXAuClRoYXQn
cyBiZWNhdXNlIGluIGEgcnVuIG9mCiAgbWFrZSBjaGVjayBURVNUUz1ncnViX2NtZF9jcnlwdG9t
b3VudAp0aGUgc2l0dWF0aW9uIGluIGZ1bmN0aW9uIGNsZWFudXAoKSBvZiBncnViLXNoZWxsLWx1
a3MtdGVzdGVyIGlzOgoKICBsdWtzdGVzdGRpcj0nL3RtcC9ncnViLXNoZWxsLWx1a3MtdGVzdGVy
LlMycmhtdUpKbGYnCiAgZGVidWc9JycKICBSRVQ9JycKICB7UkVUOi0xfT0nMScKClNvIHRoZSBj
b25kaXRpb24gaW4gdGhlIGZvbGxvd2luZyBpZi1jbGF1c2UgaXMgZmFsc2UgYmVjYXVzZSBbIDEg
LWVxIDAgXToKCiAgaWYgWyAteiAiJGRlYnVnIiBdICYmIFsgIiR7UkVUOi0xfSIgLWVxIDAgXTsg
dGhlbgogICAgICBybSAtcmYgIiRsdWtzdGVzdGRpciIgfHwgOgogIGZpCgphbmQgbm8gcm0gLXJm
IGhhcHBlbnMuCgpJIHJpZGRsZSBmcm9tIHdoZXJlIFJFVCBzaGFsbCBnZXQgaXRzIGV4cGVjdGVk
IGNvbnRlbnQgMC4KCi0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0KCkFmdGVyIGVhY2ggbWFrZSBjaGVjayByb3Vu
ZCwgYW5vdGhlciBzaW5nbGUgZGlyZWN0b3J5IGlzIGxlZnQ6CgogIC90bXAvdG1wLnlwMXoxMXBx
MncKCm9mIHRoZSBzYW1lIGFnZSBhcyB0aGUgZ3J1Yi1zaGVsbC1sdWtzLXRlc3RlciBkaXJlY3Rv
cmllcy4KSXQgc3RlbXMgZnJvbSB0aGlzIGdlc3R1cmUgaW4gZ3J1Yi1zaGVsbC1sdWtzLXRlc3Rl
ci5pbjoKCiAgIyBBZGQgZ29vZCBwYXNzd29yZCB0byBzZWNvbmQgc2xvdCBhbmQgY2hhbmdlIGZp
cnN0IHNsb3QgdG8gdW5jaGVja2VkIHBhc3N3b3JkCiAgY3NzY3JpcHQ9YG1rdGVtcCAiJHtUTVBE
SVI6LS90bXB9L3RtcC5YWFhYWFhYWFhYImAgfHwgZXhpdCA5OQoKSSBwcm92ZWQgdGhpcyBieSBj
aGFuZ2luZyAidG1wLlhYWFhYWFhYWFgiIHRvICJ0bXBfY3NzLlhYWFhYWFhYWFgiIGFuZAp0aGVu
IGdldHRpbmcgIC90bXAvdG1wX2Nzcy41d1JZaDRDVWFMIC4KCi0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0KCkFu
b3RoZXIgcHJvYmxlbSBpcyB0aGF0IHRoZSB0ZXN0IGxlYXZlcyBlbXB0eSBkaXJlY3RvcmllcyBv
ZiB0aGUgZm9ybQoKICAvdG1wL2dydWItc2hlbGwuMmpXTkhFaHBBMgoKKHdoaWNoIGFsc28gZW5k
IHVwIGluIFRNUERJUiBpZiBpdCBpcyBleHBvcnRlZCkuCgotLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tCgpTbyBp
IHdpbGwgaGF2ZSB0byBpbnZlc3RpZ2F0ZSBtb3JlIC4uLiBhbmQgd291bGQgbm90IG1pbmQgaWYg
b3RoZXJzCndvdWxkIHRha2UgdGhpcyBpc3N1ZSBvdXQgb2YgbXkgaGFuZHMuCgoKSGF2ZSBhIG5p
Y2UgZGF5IDopCgpUaG9tYXMKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0
cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
