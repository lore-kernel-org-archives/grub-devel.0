Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 658A4C48297
	for <grub-devel@archiver.kernel.org>; Fri,  9 Feb 2024 04:40:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rYIgT-0004iC-NP; Thu, 08 Feb 2024 23:40:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <teo.en.ming@protonmail.com>)
 id 1rYIgR-0004hl-Nn
 for grub-devel@gnu.org; Thu, 08 Feb 2024 23:40:15 -0500
Received: from mail-40137.protonmail.ch ([185.70.40.137])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <teo.en.ming@protonmail.com>)
 id 1rYIgP-0006A8-Ho
 for grub-devel@gnu.org; Thu, 08 Feb 2024 23:40:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
 s=protonmail3; t=1707453611; x=1707712811;
 bh=opWbUwx113TmU58eAjr01PBe8yiNIK2BbmGox0wXJWA=;
 h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=nHRzrL6px6UJf/VgoFB8+nfWyFzK+XbmEK05XC8iaxVYaAiUAxyK59zb5myItn0z0
 5aqoyna1vo4zhWvU5KfXjQ8D3Ea0hDl3UKYzhgDP78LFmFJcDFodwrqKZDCyjQZeOZ
 6q8g/4c5+aw5PeKNU7UI4ebhGylBZuY+8RVOouCpgZMT+gnFZASE0K7G4tmJBvPUCF
 kSnRkmKIHKT5XMtyDnO6scZmjLDvFuVfVKGA+RqB3ppRQ7wlRaWCR1+mbnn/s/ZdzE
 ZK5fHlWx96+Myi1SOrW3NJp/p5VeMYvkgv+sp1rdn+jB6iOk4mjO4AJunePBnenN1n
 05tfr6lsXbY1w==
Date: Fri, 09 Feb 2024 04:40:00 +0000
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: Critical Boot Loader Vulnerability in Shim Impacts Nearly All Linux
 Distros
Message-ID: <ZC6Ky3QGprKujpqaRScDMwWGnGYC4svo6WiZRLOl8SJ9OnaCuC9cnS1-dKKNVqEU2Oppck_ahFZmftTPkm_ORY4R02UWxTgrBAydVFRHiUQ=@protonmail.com>
Feedback-ID: 39510961:user:proton
MIME-Version: 1.0
Received-SPF: pass client-ip=185.70.40.137;
 envelope-from=teo.en.ming@protonmail.com; helo=mail-40137.protonmail.ch
X-Spam_score_int: 4
X-Spam_score: 0.4
X-Spam_bar: /
X-Spam_report: (0.4 / 5.0 requ) AC_FROM_MANY_DOTS=2.499, BAYES_00=-1.9,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_FROM=0.001, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
From: Turritopsis Dohrnii Teo En Ming via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Turritopsis Dohrnii Teo En Ming <teo.en.ming@protonmail.com>,
 "ceo@teo-en-ming-corp.com" <ceo@teo-en-ming-corp.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

U3ViamVjdDogQ3JpdGljYWwgQm9vdCBMb2FkZXIgVnVsbmVyYWJpbGl0eSBpbiBTaGltIEltcGFj
dHMgTmVhcmx5IEFsbCBMaW51eCBEaXN0cm9zCgpHb29kIGRheSBmcm9tIFNpbmdhcG9yZSwKCkkg
aGF2ZSBqdXN0IGNvbWUgYWNyb3NzIHRoaXMgYXJ0aWNsZS4KCkFydGljbGU6IENyaXRpY2FsIEJv
b3QgTG9hZGVyIFZ1bG5lcmFiaWxpdHkgaW4gU2hpbSBJbXBhY3RzIE5lYXJseSBBbGwgTGludXgg
RGlzdHJvcwpMaW5rOiBodHRwczovL3RoZWhhY2tlcm5ld3MuY29tLzIwMjQvMDIvY3JpdGljYWwt
Ym9vdGxvYWRlci12dWxuZXJhYmlsaXR5LWluLmh0bWwKCk1heSBJIGtub3cgaWYgU2hpbSBpcyBh
biBpbXBvcnRhbnQgY29tcG9uZW50IG9mIEdOVSBHcnViPwoKVGhhbmsgeW91LgoKUmVnYXJkcywK
Ck1yLiBUdXJyaXRvcHNpcyBEb2hybmlpIFRlbyBFbiBNaW5nClRhcmdldGVkIEluZGl2aWR1YWwg
aW4gU2luZ2Fwb3JlCkJsb2dzOgpodHRwczovL3RkdGVtY2VydHMuYmxvZ3Nwb3QuY29tCmh0dHBz
Oi8vdGR0ZW1jZXJ0cy53b3JkcHJlc3MuY29tCkdJTVAgYWxzbyBzdGFuZHMgZm9yIEdvdmVybm1l
bnQtSW5kdWNlZCBNZWRpY2FsIFByb2JsZW1zLgoKCgoKCgoKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
