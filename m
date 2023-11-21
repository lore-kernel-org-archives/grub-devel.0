Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D73EFC61D85
	for <grub-devel@archiver.kernel.org>; Tue, 21 Nov 2023 15:51:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r5T1g-0007lg-SJ; Tue, 21 Nov 2023 10:51:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r5T1f-0007kk-4d
 for grub-devel@gnu.org; Tue, 21 Nov 2023 10:50:59 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r5T1d-0000sc-Tj
 for grub-devel@gnu.org; Tue, 21 Nov 2023 10:50:58 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:44646 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2208612AbjKUPu5 (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 21 Nov 2023 16:50:57 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 21 Nov 2023 16:50:56 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Stefan Berger <stefanb@linux.ibm.com>
Cc: grub-devel@gnu.org, hbathini@linux.ibm.com, pavrampu@in.ibm.com,
 mpe@ellerman.id.au, cpscherr@us.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, avnish.chouhan@ibm.com
Subject: Re: [PATCH v6 10/10] kern/ieee1275/init: ppc64: Display
 upper_mem_limit for debugging
Message-ID: <20231121155056.bjzizlnqjsbmwvbm@tomti.i.net-space.pl>
References: <20231120145007.2428394-1-stefanb@linux.ibm.com>
 <20231120145007.2428394-11-stefanb@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20231120145007.2428394-11-stefanb@linux.ibm.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

T24gTW9uLCBOb3YgMjAsIDIwMjMgYXQgMDk6NTA6MDdBTSAtMDUwMCwgU3RlZmFuIEJlcmdlciB3
cm90ZToKPiBEaXNwbGF5IHVwcGVyX21lbV9saW1pdCBhbmQgaXRzIHJvdW5kZWQtZG93biB2YWx1
ZSBpbiBNaUIuCj4KPiBTaWduZWQtb2ZmLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4
LmlibS5jb20+CgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xl
LmNvbT4KCkkgd2lsbCBwdXNoIHRoaXMgcGF0Y2ggc2V0IHRvZ2V0aGVyIHdpdGggb3RoZXIgcGF0
Y2hlcyB0aGlzIHdlZWsuCgpUaGFua3MsCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
