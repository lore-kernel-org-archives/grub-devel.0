Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B3813EE57DF
	for <grub-devel@archiver.kernel.org>; Mon, 11 Sep 2023 06:29:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qfaPx-0001yI-38; Mon, 11 Sep 2023 02:29:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darkpenguin@posteo.de>)
 id 1qfaPv-0001y4-2S
 for grub-devel@gnu.org; Mon, 11 Sep 2023 02:29:03 -0400
Received: from mout02.posteo.de ([185.67.36.66])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darkpenguin@posteo.de>)
 id 1qfaPr-0001y8-Ix
 for grub-devel@gnu.org; Mon, 11 Sep 2023 02:29:02 -0400
Received: from submission (posteo.de [185.67.36.169]) 
 by mout02.posteo.de (Postfix) with ESMTPS id 3B29B240101
 for <grub-devel@gnu.org>; Mon, 11 Sep 2023 08:28:57 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=posteo.de; s=2017;
 t=1694413737; bh=rkpANBTjVp9x+3m9VCQDW+rn1qxmhZtMHrYsXpqhuUQ=;
 h=Subject:To:From:Message-ID:Date:MIME-Version:
 Content-Transfer-Encoding:From;
 b=WHnS36/TLdIQfcjgFAzTZPKHVyEu7qAogY92uq1pnr/70Cv7fvJkOEQA2iqAOXRav
 a+gJ7RimuZaAZuUybHt5PAQLdBz/Jji/sAJbyx0zhC8lGIxnQ28jGz6VN/nTSFT9rl
 9+avuZvA/y4jkL7PbL/MfpBzEf+fJmatxo8QxUmsrVAq1COVWpoHnzpTClX3k3L0d7
 /H+5b2ahOUZZTtkP/9r9m2633lpu+Bo4Oex7y/eIp8CKThpCcOsB0N6UED5JxthdRw
 0qg2CSnQkFCdHp9vi1pYunzMdCdVybVNPDzx1zMlE8vLjovFMC+L9knrZLicHuJWBd
 2JeEr+Av0zovQ==
Received: from customer (localhost [127.0.0.1])
 by submission (posteo.de) with ESMTPSA id 4RkcHX6PtPz6twk
 for <grub-devel@gnu.org>; Mon, 11 Sep 2023 08:28:56 +0200 (CEST)
Subject: Re: [PATCH] Add support for specifying the boot device by label
To: grub-devel@gnu.org
References: <28419e65-2e40-a4a4-b94f-aeacd62715c7@posteo.de>
 <CAEaD8JOmzNpjx_N6WRHQHgFMAQwB6Q4Ywh9jjHotq-SV-KL0aw@mail.gmail.com>
From: darkpenguin <darkpenguin@posteo.de>
Message-ID: <1680b170-a320-0355-e425-a551f9959241@posteo.de>
Date: Mon, 11 Sep 2023 06:28:53 +0000
MIME-Version: 1.0
In-Reply-To: <CAEaD8JOmzNpjx_N6WRHQHgFMAQwB6Q4Ywh9jjHotq-SV-KL0aw@mail.gmail.com>
Received-SPF: pass client-ip=185.67.36.66; envelope-from=darkpenguin@posteo.de;
 helo=mout02.posteo.de
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMTEvMDkvMjMgMDE6MjAsIFZsYWRpbWlyICdwaGNvZGVyJyBTZXJiaW5lbmtvIHdyb3RlOgo+
IFVubGlrZSBVVUlELCBsYWJlbCBtYXkgY29udGFpbiBzcGFjZXMuIEFGQUlDVCB5b3VyIGNvZGUg
ZmFpbHMgd2l0aCBzcGFjZXMKCkdvb2QgY2F0Y2ghIEknbGwgZml4IGl0LgoKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
