Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7964DCCD1AF
	for <grub-devel@archiver.kernel.org>; Tue, 21 Oct 2025 15:57:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vBEjB-00018g-5I; Tue, 21 Oct 2025 11:56:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gunthorp@deltatee.com>)
 id 1vBEj8-00017X-T1
 for grub-devel@gnu.org; Tue, 21 Oct 2025 11:56:46 -0400
Received: from ale.deltatee.com ([204.191.154.188])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gunthorp@deltatee.com>)
 id 1vBEj5-0007pt-QM
 for grub-devel@gnu.org; Tue, 21 Oct 2025 11:56:46 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=deltatee.com; s=20200525; h=Subject:MIME-Version:Message-ID:Date:Cc:To:From
 :references:content-disposition:in-reply-to;
 bh=2hLVWgap315JcYKuWJHHqPM6yw/uI8VeIuoizOlTy1U=; b=t83GTmPNccanezjxsq/ZEXJ+nQ
 kUkXAz8xJw+2KLqXJyvIIAjEOMTZrk9E8LZXuWiF/EQpBnqcaSzMOC5W5M8nkcwSJy5magtaFc8x5
 bWMM/p+kbSM6OX2EkONKGRprwXSZJQ6qIdYljF5YvcdwOqPIvldG5xseQuZdvISkcOwiY3V5U2ORA
 XOSVDXrO/+rTL4UtycVd2E13wcyHebXrN2mVEqAiFDpW9SHeV5MG2eF7aaW5M+B7iA4vSD1lb8K1E
 EYV3VGvxsJcyr4O0O/2FSpBwxpYrkKGeC32G0v2qMs3aFqgyWozl4647B8MfTnAx7HFdhqliVruo1
 vjzPjpiw==;
Received: from cgy1-donard.priv.deltatee.com ([172.16.1.31])
 by ale.deltatee.com with esmtps (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.98.2)
 (envelope-from <gunthorp@deltatee.com>) id 1vBEiy-00000000Lpu-0pT5;
 Tue, 21 Oct 2025 09:56:39 -0600
Received: from gunthorp by cgy1-donard.priv.deltatee.com with local (Exim
 4.98.2) (envelope-from <gunthorp@deltatee.com>)
 id 1vBEit-0000000053y-05kb; Tue, 21 Oct 2025 09:56:31 -0600
To: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>,
 Alex Burmashev <alexander.burmashev@oracle.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Date: Tue, 21 Oct 2025 09:56:24 -0600
Message-ID: <20251021155628.19445-1-logang@deltatee.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
X-SA-Exim-Connect-IP: 172.16.1.31
X-SA-Exim-Rcpt-To: grub-devel@gnu.org, daniel.kiper@oracle.com,
 alexander.burmashev@oracle.com, phcoder@gmail.com,
 nagy.elemer.karoly@gmail.com, avnish@linux.ibm.com, logang@deltatee.com
X-SA-Exim-Mail-From: gunthorp@deltatee.com
Subject: [PATCH v3 0/4] Add zstdio support for booting Trixie kernels in Xen
X-SA-Exim-Version: 4.2.1 (built Sun, 23 Feb 2025 07:57:16 +0000)
X-SA-Exim-Scanned: Yes (on ale.deltatee.com)
Received-SPF: pass client-ip=204.191.154.188;
 envelope-from=gunthorp@deltatee.com; helo=ale.deltatee.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
From: Logan Gunthorpe via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Logan Gunthorpe <logang@deltatee.com>,
 =?UTF-8?q?Nagy=20Elem=C3=A9r=20K=C3=A1roly?=
 <nagy.elemer.karoly@gmail.com>, Avnish Chouhan <avnish@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGksCgpIZXJlIGlzIHYzIG9mIHRoaXMgc2VyaWVzLiBJJ3ZlIGFkZHJlc3NlZCBhbGwgdGhlIG5v
dGVkIGNvZGUgZm9ybWF0dGluZyBpc3N1ZXMuCgpCdXQgSSd2ZSBkZWNsaW5lZCB0byBtYWtlIHRo
ZSBjaGFuZ2UgdG8gdGhlIHNhZmUgbWF0aCBwcmltaXRpdmVzIGJlY2F1c2UgSSdtCnN1cmUgb3Zl
cmZsb3cgaXMgbm90IHBvc3NpYmxlIGFuZCBpdCBkaXZlcmVnZXMgZnJvbSB0aGUgb3JpZ2luYWwg
eHppbyBzb3VyY2UKdGhpcyB3b3JrIGlzIGJhc2VkIG9uLgoKTG9nYW4KCi0tCgpDaGFuZ2VzIGlu
IHYzOgogKiBGaXhlZCB2YXJpb3VzIGNvZGUgY2xlYW51cHMgYXMgc3VnZ2VzdGVkIGJ5IERhbmll
bAogKiBSZW1vdmVkIGFsbCB0YWIgY2hhcmFjdGVycyB0byBhZGRyZXNzIGZvcm1hdHRpbmcgaXNz
dWVzIG5vdGljZWQgYnkgQXZuaXNoCgpDaGFuZ2VzIGluIHYyOgogKiBGaXhlZCBOdW1lcm91cyBj
b2RlIGZvcm1hdHRpbmcgaXNzdWVzIGFzIG5vdGljZWQgYnkgQXZuaXNoCgotLQoKRGViaWFuIGhh
cyBzdGFydGVkIGNvbXByZXNzaW5nIHRoZSBrZXJuZWwgaW1hZ2VzIGluIHRoZSBUcml4aWUgcmVs
ZWFzZS4KVGhpcyBicmVha3MgYm9vdGluZyB4ZW4ga2VybmVscyBzZWVpbmcgZ3J1YiBoYXMgbm8g
c3VwcG9ydCB0byBkZWNvbXByZXNzCnRoZSB6c3RkIGltYWdlc1sxXVsyXS4KClRvIGltcHJvdmUg
dGhpcyBzaXR1YXRpb24sIHRoaXMgcGF0Y2ggc2VyaWVzIGFkZHMgenN0ZGlvIHN1cHBvcnQgaW4K
YSB3YXkgdGhhdCdzIHZlcnkgc2ltaWxhciB0byB4emlvLiBUaGUgZmlyc3QgcGF0Y2ggYWRkcyB0
aGlzIHN1cHBvcnQuClRoZSByZW1haW5pbmcgcGF0Y2hzIGV4cGFuZCB0aGUgZmlsZV9maWx0ZXIg
dGVzdHMgc28gdGhpcyBmdW5jdGlvbmFsaXR5CmlzIGNvdmVyZWQuCgotLQoKWzFdIGh0dHBzOi8v
YnVncy5kZWJpYW4ub3JnL2NnaS1iaW4vYnVncmVwb3J0LmNnaT9idWc9MTEwMjA2NgpbMl0gaHR0
cHM6Ly93d3cubWFpbC1hcmNoaXZlLmNvbS9ncnViLWRldmVsQGdudS5vcmcvbXNnNDE2NjMuaHRt
bAoKTG9nYW4gR3VudGhvcnBlICg0KToKICBpbzogSW1wbGVtZW50IHpzdGRpbyBkZWNvbXByZXNz
aW9uCiAgdGVzdHMvZmlsZV9maWx0ZXI6IFJlZ2VuZXJhdGUgZ3BnIGtleXMKICB0ZXN0cy9maWxl
X2ZpbHRlcjogQWRkIHpzdGQgdGVzdCBmaWxlCiAgdGVzdHMvZmlsZV9maWx0ZXI6IEFkZCB6c3Rk
IHRlc3RzCgogTWFrZWZpbGUudXRpbC5kZWYgICAgICAgICAgICAgICB8ICAgMSArCiBncnViLWNv
cmUvTWFrZWZpbGUuY29yZS5kZWYgICAgIHwgICA3ICsKIGdydWItY29yZS9pby96c3RkaW8uYyAg
ICAgICAgICAgfCAyNDMgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysKIGluY2x1ZGUv
Z3J1Yi9maWxlLmggICAgICAgICAgICAgfCAgIDMgKy0KIHRlc3RzL2ZpbGVfZmlsdGVyL2ZpbGUu
Z3ouc2lnICAgfCBCaW4gOTYgLT4gMzEwIGJ5dGVzCiB0ZXN0cy9maWxlX2ZpbHRlci9maWxlLmx6
b3Auc2lnIHwgQmluIDk2IC0+IDMxMCBieXRlcwogdGVzdHMvZmlsZV9maWx0ZXIvZmlsZS54ei5z
aWcgICB8IEJpbiA5NiAtPiAzMTAgYnl0ZXMKIHRlc3RzL2ZpbGVfZmlsdGVyL2ZpbGUuenN0ZCAg
ICAgfCBCaW4gMCAtPiAyNiBieXRlcwogdGVzdHMvZmlsZV9maWx0ZXIvZmlsZS56c3RkLnNpZyB8
IEJpbiAwIC0+IDMxMCBieXRlcwogdGVzdHMvZmlsZV9maWx0ZXIva2V5cyAgICAgICAgICB8IEJp
biA5OTQgLT4gMTMwOCBieXRlcwogdGVzdHMvZmlsZV9maWx0ZXIva2V5cy5wdWIgICAgICB8IEJp
biA5OTAgLT4gNjU3IGJ5dGVzCiB0ZXN0cy9maWxlX2ZpbHRlci90ZXN0LmNmZyAgICAgIHwgICAx
ICsKIHRlc3RzL2ZpbGVfZmlsdGVyX3Rlc3QuaW4gICAgICAgfCAgIDcgKy0KIDEzIGZpbGVzIGNo
YW5nZWQsIDI1OSBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQogY3JlYXRlIG1vZGUgMTAw
NjQ0IGdydWItY29yZS9pby96c3RkaW8uYwogY3JlYXRlIG1vZGUgMTAwNjQ0IHRlc3RzL2ZpbGVf
ZmlsdGVyL2ZpbGUuenN0ZAogY3JlYXRlIG1vZGUgMTAwNjQ0IHRlc3RzL2ZpbGVfZmlsdGVyL2Zp
bGUuenN0ZC5zaWcKCgpiYXNlLWNvbW1pdDogNmI1YzY3MWQzNWIxYjg0NDY4ZGExZmVmMmI5YmQ4
ZTA1NjgyZjdlNgotLQoyLjQ3LjMKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
