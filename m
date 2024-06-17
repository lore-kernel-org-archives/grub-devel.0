Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F39B4C27C79
	for <grub-devel@archiver.kernel.org>; Mon, 17 Jun 2024 19:04:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sJHdx-0003Ay-Cr; Mon, 17 Jun 2024 15:03:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sJHdv-00037t-Mq
 for grub-devel@gnu.org; Mon, 17 Jun 2024 15:03:51 -0400
Received: from mout.gmx.net ([212.227.15.18])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sJHdt-0006BF-Co
 for grub-devel@gnu.org; Mon, 17 Jun 2024 15:03:51 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
 s=s31663417; t=1718651026; x=1719255826; i=scdbackup@gmx.net;
 bh=+PngQiLJxDS9+zhoKkcE7Q2LtgCZfU1EzCSn/Z8wRpw=;
 h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-Id:
 MIME-Version:Content-Transfer-Encoding:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=lxDpPPTVK8vslkgUMZrXZeLC1rULzGI2UWcbGLc/k6vcm7UFa2q1E0zMgWQfVY+w
 D1i1ewQkKXMLH+gG4mx4SK+Zfo+ksoJcsOUpntwzBtNrJs6Ih6s5Si3KoKwMCh7o6
 +ScmQXs6rpnF2Q7Qf76axBIQ2XctwxJ8B57HFMSod7FjSjAlvyHm7Om3z3r4oo7Qo
 MT3r1YEOj/0hm087fJyIUAzbC0ePQxbc3A00x7WwlY7/MjsDEvhlmGsuYBVDo1vuZ
 Zhn/pDnsLYcliX79wm744yvwnUJM7BK6rbKsae1dZIVrskCw+KU9vkh/7N0j+ZmJD
 chSyv7KGStlRYM/sUg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from ts7.local ([84.179.232.55]) by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MOREi-1s1Dci0ge6-00RcWJ; Mon, 17
 Jun 2024 21:03:46 +0200
To: grub-devel@gnu.org
Subject: [PATCH 1/1] util/grub-mkrescue: Check existence of option arguments
Date: Mon, 17 Jun 2024 21:03:00 +0200
Message-Id: <20240617190300.1782-1-scdbackup@gmx.net>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
X-Provags-ID: V03:K1:HxqyxuBNYrHyTk+4b6yJvW2wSctbtpwNMxRG9cWFVERpZ5YFaxU
 r8BCrC7HoQd4vaAbK77hZCilI0o1GTzcDTFpz3HyHKcreAkMR2nCJCZqLDc9Y7hKrXRkbxG
 qjKBk6BKFdYwfSBPCbHmT07OEr6qCNaNVBDY3kBR8RnLRBTw4PXFK37QDF6ELvSq7/z3IX3
 MByvsNH4dsdeMMmKZSIQg==
UI-OutboundReport: notjunk:1;M01:P0:8m5T1NXrtMA=;gMBRUh/RmjjLzhNJg+9bHOaIus6
 da4OK4sjQ8O+TAMd3cgTc+RkLvGCuHlzpcCIeGrEctJXy9vqEosHV5L6e751RCZnTEz4OG8Px
 Yr++1tZKxi5oZ2m8QgTF4S7DEz1DdUo48nRPrwVgddEzdzYCtnZzdRMzBPvaF37dz4kuJiYqu
 a+3j/QZGNBZcmnBKp7FKzXo7/LWqL5XzgMsFckCfgf9knzmDypQydf9AOEqzePw2Q1l7RaVuR
 UhBPMpmVo9Nf15IenS4S7G1GtfQ+X9CZXYPwPmJZDnvwP2ATryl5GtCyRFpG5A+ly3ogn15l1
 oVKO0GRQGtwUHf0NNr1LZUszfeOoGH7gUCab6F5hxP7mo/4iXGcqINjY7SZQ1bEGoc7miVvep
 dtQs59D1Dcf87oVCiN1R80os/469XvUli/NH9W43O3gKB6LIo09JKiHi1NW63496jjiGUZT65
 wyvycuGpYJsa5tc+bXaXh9L1ceMvRmyPPo8bhTHI7iohL4z2e/rO7CPFiaLmp6uWBTJML7SBb
 RC5z//sLPPV16GxXwowGhhTOb189jFaSlKmlpgFNUywdFugw11thPKgR9sXiSPHeQTM8J++NS
 u09MU7wrqCEka+COv1AJs591RBm8erbXrREgZ252ORYt1XqMC+PlvhG12YoB632+R1srfsQcs
 PBV6jcswaKrVqRWwkFVnPlzdBMy3yX6Nh4HmTsm45tvI3cQB5HpBDZD5q0mUAhvtP17JXM9TG
 dCXhSPMeR3xcAjivOpA+sfAwzKQ7Faeui/Xx0nBSFF5UO2C5PB4/5h6o6Mo1G9FzoAaYPOL5t
 Px207ZKF6z3ixWf9lj1Ooi1I1BVlDfUEbQvjPnY3eNxcg=
Received-SPF: pass client-ip=212.227.15.18; envelope-from=scdbackup@gmx.net;
 helo=mout.gmx.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QXMgcmVwb3J0ZWQgYnkgVmljdG9yaWlhIEVnb3JvdmEgaW4gYnVnIDY1ODgwLCBncnViLW1rcmVz
Y3VlIGRvZXMgbm90CnZlcmlmeSB0aGF0IHRoZSBleHBlY3RlZCBhcmd1bWVudCBvZiBhbiBvcHRp
b24gbGlrZSAtZCBvciAtayBkb2VzIHJlYWxseQpleGlzdCBpbiBhcmd2LgpTbyBjaGVjayB0aGUg
bG9vcCBjb3VudGVyIGJlZm9yZSBpbmNyZW1lbnRpbmcgaXQgaW5zaWRlIHRoZSBsb29wIHdoaWNo
CmNvcGllcyBhcmd2IHRvIGFyZ3BfYXJndi4gSXNzdWUgYW4gZXJyb3IgbWVzc2FnZSBzaW1pbGFy
IHRvIHdoYXQgb2xkZXIKdmVyc2lvbnMgb2YgZ3J1Yi1ta3Jlc2N1ZSBkaWQgd2l0aCBhIG1pc3Np
bmcgYXJndW1lbnQgKGUuZyAyLjAyKS4KCkZpeGVzOiBodHRwczovL3NhdmFubmFoLmdudS5vcmcv
YnVncy9pbmRleC5waHA/NjU4ODAKU2lnbmVkLW9mZi1ieTogVGhvbWFzIFNjaG1pdHQgPHNjZGJh
Y2t1cEBnbXgubmV0PgotLS0KIHV0aWwvZ3J1Yi1ta3Jlc2N1ZS5jIHwgNiArKysrKysKIDEgZmls
ZSBjaGFuZ2VkLCA2IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS91dGlsL2dydWItbWtyZXNj
dWUuYyBiL3V0aWwvZ3J1Yi1ta3Jlc2N1ZS5jCmluZGV4IGFiY2MxYzJmNS4uODcxNGQ4MTllIDEw
MDY0NAotLS0gYS91dGlsL2dydWItbWtyZXNjdWUuYworKysgYi91dGlsL2dydWItbWtyZXNjdWUu
YwpAQCAtNDc3LDYgKzQ3Nyw5IEBAIG1haW4gKGludCBhcmdjLCBjaGFyICphcmd2W10pCiAgICAg
Zm9yIChpID0gMTsgaSA8IGFyZ2M7IGkrKykKICAgICAgIHsKIAlpZiAoc3RyY21wIChhcmd2W2ld
LCAiLW91dHB1dCIpID09IDApIHsKKwkgIGlmIChpICsgMSA+PSBhcmdjKQorCSAgICBncnViX3V0
aWxfZXJyb3IgKCIlcyAtLSAnJXMnIiwgXygib3B0aW9uIHJlcXVpcmVzIGFuIGFyZ3VtZW50Iiks
CisJICAgICAgICAgICAgICAgICAgICAgYXJndltpXSk7CiAJICBhcmdwX2FyZ3ZbYXJncF9hcmdj
KytdID0gKGNoYXIgKikgIi0tb3V0cHV0IjsKIAkgIGkrKzsKIAkgIGFyZ3BfYXJndlthcmdwX2Fy
Z2MrK10gPSBhcmd2W2ldOwpAQCAtNDg1LDYgKzQ4OCw5IEBAIG1haW4gKGludCBhcmdjLCBjaGFy
ICphcmd2W10pCiAJc3dpdGNoIChhcmdzX3RvX2VhdCAoYXJndltpXSkpCiAJICB7CiAJICBjYXNl
IDI6CisJICAgIGlmIChpICsgMSA+PSBhcmdjKQorCSAgICAgIGdydWJfdXRpbF9lcnJvciAoIiVz
IC0tICclcyciLCBfKCJvcHRpb24gcmVxdWlyZXMgYW4gYXJndW1lbnQiKSwKKwkgICAgICAgICAg
ICAgICAgICAgICAgIGFyZ3ZbaV0pOwogCSAgICBhcmdwX2FyZ3ZbYXJncF9hcmdjKytdID0gYXJn
dltpKytdOwogCSAgICAvKiBGYWxsdGhyb3VnaCAgKi8KIAkgIGNhc2UgMToKLS0KMi4zOS4yCgoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
