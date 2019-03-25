Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h8PQj-0001h1-BJ
	for mharc-grub-devel@gnu.org; Mon, 25 Mar 2019 09:14:21 -0400
Received: from eggs.gnu.org ([209.51.188.92]:55839)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h8PQg-0001fV-Qj
	for grub-devel@gnu.org; Mon, 25 Mar 2019 09:14:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h8PQe-0001fi-JS
	for grub-devel@gnu.org; Mon, 25 Mar 2019 09:14:17 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:56209)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1h8PQe-0001Xf-13
	for grub-devel@gnu.org; Mon, 25 Mar 2019 09:14:16 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:59314 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1900756AbfCYNOO (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 25 Mar 2019 14:14:14 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Mon, 25 Mar 2019 14:14:11 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] efi/tpm.h: Fix hash_log_extend_event definition
Message-ID: <20190325131411.a667mqznhv4wllby@tomti.i.net-space.pl>
References: <CAEaD8JODS-ZTLdEhrPMDSjNz+eNSzk0p87NpMUPtBO1L4xKYig@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAEaD8JODS-ZTLdEhrPMDSjNz+eNSzk0p87NpMUPtBO1L4xKYig@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 25 Mar 2019 13:14:19 -0000

On Fri, Mar 22, 2019 at 05:33:10PM +0100, Vladimir 'phcoder' Serbinenko wrote:
> From 444dd09eb75b7c0f1625925a107e0f0bb17ecba4 Mon Sep 17 00:00:00 2001
> From: Vladimir Serbinenko <phcoder@gmail.com>
> Date: Fri, 22 Mar 2019 17:12:57 +0100
> Subject: [PATCH 2/3] efi/tpm.h: Fix hash_log_extend_event definition.
>
> I didn't check the spec but pointer to address doesn't make much sense
> and doesn't match the code.

Except lack of SOB LGTM. Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

