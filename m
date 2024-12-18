Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id ECB48E77187
	for <grub-devel@archiver.kernel.org>; Wed, 18 Dec 2024 18:06:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tNyQX-0005Hw-5G; Wed, 18 Dec 2024 13:05:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thomas@t-8ch.de>) id 1tNxUs-0006sZ-PS
 for grub-devel@gnu.org; Wed, 18 Dec 2024 12:06:07 -0500
Received: from todd.t-8ch.de ([159.69.126.157])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thomas@t-8ch.de>) id 1tNxUo-0002Gw-4m
 for grub-devel@gnu.org; Wed, 18 Dec 2024 12:06:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=t-8ch.de; s=mail;
 t=1734541555; bh=NiGlhUvnFB6Y9jUwpcswBIdyF84NWdhs9UCLDu7EMIw=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=Zw6M6l1yAJmeQHwo+UZmeKFTYn+jDdno/0sDSHFzst7KOXP79QBnE9N2u3L6f8tY7
 IDpPvcJU93V5optnuKSHh7ztYtkKdKLTnIevflXBwnyzXuofJVmuvh0B19fI8pGsWh
 /6eMIrLaZnwJnZ5zk0ugTHBEVuoIiNVKXOH5Zu3U=
Date: Wed, 18 Dec 2024 18:05:54 +0100
To: Karel Zak <kzak@redhat.com>
Subject: Re: is it possible to add a new filter to detect unusable partition
 types
Message-ID: <860960db-bb66-453c-a392-1495690bb2ff@t-8ch.de>
References: <826b5136-7ee1-4664-98d6-a3441883f53e@suse.com>
 <43D73CB9-32E4-405E-93A9-E985C94F4A9E__33327.0934455626$1734427189$gmane$org@suse.com>
 <ec0d03c0-40b0-4719-a020-9bae7a3241ec@gmail.com>
 <yjiu3c3e4aknayawhw7lw52kev6fvp4wm6n6wte4t27hx3fr4u__21682.4523567752$1734439545$gmane$org@cc5bu2ij2ia3>
 <dbc7728b-352b-4982-a171-d8f177388a19@gmail.com>
 <hdqz3hun3f5ftfwvimlopkmuujimtz5ilovkuajqesy6p4a7jd@7w6nkryhr2y7>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <hdqz3hun3f5ftfwvimlopkmuujimtz5ilovkuajqesy6p4a7jd@7w6nkryhr2y7>
Received-SPF: pass client-ip=159.69.126.157; envelope-from=thomas@t-8ch.de;
 helo=todd.t-8ch.de
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 18 Dec 2024 13:05:25 -0500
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
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_via_Grub-devel?= <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <thomas@t-8ch.de>,
 Zdenek Kabelac <zdenek.kabelac@gmail.com>, Michael Chang <mchang@suse.com>,
 Glass Su <glass.su@suse.com>, Heming Zhao <heming.zhao@suse.com>,
 "linux-lvm@lists.linux.dev" <linux-lvm@lists.linux.dev>, grub-devel@gnu.org,
 util-linux@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMjAyNC0xMi0xOCAxNTo0NDo0NSswMTAwLCBLYXJlbCBaYWsgd3JvdGU6Cj4gT24gV2VkLCBE
ZWMgMTgsIDIwMjQgYXQgMTE6MTI6NTlBTSBHTVQsIFpkZW5layBLYWJlbGFjIHdyb3RlOgoKWy4u
XQoKPiA+IEFuZCBpbiB0aGUgc2FtZSB3YXkgYmxraWQgc2hvdWxkIGV4cG9zZSBpbnN0YWxsZWQg
Z3J1YiBsb2FkZXIgLSBjdXJyZW50bHkKPiA+IHRoZSBwYXJ0aXRpb24gd2l0aCBpbnN0YWxsZWQg
Z3J1YiBsb29rcyAnZW1wdHknIHdpdGggYmxraWQuLi4uCj4gCj4gVGhlIGlzc3VlIEkgc2VlIGlz
IHRoYXQgYm9vdCBsb2FkZXJzIGNhbiBjb2V4aXN0IHdpdGggZmlsZXN5c3RlbXMgb24KPiB0aGUg
c2FtZSBkZXZpY2UuIFRoaXMgY2FuIGxlYWQgdG8gdW5leHBlY3RlZCB3YXJuaW5ncyB3aGVuIGF0
dGVtcHRpbmcKPiB0byB2aWV3IHRoZSBjb250ZW50cyBvZiB0aGUgZGV2aWNlIHVzaW5nIG1rZnMg
dG9vbHMuCgpJc24ndCB0aGlzIHNwZWNpZmljYWxseSBhYm91dCB0aGUgZ3J1YiBzZWNvbmQgc3Rh
Z2Ugb24gR1BUIHN5c3RlbXMKaW5zaWRlIGEgZGVkaWNhdGVkIHBhcnRpdGlvbj8KVGhlcmUgc2hv
dWxkIGJlIG5vIHZhbGlkIGNvZXhpc3RlbmNlIHdpdGggYSBmaWxlc3lzdGVtLgoKU28gaGF2aW5n
IGEgcHJvYmUgaW4gYmxraWQgbG9va3MgcmVhc29uYWJsZSB0byBtZS4KCk5vdCB0aGF0IGl0IGhl
bHBzIGluIHRoZSBzcGVjaWZpYyBjYXNlIG1lbnRpb25lZCBhYm92ZSwgd2hlcmUgZXZlcnlib2R5
CmlzIHVzaW5nIC0tZm9yY2UgYW55d2F5cy4KCgpUaG9tYXMKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
