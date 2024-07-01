Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 53A65C2BD09
	for <grub-devel@archiver.kernel.org>; Mon,  1 Jul 2024 18:41:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sOLxs-0004aY-Lz; Mon, 01 Jul 2024 14:41:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sOLxk-0004Zm-Je
 for grub-devel@gnu.org; Mon, 01 Jul 2024 14:41:17 -0400
Received: from mout.gmx.net ([212.227.15.15])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sOLxh-0001Q4-1f
 for grub-devel@gnu.org; Mon, 01 Jul 2024 14:41:16 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
 s=s31663417; t=1719859270; x=1720464070; i=scdbackup@gmx.net;
 bh=K20bj0NnGD2M2/17vaTZY1Pk6Z9+6jjryrYmqtRZVn4=;
 h=X-UI-Sender-Class:Date:From:To:Subject:Content-Type:References:
 In-Reply-To:Message-Id:cc:content-transfer-encoding:content-type:
 date:from:message-id:mime-version:reply-to:subject:to;
 b=ns8LREl4t2iLMpQeoNI0zma3STiE4dhUTEuh/Q9oTRM3ITpM18Q9D1m4yoFhrG8V
 2M/RxXxri2y3cQlJadiTWB6tanNoANjuGSVZ5TCcdiztrUi/uWRWxVmYmvegxoNre
 pbnx8KvQH2O1Ei6OYj4y4QbkW2T6wzSZTlTyF3m+OI7EmM14Zi3E2BW235sTfC/lD
 Pvy5bjfF41HtbnTERKvmk5ILFHYk6yz1qsP22kJY95Tt7JPW1Wp6+D7/UtQYEr3TU
 tBjLKsiHi8VevHys+A5bIFNmkL9uVGCl6oXhnwjJkljrnZEQZ7jTwb5pKUAQY4pxB
 xxokv8Vv9qmT7hGJHw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from scdbackup.webframe.org ([91.8.161.246]) by mail.gmx.net
 (mrgmx005 [212.227.17.190]) with ESMTPSA (Nemesis) id
 1MTABZ-1srfj71kRr-00NRz2 for <grub-devel@gnu.org>; Mon, 01 Jul 2024 20:41:10
 +0200
Date: Mon, 01 Jul 2024 20:42:28 +0200
To: grub-devel@gnu.org
Subject: Re: [PATCH] fs/iso9660.c: Correct error message for missing UUID
References: <20240701182014.183541-2-scdbackup@gmx.net>
In-Reply-To: <20240701182014.183541-2-scdbackup@gmx.net>
Message-Id: <15511304599976916595@scdbackup.webframe.org>
X-Provags-ID: V03:K1:zBEvUS6oV7kb+TP5T2ocdqBM8qz6NCzy8SS0ymGFsKh7NtIYHGb
 ls9ufNnOw0qlGwMV6rlR5s7pan7CqnMXqI3hnOd3xDvgIpLtJqMDMzWwIW3McTiCQGpSft3
 7CtDq7/OknK9rg4QU8sw/KKLtSwxgH5M+OrYjRaxgyvkrPQpitLjHltZTuBFRirx6J5ukVg
 F7MIBfHh+r1v1F5sDfoBw==
UI-OutboundReport: notjunk:1;M01:P0:KhKwdbPTQQE=;UaV8YzsTWWsKrQco7UUQophzA1p
 xVdkiGSiRZ+GhVLHvvggWtgDBX2YNi+xFruHAR9ZUV5c1fD0+iM84E4gJ0msClxYDLIGt8tXH
 O1TXcuWGApYxveES6yGsN0xLcPJSMDnRsaE55magzGIyYbfx36ac4Sf4d4fVMSGLaKvLI7XEa
 zqC1UjdTV2W/qDPGhWs8krlxewKFbln7XTeTc4wybwtuzK24SozQdSH1v2KuG4gdgw5faFEjO
 TEjCdxzfYnJ1YL18HL6KwuTDREnFoPgnlxJHWCVdIm25fX19MQcmvqR3Z7Sifhn0cui9tE6rX
 B7waC0k8yl7f4MaNLiKY1Maxi84qKDSbKQAD4mVYkdHtwhfFuN8Bn6fsYbUlP9SMD6X9K3kG+
 wo2GEfhqVaqeLU6aKCzhlDpCUmVRnOQYaiCRAl3S1ikdYEgN6Ge0tVChW/E0zqvs5qctBOTar
 VF3DlHQNataUar36+Gi7q4atdWwHvkKWtDydtnXiVRbwTL0siOJMGCWka2rPWM+LkpFjRQzXK
 MaEpTxJUAHljIyhlLxMfQqcJdAeoWSeuTTgNOJP30zFez14TVwGfgExomY2wbsQfRbonr0iFG
 K49i2rmWkLl927Q5JMKw18XlhIZdGjty5U9Z7IfN8dZ0b5JAg6QIQYm21vT9aiGk9bNzmCsQD
 sZPBMylLG6Y5YOfc51qBWHAyxR9ymv9kZ5QA1TlRFqnvZue1FzOUapv5OsjbktcNfDiOrJ2bj
 kU/9LAqM0Ix8lq3aTdyoZLSqwDwnGh9OVwCyBt8qzRyNFoaxpZGbhCalEx7rqNyNLYLjuxFIL
 o0WTnrdixAuWBRsiHdbflwaJeZnCyZVXfceStsd6C7S1qwwVNyMunkZ3/fZa4TMoxDo1ypIpK
 aHD/fcEVvH3oPDAMNRLyzvtconfEnUrwRZgU=
Received-SPF: pass client-ip=212.227.15.15; envelope-from=scdbackup@gmx.net;
 helo=mout.gmx.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Cc: Thomas Schmitt <scdbackup@gmx.net>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGksCgpzb3JyeSBmb3IgZ29vZmluZyB1cCAiZ2l0IHNlbmQtZW1haWwiIGFnYWluLgpUaGlzIHRp
bWUgbm90IGJ5IG9taXR0aW5nIHRoZSBlbXB0eSBsaW5lIGFmdGVyIHRoZSBzdWJqZWN0IG9mIGEg
Y292ZXIKbGV0dGVyIGJ1dCBwcm9iYWJseSBieSBsZWF2aW5nIHRoZSBjb21taXQgaWQgb2YgdGhl
IHByZXZpb3VzCiJnaXQgZm9ybWF0LXBhdGNoIiBpbiB0aGUgImdpdCBzZW5kLWVtYWlsIiBjb21t
YW5kIGxpbmUuCiAgZ2l0IHNlbmQtZW1haWwgLS10bz1ncnViLWRldmVsQGdudS5vcmcgJGRpcmVj
dG9yeSAgJHN1cnBsdXNfaWQKClNoYWxsIGkgcG9zdCB0aGUgcGF0Y2ggYWdhaW4gYXMgc2luZ2xl
IG1lc3NhZ2UgPwoKCkhhdmUgYSBuaWNlIGRheSA6KQoKVGhvbWFzCgoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
