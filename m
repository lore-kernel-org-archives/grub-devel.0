Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1FC58CCA470
	for <grub-devel@archiver.kernel.org>; Tue,  7 Oct 2025 16:35:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v6Adt-0002b6-36; Tue, 07 Oct 2025 12:34:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <logang@deltatee.com>)
 id 1v6Adq-0002aw-Lg
 for grub-devel@gnu.org; Tue, 07 Oct 2025 12:34:22 -0400
Received: from ale.deltatee.com ([204.191.154.188])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <logang@deltatee.com>)
 id 1v6Adl-0004ga-VL
 for grub-devel@gnu.org; Tue, 07 Oct 2025 12:34:22 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=deltatee.com; s=20200525; h=Subject:In-Reply-To:From:References:Cc:To:
 MIME-Version:Date:Message-ID:content-disposition;
 bh=8eZCFey+ntKccK3O7clsr6T7vupIjjFYX4J4LNHlC2c=; b=LLbAZDn773yhmpnDnt/+5lvCYx
 K/INsd58KF6qrqLL4G7NPZUhfjLKB7T27wy+iPG4gl1l9pzjaNYHHWLwE3zcldkwB4EC27MOO9a0F
 AT+0ECIWFRZ1AAMIVpBYTmrF3LfMEzgaZDmBcKQDumT6OV0DuboSG8zXZTFAYky3Lk1z52XqlbtbK
 10vtuiUgE3Gj5rNZmh9iM+WESFoYvZ57vfWHsDDA7uUWpNRqAhTm3t1N0riWmz3mBRVgMzF6HZ8W7
 0ZcfF32hhFZzjtj4MRXfZFjumU/Wrw5w8JyA7jxh7EWBB/Bnw54YTid+HuDkaYEsBc7MLyo3NRpAd
 qEVLFwaQ==;
Received: from guinness.priv.deltatee.com ([172.16.1.162])
 by ale.deltatee.com with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256 (Exim 4.98.2)
 (envelope-from <logang@deltatee.com>) id 1v6Adc-00000006jnD-25zZ;
 Tue, 07 Oct 2025 10:34:09 -0600
Message-ID: <22474ff7-a718-4250-9aff-b195d9ca7d3f@deltatee.com>
Date: Tue, 7 Oct 2025 10:34:02 -0600
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>,
 Alex Burmashev <alexander.burmashev@oracle.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
References: <20250923201300.3079-1-logang@deltatee.com>
Content-Language: en-CA
In-Reply-To: <20250923201300.3079-1-logang@deltatee.com>
X-SA-Exim-Connect-IP: 172.16.1.162
X-SA-Exim-Rcpt-To: grub-devel@gnu.org, daniel.kiper@oracle.com,
 alexander.burmashev@oracle.com, phcoder@gmail.com,
 nagy.elemer.karoly@gmail.com
X-SA-Exim-Mail-From: logang@deltatee.com
Subject: Re: [PATCH 0/4] Add zstdio support for booting Trixie kernels in Xen
X-SA-Exim-Version: 4.2.1 (built Sun, 23 Feb 2025 07:57:16 +0000)
X-SA-Exim-Scanned: Yes (on ale.deltatee.com)
Received-SPF: pass client-ip=204.191.154.188; envelope-from=logang@deltatee.com;
 helo=ale.deltatee.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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
 =?UTF-8?Q?Nagy_Elem=C3=A9r_K=C3=A1roly?= <nagy.elemer.karoly@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGVsbG8sCgpPbiAyMDI1LTA5LTIzIDE0OjEyLCBMb2dhbiBHdW50aG9ycGUgdmlhIEdydWItZGV2
ZWwgd3JvdGU6Cj4gRGViaWFuIGhhcyBzdGFydGVkIGNvbXByZXNzaW5nIHRoZSBrZXJuZWwgaW1h
Z2VzIGluIHRoZSBUcml4aWUgcmVsZWFzZS4KPiBUaGlzIGJyZWFrcyBib290aW5nIHhlbiBrZXJu
ZWxzIHNlZWluZyBncnViIGhhcyBubyBzdXBwb3J0IHRvIGRlY29tcHJlc3MKPiB0aGUgenN0ZCBp
bWFnZXNbMV1bMl0uCj4gCj4gVG8gaW1wcm92ZSB0aGlzIHNpdHVhdGlvbiwgdGhpcyBwYXRjaCBz
ZXJpZXMgYWRkcyB6c3RkaW8gc3VwcG9ydCBpbgo+IGEgd2F5IHRoYXQncyB2ZXJ5IHNpbWlsYXIg
dG8geHppby4gVGhlIGZpcnN0IHBhdGNoIGFkZHMgdGhpcyBzdXBwb3J0Lgo+IFRoZSByZW1haW5p
bmcgcGF0Y2hzIGV4cGFuZCB0aGUgZmlsZV9maWx0ZXIgdGVzdHMgc28gdGhpcyBmdW5jdGlvbmFs
aXR5Cj4gaXMgY292ZXJlZC4KCkl0IGhhcyBiZWVuIGEgY291cGxlIHdlZWtzIHdpdGggbm8gcmVz
cG9uc2UsIGlzIHNvbWVvbmUgYWJsZSB0byByZXZpZXcgdGhpcz8KClRoYW5rcywKCkxvZ2FuCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVs
IG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
