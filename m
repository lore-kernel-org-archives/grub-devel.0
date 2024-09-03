Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 88692CD3420
	for <grub-devel@archiver.kernel.org>; Tue,  3 Sep 2024 11:19:09 +0000 (UTC)
Received: from [::1] (helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1slRS2-0000oM-Nc; Tue, 03 Sep 2024 07:12:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kraxel@redhat.com>) id 1slRRg-0000jN-0L
 for grub-devel@gnu.org; Tue, 03 Sep 2024 07:11:41 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kraxel@redhat.com>) id 1slRR2-00040S-4Q
 for grub-devel@gnu.org; Tue, 03 Sep 2024 07:11:17 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1725361761;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=IAAM4d3lL2Jvhe0GCBsd6ZtlNPVM2P1dEhPLB//+fr0=;
 b=KVj01v9C59zVfLcjJm7QCwc/TnHQneI1+2oiYlRhsGt6AOz9sLkbu5Th5iMI/4ByOI2OC0
 Jl/MQz9c4xB9jnLTVwdA4aY8H7lNuVT3ii+pT7fe3MNZOe0sR7RUgnv2urUI6hVMno3jN1
 jMBSTfXAZBn2D53Zkd/C3YYIWSDGu+o=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-495-rckRC7O1Nc6Wt6k6ishQlg-1; Tue,
 03 Sep 2024 07:06:58 -0400
X-MC-Unique: rckRC7O1Nc6Wt6k6ishQlg-1
Received: from mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.40])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id DF7F71954B15
 for <grub-devel@gnu.org>; Tue,  3 Sep 2024 11:06:56 +0000 (UTC)
Received: from sirius.home.kraxel.org (unknown [10.39.193.45])
 by mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 82E7119560A3
 for <grub-devel@gnu.org>; Tue,  3 Sep 2024 11:06:56 +0000 (UTC)
Received: by sirius.home.kraxel.org (Postfix, from userid 1000)
 id 1144C1800639; Tue,  3 Sep 2024 13:06:54 +0200 (CEST)
Date: Tue, 3 Sep 2024 13:06:54 +0200
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Feedback Request: Creating Minimal Virtio-Net for GRUB/Qemu
Message-ID: <6pgcrk7adylm45a7z6a64xpewqylnidcd3zqtdx4uzxtru4lgw@2mz25stxoc6y>
References: <CA+04=Da6bEA_JkjH4mEbOn8uqUF9=oeVVFNxRWHhDiBX9BN1-w@mail.gmail.com>
MIME-Version: 1.0
In-Reply-To: <CA+04=Da6bEA_JkjH4mEbOn8uqUF9=oeVVFNxRWHhDiBX9BN1-w@mail.gmail.com>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.40
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Disposition: inline
Received-SPF: pass client-ip=170.10.129.124; envelope-from=kraxel@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: 12
X-Spam_score: 1.2
X-Spam_bar: +
X-Spam_report: (1.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_MSPIKE_H3=0.001,
 RCVD_IN_MSPIKE_WL=0.001, RCVD_IN_SBL_CSS=3.335,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, T_SCC_BODY_TEXT_LINE=-0.01,
 T_SPF_TEMPERROR=0.01 autolearn=no autolearn_force=no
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
From: Gerd Hoffmann via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gerd Hoffmann <kraxel@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBTZXAgMDIsIDIwMjQgYXQgMDk6MDg6NTlBTSBHTVQsIEFuZHJldyBIYW1pbHRvbiB3
cm90ZToKPiBIZWxsbywKPiAKPiBJIHdhcyBhdHRlbXB0aW5nIHRvIGdldCBHUlVCIHRvIGJlIGFi
bGUgdG8gY29tbXVuaWNhdGUgb3ZlciBpdHMKPiBuZXR3b3JrIHN0YWNrIGZvciBpMzg2LXBjIGlu
c2lkZSBRZW11IHRvIGRldmVsb3Agc29tZSBhZGRpdGlvbmFsIEdSVUIKPiBuZXR3b3JrIHByb3Rv
Y29sIHRlc3RzLiAgSSB3YXNuJ3QgYWJsZSB0byBnZXQgdGhpcyB3b3JraW5nLi4uIGl0IHNlZW1z
Cj4gdGhlIHNpbXVsYXRlZCBCSU9TIG5lZWRzIHRvIGhhdmUgUFhFIHN1cHBvcnRlZCBhbmQgZW5h
YmxlZCBmb3IgR1JVQiB0bwo+IGJlIGFibGUgdG8gY29tbXVuaWNhdGUgaW4gdGhpcyBzY2VuYXJp
by4KCnFlbXUgc2hpcHMgYSBweGUgb3B0aW9uIHJvbSBmb3IgdmlydGlvLW5ldCwgc28gdGhhdCBz
aG91bGQgd29yayBqdXN0CmZpbmUuICBOb3RlIHRoYXQgeW91IG5lZWQgdG8gYm9vdCBmcm9tIHRo
ZSBuZXR3b3JrIGZvciB0aGUgcHhlIHJvbSBiZWluZwphY3RpdmUsIGkuZS4gbG9hZCBncnViIHZp
YSBweGUuICBUaGlzIGlzIGRpZmZlcmVudCBmcm9tIHRoZSBVRUZJIGNhc2UKd2hlcmUgdGhlIHZp
cnRpby1uZXQgU05QIGRyaXZlciB3aWxsIGJlIGF2YWlsYWJsZSBubyBtYXR0ZXIgd2hhdCwgaS5l
LgpldmVuIHdoZW4gbG9hZGluZyBncnViIGZyb20gZGlzayBvciBjZHJvbS4KCnRha2UgY2FyZSwK
ICBHZXJkCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
