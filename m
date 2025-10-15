Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5D64ECCD194
	for <grub-devel@archiver.kernel.org>; Wed, 15 Oct 2025 16:39:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v94WG-0007BI-5D; Wed, 15 Oct 2025 12:38:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kraxel@redhat.com>) id 1v93H2-00058s-II
 for grub-devel@gnu.org; Wed, 15 Oct 2025 11:18:44 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kraxel@redhat.com>) id 1v93Gq-0004Jk-5c
 for grub-devel@gnu.org; Wed, 15 Oct 2025 11:18:43 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1760541506;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=22EsapdY5KoIrZPrXbNCM72O2XpV6XYxXeJ0BwHi3Tc=;
 b=V4ZBZJoLWb4miXOYGrXH0hq0TfLDRDTbgnzZzLdv0E7CobpMm+54LJkb53lrPLRSCt0tuj
 YFmF9flrNBqykcE5ZAYazhZKJYlUDLfcwwZKLE3QcEGr6aexeH9IGl8+J1hpW6DuGad/gT
 aov/ufn71UyFTq7PTZR5YmpcUyHP7EY=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-311-ZiFkWxByNLC7qc4aV67R1Q-1; Wed,
 15 Oct 2025 11:18:18 -0400
X-MC-Unique: ZiFkWxByNLC7qc4aV67R1Q-1
X-Mimecast-MFC-AGG-ID: ZiFkWxByNLC7qc4aV67R1Q_1760541494
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id D4A9C1807F37; Wed, 15 Oct 2025 15:16:08 +0000 (UTC)
Received: from sirius.home.kraxel.org (unknown [10.44.32.27])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 467E830001A1; Wed, 15 Oct 2025 15:16:08 +0000 (UTC)
Received: by sirius.home.kraxel.org (Postfix, from userid 1000)
 id 00EA218000B2; Wed, 15 Oct 2025 17:16:05 +0200 (CEST)
Date: Wed, 15 Oct 2025 17:16:05 +0200
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v2 0/1] Correct Video Corruption for EFI Plus Bochs/Cirrus
Message-ID: <3boqeafidphhrxmbzc7ojp6a4ezwdcoxphjcwpaa2jlhgdpwkz@he4xf627vqik>
References: <20250930022340.146838-1-adhamilt@gmail.com>
 <20251014085926.27196-1-safinaskar@gmail.com>
 <CA+04=DaY8DRLGpDTTgQ3sihCC5YuCHbuoDCSGCeAHqP0ttXNPg@mail.gmail.com>
 <aO+iDXshBP5Mxnkm@tomti.i.net-space.pl>
MIME-Version: 1.0
In-Reply-To: <aO+iDXshBP5Mxnkm@tomti.i.net-space.pl>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: NkwItehzOb7S2uFkbcow_bjLw9eXFUT95bOEsJCOoIU_1760541494
X-Mimecast-Originator: redhat.com
Content-Disposition: inline
Received-SPF: pass client-ip=170.10.129.124; envelope-from=kraxel@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 15 Oct 2025 12:38:28 -0400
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
Cc: Gerd Hoffmann <kraxel@redhat.com>, Andrew Hamilton <adhamilt@gmail.com>,
 Daniel Kiper <daniel.kiper@oracle.com>, Askar Safin <safinaskar@gmail.com>,
 benh@debian.org, bluca@debian.org, kibi@debian.org, safinaskar@zohomail.com,
 phcoder@gmail.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBPY3QgMTUsIDIwMjUgYXQgMDM6MzA6NTNQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHZp
YSBHcnViLWRldmVsIHdyb3RlOgo+IE9uIFR1ZSwgT2N0IDE0LCAyMDI1IGF0IDEwOjE3OjQ1QU0g
LTA1MDAsIEFuZHJldyBIYW1pbHRvbiB3cm90ZToKPiA+IERhbmllbCAtIGNhbiB5b3UgdGFrZSBh
IGxvb2sgYXQgdGhpcyBvbmUgdG8gc2VlIGlmIHdlIGNhbiBnZXQgaXQgcHVsbGVkIGluIHRvCj4g
PiBoZWxwIHRob3NlIGFmZmVjdGVkIGJ5IHRoaXMgaXNzdWU/Cj4gCj4gSSBhbSBub3QgZW50aXJl
bHkgc3VyZSBpdCBbMV0gaXMgY29ycmVjdC4KCldlbGwuICBVbmRlcmx5aW5nIHByb2JsZW0gaXMg
dGhhdCB0aGVyZSBhcmUgdHdvIGRyaXZlcnMgYWN0aXZlIGZvciBvbmUKcGllY2Ugb2YgaGFyZHdh
cmUuICBUaGUgZHJpdmVyIHdoaWNoIGNvbWVzIHdpdGggdGhlIEVGSSBmaXJtd2FyZSwgYW5kCnRo
ZSBncnViIGRyaXZlci4gIFdoaWNoIGlzIC9uZXZlci8gYSBnb29kIGlkZWEuICBJbiB0aGlzIHNw
ZWNpZmljIGNhc2UKdGhlIGVmZmVjdCBpcyB2ZXJ5IHZpc2libGUsIHdpdGggb3RoZXIgaGFyZHdh
cmUgdGhlIHByb2JsZW1zIGNhbiBiZSBtb3JlCm9ic2N1cmUgb3Igd2l0aCBsdWNrIG5vdCBwcmVz
ZW50LgoKVGhlIGJ5IGZhciBlYXNpZXN0IHdheSB0byBoYW5kbGUgdGhpcyBwcm9wZXJseSB0byBh
bGxvdyBvbmx5IHRoZSBlZmlfKgpkcml2ZXJzIG9uIGFsbCBFRkkgcGxhdGZvcm1zLiAgVGhlIHBh
dGNoIGRvZXMganVzdCB0aGF0IChsaW1pdGVkIHRvCnZpZGVvIGRyaXZlcnMpLgoKQWx0ZXJuYXRp
dmVseSB5b3UgY2FuIGNoZWNrIGZvciBjb25mbGljdHMuICBDaGVjayB3aGljaCBwaHlzaWNhbCBk
ZXZpY2UKYmFja3MgZWZpX2dvcCwgYmxvY2sgdGhhdCBmcm9tIGJlaW5nIHVzZWQgYnkgZ3J1YiBk
cml2ZXJzLiAgU2FtZSBmb3IKYWxsIG90aGVyIGRldmljZSB0eXBlcy4KClRoZSBsYXR0ZXIgd291
bGQgaGFuZGxlIHRoZSBjb3JuZXIgY2FzZSB0aGF0IHRoZXJlIGlzIGhhcmR3YXJlIHdoaWNoIGlz
CihhKSBzdXBwb3J0ZWQgYnkgZ3J1YiwgYW5kIChiKSBub3Qgc3VwcG9ydGVkIGJ5IHRoZSBmaXJt
d2FyZSwgYW5kIChjKQplc3NlbnRpYWwgdG8gYm9vdCB0aGUgc3lzdGVtLiAgTm90IHN1cmUgaG93
IHJlbGV2YW50IHRoYXQgaXMgaW4KcHJhY3RpY2UsIG1vc3QgRUZJIGZpcm13YXJlIEkndmUgc2Vl
biByZWNlbnRseSBpcyBwcmV0dHkgY29tcGxldGUgd2hlbgppdCBjb21lcyB0byBoYXJkd2FyZSBz
dXBwb3J0LiAgTklDIGRyaXZlcnMgYXJlIG1pc3Npbmcgc29tZXRpbWVzLCBpUFhFCnRvIHRoZSBy
ZXNjdWUgOykKCk5vdGUgdGhhdCB0aGUgc2FtZSBjb25mbGljdCBleGlzdHMgZm9yIGZpbGVzeXN0
ZW0gZHJpdmVycyB0b28sIHVzdWFsbHkKYm90aCBFRkkgYW5kIGdydWIgRkFUIGRyaXZlcnMgYXJl
IGFjdGl2ZS4gIEx1Y2tpbHkgd3JpdGUgYWNjZXNzIHRvCnRoZSBFU1AgaXMgdmVyeSByYXJlLCBz
byB0aGlzIGlzbid0IG11Y2ggb2YgYSBwcm9ibGVtIGluIHByYWN0aWNlLgoKdGFrZSBjYXJlLAog
IEdlcmQKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
