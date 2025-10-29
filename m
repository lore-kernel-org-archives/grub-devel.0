Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D2DE4CCF9E9
	for <grub-devel@archiver.kernel.org>; Wed, 29 Oct 2025 12:57:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vE5jt-0006bj-Ts; Wed, 29 Oct 2025 08:57:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <polynomial-c@gmx.de>)
 id 1vE2X6-0001XH-Uv
 for grub-devel@gnu.org; Wed, 29 Oct 2025 05:31:56 -0400
Received: from mout.gmx.net ([212.227.17.22])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <polynomial-c@gmx.de>)
 id 1vE2Wy-0007BY-Nj
 for grub-devel@gnu.org; Wed, 29 Oct 2025 05:31:53 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1761730302; x=1762335102; i=polynomial-c@gmx.de;
 bh=9H6TTASpo01Snx3MqLIPOBfswGSix+A084GxMoH+oJk=;
 h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:
 MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=fPTWN7sZXEijwrUMHWIFWbhEmrRLc1QoG9EyqTbU7d/XFDCFp1gXtAQ9t/8s8uI2
 leSDHeV3gYbn5MK+9zCjyfqrp+pi6FTX6kgAhu5GitAwlHsOrGUWtQQXc37VhMCTb
 IGHCWcuDhzI3ohoctWIs01ReL/r7uYVplZch2own8j6EVcy20ZSgFHtss8Nilm/z2
 lg26o6USPLM1bOtuhhw5Z/4cCWKQYVVValqZSvFDLM1Njea2yY887N4195Z6Lq4zH
 WifgLdSomDeDkGLIJMB4GQ3a5H2hJ7sL/FtTvkxR82c09+vF9Y1F/aaGx+TzByJ34
 +xvrqbIs5P185YZprw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from localhost ([84.169.221.211]) by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MQv8x-1vbK0H1kNL-00Ma8A; Wed, 29
 Oct 2025 10:31:42 +0100
To: grub-devel@gnu.org
Subject: [PATCH] configure.ac: avoid bashisms
Date: Wed, 29 Oct 2025 10:31:31 +0100
Message-ID: <20251029093131.8286-1-polynomial-c@gmx.de>
X-Mailer: git-send-email 2.51.2
MIME-Version: 1.0
X-Provags-ID: V03:K1:GnpFvRCq0JWSr0wD5CyNkF90v1GvwPvnd77ujLNYf6HIzSE/JR8
 wuV6A5jqSF9h6r1R6fmQhHddaB4GnsOAIhpPy8sVavQxIE+DbqOKkp1E4OTcp0KZIoftkBP
 FzTDeSedILpjd7BTmZj9CaxVQqhMeO5ugay2TwKa+0AHYbLFFbF71Qt4P2MlrUoqJJ2ryAQ
 5MhCETawA3QxXu/Un0gGw==
UI-OutboundReport: notjunk:1;M01:P0:noxwADIw5Aw=;4tqLmlJPd0BNYW/jfRJB5zDd1fk
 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
Received-SPF: pass client-ip=212.227.17.22; envelope-from=polynomial-c@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 29 Oct 2025 08:57:19 -0400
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
From: Lars Wendler via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Lars Wendler <polynomial-c@gmx.de>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

b3IgZWxzZSBjb25maWd1cmUgY2hlY2sgZG9lc24ndCBzdWNjZWVkIHdpdGggbm9uLWJhc2ggc2hl
bGwgKGUuZy4gZGFzaCk6CgogIGNoZWNraW5nIHdoZXRoZXIgdG8gZW5hYmxlIEFNRDY0IGFzKDEp
IGZlYXR1cmUgZGV0ZWN0aW9uLi4uIC92YXIvdG1wL3BvcnRhZ2Uvc3lzLWJvb3QvZ3J1Yi0yLjE0
X3JjMS93b3JrL2dydWItMi4xNH5yYzEvY29uZmlndXJlOiAzOTE3NjogdGVzdDogeHg4Nl82NDog
dW5leHBlY3RlZCBvcGVyYXRvcgogIG5vCgphbmQgbGF0ZXIgYnVpbGQgZmFpbHMgd2l0aAoKICAv
dmFyL3RtcC9wb3J0YWdlL3N5cy1ib290L2dydWItMi4xNF9yYzEvd29yay9ncnViLTIuMTR+cmMx
L2dydWItY29yZS9saWIvbGliZ2NyeXB0LWdydWIvc3JjL2h3Zi14ODYuYzogSW4gZnVuY3Rpb24g
4oCYZGV0ZWN0X3g4Nl9nbnVj4oCZOgogIC92YXIvdG1wL3BvcnRhZ2Uvc3lzLWJvb3QvZ3J1Yi0y
LjE0X3JjMS93b3JrL2dydWItMi4xNH5yYzEvZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtZ3J1Yi9z
cmMvaHdmLXg4Ni5jOjI1MjoxNzogZXJyb3I6IOKAmEhXRl9JTlRFTF9DUFXigJkgdW5kZWNsYXJl
ZCAoZmlyc3QgdXNlIGluIHRoaXMgZnVuY3Rpb24pCiAgICAyNTIgfCAgICAgICByZXN1bHQgfD0g
SFdGX0lOVEVMX0NQVTsKICAgICAgICB8ICAgICAgICAgICAgICAgICBefn5+fn5+fn5+fn5+Cgph
bmQgb3RoZXIgY29ycmVzcG9uZGluZyBIV0ZfSU5URUxfKiBkZWZpbml0aW9ucyBiZWNhdXNlIEhB
VkVfQ1BVX0FSQ0hfWDg2IHdhcwplcnJvbmVvdXNseSBub3QgZGVmaW5lZCBieSBjb25maWd1cmUg
c2NyaXB0LgotLS0KIGNvbmZpZ3VyZS5hYyB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2Vy
dGlvbigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2NvbmZpZ3VyZS5hYyBiL2NvbmZp
Z3VyZS5hYwppbmRleCA4YTcyYzA3OGUuLjE3OTM3YmFmNCAxMDA2NDQKLS0tIGEvY29uZmlndXJl
LmFjCisrKyBiL2NvbmZpZ3VyZS5hYwpAQCAtMTE1MCw3ICsxMTUwLDcgQEAgZmkKIAogIyBJbXBs
ZW1lbnRhdGlvbiBvZiB0aGUgLS1kaXNhYmxlLWFtZDY0LWFzLWZlYXR1cmUtZGV0ZWN0aW9uIHN3
aXRjaC4KIEFDX01TR19DSEVDS0lORyhbd2hldGhlciB0byBlbmFibGUgQU1ENjQgYXMoMSkgZmVh
dHVyZSBkZXRlY3Rpb25dKQotaWYgdGVzdCB4JHRhcmdldF9jcHUgPT0geHg4Nl82NCAtYSB4JHBs
YXRmb3JtID09IHhlZmk7IHRoZW4KK2lmIHRlc3QgeCR0YXJnZXRfY3B1ID0geHg4Nl82NCAtYSB4
JHBsYXRmb3JtID0geGVmaTsgdGhlbgogICBDUFBGTEFHU19HQ1JZX0FTTT0iLURfX3g4Nl82NCAt
REhBVkVfQ1BVX0FSQ0hfWDg2IgogICBBQ19BUkdfRU5BQkxFKGFtZDY0LWFzLWZlYXR1cmUtZGV0
ZWN0aW9uLAogICAgIEFTX0hFTFBfU1RSSU5HKFstLWRpc2FibGUtYW1kNjQtYXMtZmVhdHVyZS1k
ZXRlY3Rpb25dLAotLSAKMi41MS4yCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
