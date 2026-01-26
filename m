Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B4690CF65CF
	for <grub-devel@archiver.kernel.org>; Mon, 26 Jan 2026 10:14:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vkJbB-0006Sv-6U; Mon, 26 Jan 2026 05:13:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kraxel@redhat.com>) id 1vkJbA-0006Sc-Bl
 for grub-devel@gnu.org; Mon, 26 Jan 2026 05:13:32 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kraxel@redhat.com>) id 1vkJb8-0007DH-83
 for grub-devel@gnu.org; Mon, 26 Jan 2026 05:13:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1769422408;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=3/abZGuMaIQ1MwYS/tNLmDGzO1A6sf243b0djZanuqM=;
 b=YytYmoRua+ThlufamCETrDVKgvlD/ZqBbEkn7yP9VdDl43wt6etgy0XgRBI+iz3x6shPq9
 i7D7002UhH8PvazgYJgEA0tyInS1huz7GZXSoBu2/IMDfs52zDSDyEACdy9oKckEPPCFjP
 90eUWzRM/PuSnISR7tGZNXozs1ZwSdY=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-351-Yu4RXGVPN5yGanMPUoYHGw-1; Mon,
 26 Jan 2026 05:13:20 -0500
X-MC-Unique: Yu4RXGVPN5yGanMPUoYHGw-1
X-Mimecast-MFC-AGG-ID: Yu4RXGVPN5yGanMPUoYHGw_1769422399
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 9F2CC19775A4; Mon, 26 Jan 2026 10:13:19 +0000 (UTC)
Received: from sirius.home.kraxel.org (unknown [10.45.225.232])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 5850C30001A7; Mon, 26 Jan 2026 10:13:19 +0000 (UTC)
Received: by sirius.home.kraxel.org (Postfix, from userid 1000)
 id E96951800634; Mon, 26 Jan 2026 11:13:16 +0100 (CET)
Date: Mon, 26 Jan 2026 11:13:16 +0100
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] 00_header: Omit loading efi_uga on non-x86 EFI platforms
Message-ID: <aXc8h9HUaxSRsq1i@sirius.home.kraxel.org>
References: <20260126081924.271609-1-mchang@suse.com>
MIME-Version: 1.0
In-Reply-To: <20260126081924.271609-1-mchang@suse.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 4et-nQsJCUHB9w0hm2kD98wB_yKOqe1gaEUyA3M5PbI_1769422399
X-Mimecast-Originator: redhat.com
Content-Disposition: inline
Received-SPF: pass client-ip=170.10.129.124; envelope-from=kraxel@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.01,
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
From: Gerd Hoffmann via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gerd Hoffmann <kraxel@redhat.com>, Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

ICBIaSwKCj4gSG93ZXZlciB0aGUgZWZpX3VnYSBtb2R1bGUgaXMgb25seSBlbmFibGVkIGZvciB4
ODZfNjQtZWZpIGFuZCBpMzg2LWVmaS4KPiBUaGUgc2NyaXB0IHNob3VsZCB0aGVyZWZvcmUgY2hl
Y2sgdGhlIENQVSB0YXJnZXQgYmVmb3JlIGF0dGVtcHRpbmcgdG8KPiBsb2FkIGl0LgoKT3IganVz
dCByZW1vdmUgZWZpX3VnYT8KCnRpYW5vY29yZSBoYXMgcmVtb3ZlZCB1Z2Egc3VwcG9ydCBmcm9t
IHRoZSBzb3VyY2UgdHJlZSBsYXN0IHllYXIsIG5vdGluZwp0aGF0ICJUaGUgVUdBIEkvTyBhbmQg
RHJhdyBwcm90b2NvbHMgYXJlIGRlcHJlY2F0ZWQgc2luY2UgVUVGSSAyLjAgd2FzCmludHJvZHVj
ZWQiLiAgVUVGSSAyLjAgc3BlYyB3YXMgcmVsZWFzZWQgaW4gSmFudWFyeSAyMDA2LgoKaHR0cHM6
Ly9naXRodWIuY29tL3RpYW5vY29yZS9lZGsyL3B1bGwvMTEyMDAKCnRha2UgY2FyZSwKICBHZXJk
CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
