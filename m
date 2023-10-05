Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A3368E92700
	for <grub-devel@archiver.kernel.org>; Thu,  5 Oct 2023 13:58:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qoOrO-0002QN-WE; Thu, 05 Oct 2023 09:57:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fvogt@suse.de>) id 1qoOrN-0002Of-QL
 for grub-devel@gnu.org; Thu, 05 Oct 2023 09:57:49 -0400
Received: from smtp-out2.suse.de ([195.135.220.29])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <fvogt@suse.de>) id 1qoOrM-0002A6-6V
 for grub-devel@gnu.org; Thu, 05 Oct 2023 09:57:49 -0400
Received: from imap2.suse-dmz.suse.de (imap2.suse-dmz.suse.de [192.168.254.74])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (P-521) server-digest SHA512)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id 2D37E1F74D;
 Thu,  5 Oct 2023 13:57:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1696514265; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=Hm+ggIGoRNtYmZei1l1olK5vnq/pQROg3504Bma5fTA=;
 b=PxNC9IGiS+vns9ZunARM1UuUqG1tWlkSzyxtYkOV1hpBzcSPC34JH+Kfo9heN269pWFiaK
 rygd5+L6UxNWxux4Rk8i0MrHq8hrEEjILVmNzQPatj7skN6xdxotx6dg5ydaHkAD+j9W5G
 YsyToHqec2n5P7fzsc4G1O8K0rzKw0M=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1696514265;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=Hm+ggIGoRNtYmZei1l1olK5vnq/pQROg3504Bma5fTA=;
 b=fe+bprAikmDGCLMl5IqLPWYj9ZJ8HmN4EObrEtk6ieuZzKL8v1+LziQj1/Lm0PHVrwSbeM
 JGul1/Wq8uSiDVBw==
Received: from imap2.suse-dmz.suse.de (imap2.suse-dmz.suse.de [192.168.254.74])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (P-521) server-digest SHA512)
 (No client certificate requested)
 by imap2.suse-dmz.suse.de (Postfix) with ESMTPS id 1F7C2139C2;
 Thu,  5 Oct 2023 13:57:45 +0000 (UTC)
Received: from dovecot-director2.suse.de ([192.168.254.65])
 by imap2.suse-dmz.suse.de with ESMTPSA id GaRMB9nAHmWDHgAAMHmgww
 (envelope-from <fvogt@suse.de>); Thu, 05 Oct 2023 13:57:45 +0000
From: Fabian Vogt <fvogt@suse.de>
To: grub-devel@gnu.org
Cc: Qu Wenruo <wqu@suse.de>, Michael Chang <mchang@suse.de>
Subject: [PATCH] fs/btrfs: Zero file data not backed by extents
Date: Thu, 05 Oct 2023 15:57:44 +0200
Message-ID: <3258858.44csPzL39Z@linux-e202.suse.de>
MIME-Version: 1.0
Received-SPF: pass client-ip=195.135.220.29; envelope-from=fvogt@suse.de;
 helo=smtp-out2.suse.de
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SW1wbGljaXQgaG9sZXMgaW4gZmlsZSBkYXRhIG5lZWQgdG8gYmUgemVyb2VkIGV4cGxpY2l0bHks
IGluc3RlYWQgb2YKanVzdCBsZWF2aW5nIHRoZSBkYXRhIGluIHRoZSBidWZmZXIgdW5pbml0aWFs
aXplZC4KClRoaXMgbGVkIHRvIGtlcm5lbHMgcmFuZG9tbHkgZmFpbGluZyB0byBib290IGluICJm
dW4iIHdheXMgd2hlbiBsb2FkZWQKZnJvbSBidHJmcyB3aXRoIHRoZSBub19ob2xlcyBmZWF0dXJl
IGVuYWJsZWQsIGJlY2F1c2UgbGFyZ2UgYmxvY2tzIG9mCnplcm9zIGluIHRoZSBrZXJuZWwgZmls
ZSBjb250YWluZWQgcmFuZG9tIGRhdGEgaW5zdGVhZC4KClNpZ25lZC1vZmYtYnk6IEZhYmlhbiBW
b2d0IDxmdm9ndEBzdXNlLmRlPgotLS0KIGdydWItY29yZS9mcy9idHJmcy5jIHwgMiArKwogMSBm
aWxlIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9mcy9i
dHJmcy5jIGIvZ3J1Yi1jb3JlL2ZzL2J0cmZzLmMKaW5kZXggMTliZmY0NjEwLi5iYTBjNTgzNTIg
MTAwNjQ0Ci0tLSBhL2dydWItY29yZS9mcy9idHJmcy5jCisrKyBiL2dydWItY29yZS9mcy9idHJm
cy5jCkBAIC0xNjAzLDYgKzE2MDMsOCBAQCBncnViX2J0cmZzX2V4dGVudF9yZWFkIChzdHJ1Y3Qg
Z3J1Yl9idHJmc19kYXRhICpkYXRhLAogCSAgICAgIGNzaXplID0gZ3J1Yl9sZV90b19jcHU2NCAo
a2V5X291dC5vZmZzZXQpIC0gcG9zOwogCSAgICAgIGlmIChjc2l6ZSA+IGxlbikKIAkJICAgICAg
Y3NpemUgPSBsZW47CisKKwkgICAgICBncnViX21lbXNldCAoYnVmLCAwLCBjc2l6ZSk7CiAJICAg
ICAgYnVmICs9IGNzaXplOwogCSAgICAgIHBvcyArPSBjc2l6ZTsKIAkgICAgICBsZW4gLT0gY3Np
emU7Ci0tIAoyLjQyLjAKCgoKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0
cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
