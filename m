Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 50193C3DA63
	for <grub-devel@archiver.kernel.org>; Wed, 24 Jul 2024 17:10:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sWfUn-0000B6-CO; Wed, 24 Jul 2024 13:09:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sWfUj-0008LL-AX
 for grub-devel@gnu.org; Wed, 24 Jul 2024 13:09:42 -0400
Received: from mout.gmx.net ([212.227.17.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sWfUg-0007PC-9x
 for grub-devel@gnu.org; Wed, 24 Jul 2024 13:09:41 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
 s=s31663417; t=1721840975; x=1722445775; i=scdbackup@gmx.net;
 bh=I08y2H8ZTQA41DslRlwHbXQcYFoMUNVXRk7ZYfzNUQQ=;
 h=X-UI-Sender-Class:Date:From:To:Subject:Content-Type:
 Content-Transfer-Encoding:Cc:References:In-Reply-To:Message-Id:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=hX05DSBEOvD9AOF86k4Fsmd03SDe3oDcK1gaSMAAgDm2WUjKN3ayX3vXj5sQvtYH
 BRD0R/K4PbxwpxiFKoDVe8IXykdT0jBp1SaxEhRzEwLnJJY41d1dPcAb8IvrtTsIl
 ied/zrX2Avi6ykwMBdha4zWoKsg0DBrbuSQ+Urmg9qTjc7CcEtDjnEVrQxtCFoE+v
 rHTSTTvtMaYRqEV4mPGZh6mwS6wLx+qSvLEFkdjdCDKgV5Q+P+jSV/NZtXYgZi8Ot
 jt3ZrTvro2Yg3r15JuH173Alc7Nej9Xo+fbB8XHTi/uc0jueJpg3Pe3HjgcpDX2vA
 rL/iyaCb8eIObxrRUw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from scdbackup.webframe.org ([91.8.161.246]) by mail.gmx.net
 (mrgmx104 [212.227.17.168]) with ESMTPSA (Nemesis) id
 1MirjY-1s35RL38dQ-00jenc; Wed, 24 Jul 2024 19:09:35 +0200
Date: Wed, 24 Jul 2024 19:08:27 +0200
To: grub-devel@gnu.org
Subject: Re: make check as superuser leaves empty directories in /-directory
References: <624730237155225624@scdbackup.webframe.org>
In-Reply-To: <624730237155225624@scdbackup.webframe.org>
Message-Id: <3054302259767843371@scdbackup.webframe.org>
X-Provags-ID: V03:K1:GQ5OtitYDmxB+mcXRFoPu/Jb8Hh1BrC34GucTaXB/bcG+1K51vV
 raQuj3A2o7Xk2nTAX0wKw1E6AYu9/ikJTiFdDmTj8F9UT9bXeuF6RNjer4dPXLB7k5bMwbK
 suIzIxC72XUYwgqmI0fkqmevNUWIhHtqchS1zbSU55wMWuaI130SkNFsun+y2dHQ5dlMmne
 xYCI6t8iISgNlZ+DlDNug==
UI-OutboundReport: notjunk:1;M01:P0:8JYkN/uIt+M=;oBjFYpb6mtNYaO7D8j60sLk1WBN
 GNjHcHBflDHOq/1ysyLJJ1uixZRfj+GzsFQh68z2Q2XIoISF3aByO5dIpJlw/MsWRqhLE3PD2
 TEHlojOtwbH2sdSQqNkhVmF9qCQnl8nCeRQPaZOFkBTgJngnfnTvVVGpK+Z8sw12owou0vep8
 eJrYhy+j7/6h8z2vHHsKaOxglAUU/oNnmyeAqawAj0QEh1Ep3H4Txjvh0K4HbuqtkW/tAlXH+
 SsF2i3uZvcGTR6j7T2qjbGv33XjQHv/VV2ssqAFQH/Wu+nBjULyOtoC4eQFS+TOBF5iqriMjy
 m5sdgQcb+NI1TeBJuDoe86RPXaLDjgqyvQJeMhNDBgh92EOr4OT8UiC1AeS3abP0sLA23J3OF
 T35aLxAWzqXNY/Qp109T+mQVQ+8Wh+WlX5Gqns693KLJBuzmTZu5YzYfElhV6s0P7kBlNxKUS
 CdK3b73I7zSTyGYq7zPE9jnhwCHDEtEadXOW9e/pSL/N5Npx/U5BTfsp5OjZ2Ufzl7JyO9YCr
 ZFDWHJBHhOV+00M0etdHNCKiiqedPHZLyEw+SSYwSxR54tdrE3yNFEbq4IfwMkp4CsOW4G38X
 YunPp+DRpLJjy8UsMcGPxn04TqXwHRO5qfCLiLd12fYt0ufzbVzcG3IzohcA2ydPxaeyST4eR
 Y2v9+VRUPbcWyI3I/lZ7PqOZw2yktBTsf2ubigo5YHti1H/fQTYNRHJhhtIudGOw6EXt/SONd
 Q9rqDKvttmGt6dM1fm2lbhKDswIvgHGcwxSAaQJNE3OGMusdxCwa0+DF9FoCYNVLmH5+aTs39
 hq8FC1lHRRSp9QgHR6exbBcLX0f8FoM+F+G//YBxjopIsffhmWiPJr2xD6t5TQxkRRVgG/2oA
 5GCWxM/klVn1gpg==
Received-SPF: pass client-ip=212.227.17.21; envelope-from=scdbackup@gmx.net;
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

SGksCgp3aXRoIHRoZSBmcmVzaGx5IHN1Ym1pdHRlZCBwYXRjaCBhcHBsaWVkLCBpIHNlZSBhcyBz
dXBlcnVzZXI6CgogICMgbWFrZSBjaGVjayBURVNUUz1ncnViX2NtZF9jcnlwdG9tb3VudAogIC4u
LgogIFBBU1M6IGdydWJfY21kX2NyeXB0b21vdW50CiAgLi4uCiAgIyBlY2hvICQ/CiAgMAogICMK
Ck5vIG5ldyBkaXJlY3RvcmllcyBhcHBlYXJlZCBpbiB0aGUgcm9vdCBkaXJlY3RvcnkuIER1cmlu
ZyB0aGUgIm1ha2UgY2hlY2siCnJ1biBpIGNvdWxkIHNwb3Qgc2luZ2xlIGZpbGVzIC90bXAvKkxV
S1MqIHdoaWNoIGRpZCBub3QgZXhpc3QgYW55IG1vcmUKc29vbiBhZnRlci4KCkJ5IGhlbHAgb2Yg
R3JlZyBXb29sZWRnZSBvbiBkZWJpYW4tdXNlciBtYWlsaW5nIGkgd2FzIGFibGUgdG8gZmluZCB0
aGUKZGVzY3JpcHRpb24gb2YgJHtUTVBESVI9L3RtcH0gaW4gbWFuIGJhc2ggYW5kIG1hbiBkYXNo
LgoiPSIgc2V0cyB0aGUgdmFyaWFibGUgdG8gL3RtcCBvbmx5IGlmIFRNUERJUiBpcyBub3Qgc2V0
LgoiOj0iIHNldHMgYWxzbyBpZiBpdCBpcyBzZXQgdG8gZW1wdHkgdGV4dC4KClRoZSB1c2Ugb2Yg
VE1QRElSIGluIHRlc3RzLyBpcyBtYWlubHkgbWFkZSBzYWZlIGJ5ICR7VE1QRElSOi0vdG1wfSwg
bm90CmJ5ICR7VE1QRElSLS90bXB9LiBTbyBpIGRlZW0gJHtUTVBESVI6PS90bXB9IHRoZSByaWdo
dCB0aGluZyB0byBkbywKaWYgbm90IGV2ZXJ5IGV4cGFuc2lvbiBvZiAkVE1QRElSIHNoYWxsIGJl
IG1hZGUgc2FmZSBpbmRpdmlkdWFsbHkuCgpJZiB0aGUgZ251bGliIHRlc3RzIGFyZSBydW4gYnkg
Im1ha2UgY2hlY2siLCB0aGVuIG9uZSBzaG91bGQgcmV2aWV3CnRoZSB1c2Ugb2YgJHtUTVBESVI9
L3RtcH0gaW4KICAuL2dudWxpYi90ZXN0cy90ZXN0LWNvcHktYWNsLnNoCiAgLi9nbnVsaWIvdGVz
dHMvdGVzdC1maWxlLWhhcy1hY2wuc2gKICAuL2dudWxpYi90ZXN0cy90ZXN0LXNldC1tb2RlLWFj
bC5zaAogIC4vZ251bGliL3Rlc3RzL3Rlc3QtY29weS1maWxlLnNoCiAgLi9nbnVsaWIvdGVzdHMv
dGVzdC1wYXJzZS1kdXJhdGlvbi5zaAoKCkhhdmUgYSBuaWNlIGRheSA6KQoKVGhvbWFzCgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
