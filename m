Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0CE05CD128A
	for <grub-devel@archiver.kernel.org>; Wed,  3 Apr 2024 13:06:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rs0Jt-000784-MG; Wed, 03 Apr 2024 09:06:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <prote@fmi.uni-stuttgart.de>)
 id 1rrvuo-0002zW-8X
 for grub-devel@gnu.org; Wed, 03 Apr 2024 04:24:14 -0400
Received: from mailgw.informatik.uni-stuttgart.de ([129.69.211.41]
 helo=mx1.informatik.uni-stuttgart.de)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <prote@fmi.uni-stuttgart.de>)
 id 1rrvuk-0007qO-Hr
 for grub-devel@gnu.org; Wed, 03 Apr 2024 04:24:13 -0400
Received: by mx1.informatik.uni-stuttgart.de (Postfix, from userid 65534)
 id DE8F3D423F; Wed,  3 Apr 2024 10:24:01 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=informatik.uni-stuttgart.de; i=@informatik.uni-stuttgart.de;
 q=dns/txt; s=mailgw; t=1712132641; h=date : from : to : subject :
 message-id : mime-version : content-type : content-transfer-encoding :
 from; bh=+jeqgkNCviO8+65HCXVM5LddLxR0xxpusp2BiBY3ayg=;
 b=KlwiTu6H8hGn04jS23PX/NS71UcZcUm/rNv7OUdE0U2GIJ04F7TIy6YKRx/fvjAnTaNRm
 h1ITEZIFbrxRIBsELh7V5Geh4ogTJXnyJth0Am7xb2McOxvNbZVE8I23i+v7NSCh7crzzN5
 HtaPGaExUDzjK4WMPxDi4hIVV7pDjnM=
Received: from theomail.fmi.uni-stuttgart.de
 (theomail.informatik.uni-stuttgart.de [129.69.181.203])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx1.informatik.uni-stuttgart.de (Postfix) with ESMTPS id 878F9D4024
 for <grub-devel@gnu.org>; Wed,  3 Apr 2024 10:24:01 +0200 (CEST)
Received: from localhost.localdomain (prote.ovpn.informatik.uni-stuttgart.de
 [129.69.186.32])
 by theomail.fmi.uni-stuttgart.de (Postfix) with ESMTPSA id 53299222B7C
 for <grub-devel@gnu.org>; Wed,  3 Apr 2024 10:24:01 +0200 (CEST)
Date: Wed, 3 Apr 2024 10:23:59 +0200
From: Horst Prote <prote@fmi.uni-stuttgart.de>
To: grub-devel@gnu.org
Subject: bug #61620: Grub2 fails to detect LVM volumes with: error: disk
 `lvmid/*/*' not found
Message-ID: <20240403102359.3904b63c@fmi.uni-stuttgart.de>
X-Mailer: Claws Mail 4.2.0 (GTK 3.24.39; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: none client-ip=129.69.211.41;
 envelope-from=prote@fmi.uni-stuttgart.de; helo=mx1.informatik.uni-stuttgart.de
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H3=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 03 Apr 2024 09:06:22 -0400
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

SGksCgpjb3VsZCB0aGUgcGF0Y2ggc3VwcGxpZWQgaW4gYnVnICM2MTYyMAooaHR0cHM6Ly9zYXZh
bm5haC5nbnUub3JnL2J1Z3MvP2Z1bmM9ZGV0YWlsaXRlbSZpdGVtX2lkPTYxNjIwKSBwbGVhc2Ug
YmUKcmV2aWV3ZWQgYW5kIGFwcGxpZWQuCgpUaGFua3MsCkhvcnN0IFByb3RlCgotLSAKSG9yc3Qg
UHJvdGUsIEZNSSAgICAgICAgICAgIF9fbyAgIFN5c3RlbWFkbWluaXN0cmF0aW9uIEFidC4gQUxH
IHVuZCBUSQpVbml2ZXJzaXRhZXQgU3R1dHRnYXJ0ICAgICBgXDwsICAgIFRlbDogKzQ5IDcxMSA2
ODUtODgzNDgsIEZBWDogLTg4MzEwClVuaXZlcnNpdGFldHNzdHIuIDM4ICAgICAoICkvKCApICAg
ICAgICAgICAgcHJvdGVAZm1pLnVuaS1zdHV0dGdhcnQuZGUKRC03MDU2OSBTdHV0dGdhcnQgICAg
ICAgICAgICAgIHd3dy5mbWkudW5pLXN0dXR0Z2FydC5kZS9hbGcvdGVhbS9wcm90ZQoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
