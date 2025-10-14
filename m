Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4E971CCD18E
	for <grub-devel@archiver.kernel.org>; Tue, 14 Oct 2025 20:17:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v8lR9-0005s4-FM; Tue, 14 Oct 2025 16:15:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <logang@deltatee.com>)
 id 1v8lR2-0005oX-RA
 for grub-devel@gnu.org; Tue, 14 Oct 2025 16:15:52 -0400
Received: from ale.deltatee.com ([204.191.154.188])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <logang@deltatee.com>)
 id 1v8lQv-0006d7-PC
 for grub-devel@gnu.org; Tue, 14 Oct 2025 16:15:52 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=deltatee.com; s=20200525; h=Subject:In-Reply-To:From:References:Cc:To:
 MIME-Version:Date:Message-ID:content-disposition;
 bh=53BZk/Wh19jfWCc6rT/17GfGhYnRZ0u15jYesNqXINI=; b=UcTWCmHHJeB8glpyiZa1TQ4Z1l
 oK/5uKPdneX5oKhirUEERYOw5cuejgCx05AFrvW29pPjFm554RSddC+cNwzqwPGBSx87BHoc9EWSQ
 /Tz+MdQ0I8apSgaBDwruvvn+SK0dyJm2P5hKL0ecgUKUF6Lx7iROq4xTFiubsASPj6V5lPo4YWm3z
 PD3nLeTU7vFL0WKRH38cKI0xoUuom82Cqvv9UjTpb/TaTgzaJTZqtCw8SAHfieNmnU5pNWAnVg6RH
 lX0s2sRONxqCylo5126AXSQn2aIsaeQIlqgsof7dfpGVa/GEIWuts5xAyoyN+2kJHd3MQQR2tbrjS
 SV7KsvNg==;
Received: from guinness.priv.deltatee.com ([172.16.1.162])
 by ale.deltatee.com with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256 (Exim 4.98.2)
 (envelope-from <logang@deltatee.com>) id 1v8lQh-0000000Cd1w-2ud7;
 Tue, 14 Oct 2025 14:15:32 -0600
Message-ID: <31816c13-e7e4-48d2-af88-7e5fdfb85795@deltatee.com>
Date: Tue, 14 Oct 2025 14:15:31 -0600
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>,
 Alex Burmashev <alexander.burmashev@oracle.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
References: <20251014201421.5279-1-logang@deltatee.com>
Content-Language: en-CA
In-Reply-To: <20251014201421.5279-1-logang@deltatee.com>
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
 =?UTF-8?Q?Nagy_Elem=C3=A9r_K=C3=A1roly?= <nagy.elemer.karoly@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

U29ycnksIEkgZm9yZ290IHRvIGFkZCB0aGUgdjIgZmxhZyBpbiB0aGUgUEFUQ0ggc3ViamVjdC4g
SG9wZWZ1bGx5IGl0J3MKbm90IHRvbyBjb25mdXNpbmcuCgpMb2dhbgoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
