Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CFEFCC27C4F
	for <grub-devel@archiver.kernel.org>; Fri, 21 Jun 2024 19:47:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sKkDo-0004st-8Z; Fri, 21 Jun 2024 15:46:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sKkDm-0004rM-J1
 for grub-devel@gnu.org; Fri, 21 Jun 2024 15:46:54 -0400
Received: from mout.gmx.net ([212.227.15.18])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sKkDk-0006jm-MV
 for grub-devel@gnu.org; Fri, 21 Jun 2024 15:46:54 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
 s=s31663417; t=1718999210; x=1719604010; i=scdbackup@gmx.net;
 bh=LkPP5aiEALOCMwAhrUsB6Dp71DS9kUBBaixNAHwVhLc=;
 h=X-UI-Sender-Class:Date:From:To:Subject:Content-Type:References:
 In-Reply-To:Message-Id:cc:content-transfer-encoding:content-type:
 date:from:message-id:mime-version:reply-to:subject:to;
 b=rp9E+7k1/+fXkaz8ZIE2swKdcqp0KZVg1S1xHscgqiEaWc8iawGejlqVU74MVhz5
 oSAzs5rNTltcVUPtpi942/xuoD4guRTwRLTswApWkFK7qmhop9s3E16Yb1Z1iCFEN
 xfK1V3qVFlwbGOll5wpwLVVmf+H2RSEhfLzA0wB/O+1IUBFS9AdglkjfaeuR4girq
 sk6hR6Pic8ArRrtLFGGcMLj0cR8AstPEulh9jreQH5nj9GJrHwNbanrDPXvPx13g9
 R82kXZHWtiDB+oHMkOdpulpTpeMGfSI0cQEFsQLmh0J2EuzaPA1vtfr3GxACaowg0
 DCnuqPmNFYZRNXWPsA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from scdbackup.webframe.org ([84.179.232.55]) by mail.gmx.net
 (mrgmx004 [212.227.17.190]) with ESMTPSA (Nemesis) id
 1MFbRs-1s9D5o0aqM-00FdQp for <grub-devel@gnu.org>; Fri, 21 Jun 2024 21:46:50
 +0200
Date: Fri, 21 Jun 2024 21:47:43 +0200
To: grub-devel@gnu.org
Subject: Re: [PATCH 0/2] grub-fstest: Show error message if command causes
 grub_errno
References: <20240620200504.466683-1-scdbackup@gmx.net>
In-Reply-To: <20240620200504.466683-1-scdbackup@gmx.net>
Message-Id: <6075315683811382161@scdbackup.webframe.org>
X-Provags-ID: V03:K1:yTaOIylPOi7B+XKnSAJ9Q7ueJ0jbKvPlAAmjamAZsrP2bUkbQ/R
 MqC/D2hBrU4in9Cyh2HzyWAWSGfWBUGhZ/qd3bL7munvrQyssFiai5bdcNRetBtqWWbqVV1
 3Q1SlHfpV3VDT96ShDj+r1GQSv98heCna/R29FPjb/CL0ftVM57GRpW1Im1JijiY+ELr38g
 pZxk+5z1B+ATTztXftY1w==
UI-OutboundReport: notjunk:1;M01:P0:PHuVfZKL+qE=;riDCNOKK+b0AoMcVAYWT22j5KJo
 aQrgXaO7vaZZEwabvVPsOS++XP5Osh/Lxt1jx+arqtVLSqGsYmkAmLz4eNNSqMile2nW7Llpb
 rwuJnAxHXiGBNP0tjZVeQyJnbBIHqqfJbDxN9hhnVSrg956FWIZLhOcEZ4FTRMfCuJes8Xg5T
 /Ctxp7JnFCpBcfVcrBAhSGOIW9SJd3COCJUr4xAe/oPGlrnpNAqyQrRplStYjFrSvYIwoFBVQ
 sAfSGgs9Flo6kyTfVMSs70AsPZ9Hxh8KMkQFEbpYGMxMQCT0W0bel9h+hUMtB+r6kfp+56qJq
 nLkvc4tc2rnxADdSrzEziGtLdGqGFKexH/f7gxQWqPlIpQ4+fyYBytQddw6WP2iNMMhXzWXTw
 XSNUdjJ5+47ZRAGO/QxqcG75G0UZWiiKFXE6AgFdWyv7cwEG0Ke4AyQx7UqEnwfoHKCTW8whT
 7ygjvWYDzTvIo1bsLBpwsPjUaRuh6l6r3arUe15pFSyVFyxQ1zSoHellSUBR3aGBeZIiBkI5A
 OPDX1CZ4Lm9gS/3tMR7gHUcDzO61X7crLlCGXWePC0NvACt/HB/wQqp2br3iGdysDkqG9XS6y
 wW5fH9vDqSoKulyjKj/s588kZ/Zx9C2yLq860LTwduLIFMhbI+x/b1bZnFCCAjUKgJ+45rkqb
 GyIs31wlZkWoxn6ZRfJ9BF+l9ioY1hEuFkFpfRPm3mWjJdRhqjYUtEzZeG+PG7zxXQM6f3fPr
 ozxodAGIXVVV6HRmXe2tTyB1BeJgdIcZpg5yvO92+ex0/QC5wMhP49LVB6mu5fELPPhjJc0P7
 BpkjcvVq4wxatxZ5O7kkC5f+3QJyenUtvdSRp360/GqEYXT5zX5XRkCGgqjGOQugdoem6gDTZ
 b9w9o49Nage1UlPbVF9SWbGB+l5y34lHmW/8=
Received-SPF: pass client-ip=212.227.15.18; envelope-from=scdbackup@gmx.net;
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

SGksCgpzb21laG93IGkgbWFuYWdlZCB0byBvbWl0IHRoZSBmaXJzdCBwYXJhZ3JhcGggb2YgdGhl
IGNvdmVyIGxldHRlcjoKLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tCgpncnViLWZzdGVzdCBkZXNjcmliZXMgaXRzZWxm
IGFzICJkZWJ1ZyB0b29sIGZvciBmaWxlc3lzdGVtIGRyaXZlciIgYnV0CmZhaWxzIHRvIGZvcndh
cmQgdG8gdGhlIHVzZXIgdGhlIGdydWJfZXJybm8gc3RhdHVzIGFuZCBncnViX2Vycm1zZyBvZiB0
aGUKZHJpdmVycyB1bmRlciBjb21tYW5kICJscyIuIEZ1cnRoZXIgaXQgZG9lcyBub3QgaW5kaWNh
dGUgc3VjaCBlcnJvcnMgYnkKaXRzIGV4aXQgc3RhdHVzLgpSZWFzb24gaXMgdGhhdCBmdW5jdGlv
biBncnViX2NtZF9scygpIGluIGdydWItY29yZS9jb21tYW5kcy9scy5jCnVuY29uZGl0aW9uYWxs
eSByZXR1cm5zIDAgYW5kIHRoYXQgZ3J1Yl9lcnJubyBpcyBub3QgdXNlZCBhbnl3aGVyZSBpbgp1
dGlsL2dydWItZnN0ZXN0LmMuCgotLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0KCgpIYXZlIGEgbmljZSBkYXkgOikKClRo
b21hcwoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
