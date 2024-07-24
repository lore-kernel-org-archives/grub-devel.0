Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 613C5C3DA63
	for <grub-devel@archiver.kernel.org>; Wed, 24 Jul 2024 12:57:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sWbYT-0001QU-2g; Wed, 24 Jul 2024 08:57:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sWbYL-000101-RM
 for grub-devel@gnu.org; Wed, 24 Jul 2024 08:57:11 -0400
Received: from mout.gmx.net ([212.227.15.19])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sWbYJ-0003Du-FC
 for grub-devel@gnu.org; Wed, 24 Jul 2024 08:57:09 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
 s=s31663417; t=1721825825; x=1722430625; i=scdbackup@gmx.net;
 bh=dq8B2/A+NUxcYxkokgJRRBkZn1zqCoroBNJ8dxsaLjA=;
 h=X-UI-Sender-Class:Date:From:To:Subject:Content-Type:Cc:
 References:In-Reply-To:Message-Id:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=W9mJOV0HoG89a9xSEaZYJB6RVgZPvw0tEmYE0lPSvPkte5vRUj2BWEuXDvra6aYR
 IgDQt+nlcRRkCoeWq0ZglxSeR8LcFUCOzBtfNj943S5PC1OOKY0Upy1Cz2X2c93SF
 3wyj4A2JKCqfb89oapayJhIcw3U/MR2FMme3kkrXPu5/qlSawDPMf2jMbWs2NofRF
 nKGWtRgOrdtnggyJuA5zHHNK/frVxJEbBHCXsdV3NRGCU1+IJ5nSCFsHUy+pPIowf
 k4IOdcGB8NWKGpbMJoHMByhUPMrBNxcDLJLocu+JsUjC7eBZVRzgdJeun4lGt3TmT
 dxDpKjTJAKpnku40zw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from scdbackup.webframe.org ([91.8.161.246]) by mail.gmx.net
 (mrgmx004 [212.227.17.190]) with ESMTPSA (Nemesis) id
 1M7Jza-1seHb23kAG-00Due9; Wed, 24 Jul 2024 14:57:05 +0200
Date: Wed, 24 Jul 2024 14:55:56 +0200
To: grub-devel@gnu.org
Subject: Re: make check as superuser leaves empty directories in /-directory
References: <1301302379834618572@scdbackup.webframe.org>
In-Reply-To: <1301302379834618572@scdbackup.webframe.org>
Message-Id: <624730237155225624@scdbackup.webframe.org>
X-Provags-ID: V03:K1:yjuC/20PohUSX7RtFRfulN6VYjf34ttQkmBGDad3uGOF4BFaZJ5
 Ky87pFPjDLOmKaH6SNyweaa5E2HKe3T0uZAX4LHeGHoHm6poQzwdcSH7hEvEm+yO3QkafRd
 JYcvzQYNzn7GcwdfqyghiLK6kQ1XqGgzNsPm1B9f0nxhKxscO2lH4mX3Cha9C/iVLBDWLjk
 daVm7NOzuV5dij/2fIjLA==
UI-OutboundReport: notjunk:1;M01:P0:RR6jvPAaMqc=;2t6lFto63kcFB5LLXQAEoFyST8q
 dqVt2FvGCbO4NR5UkHIrATTgY7MxxpsNhLRxoJDOB2v+dLTdHkbJyO7pRWHVceyuQ7Xhb1nLZ
 WEyHCa8OTKKdpetkUKAd0KkIeROrxoCcQ+XNrQZ98vD75+QgKs2xwXeyB36ib6DiCa/A5P8lx
 unK8/ul+ZQfq4gAJxreyHWxsmiVgvnvNs02dqgK2DdsM/nrl+qIeu+r3AnT1O5qFX/XM96WOj
 mtSadP6q+qvLTp7LOri853GpTwRJIjrFj+lQLwdFSODYRW1xW2iCvjC4/j5E9gEqV5gW/dO2Z
 RFgH9Wh09fCox1FBoqRZfj3kPgTpmNsS57WsDQ/g5xFyJu8rVGZxrzRq0T/PUQX6yT8ExYo6v
 uDBEt+1wXLmMLXooik7P6+WljhOkydAJW3gw6fSiSec+zSoYrNQ58EfJG/kTNvPQyu6PTiwim
 iSVZ07LHNdLguDu81Wcvt2+I/N8XKIIimvinBXy/oKPQRjdTg5UL8ibDs7DyZMC4tZEW0oVfD
 +e4zf5xAjNgW+GQooZ9DazDban/ZlfWCkwidnPMH6LhPITttE/KA9xSZPvGaTdqLfo03g5UaH
 cyAv0A8B2NB2UmCyLaIpHpUMiFZfRTkCT+GkG3dT89oeNnLgWSb6IoYN4yUh0EQs86TImvYOx
 gR+GsOd1iWEwl9re0KHD/T96eRj9C3S0znPAKm/FWQYw7SdKQsnfDhEhlFpIbbrev56KxgZRQ
 zjOXfQM9xRmpbz5/dThBy1Z5n6zGpHxoKb5es2uo/441qfTVDYGDYTakzEo/v64jp1BmcqpwN
 5tIudvv2WvK05uXaain+IYk4BvsRD+Sm1shzfTYbpD8ugq5UgyB8weWsdwHqCZWPR5D4sv6Qu
 9AlirueYh+hieUg==
Received-SPF: pass client-ip=212.227.15.19; envelope-from=scdbackup@gmx.net;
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
Cc: Thomas Schmitt <scdbackup@gmx.net>, development@efficientek.com
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGksCgppIGJlbGlldmUgdG8gaGF2ZSBmb3VuZCBvdXQgd2hhdCdzIHdyb25nIHdpdGggVE1QRElS
IGluCiAgdGVzdHMvZ3J1Yl9jbWRfY3J5cHRvbW91bnQuaW4KCkl0IGRvZXMgbm90IGdldCBhc3Np
Z25lZCBhIGRlZmF1bHQgdmFsdWUgYW5kIGlzIHVzZWQgd2l0aG91dCBzdWNoIGEKdmFsdWUuIE1h
bnkgb3RoZXIgdGVzdHMgaGF2ZSB0aGUgZm9sbG93aW5nIGdlc3R1cmUgYmVmb3JlIHVzaW5nICRU
TVBESVI6CgogIDogIiR7VE1QRElSPS90bXB9IgoKQnV0IGdydWJfY21kX2NyeXB0b21vdW50Lmlu
IGhhcyBub3QgYW5kIHVzZXMgJHtUTVBESVI6LS90bXB9IG9ubHkgYXQgYQpzaW5nbGUgb2NjYXNp
b24gd2hlbiBydW5uaW5nIG1rdGVtcC4gVGhlIG1rZGlyIHN0ZXAgaXMgd2l0aG91dCBzdWNoIGEK
c2FmZXR5IG5ldDoKCiAgbWtkaXIgLXAgIiRUTVBESVIiCgoKSSBmYWlsIHRvIGZpbmQgdGhpcyBz
cGVjaWFsIGV4cGFuc2lvbiAke1g9WX0gaW4gbWFuIGJhc2gsIGJ1dCBleHBlcmltZW50cwpzaG93
IHRoYXQgaXQgd29ya3MgbGlrZSB7WDo9WX0gd2l0aCB0aGUgZGlmZmVyZW5jZSB0aGF0IGEgZGVm
aW5lZCBlbXB0eSBYCmlzIG5vdCBmaWxsZWQgd2l0aCAiWSIuCgooSSBkbyBub3QgdGhpbmsgdGhh
dCB0aGlzIHJlc3BlY3Rpbmcgb2YgZW1wdHkgc2V0IHZhcmlhYmxlcyBpcyBkZXNpcmFibGUKaW4g
R1JVQiB0ZXN0cy4gRW1wdHkgVE1QRElSIGlzIGJhZCByZWdhcmRsZXNzIG9mIGJlaW5nIHNldCBv
ciB1bnNldC4pCgoKSGF2ZSBhIG5pY2UgZGF5IDopCgpUaG9tYXMKCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
