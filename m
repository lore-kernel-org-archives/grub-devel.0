Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h8kBn-00031t-3z
	for mharc-grub-devel@gnu.org; Tue, 26 Mar 2019 07:24:19 -0400
Received: from eggs.gnu.org ([209.51.188.92]:47053)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h8kBg-00030R-MD
	for grub-devel@gnu.org; Tue, 26 Mar 2019 07:24:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h8kBO-0006wQ-Sk
	for grub-devel@gnu.org; Tue, 26 Mar 2019 07:24:12 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:58260)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1h8kBO-0006ua-Fb
	for grub-devel@gnu.org; Tue, 26 Mar 2019 07:23:54 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:60526 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1895490AbfCZLWF (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 26 Mar 2019 12:22:05 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Tue, 26 Mar 2019 12:22:01 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: [PATCH] configure.ac: Use nostdlib when checking for nostdinc
Message-ID: <20190326112201.fa3bmat65iwsyoee@tomti.i.net-space.pl>
References: <CAEaD8JMTiGFY5o4Oz1yOJXT0S7dZUwNnC6i_onhD+E6J1Mewag@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAEaD8JMTiGFY5o4Oz1yOJXT0S7dZUwNnC6i_onhD+E6J1Mewag@mail.gmail.com>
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
X-List-Received-Date: Tue, 26 Mar 2019 11:24:15 -0000

On Mon, Mar 25, 2019 at 04:24:14PM +0100, Vladimir 'phcoder' Serbinenko wrote:
> >From 3269baa84c370e22a1cbda9b8cdeed7906b42631 Mon Sep 17 00:00:00 2001
> From: Vladimir Serbinenko <phcoder@google.com>
> Date: Mon, 25 Mar 2019 16:09:04 +0100
> Subject: [PATCH] configure.ac: Use nostdlib when checking for nostdinc
>
> With clang nostdinc behaviour is influenced by nostdlib. Since we
> always add nostdlib, add it in test as well
>
> Signed-off-by: Vladimir Serbinenko <phcoder@google.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

