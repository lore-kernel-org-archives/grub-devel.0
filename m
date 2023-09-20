Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8961ACE79AC
	for <grub-devel@archiver.kernel.org>; Wed, 20 Sep 2023 07:54:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qis2C-0000iK-DQ; Wed, 20 Sep 2023 03:54:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kraxel@redhat.com>) id 1qis2A-0000d1-AL
 for grub-devel@gnu.org; Wed, 20 Sep 2023 03:54:06 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kraxel@redhat.com>) id 1qis28-00007p-De
 for grub-devel@gnu.org; Wed, 20 Sep 2023 03:54:06 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1695196443;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=+GPj4/GB7LElG+BRT1OUywa/mIs8oP24zRxIBMOMnPE=;
 b=LNrganT15D+ANZta4jjne3/KO0kzYMiXuoEz7yQTru9r8IC9VvMepML3JDH5EZhRb+2QAE
 0s3XmeBiOoJZX0KphI8STQcRVBVbP6wLhzY+bUSXCL11uAgaYyREBrIaO0wlQFomx9X+az
 CQWRfbbfkvbAphVZc0TsCt21HMf4dF0=
Received: from mimecast-mx02.redhat.com (mimecast-mx02.redhat.com
 [66.187.233.88]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-326-OtgiD3w6N2mT36NaoRSrbw-1; Wed, 20 Sep 2023 03:54:01 -0400
X-MC-Unique: OtgiD3w6N2mT36NaoRSrbw-1
Received: from smtp.corp.redhat.com (int-mx01.intmail.prod.int.rdu2.redhat.com
 [10.11.54.1])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by mimecast-mx02.redhat.com (Postfix) with ESMTPS id 7C410101A590;
 Wed, 20 Sep 2023 07:54:01 +0000 (UTC)
Received: from sirius.home.kraxel.org (unknown [10.39.193.95])
 by smtp.corp.redhat.com (Postfix) with ESMTPS id 5023640C2064;
 Wed, 20 Sep 2023 07:54:01 +0000 (UTC)
Received: by sirius.home.kraxel.org (Postfix, from userid 1000)
 id D78C51800939; Wed, 20 Sep 2023 09:53:59 +0200 (CEST)
Date: Wed, 20 Sep 2023 09:53:59 +0200
From: Gerd Hoffmann <kraxel@redhat.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: jeffbai@aosc.io
Subject: Re: [PATCH] util/grub-mkrescue: specify -iso-level 3 in xorriso
 options
Message-ID: <k3m2lmm245xmgyrk7pshwvspky3m7lg3nrpdbhqtv4uuqiwsrw@heylnuooh34x>
References: <4cc8af80062837238ec026d30783eecb@aosc.io>
 <2551629672848525138@scdbackup.webframe.org>
MIME-Version: 1.0
In-Reply-To: <2551629672848525138@scdbackup.webframe.org>
X-Scanned-By: MIMEDefang 3.1 on 10.11.54.1
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Disposition: inline
Received-SPF: pass client-ip=170.10.133.124; envelope-from=kraxel@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

ICBIaSwKCj4gLSBXaHkgaXMgdGhlIG5hbWUgYm9vdGxvb25nYXJjaDY0LmVmaSBhIHByb2JsZW0g
aW4gdGhlIElTTyBmaWxlc3lzdGVtID8KPiAKPiAgIFRoZSBuYW1lIGxlbmd0aCByZXN0cmljdGlv
biBvZiAtaXNvLWxldmVsIDEgYXBwbGllcyBvbmx5IHRvIHRoZSBkdWxsCj4gICBJU08gOTY2MCBu
YW1lcywgYnV0IG5vdCB0byBSb2NrIFJpZGdlIG5hbWVzLCB3aGljaCBHUlVCIHVzZXMgaWYgcHJl
c2VudC4KCkkgZG91YnQgdGhlIHZmYXQgZHJpdmVyIG9mIHRoZSB1ZWZpIGZpcm13YXJlIHN1cHBv
cnRzIHJvY2sgcmlkZSwKYW5kIHRoYXQgaXMgdGhlIGRyaXZlciB1c2VkIHRvIGxvYWQgZWZpL2Jv
b3QvYm9vdGxvb25nYXJjaDY0LmVmaQpiZWNhdXNlIGdydWIgaXMgbm90IHlldCBsb2FkZWQgLi4u
Cgp0YWtlIGNhcmUsCiAgR2VyZAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
