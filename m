Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DC92DCCF9EA
	for <grub-devel@archiver.kernel.org>; Thu, 30 Oct 2025 06:33:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vEMDO-0005wl-4G; Thu, 30 Oct 2025 02:32:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <polynomial-c@gmx.de>)
 id 1vEMD6-0005pV-Bx
 for grub-devel@gnu.org; Thu, 30 Oct 2025 02:32:42 -0400
Received: from mout.gmx.net ([212.227.15.19])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <polynomial-c@gmx.de>)
 id 1vEMCw-0005xS-4C
 for grub-devel@gnu.org; Thu, 30 Oct 2025 02:32:35 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1761805943; x=1762410743; i=polynomial-c@gmx.de;
 bh=mLWvunSIe4xRxYXL0E0M3zjDbajHYsgk79f1euteU5k=;
 h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=QqDYsi8BpZt+6lMy+Scwup7mQXLaF2+BOksEbjOOzhigDkBjoNUh8fhUpgMql5vt
 Uh3YZB4lZnaFHXGyxbPLsxYCITmpKCd52w5zqRvHsoLDwfuQvrIiUWHtzQnsVS600
 0jKiREU5EuHCwXeq6Ii95Nouv0Qo02Ma6o8ycD3WqIdNxbOygBG2to99B137tOiaW
 pG61zIwlAQ0CF0Q8lE4H9Ml47r9Zae2k3M5FqwEnLAXHIMTu3g3ABH6VOvV/STuIS
 L/n4thI9I3SBvVappf+u/tXk+kndBmgmICH7zGPst/hOuHGxQednmRCejd/OEpynd
 dg39iRFwSbJQHokdlw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from localhost ([84.169.221.211]) by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MZTmO-1vjooK3u2o-00OLrv; Thu, 30
 Oct 2025 07:32:22 +0100
To: grub-devel@gnu.org
Subject: [PATCH] configure.ac: avoid bashisms
Date: Thu, 30 Oct 2025 07:31:59 +0100
Message-ID: <20251030063159.11177-1-polynomial-c@gmx.de>
X-Mailer: git-send-email 2.51.2
In-Reply-To: <yvcber47feftacagpslbbfrs3wf53wvalwlyynpjsqjolbajg7@qkqzxkqxz4gt>
References: <yvcber47feftacagpslbbfrs3wf53wvalwlyynpjsqjolbajg7@qkqzxkqxz4gt>
MIME-Version: 1.0
X-Provags-ID: V03:K1:oCr5pSlIc2otLjDWevQhB45Fd71ODneO74nRVQXqjJXV5pgx9F0
 MAnum3GZwqalncc9rXi0XyinGR3EE4Hzan49vQKbTU3ociZcBiRk9xePJLuvUeBE5Snbusl
 AKP2sWXa+qvchP9WYOhW2JQEIe9c2pHTtZPs2+o+JseIl0Cmm/O7/DRt5rWEMrsvdpf26rr
 7Xxr21rKqWGk/A+4l1guQ==
UI-OutboundReport: notjunk:1;M01:P0:VHHad5EWfP0=;t0yJu3rctJ26eorDU4WOHCg3kfc
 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
Received-SPF: pass client-ip=212.227.15.19; envelope-from=polynomial-c@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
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
c2NyaXB0LgoKU2lnbmVkLW9mZi1ieTogTGFycyBXZW5kbGVyIDxwb2x5bm9taWFsLWNAZ214LmRl
PgotLS0KIGNvbmZpZ3VyZS5hYyB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigr
KSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2NvbmZpZ3VyZS5hYyBiL2NvbmZpZ3VyZS5h
YwppbmRleCA4YTcyYzA3OGUuLjE3OTM3YmFmNCAxMDA2NDQKLS0tIGEvY29uZmlndXJlLmFjCisr
KyBiL2NvbmZpZ3VyZS5hYwpAQCAtMTE1MCw3ICsxMTUwLDcgQEAgZmkKIAogIyBJbXBsZW1lbnRh
dGlvbiBvZiB0aGUgLS1kaXNhYmxlLWFtZDY0LWFzLWZlYXR1cmUtZGV0ZWN0aW9uIHN3aXRjaC4K
IEFDX01TR19DSEVDS0lORyhbd2hldGhlciB0byBlbmFibGUgQU1ENjQgYXMoMSkgZmVhdHVyZSBk
ZXRlY3Rpb25dKQotaWYgdGVzdCB4JHRhcmdldF9jcHUgPT0geHg4Nl82NCAtYSB4JHBsYXRmb3Jt
ID09IHhlZmk7IHRoZW4KK2lmIHRlc3QgeCR0YXJnZXRfY3B1ID0geHg4Nl82NCAtYSB4JHBsYXRm
b3JtID0geGVmaTsgdGhlbgogICBDUFBGTEFHU19HQ1JZX0FTTT0iLURfX3g4Nl82NCAtREhBVkVf
Q1BVX0FSQ0hfWDg2IgogICBBQ19BUkdfRU5BQkxFKGFtZDY0LWFzLWZlYXR1cmUtZGV0ZWN0aW9u
LAogICAgIEFTX0hFTFBfU1RSSU5HKFstLWRpc2FibGUtYW1kNjQtYXMtZmVhdHVyZS1kZXRlY3Rp
b25dLAotLSAKMi41MS4yCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
