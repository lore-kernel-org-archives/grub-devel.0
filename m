Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8A279CA5FF1
	for <grub-devel@archiver.kernel.org>; Wed,  7 Oct 2026 09:07:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1xENEB-0004vq-9w; Wed, 07 Oct 2026 04:42:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gunthorp@deltatee.com>)
 id 1xEIk6-0006q0-Vk
 for grub-devel@gnu.org; Tue, 06 Oct 2026 23:55:06 -0400
Received: from ale.deltatee.com ([204.191.154.188])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gunthorp@deltatee.com>)
 id 1xEIjy-0003DH-BD
 for grub-devel@gnu.org; Tue, 06 Oct 2026 23:54:55 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=deltatee.com; s=20200525; h=Subject:MIME-Version:Message-ID:Date:Cc:To:From
 :references:content-disposition:in-reply-to;
 bh=HAA7b9t05+rlwYl5R0YpmzjdUJ/IDXvUT3IaxBG8qg0=; b=TZnF4yxYC2oyAobpTfLOxVFYgw
 Nhm5s3Ct/otBw6xBAxwsiPUUxR2NCRzs2F+MUjqfx7n5ul0N/wV2Gy+qUrza8Q2PmiF7CZnLRkWY+
 wwJL5wyyp2pWto3nGV13Cu5rCj3xFZ1q3N/doS3xCvmZmouBqll75PSus7rqJeeGMhufbe1c3gU29
 i58ekZoclZsj28Fx/sYdzOANTe8nbMi4TUbola0g2azUTyHenh1mi7PKVFhKJvHk5lRiY/ueMAT8N
 YgH9P4dG5mRsRuRSYRIl/UP9qAR0vxipZ0idj3iskA7hIj0jIhyzCBBfCTSaXNVHyVDSyfg3rvylX
 gp9yU4kw==;
Received: from cgy1-donard.priv.deltatee.com ([172.16.1.31])
 by ale.deltatee.com with esmtps (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.98.2)
 (envelope-from <gunthorp@deltatee.com>) id 1xEAwS-000000000VJ-1xTQ;
 Tue, 06 Oct 2026 13:35:13 -0600
Received: from gunthorp by cgy1-donard.priv.deltatee.com with local (Exim
 4.98.2) (envelope-from <gunthorp@deltatee.com>)
 id 1xEAvW-00000000tl6-1yGq; Tue, 06 Oct 2026 13:34:14 -0600
To: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>,
 Alex Burmashev <alexander.burmashev@oracle.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Date: Tue,  6 Oct 2026 13:34:12 -0600
Message-ID: <20261006193412.214327-1-logang@deltatee.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
X-SA-Exim-Connect-IP: 172.16.1.31
X-SA-Exim-Rcpt-To: grub-devel@gnu.org, daniel.kiper@oracle.com,
 alexander.burmashev@oracle.com, phcoder@gmail.com,
 nagy.elemer.karoly@gmail.com, avnish@linux.ibm.com, logang@deltatee.com
X-SA-Exim-Mail-From: gunthorp@deltatee.com
Subject: [PATCH] io/zstdio: Fix heap overrun of the decompression buffers
X-SA-Exim-Version: 4.2.1 (built Sun, 23 Feb 2025 07:57:16 +0000)
X-SA-Exim-Scanned: Yes (on ale.deltatee.com)
Received-SPF: pass client-ip=204.191.154.188;
 envelope-from=gunthorp@deltatee.com; helo=ale.deltatee.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
From: Logan Gunthorpe via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Logan Gunthorpe <logang@deltatee.com>,
 =?UTF-8?q?Nagy=20Elem=C3=A9r=20K=C3=A1roly?=
 <nagy.elemer.karoly@gmail.com>, Avnish Chouhan <avnish@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Z3J1Yl96c3RkaW9fb3BlbigpIHNpemVzIGl0cyBhbGxvY2F0aW9uIHdpdGggc2l6ZW9mICh6c3Rk
aW9fdCksIHdoaWNoIGlzCnRoZSBwb2ludGVyIHR5cGVkZWYgcmF0aGVyIHRoYW4gc3RydWN0IHpz
dGRpby4gVGhlIGJ1ZmZlcnMgaW4gYnVmc1tdCnRoZXJlZm9yZSBzdGFydCBzaXplb2YgKHN0cnVj
dCB6c3RkaW8pIC0gc2l6ZW9mICh6c3RkaW9fdCkgYnl0ZXMgKDgwIG9uCng4Nl82NCkgZnVydGhl
ciBpbnRvIHRoZSBhbGxvY2F0aW9uIHRoYW4gaXQgYWxsb3dzIGZvciwgYW5kIGV2ZXJ5IGZ1bGwK
b3V0cHV0IGNodW5rIHdyaXRlcyB0aGF0IG1hbnkgYnl0ZXMgcGFzdCBpdHMgZW5kLgoKT24gYSBY
ZW4gUFYgZ3Vlc3QgYm9vdGluZyBhIHpzdGQtY29tcHJlc3NlZCBrZXJuZWwgdGhpcyBjb3JydXB0
cyB0aGUgaGVhcAphbmQgR1JVQiBhYm9ydHMgd2l0aCAiYWxsb2MgbWFnaWMgaXMgYnJva2VuIiB3
aGlsZSBsb2FkaW5nIHRoZSBpbml0cmQuCihUaG91Z2gsIHRoaXMgbWF5IGRlcGVuZCBvbiB3aGF0
IGhhcHBlbnMgdG8gZm9sbG93IHRoZSBhbGxvY2F0aW9uLikKCkZpeGVzOiA4ZWE4M2MzZWUgKGlv
L3pzdGRpbzogSW1wbGVtZW50IHpzdGRpbyBkZWNvbXByZXNzaW9uKQpTaWduZWQtb2ZmLWJ5OiBM
b2dhbiBHdW50aG9ycGUgPGxvZ2FuZ0BkZWx0YXRlZS5jb20+CgotLS0KIGdydWItY29yZS9pby96
c3RkaW8uYyB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlv
bigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9pby96c3RkaW8uYyBiL2dydWItY29yZS9pby96
c3RkaW8uYwppbmRleCAzNzllYmEwYzZlMDAuLmMzODA3Mzc5MDk3YSAxMDA2NDQKLS0tIGEvZ3J1
Yi1jb3JlL2lvL3pzdGRpby5jCisrKyBiL2dydWItY29yZS9pby96c3RkaW8uYwpAQCAtODEsNyAr
ODEsNyBAQCBncnViX3pzdGRpb19vcGVuIChncnViX2ZpbGVfdCBpbywgZW51bSBncnViX2ZpbGVf
dHlwZSB0eXBlKQogICBpZiAoZmlsZSA9PSBOVUxMKQogICAgIHJldHVybiBOVUxMOwogCi0gIHpz
dGRpbyA9IGdydWJfemFsbG9jIChzaXplb2YgKHpzdGRpb190KSArIFpTVERfRFN0cmVhbUluU2l6
ZSAoKSArCisgIHpzdGRpbyA9IGdydWJfemFsbG9jIChzaXplb2YgKCp6c3RkaW8pICsgWlNURF9E
U3RyZWFtSW5TaXplICgpICsKICAgICAgICAgICAgICAgICAgICAgICAgIFpTVERfRFN0cmVhbU91
dFNpemUgKCkpOwogICBpZiAoenN0ZGlvID09IE5VTEwpCiAgICAgewotLSAKMi40Ny4zCgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
