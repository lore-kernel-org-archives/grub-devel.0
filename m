Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 618C1EDEBFF
	for <grub-devel@archiver.kernel.org>; Wed,  4 Mar 2026 02:42:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vxcBA-0006Y4-CN; Tue, 03 Mar 2026 21:41:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vxcB9-0006Xu-Ai
 for grub-devel@gnu.org; Tue, 03 Mar 2026 21:41:39 -0500
Received: from mail-qt1-x82c.google.com ([2607:f8b0:4864:20::82c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vxcB7-00033m-OB
 for grub-devel@gnu.org; Tue, 03 Mar 2026 21:41:39 -0500
Received: by mail-qt1-x82c.google.com with SMTP id
 d75a77b69052e-50334dd44d2so73129001cf.1
 for <grub-devel@gnu.org>; Tue, 03 Mar 2026 18:41:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1772592096; x=1773196896; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=L0WH0A6FnG8eUTnCYDWMskXenSv9Nl9ozDlDXrB1UUE=;
 b=f68lgQQ6isA3mZYIiberb3lDSgFBWuKGPpzP8CV/U5aPDncAQeNkOH4ksRlo+7GdbE
 w6NF/Mt39wRWkJM40W98mmzmnQ5gXxsqz07OqMuBd4BIiIsnCbT0uRyC7GRZiqlzeeE+
 3vHzD67vrw5dVJULohu4viw/hP7dBWsYmHofl4aQTVaJtjwA6sw2QwDVPWripiK8Tw0i
 XMdVxjwNzS1fpaHn66ycB4xemuBj9W7CkIUOUwMFa3rVcWU8AhD+iYQTCYiTkyvpEGgr
 qS/36GwFuY9yUbBOeFBa1kDLV+0f/FYNRrdbFghQb3QqBBNVOLJtScyxQg7fGU4EQep9
 Ij7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1772592096; x=1773196896;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=L0WH0A6FnG8eUTnCYDWMskXenSv9Nl9ozDlDXrB1UUE=;
 b=GHreDFPVGlGQuooQgMVWFfj3WoO/I/CAXbOnCRX3+0RsyEi4sz/B+z/tpwHQMxGnU1
 c/fEjCHBPH1x5bPmFVB6d9YavLOSwcRZtqUSHr6aCe5HsICiNQU/AoiCf7H9nhvsnq42
 IiQky9nTP2cDF01L1K/26JQCp9essoJkuukzEHK9hmbLWj1vXg320mnNlDfnQ1oLKgDD
 ac/70SqhLEY2IECAquPs0KJBOw5huze8yP/H3ImzzJgk8oPwvJg0jpGA6A9Hv4zvHmNG
 NMCI0WEdoSHJxk0pWAUDCAkn8lFgvzoIrz1fpjQuGMEIuNhzRzuq5f2ifRQeO1vJfmUb
 rfhw==
X-Gm-Message-State: AOJu0Ywvb47W6S3IDbJB8QVNefvMXx0lIi5WHxWCsmY0ZRWXSEl6gILj
 L8WRXRi0Op5q+VagInHdWpCQNZEY80He4xr50PIf+CVMQbvmKb1f0kHcB2llIw==
X-Gm-Gg: ATEYQzwUWk9bc8BUyzi1eACDPDX44QJq/oCP4tWumP8HB6fuIsHqfWs16FOvpaJ71VK
 z5SQ/ArURmWAMbcGQXiSuP1LqOHMcR2mW/TryjX/a50teCFCNMtqBGtoAEfIzcgVDx+0CXwopoO
 TE44zfSNvs4hKj0ldh19h9+FCumUT/B0WuO1v+m0bYmcbZU1AFJYtnBO9JQvnw0srAJXuGhX1JX
 0cnWUY3w/rWCC02qu1lwI79vvVrCsoYRZqIE9Q6pD9PDif4YmaovSug0kXmYbxvjZ0dbdIrrgRa
 CaO+7XB4lcKyuU+GS//TEaqF694QfqknZ4Ut0J+iwbhRgQrbNSup+VUn33HGGClLq6yAeMxB9a/
 PIEdRxUfM+p2STC0yqDZevC0ui38BBuDG3iQo+G754ysmO6Fjn1PoLMg+6ZnNV5lPW0sJocWEya
 YdjKGzjjh2v2TpkyEYtBDXchcRPjdokWuAdOE=
X-Received: by 2002:ac8:5a11:0:b0:4e8:93a1:7464 with SMTP id
 d75a77b69052e-508db222cbdmr9058071cf.15.1772592096524; 
 Tue, 03 Mar 2026 18:41:36 -0800 (PST)
Received: from localhost.localdomain ([2602:47:d950:ab00:9e6b:ff:fe52:2d0a])
 by smtp.googlemail.com with ESMTPSA id
 d75a77b69052e-50744ad028esm145392461cf.25.2026.03.03.18.41.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 03 Mar 2026 18:41:36 -0800 (PST)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Cc: Nicholas Vinson <nvinson234@gmail.com>, dkiper@net-space.pl,
 floppym@gentoo.org
Subject: [PATCH v4 2/9] grub-core: Update kernel image generation
Date: Tue,  3 Mar 2026 21:41:14 -0500
Message-ID: <4a3c6c018d7c08e4f6e25bb675b94faaf4c27164.1772591795.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1772591795.git.nvinson234@gmail.com>
References: <cover.1772591795.git.nvinson234@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::82c;
 envelope-from=nvinson234@gmail.com; helo=mail-qt1-x82c.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhlIGkzODYtcGMga2VybmVsIGltYWdlIGZhaWxzIHRvIGJ1aWxkIGJlY2F1c2Ugb2YgY2hhbmdl
cyBtYWRlIHRvCmFkZHJlc3MgbGQubGxkLTIxIGFuZCBuZXdlciBsaW5raW5nIGlzc3Vlcy4gU3Bl
Y2lmaWNhbGx5LCB3aXRoCmxkLmxsZC0yMSwgaWYgeW91IHRyeSB0byBzZXQgdGhlIHRleHQgc2Vj
dGlvbiBhZGRyZXNzIGJlbG93IGltYWdlIGJhc2UKYWRkcmVzcyB3aGVuIGxpbmtpbmcgYSBub24t
cmVsb2NhdGFibGUgYmluYXJ5LCBsZC5sbGQgd2lsIGZhaWwgdG8gbGluay4KClN3aXRjaGluZyB0
byB1c2luZyBhIGN1c3RvbWl6ZWQgbGlua2VyIHNjcmlwdCBzb2x2ZXMgdGhlIGlzc3VlIGFuZCBp
cyBhCm1vcmUgcm9ib3N0IHNvbHV0aW9uIHRvIHN1cHBvcnRpbmcgbXVsdGlwbGUgbGlua2VycyB0
aGFuIGF0dGVtcHRpbmcgdG8KZmluZCBhIHNldCBvZiBjb21tYW5kLWxpbmUgZmxhZ3MgdGhhdCBz
YXRpc2lmaWVkIGFsbCBzdXBwb3J0ZWQgbGlua2VycwphbmQgbGlua3MgdGhlIGtlcm5lbCBwcm9w
ZXJseS4gSW4gdGhlIHdvcnN0IGNhc2UsIGNvbnRpbnVlZCB1c2Ugb2YKY29tbWFuZC1saW5lIGZs
YWdzIGNvdWxkIHJlc3VsdCBpbiBoYXZpbmcgdG8gY3JlYXRlIGNvZGUgYnJhbmNoZXMgdG8Kc3Vw
cG9ydCB2YXJpb3VzIGxpbmtlcnMuCgpGb3IgZXhhbXBsZSwgd2hlbiBkZWFsaW5nIHdpdGgganVz
dCBsZC5iZmQgYW5kIGxkLmxsZCwgdGhlIGJlaGF2aW9yYWwKZGlmZmVyZW5jZXMgYmV0d2VlbiB0
aGUgdHdvIG1hZGUgZmluZGluZyBhIHByb3BlciBzdWJzZXQgb2YgZmxhZ3MgdGhhdAp3b3JrZWQg
aW1wb3NzaWJsZS4gVGhlIHByZXZpb3VzIGF0dGVtcHQgZHJvcHBlZCAtVHRleHQgZm9yIC0taW1h
Z2UtYmFzZSwKd2hpY2ggaGFzIGJlZW4gcHJvdmVuIG5vdCB0byB3b3JrLiBUaGUgc2ltcGxlc3Qg
Y29ycmVjdGlvbiwKLVdsLC0taW1hZ2UtYmFzZT0wIC1XbCwtVHRleHQsIGRpZCBub3Qgd29yayBi
ZWNhdXNlIHRoYXQgb3B0aW9uIHJlc3VsdGVkCmluIGEgR1JVQiBrZXJuZWwgdGhhdCBlbnRlcmVk
IGludG8gYSB0aWdodCBpbmZpbml0ZSByZWZyZXNoIGxvb3AuCgpNb3Jlb3ZlciwgbGQubGxkIGRv
ZXMgbm90IG9yZGVyIHRoZSBzZWN0aW9ucyB0aGUgc2FtZSB3YXkgbGQuYmZkIGRvZXMsCmFuZCB0
aGF0IHJlc3VsdHMgaW4gb2JqZWN0IGZpbGVzIHdpdGggZ2FwcyBvciBob2xlcyB3aGVuIHNlY3Rp
b25zIGFyZQpzdHJpcHBlZC4gSSBzdXNwZWN0LCBidXQgZGlkIG5vdCBpbnZlc3RpZ2F0ZSwgdGhh
dCB0aGlzIHBsYXlzIGEgcm9sZSBpbgp0aGUgaW5maW5pdGUgcmVmcmVzaCBsb29wIEkgbWVudGlv
bmVkIGVhcmxpZXIuCgpUaGUgZWFzaWVzdCB3YXkgdG8gcmVzb2x2ZSBhbGwgdGhpcyBpcyB0byB1
c2UgY3VzdG9taXplZCBsaW5rZXIgc2NyaXB0cy4KVGhlc2Ugc2NyaXB0cywgYnkgZGVmYXVsdCwg
b3ZlcnJpZGUgYW55IGRlZmF1bHQgY29uZmlndXJhdGlvbiB0aGUgbGlua2VyCndvdWxkIG90aGVy
d2lzZSBpbXBvc2UsIGFsbG93IGZvciBjb21wbGV0ZSBjb250cm9sIGluIGFsaWduaW5nIHNlY3Rp
b25zLAphbmQgYWxsb3dzIEdSVUIgdG8gc3BlY2lmeSB3aGVyZSBpbiB0aGUgbG9hZCBzZWdtZW50
IGVhY2ggc2VjdGlvbiBnb2VzLgoKVGhpcyBwYXRjaCBzZXJpZXMgZG9lcyByZXF1aXJlIGxpbmtl
cnMgdG8gc3VwcG9ydCB0aGUgLS1kZWZzeW0gZmxhZywKd2hpY2ggcmVxdWlyZXMgaXRzIGFyZ3Vt
ZW50IHRvIGJlIG9mIHRoZSBmb3JtICdzeW09YWRkcmVzcycgYXMgJ3N5bQphZGRyZXNzJyBpcyBu
b3Qgc3VwcG9ydGVkLgoKU2lnbmVkLW9mZi1ieTogTmljaG9sYXMgVmluc29uIDxudmluc29uMjM0
QGdtYWlsLmNvbT4KLS0tCiBjb25mL2kzODYtcGMta2VybmVsLmxkcyB8IDUxICsrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrCiAxIGZpbGUgY2hhbmdlZCwgNTEgaW5zZXJ0
aW9ucygrKQogY3JlYXRlIG1vZGUgMTAwNjQ0IGNvbmYvaTM4Ni1wYy1rZXJuZWwubGRzCgpkaWZm
IC0tZ2l0IGEvY29uZi9pMzg2LXBjLWtlcm5lbC5sZHMgYi9jb25mL2kzODYtcGMta2VybmVsLmxk
cwpuZXcgZmlsZSBtb2RlIDEwMDY0NAppbmRleCAwMDAwMDAwMDAuLmQ0MGM3NzM2YwotLS0gL2Rl
di9udWxsCisrKyBiL2NvbmYvaTM4Ni1wYy1rZXJuZWwubGRzCkBAIC0wLDAgKzEsNTEgQEAKK0VO
VFJZKF9zdGFydCkKKworLyoKKyAqIEFsaWduIHNlY3Rpb25zIHRvIGEgMTYtYnl0ZSBib3VuZGFy
eS4gVGhpcyBndWFyYW50ZWVzIEFCSSBjb21wYXRpYmlsaXR5IHdpdGgKKyAqIEMgZ2VuZXJhdGVk
IGNvZGUKKyAqLworU0VDVElPTl9BTElHTiA9IDB4MTA7CisKK1BIRFJTIHsKKyAgICB0ZXh0IFBU
X0xPQUQgRkxBR1MoNykgLyogUEZfUiB8IFBGX1cgfCBQRl9YICovOworfQorCitTRUNUSU9OUwor
eworICAgIC8qCisgICAgICogU2V0IHNlY3Rpb24gYWxpZ25tZW50IHRvIDEuIFRoaXMgYWxsb3dz
IHNlY3Rpb25zIHRvIGJlIGFsaWduZWQgd2l0aG91dAorICAgICAqIGNyZWF0aW5nIGhvbGVzIGlu
IHRoZSBWTUEgc3BhY2Ugb3IgZ2FwcyBpbiB0aGUgZmlsZS4KKyAgICAgKi8KKyAgICAuID0gX2dy
dWJfdGV4dF9iYXNlOworICAgIC50ZXh0IEFMSUdOKDB4MSkgOiB7CisgICAgICAgIF9zdGFydCA9
IC47CisgICAgICAgICooLnRleHQgLnRleHQuKikKKyAgICAgICAgLiA9IEFMSUdOKFNFQ1RJT05f
QUxJR04pOworICAgIH0gOnRleHQKKyAgICAucm9kYXRhIEFMSUdOKDB4MSkgOiB7CisgICAgICAg
ICooLnJvZGF0YSAucm9kYXRhLiopCisgICAgICAgIC4gPSBBTElHTihTRUNUSU9OX0FMSUdOKTsK
KyAgICB9IDp0ZXh0CisgICAgLm1vZHVsZV9saWNlbnNlIEFMSUdOKDB4MSkgOiB7CisgICAgICAg
ICooLm1vZHVsZV9saWNlbnNlKQorICAgICAgICAuID0gQUxJR04oU0VDVElPTl9BTElHTik7Cisg
ICAgfSA6dGV4dAorICAgIC5kYXRhIEFMSUdOKDB4MSkgOiB7CisgICAgICAgICooLmRhdGEgLmRh
dGEuKikKKyAgICAgICAgLiA9IEFMSUdOKFNFQ1RJT05fQUxJR04pOworICAgICAgICBfZWRhdGEg
PSAuOworICAgIH0gOnRleHQKKyAgICAuYnNzIEFMSUdOKDB4MSkgOiB7CisgICAgICAgIF9fYnNz
X3N0YXJ0ID0gLjsKKyAgICAgICAgKiguYnNzIC5ic3MuKikKKyAgICAgICAgKihDT01NT04pCisg
ICAgICAgIC4gPSBBTElHTihTRUNUSU9OX0FMSUdOKTsKKyAgICAgICAgX2VuZCA9IC47CisgICAg
fSA6dGV4dAorICAgIC9ESVNDQVJELyA6IHsKKyAgICAgICAgKiguaW50ZXJwKQorICAgICAgICAq
KC5ub3RlKikKKyAgICAgICAgKiguY29tbWVudCkKKyAgICAgICAgKiguYnVpbGQtaWQpCisgICAg
fQorfQotLSAKMi41My4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
