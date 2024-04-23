Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7B839C4345F
	for <grub-devel@archiver.kernel.org>; Tue, 23 Apr 2024 01:05:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rz4ak-0008IG-CP; Mon, 22 Apr 2024 21:05:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jianfeng.zhou@intel.com>)
 id 1rz4ah-0008I1-Pc
 for grub-devel@gnu.org; Mon, 22 Apr 2024 21:04:59 -0400
Received: from mgamail.intel.com ([198.175.65.14])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jianfeng.zhou@intel.com>)
 id 1rz4ae-0004Gf-Mf
 for grub-devel@gnu.org; Mon, 22 Apr 2024 21:04:59 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1713834298; x=1745370298;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=W/7lVX12epT9xm3JpDRFn3S3G/TS+I4ImkA9ERR6ZIk=;
 b=ZwAb4wTEN5pXUC+GSKUVS11QhVAsMMm3uU394PR2seh1dE6LVwz0pwGd
 7xsRvcshKbO7NkYtIpqUrvhlB9SvQgxet2QvmMCxbZIn5SWGRvcZ86xUm
 Rl3edZ3zh5+EMBELwa0LezSTLafOh8qe1Bc0FWqhCKntuBrsuC5jxptmZ
 kNPtI9QNJ92VEMF+lE2okZkfPu94wfSdGkBX8mNtgx73dzNm0bayO7abh
 APnZ8QzBrRVbAz90ymVH7dD6wOw5yTQhLfgkt0yTjAI4Wx/uE4SZ0KI1P
 cTcNRgboD2Twb5OOH3H6LDEPtz5jVKRcaH95Yhet4Iq3i1cTisiG3sEtL A==;
X-CSE-ConnectionGUID: CQDHNuYsTLSJVGRA/bBAtw==
X-CSE-MsgGUID: 8umCtYz2TSWAiBGkWDnD9Q==
X-IronPort-AV: E=McAfee;i="6600,9927,11052"; a="13233258"
X-IronPort-AV: E=Sophos;i="6.07,222,1708416000"; d="scan'208";a="13233258"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Apr 2024 18:04:53 -0700
X-CSE-ConnectionGUID: V1X4fyGtTyKQO3jxMZAJCQ==
X-CSE-MsgGUID: KnFoOINvRBKCrs+hQbQ0qw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.07,222,1708416000"; d="scan'208";a="24644870"
Received: from zhouji3x-z238.sh.intel.com (HELO
 zj3-desktop.ccr.corp.intel.com) ([10.239.152.99])
 by orviesa006.jf.intel.com with ESMTP; 22 Apr 2024 18:04:50 -0700
From: Zhou Jianfeng <jianfeng.zhou@intel.com>
To: grub-devel@gnu.org
Cc: Zhou JianFeng <jianfeng.zhou@intel.com>, daniel.kiper@oracle.com,
 alexander.burmashev@oracle.com, phcoder@gmail.com
Subject: [PATCH] efi: mm: Fix incorrect free size
Date: Tue, 23 Apr 2024 09:04:34 +0800
Message-Id: <20240423010434.21811-1-jianfeng.zhou@intel.com>
X-Mailer: git-send-email 2.31.1.windows.1
MIME-Version: 1.0
Received-SPF: pass client-ip=198.175.65.14;
 envelope-from=jianfeng.zhou@intel.com; helo=mgamail.intel.com
X-Spam_score_int: -50
X-Spam_score: -5.1
X-Spam_bar: -----
X-Spam_report: (-5.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.669,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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

RnJvbTogWmhvdSBKaWFuRmVuZyA8amlhbmZlbmcuemhvdUBpbnRlbC5jb20+CgpNZW1vcnkgZnJl
ZWQgYnkgZnVuY3Rpb24gZ3J1Yl9lZmlfZnJlZV9wYWdlcygpIHdpdGggd3JvbmcgcGFnZXMgd2ls
bApub3QgYmUgcmVtb3ZlZCBmcm9tIGxpc3QgZWZpX2FsbG9jYXRlZF9tZW1vcnkgYnkgZnVuY3Rp
b24KZ3J1Yl9lZmlfZHJvcF9hbGxvYygpLCBpdCB3aWxsIGJlIGZyZWVkIGFnYWluIGJ5IGZ1bmN0
aW9uCmdydWJfZWZpX21lbW9yeV9maW5pKCkgd2hpY2ggaXMgY2FsbGVkIGJ5IGZ1bmN0aW9uCmdy
dWJfbWFjaGluZV9maW5pKCkvZ3J1Yl9leGl0KCkgd2hlbiBleGl0IGdydWIuCkZyZWVpbmcgbWVt
b3J5IHR3aWNlIG1heSBsZWFkIHRvIHVucHJlZGljdGFibGUgcmVzdWx0LgoKQ2M6IGRhbmllbC5r
aXBlckBvcmFjbGUuY29tCkNjOiBhbGV4YW5kZXIuYnVybWFzaGV2QG9yYWNsZS5jb20KQ2M6IHBo
Y29kZXJAZ21haWwuY29tClNpZ25lZC1vZmYtYnk6IFpob3UgSmlhbkZlbmcgPGppYW5mZW5nLnpo
b3VAaW50ZWwuY29tPgotLS0KIGdydWItY29yZS9rZXJuL2VmaS9tbS5jIHwgMiArLQogMSBmaWxl
IGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1
Yi1jb3JlL2tlcm4vZWZpL21tLmMgYi9ncnViLWNvcmUva2Vybi9lZmkvbW0uYwppbmRleCA2YTZm
YmE4OTEuLjQ5ZGFhOTc2ZiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vZWZpL21tLmMKKysr
IGIvZ3J1Yi1jb3JlL2tlcm4vZWZpL21tLmMKQEAgLTY0Myw3ICs2NDMsNyBAQCBncnViX2VmaV9t
bV9hZGRfcmVnaW9ucyAoZ3J1Yl9zaXplX3QgcmVxdWlyZWRfYnl0ZXMsIHVuc2lnbmVkIGludCBm
bGFncykKCiAgIC8qIFJlbGVhc2UgdGhlIG1lbW9yeSBtYXBzLiAgKi8KICAgZ3J1Yl9lZmlfZnJl
ZV9wYWdlcyAoKGdydWJfYWRkcl90KSBtZW1vcnlfbWFwLAotCQkgICAgICAgMiAqIEJZVEVTX1RP
X1BBR0VTIChNRU1PUllfTUFQX1NJWkUpKTsKKwkJICAgICAgIDIgKiBCWVRFU19UT19QQUdFUyAo
bWFwX3NpemUpKTsKCiAgIHJldHVybiBHUlVCX0VSUl9OT05FOwogfQotLQoyLjI1LjEKCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
