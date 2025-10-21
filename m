Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D81BBCCD184
	for <grub-devel@archiver.kernel.org>; Tue, 21 Oct 2025 15:59:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vBEjA-00018U-9k; Tue, 21 Oct 2025 11:56:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gunthorp@deltatee.com>)
 id 1vBEj8-00017W-P1
 for grub-devel@gnu.org; Tue, 21 Oct 2025 11:56:46 -0400
Received: from ale.deltatee.com ([204.191.154.188])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gunthorp@deltatee.com>)
 id 1vBEj5-0007pL-QO
 for grub-devel@gnu.org; Tue, 21 Oct 2025 11:56:46 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=deltatee.com; s=20200525; h=Subject:MIME-Version:References:In-Reply-To:
 Message-ID:Date:Cc:To:From:content-disposition;
 bh=OowBuS9/GOuqcmqLCDfFLJVJ6bHXJBNi7urJFIAPUbw=; b=CZpB6NXL4G8vRCIoaZBmWzx4Ij
 cLpha5nIQOMCOLv8gjbBKMRt3C4yl1dVstv4RYYBmpgpjvSZm/ysXWmV6FArwfdJBAhmut+saxGtR
 btmH3oESqgoKwgzzLiuH6r0Y1jjhyNimb9cVqIPA7++NoEGMS9p0I6eMkcuQFSxPP8iu60iPlP19+
 pz/sQ9O+rd75xNjvkRW6hdKoRRInm8R5hVhpKu2PfsZbsDxB7dIongUNe6yBbNfnTKqVXX6AbpRKw
 vCSzApP+LNGSuaNoXsE7DMWjeYAkl0EC7XzUmNxGU60yuk2odcUk9sV8Wp/NmsCpdfof6vDRwJn1b
 wbdvHK6A==;
Received: from cgy1-donard.priv.deltatee.com ([172.16.1.31])
 by ale.deltatee.com with esmtps (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.98.2)
 (envelope-from <gunthorp@deltatee.com>) id 1vBEiy-00000000Lq1-0pYZ;
 Tue, 21 Oct 2025 09:56:36 -0600
Received: from gunthorp by cgy1-donard.priv.deltatee.com with local (Exim
 4.98.2) (envelope-from <gunthorp@deltatee.com>)
 id 1vBEiv-00000000549-1mCt; Tue, 21 Oct 2025 09:56:33 -0600
To: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>,
 Alex Burmashev <alexander.burmashev@oracle.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Date: Tue, 21 Oct 2025 09:56:27 -0600
Message-ID: <20251021155628.19445-4-logang@deltatee.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20251021155628.19445-1-logang@deltatee.com>
References: <20251021155628.19445-1-logang@deltatee.com>
MIME-Version: 1.0
X-SA-Exim-Connect-IP: 172.16.1.31
X-SA-Exim-Rcpt-To: grub-devel@gnu.org, daniel.kiper@oracle.com,
 alexander.burmashev@oracle.com, phcoder@gmail.com,
 nagy.elemer.karoly@gmail.com, avnish@linux.ibm.com, logang@deltatee.com
X-SA-Exim-Mail-From: gunthorp@deltatee.com
Subject: [PATCH v3 3/4] tests/file_filter: Add zstd test file
X-SA-Exim-Version: 4.2.1 (built Sun, 23 Feb 2025 07:57:16 +0000)
X-SA-Exim-Scanned: Yes (on ale.deltatee.com)
Received-SPF: pass client-ip=204.191.154.188;
 envelope-from=gunthorp@deltatee.com; helo=ale.deltatee.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

QWRkIGEgZmlsZS56c3RkIHNpbWlsYXIgdG8gdGhlIG90aGVyIGNvbXByZXNzaW9uIG1ldGhvZHMg
YW5kIGdlbmVyYXRlCmEgZ3BnIHNpZ25hdHVyZSB3aXRoIGBncGcgLS1kZXRhY2gtc2lnbmAKClNp
Z25lZC1vZmYtYnk6IExvZ2FuIEd1bnRob3JwZSA8bG9nYW5nQGRlbHRhdGVlLmNvbT4KLS0tCiB0
ZXN0cy9maWxlX2ZpbHRlci9maWxlLnpzdGQgICAgIHwgQmluIDAgLT4gMjYgYnl0ZXMKIHRlc3Rz
L2ZpbGVfZmlsdGVyL2ZpbGUuenN0ZC5zaWcgfCBCaW4gMCAtPiAzMTAgYnl0ZXMKIDIgZmlsZXMg
Y2hhbmdlZCwgMCBpbnNlcnRpb25zKCspLCAwIGRlbGV0aW9ucygtKQogY3JlYXRlIG1vZGUgMTAw
NjQ0IHRlc3RzL2ZpbGVfZmlsdGVyL2ZpbGUuenN0ZAogY3JlYXRlIG1vZGUgMTAwNjQ0IHRlc3Rz
L2ZpbGVfZmlsdGVyL2ZpbGUuenN0ZC5zaWcKCmRpZmYgLS1naXQgYS90ZXN0cy9maWxlX2ZpbHRl
ci9maWxlLnpzdGQgYi90ZXN0cy9maWxlX2ZpbHRlci9maWxlLnpzdGQKbmV3IGZpbGUgbW9kZSAx
MDA2NDQKaW5kZXggMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMC4uNmVh
MjRjY2Y4MzkwZjQ1NmE2M2YxNWUxZDBmNDczZDBhMGViYzc1ZQpHSVQgYmluYXJ5IHBhdGNoCmxp
dGVyYWwgMjYKaGNtZFBjc3tmWklCOW5vXkJRKy17VXFfKnxJSkhRVFlnNTsyYl52IW4yYDJ5bQoK
bGl0ZXJhbCAwCkhjbVY/ZDAwMDAxCgpkaWZmIC0tZ2l0IGEvdGVzdHMvZmlsZV9maWx0ZXIvZmls
ZS56c3RkLnNpZyBiL3Rlc3RzL2ZpbGVfZmlsdGVyL2ZpbGUuenN0ZC5zaWcKbmV3IGZpbGUgbW9k
ZSAxMDA2NDQKaW5kZXggMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMC4u
YWIxMDFiYjZlODgzYTA5ZGQ0MWFiOGZlMzQ4Y2Y4YTljZTU4NDNjNwpHSVQgYmluYXJ5IHBhdGNo
CmxpdGVyYWwgMzEwCnpjbVYtNjBtPVN9MFckO3UwU1cqZTc5ai10OWNfcUhhWkJFcVYoPWR0RXBO
TElOYSpKVTAlKzNXcjJxO0U1RT9DUwp6eUFNZHs9ZiVTYTBEO3hSLUVYc3wkWm5WOEVLbThgQWNn
NH5eOShFNHl+Xk56YUlOVFFZZyU8V2RXMmFxVihJajEKeklmYnJ2aUM1SF4+YEdnMjxAO0Zwbm89
Sz9yNXUpNVRNfFIkRkBvdm4yNyZHOGZnLXBWUnZodX1vdnNhY088fXV7CnoyNWk2dXZnZHFBa0NU
UiRkNEYzcGNjdXNqIyNyQjlBWFMmbWRuKXQtTVlTZD9tLUhJMjxeNUlzZmRsOzFpKXhVWAp6eEtk
RnReI3xZV1hXMWhhbyQ5MEtNI0N4P2ljMlN2XlNpMzAmaDBtNDw9WEZ2aDsyfXZhaUd1fGg9e3JJ
M3cqcFUKemk3S1AyVVZVQUNpMnVieE9xMl5vZzRraEglNSViSEt3OU1jd2gpU29iJk96I3VyNlVT
MT5nMj44PGtFU1NSPFV3Ckk0QX16c05AREpveldATEwKCmxpdGVyYWwgMApIY21WP2QwMDAwMQoK
LS0gCjIuNDcuMwoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xp
c3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
