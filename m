Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 39073CAC5AC
	for <grub-devel@archiver.kernel.org>; Tue, 23 Sep 2025 20:19:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v19Tk-0007DM-0x; Tue, 23 Sep 2025 16:19:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gunthorp@deltatee.com>)
 id 1v19Nz-0005tQ-I5
 for grub-devel@gnu.org; Tue, 23 Sep 2025 16:13:15 -0400
Received: from ale.deltatee.com ([204.191.154.188])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gunthorp@deltatee.com>)
 id 1v19Nx-0006Xt-1W
 for grub-devel@gnu.org; Tue, 23 Sep 2025 16:13:15 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=deltatee.com; s=20200525; h=Subject:MIME-Version:Message-ID:Date:Cc:To:From
 :references:content-disposition:in-reply-to;
 bh=M76XZmkTr+l6g55nxq67xYALOAmzVVDESMI9iNveB04=; b=P/u+1BbGx71MYesdUeW7XvcnU+
 q57O3d5WSRtbdav2iJncGeRCTMCh/IuGJPcPc12/YQR3VKfcqo0KYCCCy1WMzME2H4E8hG6Gev0OY
 tJiUBugzISlCiR8mjwvc2vOO8wJ+7WAu6b9LlfMSYz82ir0lAHE9tHL1RixFo7zmpFo9Gv2LVu+pu
 NzkJRZ6oP4BLiqv8CM5n17i0eYWDyoXuFkNdSdOj4EDYEUDHkSzrNvB/e7jER1m+JvQ2O9zmRSeUb
 dUsWPW2MdH38c0SqqnsLMY2YyRMiylCIHIu/H3IDm1fXxUIbIrnfc3b54WzR3Zx9f0vIbLEOl1oq9
 YnXCLlXA==;
Received: from cgy1-donard.priv.deltatee.com ([172.16.1.31])
 by ale.deltatee.com with esmtps (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.96)
 (envelope-from <gunthorp@deltatee.com>) id 1v19Nq-000luX-0i;
 Tue, 23 Sep 2025 14:13:10 -0600
Received: from gunthorp by cgy1-donard.priv.deltatee.com with local (Exim
 4.98.2) (envelope-from <gunthorp@deltatee.com>)
 id 1v19Nm-000000000o0-3Vdk; Tue, 23 Sep 2025 14:13:02 -0600
To: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>,
 Alex Burmashev <alexander.burmashev@oracle.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Date: Tue, 23 Sep 2025 14:12:56 -0600
Message-ID: <20250923201300.3079-1-logang@deltatee.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
X-SA-Exim-Connect-IP: 172.16.1.31
X-SA-Exim-Rcpt-To: grub-devel@gnu.org, daniel.kiper@oracle.com,
 alexander.burmashev@oracle.com, phcoder@gmail.com,
 nagy.elemer.karoly@gmail.com, logang@deltatee.com
X-SA-Exim-Mail-From: gunthorp@deltatee.com
Subject: [PATCH 0/4] Add zstdio support for booting Trixie kernels in Xen
X-SA-Exim-Version: 4.2.1 (built Wed, 06 Jul 2022 17:57:39 +0000)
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
X-Mailman-Approved-At: Tue, 23 Sep 2025 16:19:05 -0400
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
 =?UTF-8?q?Nagy=20Elem=C3=A9r=20K=C3=A1roly?= <nagy.elemer.karoly@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RGViaWFuIGhhcyBzdGFydGVkIGNvbXByZXNzaW5nIHRoZSBrZXJuZWwgaW1hZ2VzIGluIHRoZSBU
cml4aWUgcmVsZWFzZS4KVGhpcyBicmVha3MgYm9vdGluZyB4ZW4ga2VybmVscyBzZWVpbmcgZ3J1
YiBoYXMgbm8gc3VwcG9ydCB0byBkZWNvbXByZXNzCnRoZSB6c3RkIGltYWdlc1sxXVsyXS4KClRv
IGltcHJvdmUgdGhpcyBzaXR1YXRpb24sIHRoaXMgcGF0Y2ggc2VyaWVzIGFkZHMgenN0ZGlvIHN1
cHBvcnQgaW4KYSB3YXkgdGhhdCdzIHZlcnkgc2ltaWxhciB0byB4emlvLiBUaGUgZmlyc3QgcGF0
Y2ggYWRkcyB0aGlzIHN1cHBvcnQuClRoZSByZW1haW5pbmcgcGF0Y2hzIGV4cGFuZCB0aGUgZmls
ZV9maWx0ZXIgdGVzdHMgc28gdGhpcyBmdW5jdGlvbmFsaXR5CmlzIGNvdmVyZWQuCgpUaGFua3Ms
CgpMb2dhbgoKLS0KClsxXSBodHRwczovL2J1Z3MuZGViaWFuLm9yZy9jZ2ktYmluL2J1Z3JlcG9y
dC5jZ2k/YnVnPTExMDIwNjYKWzJdIGh0dHBzOi8vd3d3Lm1haWwtYXJjaGl2ZS5jb20vZ3J1Yi1k
ZXZlbEBnbnUub3JnL21zZzQxNjYzLmh0bWwKCkxvZ2FuIEd1bnRob3JwZSAoNCk6CiAgaW86IElt
cGxlbWVudCB6c3RkaW8gZGVjb21wcmVzc2lvbgogIHRlc3RzL2ZpbGVfZmlsdGVyOiBSZWdlbmVy
YXRlIGdwZyBrZXlzCiAgdGVzdHMvZmlsZV9maWx0ZXI6IEFkZCB6c3RkIHRlc3QgZmlsZQogIHRl
c3RzL2ZpbGVfZmlsdGVyOiBBZGQgenN0ZCB0ZXN0cwoKIE1ha2VmaWxlLnV0aWwuZGVmICAgICAg
ICAgICAgICAgfCAgIDEgKwogZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmICAgICB8ICAgOSAr
LQogZ3J1Yi1jb3JlL2lvL3pzdGRpby5jICAgICAgICAgICB8IDIzNyArKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKwogaW5jbHVkZS9ncnViL2ZpbGUuaCAgICAgICAgICAgICB8ICAgMyAr
LQogdGVzdHMvZmlsZV9maWx0ZXIvZmlsZS5nei5zaWcgICB8IEJpbiA5NiAtPiAzMTAgYnl0ZXMK
IHRlc3RzL2ZpbGVfZmlsdGVyL2ZpbGUubHpvcC5zaWcgfCBCaW4gOTYgLT4gMzEwIGJ5dGVzCiB0
ZXN0cy9maWxlX2ZpbHRlci9maWxlLnh6LnNpZyAgIHwgQmluIDk2IC0+IDMxMCBieXRlcwogdGVz
dHMvZmlsZV9maWx0ZXIvZmlsZS56c3RkICAgICB8IEJpbiAwIC0+IDI2IGJ5dGVzCiB0ZXN0cy9m
aWxlX2ZpbHRlci9maWxlLnpzdGQuc2lnIHwgQmluIDAgLT4gMzEwIGJ5dGVzCiB0ZXN0cy9maWxl
X2ZpbHRlci9rZXlzICAgICAgICAgIHwgQmluIDk5NCAtPiAxMzA4IGJ5dGVzCiB0ZXN0cy9maWxl
X2ZpbHRlci9rZXlzLnB1YiAgICAgIHwgQmluIDk5MCAtPiA2NTcgYnl0ZXMKIHRlc3RzL2ZpbGVf
ZmlsdGVyL3Rlc3QuY2ZnICAgICAgfCAgIDEgKwogdGVzdHMvZmlsZV9maWx0ZXJfdGVzdC5pbiAg
ICAgICB8ICAgNyArLQogMTMgZmlsZXMgY2hhbmdlZCwgMjU0IGluc2VydGlvbnMoKyksIDQgZGVs
ZXRpb25zKC0pCiBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL2lvL3pzdGRpby5jCiBjcmVh
dGUgbW9kZSAxMDA2NDQgdGVzdHMvZmlsZV9maWx0ZXIvZmlsZS56c3RkCiBjcmVhdGUgbW9kZSAx
MDA2NDQgdGVzdHMvZmlsZV9maWx0ZXIvZmlsZS56c3RkLnNpZwoKCmJhc2UtY29tbWl0OiBlZTc4
OWUxYTYyNWE0M2IzMWUxN2Y5MWExMWQ0Y2ZiNjA5YmM0YzUyCi0tIAoyLjQ3LjMKCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
