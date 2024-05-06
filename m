Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 04C56C25B4F
	for <grub-devel@archiver.kernel.org>; Mon,  6 May 2024 22:34:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s46tr-00031J-L9; Mon, 06 May 2024 18:33:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <forestix@nom.one>) id 1s46tq-000316-3n
 for grub-devel@gnu.org; Mon, 06 May 2024 18:33:34 -0400
Received: from c.mail.sonic.net ([64.142.111.80])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <forestix@nom.one>) id 1s46to-0007Ob-87
 for grub-devel@gnu.org; Mon, 06 May 2024 18:33:33 -0400
Received: from 192-184-191-173.static.sonic.net
 (192-184-191-173.static.sonic.net [192.184.191.173])
 (authenticated bits=0)
 by c.mail.sonic.net (8.16.1/8.16.1) with ESMTPA id 446MXSdd021529;
 Mon, 6 May 2024 15:33:28 -0700
From: Forest <forestix@nom.one>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org, Glenn Washburn <development@efficientek.com>
Subject: Re: [PATCH v4] cryptodisk: allow user to retry failed passphrase
Date: Mon, 06 May 2024 15:33:28 -0700
Message-ID: <jgli3jhi8jod8bid4103i32bs7rr4k4at1@sonic.net>
References: <kk6r2jdtrnva5t8le16292gah0pfjnft7l@sonic.net>
 <Zjkf+K3YdhuspsfM@tomti.i.net-space.pl>
In-Reply-To: <Zjkf+K3YdhuspsfM@tomti.i.net-space.pl>
MIME-Version: 1.0
X-Sonic-CAuth: UmFuZG9tSVaNiBUTkNuMA4m1KQxStS9sNBnghkiNuyBuUnukO4K1eT7bAAGBs6+ZR9Hmw8sELSrdp9omaGmN+ihUC+bLIleK
X-Sonic-ID: C;nMClqPgL7xGiTd4fYFCMGQ== M;nFG6qPgL7xGiTd4fYFCMGQ==
X-Sonic-Spam-Details: 0.0/5.0 by cerberusd
Received-SPF: pass client-ip=64.142.111.80; envelope-from=forestix@nom.one;
 helo=c.mail.sonic.net
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_LOW=-0.7,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCA2IE1heSAyMDI0IDIwOjIyOjQ4ICswMjAwLCBEYW5pZWwgS2lwZXIgd3JvdGU6Cgo+
WW91IGNhbiBtYWtlIHRoaXMgY2hlY2sgbXVjaCBzaW1wbGVyLiBQbGVhc2UgdGFrZSBhIGxvb2sg
YXQgdGhlIGNvbW1pdAo+YWM4YTM3ZGRhIChuZXQvaHR0cDogQWxsb3cgdXNlIG9mIG5vbi1zdGFu
ZGFyZCBUQ1AvSVAgcG9ydHMpLgoKSSBkaWQgaXQgdGhhdCB3YXkgaW4gb3JkZXIgdG8gcHJlc2Vy
dmUgYSBmZWF0dXJlIG9mIEdsZW5uJ3Mgc3VnZ2VzdGVkCmFwcHJvYWNoOiBwYXNzaW5nIHRocm91
Z2ggYW55IGdydWJfZXJybm8gdmFsdWUgc2V0IGJ5IGdydWJfc3RydG91bCgpLgooSSBtZXJlbHkg
YWRkZWQgYW4gYWRkaXRpb25hbCBjYXNlIHRvIHVwZGF0ZSBncnViX2Vycm5vIGlmIGFuZCBvbmx5
IGlmIHdlCmdlbmVyYXRlIGFuIGVycm9yIG9mIG91ciBvd24uKQoKTm93IHRoYXQgeW91IG1lbnRp
b24gaXQsIHRob3VnaCwgSSBzdXBwb3NlIGl0J3Mgb2theSB0byBvdmVyd3JpdGUKZ3J1Yl9zdHJ0
b3VsJ3MgZXJybm8gdmFsdWVzIGFzIGxvbmcgYXMgdGhlIHJlcGxhY2VtZW50IHZhbHVlcyBhcmUg
c2Vuc2libGUuClRoYXQgZnVuY3Rpb24ncyBsb2dpYyBzZWVtcyB1bmxpa2VseSB0byBjaGFuZ2Ug
aW4gdGhlIGZ1dHVyZSwgYWZ0ZXIgYWxsLCBhbmQKd2UncmUgdmFsaWRhdGluZyB0aGUgc3RyaW5n
IG1vcmUgc3RyaWN0bHkgdGhhbiBpdCBkb2VzLgoKPkluIGNhc2Ugb2YgYW4gZXJyb3IgaGVyZSBJ
IHdvdWxkIGFzc3VtZSBkZWZhdWx0IHZhbHVlLiBJIHRoaW5rIHRoaXMKPmJlaGF2aW9yIHNob3Vs
ZCBiZSBkb2N1bWVudGVkIHRoZW4uCgpZZXMsIHRoYXQgbWFrZXMgc2Vuc2UsIGFuZCB3b3VsZCBz
aW1wbGlmeSB0aGUgY29kZSBhIGJpdC4KSSdsbCBkbyB0aGF0IGluIHRoZSBuZXh0IHJldi4KCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
