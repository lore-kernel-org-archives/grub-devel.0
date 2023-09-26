Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3C590E7E650
	for <grub-devel@archiver.kernel.org>; Tue, 26 Sep 2023 16:58:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qlBNb-0000yu-Je; Tue, 26 Sep 2023 12:57:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <caoxingk@qq.com>) id 1qlBNa-0000yg-G9
 for grub-devel@gnu.org; Tue, 26 Sep 2023 12:57:46 -0400
Received: from out162-62-57-210.mail.qq.com ([162.62.57.210])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <caoxingk@qq.com>) id 1qlBNV-00064j-4d
 for grub-devel@gnu.org; Tue, 26 Sep 2023 12:57:46 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1695747451; bh=+CcLnkS0jv2ue62EU9FJX16U8fBZgTFsLVAOYa5C+p4=;
 h=From:To:Subject:Date;
 b=GBdSRAgeTqYIDmn1vi4AGXsex5nyknqKWJ2/ctHr7igdHwW5R8I/L/HbdYYM7+UA7
 iHKJAy5SRCjZZIzL0IzOtT7X/9i9Qnbx15qdzcWGc9s2oGXDDWRDGCcY4738kfEpaE
 wJkdSSwLSwdT/0UshELxJ1U6Hj5Fr8FTW2mt2W0s=
X-QQ-FEAT: zaIfg0hwV2qIr1cRyb/3r8rZadhZqn1X
X-QQ-SSF: 00010000000000F0000000000000
X-QQ-XMRINFO: NI4Ajvh11aEj8Xl/2s1/T8w=
X-QQ-XMAILINFO: OPZaYMzr2GThr7L241ly9VI4EazFX3aQsKC4SmqM5hPYD4cJydRWZ/rgArDRKU
 r0KbnwIkog+axlvRrvJv6KfA+e0P353RlaYi7l4/3HLivcBRJ8IWoDelzrUO+QYQii2PSuGRgp6MN
 mQVHcx0fReH24Jj/cNjGIPhEniq2AtWgNAXDP51LWAf3XamJmXuoBfS8xGW+kTf7LCpRWZBgXKBdq
 jSbDcqvX+obki75Fd7GoII78opjsfNh3oi9HzTLk8AfvkgWsVol1ctMG2050IqS+yBwlEq84BwpdO
 26wShoU4DWZeL95BOSGtAXZNPW9q2VraOZDuy3pARWqGnKOxeDHP8O7Hr0v9KBXtRWhxOsn0ZnzBp
 XBGme7JYXMMMw2n71wCdUGlbuZPtWMDMUt/ar/FSdncQZyeSWQhIqM6k94jUPeuu5GMOBRHT4zDLI
 zltyapabp2qX8O3S/BYoNSeF773g60DWXgEAHpOpt75dA7PXcNkHn7lflqIH3WXwL5yA6SBg35JpY
 VZ62MY3KhuoLIWLsYz37uxgSG+OP/+9oerNHhARhJCMszQdW+QfkLf8dqy4aZ0b23hUz8IE/F6CbD
 uvLtWqFJoqbGvMi1lu8Ysfvr7VQaHTbFEX22hESO1UxzAfjm7YXfX/9uegEzf1OMl9jKLNXJVU96M
 C89MdoVxybtIWfU1bEqZM9L5Wt0rpZQJIHCc26Y/G8msuDmjrZZ0ngeuDUvJnCF/2FCNvWMbiph76
 4vcALcneqn63maH1Ie/WSWIXlTA7s+vGnG0c/Zu+ZmBpD0PMB7kfRF6vEYD8of9cO+8Inf7zaA9fb
 /T7A3fht5zHtPuGQFTpnTK4dw72AGsYCQPjweOatUcyeq4Mntg+wooha27jspcl5/a/KgErn/uGQe
 nJ6/TsWaqJ5zibgoQYBr2OK3LDd8VgCFQ2AVuW+Lv/bF/27q5wMpH22FL++tSeNKU+785XkDcSfAU
 o+C6EyF5+l8dpDiUxg
X-HAS-ATTACH: no
X-QQ-BUSINESS-ORIGIN: 2
X-Originating-IP: 255.65.251.203
X-QQ-STYLE: 
X-QQ-mid: webmail540t1695747384t5490588
To: "=?ISO-8859-1?B?Z3J1Yi1kZXZlbA==?=" <grub-devel@gnu.org>
Subject: How Linus distro like Fedora named all utilities binary file prefixed
 with grub2-*
Mime-Version: 1.0
Date: Wed, 27 Sep 2023 00:56:24 +0800
X-Priority: 3
Message-ID: <tencent_81DD38595C658EB592052C6ED0DCC476A307@qq.com>
X-QQ-MIME: TCMime 1.0 by Tencent
X-Mailer: QQMail 2.x
X-QQ-Mailer: QQMail 2.x
Received-SPF: pass client-ip=162.62.57.210; envelope-from=caoxingk@qq.com;
 helo=out162-62-57-210.mail.qq.com
X-Spam_score_int: 21
X-Spam_score: 2.1
X-Spam_bar: ++
X-Spam_report: (2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 FROM_EXCESS_BASE64=0.001, HELO_DYNAMIC_IPADDR=1.951, NO_FM_NAME_IP_HOSTN=0.001,
 RCVD_ILLEGAL_IP=1.3, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, RDNS_DYNAMIC=0.982, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
From: document via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: =?ISO-8859-1?B?ZG9jdW1lbnQ=?= <caoxingk@qq.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGksDQoNCkFueW9uZSB0ZWFjaCBtZSBob3cgZ3J1YiAyIGJ1aWxkIGZyb20gc291cmNlIGJ1dCBh
bGwgdXRpbGl0aWVzIGJpbmFyeSBmaWxlIHdpbGwgcHJlZml4ZWQgd2l0aCBncnViMi0qLA0KZS5n
IC91c3IvYmluL2dydWItbWtpbWFnZSB3aWxsIGluc3RhbGxlZCBhcyAvdXNyL2Jpbi9ncnViMi1t
a2ltYWdlLCB5ZXMsIEZlZG9yYSBkaWQgaXQuDQoNCkkndmUgY2hlY2tlZCBzb21lIHdlYiBwYWdl
cyBlc3BlY2lhbGx5ICJodHRwczovL3NyYy5mZWRvcmFwcm9qZWN0Lm9yZy9ycG1zL2dydWIyL3Ry
ZWUvcmF3aGlkZSINCmJ1dCBJIGNhbiBub3QgZmluZCBvdXQgaG93IFJlZGhhdCBsZXQgR1JVQiAy
IHV0aWxpdGllcyBhbGwgcHJlZml4ZWQgd2l0aCAnZ3J1YjInKHN1Y2ggYXMgZ3J1Yi1ta2ltYWdl
DQpjaGFuZ2VkIHRvIGdydWIyLW1raW1hZ2UgYXMgSSBzYWlkIGFib3ZlKSwgaXQgaXMgdG9vIG11
Y2ggbm9pc2UgYW5kIGhhcmQgZm9yIG1lIHRvIGZpbmQgdGhlIGV4cGVjdGVkIGxpbmVzLg0KDQpP
bmUgbW9yZSB0aGluZywgSSBhbSBub3QgdGFsa2luZyBhYm91dCBncnViIGxlYWN5IGFuZCBzb3Jy
eSBhYm91dCBteSBwb29yIEVuZ2xpc2ggOlAKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
