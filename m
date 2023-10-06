Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D0646E94133
	for <grub-devel@archiver.kernel.org>; Fri,  6 Oct 2023 21:58:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qosqI-0008TM-Af; Fri, 06 Oct 2023 17:58:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nuxi@vault24.org>) id 1qosqG-0008TD-1t
 for grub-devel@gnu.org; Fri, 06 Oct 2023 17:58:40 -0400
Received: from pinero.vault24.org ([69.164.212.126])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <nuxi@vault24.org>) id 1qospz-0003c3-MT
 for grub-devel@gnu.org; Fri, 06 Oct 2023 17:58:39 -0400
Received: from feynman.vault24.org (unknown [76.20.183.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by pinero.vault24.org (Postfix) with ESMTPS id 600E060FA;
 Fri,  6 Oct 2023 17:58:22 -0400 (EDT)
Received: by feynman.vault24.org (Postfix, from userid 1000)
 id BAA03302DCA6; Fri,  6 Oct 2023 17:58:21 -0400 (EDT)
Date: Fri, 6 Oct 2023 17:58:21 -0400
From: Jon DeVree <nuxi@vault24.org>
To: Lidong Chen <lidong.chen@oracle.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Marta Lewandowska <mlewando@redhat.com>
Subject: Re: [PATCH v3] Fix XFS directory extent parsing
Message-ID: <ZSCC_cQqQkqKWhya@feynman.vault24.org>
Mail-Followup-To: Lidong Chen <lidong.chen@oracle.com>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Marta Lewandowska <mlewando@redhat.com>
References: <20230928004354.32685-1-nuxi@vault24.org>
 <59FC632B-0DF7-46A5-86BB-36FCF64D2DA3@ORACLE.COM>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <59FC632B-0DF7-46A5-86BB-36FCF64D2DA3@ORACLE.COM>
Received-SPF: pass client-ip=69.164.212.126; envelope-from=nuxi@vault24.org;
 helo=pinero.vault24.org
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, T_SPF_HELO_TEMPERROR=0.01,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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

T24gV2VkLCBPY3QgMDQsIDIwMjMgYXQgMDA6NDM6MTggKzAwMDAsIExpZG9uZyBDaGVuIHdyb3Rl
Ogo+IC0gaWYgKGZpbGVuYW1lICsgZGlyZW50cnktPmxlbiAtIDEgPiAoY2hhciAqKSB0YWlsKQo+
ICsgaWYgKGZpbGVuYW1lICsgZGlyZW50cnktPmxlbiArIDEgPiAoY2hhciAqKSBlbmQpCj4gIHJl
dHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfRlMsICJpbnZhbGlkIFhGUyBkaXJlY3Rvcnkg
ZW50cnkiKTsKPiAKPiBUaGVyZSB3ZXJlIHRoZXNlIGxpbmVzIGluIHRoZSBzb3VyY2UgYWZ0ZXIg
dGhlIGRpZmY6Cj4gCj4gICAgLyogVGhlIGJ5dGUgYWZ0ZXIgdGhlIGZpbGVuYW1lIGlzIGZvciB0
aGUgZmlsZXR5cGUsIHBhZGRpbmcsIG9yCj4gICAgICAgdGFnLCB3aGljaCBpcyBub3QgdXNlZCBi
eSBHUlVCLiAgU28gaXQgY2FuIGJlIG92ZXJ3cml0dGVuLiAqLwo+ICAgICAgIGZpbGVuYW1lW2Rp
cmVudHJ5LT5sZW5dID0gJ1ww4oCZOwo+IAo+IEkgd29uZGVyIGlmICDigJxmaWxlbmFtZSArIGRp
cmVudHJ5LT5sZW4gKyAxID4gKGNoYXIgKikgZW5k4oCdICBjb3VsZAo+IHJlc3VsdCBpbiBhIGZh
aWx1cmUgb24gdGhlIHZhbGlkIGZpbGVzeXN0ZW0uCj4gCgpBY2NvcmRpbmcgdG8gbXkgcmVhZGlu
ZyBvZiB0aGUgWEZTIHNwZWNpZmljYXRpb25zLCBhbGwgdmFsaWQgZmlsZXN5c3RlbXMKd2lsbCBo
YXZlIGVpdGhlciAyIG9yIDMgYnl0ZXMgaW4gdGhlIHN0cnVjdHVyZSBhZnRlciB0aGUgZmlsZW5h
bWUuIE9sZGVyCmZpbGVzeXN0ZW1zIChmdHlwb2U9MCkgd2lsbCBoYXZlIDIgYnl0ZXMgYW5kIG5l
d2VyIGZpbGVzeXN0ZW1zIChmdHlwZT0xKQp3aWxsIGhhdmUgMyBieXRlcy4KCkdSVUIgYWxyZWFk
eSBkZXBlbmRzIG9uIHRoZXJlIGJlaW5nIGF0IGxlYXN0IDEgZXh0cmEgYnl0ZSwgc28gaWYgdGhp
cwppc24ndCB0cnVlIHdlIGhhdmUgc29tZSBiaWcgcHJvYmxlbXMuCgotLSAKSm9uCkRvZ2UgV3Jh
bmdsZXIKWCg3KTogQSBwcm9ncmFtIGZvciBtYW5hZ2luZyB0ZXJtaW5hbCB3aW5kb3dzLiBTZWUg
YWxzbyBzY3JlZW4oMSkgYW5kIHRtdXgoMSkuCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdu
dS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
