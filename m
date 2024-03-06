Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 64310C54798
	for <grub-devel@archiver.kernel.org>; Wed,  6 Mar 2024 02:19:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rhgrj-0007SL-IF; Tue, 05 Mar 2024 21:18:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1rhgrg-0007S5-L7
 for grub-devel@gnu.org; Tue, 05 Mar 2024 21:18:41 -0500
Received: from out30-98.freemail.mail.aliyun.com ([115.124.30.98])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1rhgrd-0008I6-L8
 for grub-devel@gnu.org; Tue, 05 Mar 2024 21:18:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linux.alibaba.com; s=default;
 t=1709691504; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
 bh=6BuDgxSH4aMFBITmBx3Vil47UEZzgQAB3eJ8s6FFJEg=;
 b=EO81lTmukh4H2T44yCE5eegOmcWKJSTOODlT8TPRuljne5FmJdNmAQlFUzezGJC7tsrK/uNoXtckA6gup3QBhKEnTzXYXE0rQAlGwkJaSndkhIdD222fOyIVpqMwvEQMI48tsUbZoTX2ipHHRxXsX63wxzIzrYtVeGs1utET2gQ=
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R141e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=ay29a033018046059;
 MF=hsiangkao@linux.alibaba.com; NM=1; PH=DS; RN=5; SR=0;
 TI=SMTPD_---0W1vbsa2_1709691502; 
Received: from 30.97.48.227(mailfrom:hsiangkao@linux.alibaba.com
 fp:SMTPD_---0W1vbsa2_1709691502) by smtp.aliyun-inc.com;
 Wed, 06 Mar 2024 10:18:23 +0800
Message-ID: <b6203ca9-1aa2-4bb1-8770-c5b2be0d5e76@linux.alibaba.com>
Date: Wed, 6 Mar 2024 10:18:21 +0800
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 1/2] fs/erofs: Add support for EROFS
To: Yifan Zhao <zhaoyifan@sjtu.edu.cn>, development@efficientek.com
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>,
 Daniel Kiper <dkiper@net-space.pl>
References: <20240303171558.800691-1-zhaoyifan@sjtu.edu.cn>
 <20240303171558.800691-2-zhaoyifan@sjtu.edu.cn>
From: Gao Xiang <hsiangkao@linux.alibaba.com>
In-Reply-To: <20240303171558.800691-2-zhaoyifan@sjtu.edu.cn>
Received-SPF: pass client-ip=115.124.30.98;
 envelope-from=hsiangkao@linux.alibaba.com;
 helo=out30-98.freemail.mail.aliyun.com
X-Spam_score_int: -174
X-Spam_score: -17.5
X-Spam_bar: -----------------
X-Spam_report: (-17.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, ENV_AND_HDR_SPF_MATCH=-0.5,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01, UNPARSEABLE_RELAY=0.001, USER_IN_DEF_DKIM_WL=-7.5,
 USER_IN_DEF_SPF_WL=-7.5 autolearn=ham autolearn_force=no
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

CgpPbiAyMDI0LzMvNCAwMToxNSwgWWlmYW4gWmhhbyB3cm90ZToKPiBFUk9GUyBbMV0gaXMgYSBs
aWdodHdlaWdodCByZWFkLW9ubHkgZmlsZXN5c3RlbSBkZXNpZ25lZCBmb3IgcGVyZm9ybWFuY2UK
PiB3aGljaCBoYXMgYWxyZWFkeSBiZWVuIHNoaXBwZWQgaW4gbW9zdCBMaW51eCBkaXN0cmlidXRp
b25zIGFzIHdlbGwgYXMgd2lkZWx5Cj4gdXNlZCBpbiBzZXZlcmFsIHNjZW5hcmlvcywgc3VjaCBh
cyBBbmRyb2lkIHN5c3RlbSBwYXJ0aXRpb25zLCBjb250YWluZXIKPiBpbWFnZXMsIGFuZCByb290
ZnMgZm9yIGVtYmVkZGVkIGRldmljZXMuCj4gCj4gVGhpcyBwYXRjaCBicmluZ3MgRVJPRlMgdW5j
b21wcmVzc2VkIHN1cHBvcnQuIE5vdywgaXQncyBwb3NzaWJsZSB0byBib290Cj4gZGlyZWN0bHkg
dGhyb3VnaCBHUlVCIHdpdGggYW4gRVJPRlMgcm9vdGZzLgo+IAo+IEVST0ZTIGNvbXByZXNzZWQg
ZmlsZXMgd2lsbCBiZSBzdXBwb3J0ZWQgbGF0ZXIgc2luY2UgaXQgaGFzIG1vcmUgd29yayB0bwo+
IHBvbGlzaC4KPiAKPiBbMV0gaHR0cHM6Ly9lcm9mcy5kb2NzLmtlcm5lbC5vcmcKPiAKPiBTaWdu
ZWQtb2ZmLWJ5OiBZaWZhbiBaaGFvIDx6aGFveWlmYW5Ac2p0dS5lZHUuY24+CgpBZnRlciBjaGVj
a2luZyB0aGUgdjQtPnY1IGRpZmYsIGl0IHN0aWxsIGxvb2tzIGdvb2QgdG8gbWUsClJldmlld2Vk
LWJ5OiBHYW8gWGlhbmcgPGhzaWFuZ2thb0BsaW51eC5hbGliYWJhLmNvbT4KCgpCVFcsIEdsZW5u
LCB3b3VsZCB5b3UgbWluZCB0YWtpbmcgc29tZSB0aW1lIGNoZWNraW5nIGlmCnRoaXMgdmVyc2lv
biBsb29rcyBnb29kIHRvIHlvdT8gVGhhbmtzIGEgbG90IQoKVGhhbmtzLApHYW8gWGlhbmcKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
