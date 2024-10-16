Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2D1BCD2A52F
	for <grub-devel@archiver.kernel.org>; Wed, 16 Oct 2024 16:50:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t17E1-000115-V2; Wed, 16 Oct 2024 12:50:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudeep.holla@arm.com>)
 id 1t16Wr-0007u4-QG
 for grub-devel@gnu.org; Wed, 16 Oct 2024 12:05:41 -0400
Received: from foss.arm.com ([217.140.110.172])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <sudeep.holla@arm.com>) id 1t16Wp-0004yb-Mm
 for grub-devel@gnu.org; Wed, 16 Oct 2024 12:05:41 -0400
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
 by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 321AC497;
 Wed, 16 Oct 2024 09:06:06 -0700 (PDT)
Received: from bogus (e133711.arm.com [10.1.196.55])
 by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 4B1D43F71E;
 Wed, 16 Oct 2024 09:05:35 -0700 (PDT)
Date: Wed, 16 Oct 2024 17:05:32 +0100
From: Sudeep Holla <sudeep.holla@arm.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org, alec.r.brown@oracle.com, jan.setjeeilers@oracle.com,
 phcoder@gmail.com, pjones@redhat.com, mate.kukri@canonical.com,
 ross.philipson@oracle.com
Subject: Re: [PATCH] nx: Rename GRUB_DL_ALIGN to DL_ALIGN
Message-ID: <Zw_kTLBxnLLCepKZ@bogus>
References: <20241016130417.9780-1-daniel.kiper@oracle.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20241016130417.9780-1-daniel.kiper@oracle.com>
Received-SPF: pass client-ip=217.140.110.172;
 envelope-from=sudeep.holla@arm.com; helo=foss.arm.com
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 16 Oct 2024 12:50:16 -0400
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

T24gV2VkLCBPY3QgMTYsIDIwMjQgYXQgMDM6MDQ6MTdQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IFJlbmFtZSBoYXMgYmVlbiBza2lwcGVkIGJ5IG1pc3Rha2UgaW4gdGhlIG9yaWdpbmFs
IGNvbW1pdC4KPiAKPiBGaXhlczogOTQ2NDljMDI2IChueDogU2V0IHBhZ2UgcGVybWlzc2lvbnMg
Zm9yIGxvYWRlZCBtb2R1bGVzKQoKRml4ZXMgdGhlIGJ1aWxkIG9uIGFhcmNoNjQvYXJtNjQgZm9y
IG1lLgoKVGVzdGVkLWJ5OiBTdWRlZXAgSG9sbGEgPHN1ZGVlcC5ob2xsYUBhcm0uY29tPgoKLS0g
ClJlZ2FyZHMsClN1ZGVlcAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
