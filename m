Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4136DCCA470
	for <grub-devel@archiver.kernel.org>; Wed,  1 Oct 2025 03:00:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v3n46-0002mh-Ue; Tue, 30 Sep 2025 22:59:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <safinaskar@zohomail.com>)
 id 1v3n44-0002m3-Gp
 for grub-devel@gnu.org; Tue, 30 Sep 2025 22:59:36 -0400
Received: from sender4-pp-o92.zoho.com ([136.143.188.92])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <safinaskar@zohomail.com>)
 id 1v3n3v-00036i-GF
 for grub-devel@gnu.org; Tue, 30 Sep 2025 22:59:36 -0400
ARC-Seal: i=1; a=rsa-sha256; t=1759287557; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=AfAk+b0UoYhh/fToXGdF+6IvtpX+RHMRIdxeGUs/Z0IlBB7WclLLcqGzwu1LGWlnEnLnb5iLcmdEFGQJdcVc/qZucfWVklaYsMW5i/TI5F1lUQzKh3YJ2V4rHY3q3l0GROQv9f+MoHywSQH3vba+wZNSOWk8aU2nWwmJ/+paZwo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1759287557;
 h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:References:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=AP3P7vyZhftlqPnFn1VvGz2rIXV/dOdw/9Aeps+ZWPw=; 
 b=n1RXFD/n7mPTOmQSZWOHuJvgTxN4oTjiAx1BoHaXrKBkzyibZUtR0eEicz/TGzIKA2g6JifzpWgUXxcHU30Rbornm0/S45tvvwqZtADdmzJ7aGIUz8IG8IwraahTAi77cg7N2zKhY8tvJgh/zZ/bPSuC3onvh4/afj00xXwHIdI=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=zohomail.com;
 spf=pass  smtp.mailfrom=safinaskar@zohomail.com;
 dmarc=pass header.from=<safinaskar@zohomail.com>
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1759287557; 
 s=zm2022; d=zohomail.com; i=safinaskar@zohomail.com;
 h=Date:Date:From:From:To:To:Cc:Cc:Message-ID:In-Reply-To:References:Subject:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Feedback-ID:Message-Id:Reply-To;
 bh=AP3P7vyZhftlqPnFn1VvGz2rIXV/dOdw/9Aeps+ZWPw=;
 b=DPjuqpAHrbcf+tcWqc2WSwPwC2+muZJ5aPLeoRc3Hk50+INMWXT5S63q5+7eKkiZ
 kVJ6uKRCz1cWoqz8nRZy/lsccc+WFFsipD4xj63pxYPTf59kBvYTUrux1LrQvkVYj5j
 HrAv89VmREAGPLzvHUGbjloQd8oHvIILZYW56g/I=
Received: from mail.zoho.com by mx.zohomail.com
 with SMTP id 1759287553832196.09118901898228;
 Tue, 30 Sep 2025 19:59:13 -0700 (PDT)
Received: from  [212.73.77.104] by mail.zoho.com
 with HTTP;Tue, 30 Sep 2025 19:59:13 -0700 (PDT)
Date: Wed, 01 Oct 2025 06:59:13 +0400
To: "Andrew Hamilton" <adhamilt@gmail.com>
Message-ID: <1999db5af1b.ad3f36de51409.316389742777089515@zohomail.com>
In-Reply-To: <20250930022340.146838-1-adhamilt@gmail.com>
References: <20250930022340.146838-1-adhamilt@gmail.com>
Subject: Re: [PATCH v2 0/1] Correct Video Corruption for EFI Plus Bochs/Cirrus
MIME-Version: 1.0
Importance: Medium
User-Agent: Zoho Mail
X-Mailer: Zoho Mail
Feedback-ID: rr080112272645234cbf57a7bcd4fd65d2000086d9d4292b65d4677978a22d7ed45fd13b50cfde1464cf5efb:zu08011227c5f0d9d0721530dcfbdb54f60000cd3bf51595095789f3d3e1317f8621c0f987a2f3958d064df3:rf0801122b0b50ff3815bd288d6918f29f00001cb3d8f0c4566786bff170afffc47bb12903119edaa1d4adda8915bc37:ZohoMail
Received-SPF: pass client-ip=136.143.188.92;
 envelope-from=safinaskar@zohomail.com; helo=sender4-pp-o92.zoho.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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
From: Askar Safin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Askar Safin <safinaskar@zohomail.com>, grub-devel <grub-devel@gnu.org>,
 "daniel.kiper" <daniel.kiper@oracle.com>, benh <benh@debian.org>,
 bluca <bluca@debian.org>, kibi <kibi@debian.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

IC0tLS0gT24gVHVlLCAzMCBTZXAgMjAyNSAwNjoyMzozOSArMDQwMCAgQW5kcmV3IEhhbWlsdG9u
IDxhZGhhbWlsdEBnbWFpbC5jb20+IHdyb3RlIC0tLSAKID4gRGlzYWJsZSBidWlsZGluZyB2aWRl
b19ib2NocyBhbmQgdmlkZW9fY2lycnVzIGZvciBFRkkgeDg2IHBsYXRmb3JtcyAoaTM4Nl9lZmkK
CkkgdGVzdGVkIHRoaXMgcGF0Y2gsIGFuZCBpdCBpbmRlZWQgc29sdmVzIHRoZSBidWcuIChCdXQg
SSB0ZXN0ZWQgb24geDg2XzY0IG9ubHkuKQoKVGVzdGVkLWJ5OiBBc2thciBTYWZpbiA8c2FmaW5h
c2thckB6b2hvbWFpbC5jb20+CgotLSAKQXNrYXIgU2FmaW4KaHR0cHM6Ly90eXBlcy5wbC9Ac2Fm
aW5hc2thcgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
