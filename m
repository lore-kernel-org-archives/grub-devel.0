Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BFA25C47077
	for <grub-devel@archiver.kernel.org>; Sun, 14 Jan 2024 08:03:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rOvSO-0001HB-5E; Sun, 14 Jan 2024 03:03:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <cyan@cyano.uk>) id 1rOvSM-0001Gw-NU
 for grub-devel@gnu.org; Sun, 14 Jan 2024 03:02:58 -0500
Received: from jupiter.guys.cyano.uk ([45.63.120.176])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <cyan@cyano.uk>) id 1rOvSL-0004Uj-0q
 for grub-devel@gnu.org; Sun, 14 Jan 2024 03:02:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cyano.uk; s=dkim;
 t=1705219309;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=yJGTUNZdTmgFzQuiBu8GbSzWO/jkeNj1PtpCHYnCmCo=;
 b=dciUsBtFbcdzGjvKu5L9KJkmG98LNT94qWIj1dwQMQk4+7Ep1yni2D5HvGSrXeW3CamZGx
 OIdNL+wW398rwl0bYvhnBQpB5vUVRWndak/JxQMJF+t9HVD7OetMpkFqW8AgLEcxhGHtTm
 c5P6J8WNO9uxwXH/d1vrJD5FUINdW7/Wdxr90GJHMZMgz/GTz91KL1IIpoj6FKf/loV1yj
 VwWONXqWT2TAOcq3SNez+TXpGEJJjQQTNXT33TrG0dddZvSLqqvVLIYAYxZS+tznPO9h1a
 spHJ80tBSdq5ae+Tbn6Wg9iF8ki3l4lqrJYhb5+DTG09XJlhXzhUeXkCcxbdiA==
Authentication-Results: jupiter.guys.cyano.uk;
 auth=pass smtp.mailfrom=cyan@cyano.uk
To: grub-devel@gnu.org
Subject: Strange failure during de_CH.po generation with make -j
Date: Sun, 14 Jan 2024 15:58:42 +0800
Message-Id: <20240114075841.1585658-1-cyan@cyano.uk>
MIME-Version: 1.0
X-Spamd-Bar: +
Received-SPF: pass client-ip=45.63.120.176; envelope-from=cyan@cyano.uk;
 helo=jupiter.guys.cyano.uk
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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
From: Xinhui Yang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Xinhui Yang <cyan@cyano.uk>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGksDQoNClJlY2VudGx5IHdlIG9ic2VydmVkIGEgc3RyYW5nZSBmYWlsdXJlIHdoaWxlIHBhY2th
Z2luZyBHUlVCIDIuMTIgZm9yDQpvdXIgZGlzdHJvLiBUaGUgdHJhbnNsYXRpb24gZmlsZSBnZW5l
cmF0aW9uIHByb2Nlc3MgbWlnaHQgZmFpbCBpZg0KcGFyYWxsZWxpc20gd2FzIGVuYWJsZWQgKGUu
Zy4gYG1ha2UgLWonLCBvciB3aXRoIGAtajE2JyBhbmQgbGFyZ2VyDQpudW1iZXJzKS4NCg0KV2Ug
Zm91bmQgdGhhdCB0aGUgYnVpbGQgYWx3YXlzIGZhaWxlZCB3aGlsc3QgZ2VuZXJhdGluZyBkZV9D
SA0KdHJhbnNsYXRpb24gZGF0YSBmcm9tIGRlLnBvLCBjb21wbGFpbmluZyBhYm91dCBzeW50YXgg
ZXJyb3JzIG9yIGENCnByZW1hdHVyZSBFT0Ygd2hpbHN0IHByb2Nlc3NpbmcgdGhlIHN0cmluZ3Mu
IFRoZSBleGFjdCBsaW5lIG51bWJlcnMNCm1zZ2ZpbHRlciBjb21wbGFpbmVkIGFib3V0IHdlcmUg
cmFuZG9tLiBJZiB3ZSByZW1vdmUgZGVfQ0ggZnJvbQ0KbGluZ3Vhcy5zaCwgdGhlIGJ1aWxkIHBh
c3NlcyBldmVyeSB0aW1lLCBldmVuIHdpdGggcGFyYWxsZWxpc20NCmVuYWJsZWQgLSBvZiBjb3Vy
c2UsIHdpdGggcGFyYWxsZWxpc20gZGlzYWJsZWQsIHdlIGRpZCBub3Qgb2JzZXJ2ZQ0KdGhpcyBp
c3N1ZS4NCg0KVGhpcyBpc3N1ZSBoYXMgYmVlbiByZXByb2R1Y2VkIG9uOg0KDQotIEFPU0MgT1Ms
IHRoZSBhZm9yZW1lbnRpb25lZCBkaXN0cm8gdGhhdCBJIHdvcmsgb24uDQotIERlYmlhbiBCb29r
d29ybS4NCg0KSSBwcm9wb3NlIHRoZSBmb2xsb3dpbmcgc29sdXRpb25zOg0KDQotIFRlbGwgdGhl
IGRpc3RybyBtYWludGFpbmVycyBub3QgdG8gdXNlIC1qLg0KLSBQYXRjaCBwby9nZXR0ZXh0LXBh
dGNoZXMgdG8gYWRkIGEgLk5PVFBBUkFMTEVMIGRpcmVjdGl2ZSBpbiBNYWtlZmlsZS5pbi5pbi4N
Cg0KV2UgaGF2ZSBvcHRlZCB0byB0ZW1wb3JhcmlseSBkaXNhYmxlIHBhcmFsbGVsaXNtIGluIHBv
L01ha2VmaWxlLCBzaW5jZSB3ZQ0KY291bGQgbm90IGZpbmQgdGhlIGN1bHByaXQgdG8gdGhpcyBp
c3N1ZS4NCg0KUmVnYXJkcywNClhpbmh1aQ0KDQoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
