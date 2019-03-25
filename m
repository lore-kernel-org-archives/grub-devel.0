Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h8OzO-0000cW-Pf
	for mharc-grub-devel@gnu.org; Mon, 25 Mar 2019 08:46:06 -0400
Received: from eggs.gnu.org ([209.51.188.92]:51489)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h8OzM-0000aR-Jn
	for grub-devel@gnu.org; Mon, 25 Mar 2019 08:46:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h8OzL-00067p-Mg
	for grub-devel@gnu.org; Mon, 25 Mar 2019 08:46:04 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:56158)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1h8OzL-00066j-9h
	for grub-devel@gnu.org; Mon, 25 Mar 2019 08:46:03 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:59276 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1900705AbfCYMp7 (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 25 Mar 2019 13:45:59 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Mon, 25 Mar 2019 13:45:57 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: [PATCH] grub-mkimagexx: Fix RISCV error message
Message-ID: <20190325124557.adiyv6t5u3pzi2rl@tomti.i.net-space.pl>
References: <CAEaD8JMu1BdP1FsE+PBeBr7Ps+0OH5yJ3e_Xoy0bSmXpSdDUyQ@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAEaD8JMu1BdP1FsE+PBeBr7Ps+0OH5yJ3e_Xoy0bSmXpSdDUyQ@mail.gmail.com>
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
X-List-Received-Date: Mon, 25 Mar 2019 12:46:05 -0000

On Fri, Mar 22, 2019 at 05:29:35PM +0100, Vladimir 'phcoder' Serbinenko wrote:
> From d46dda6f8890400a28ed7681b9b23c238abd1dca Mon Sep 17 00:00:00 2001
> From: Vladimir Serbinenko <phcoder@gmail.com>
> Date: Fri, 22 Mar 2019 17:11:14 +0100
> Subject: [PATCH 1/3] grub-mkimagexx: Fix RISCV error message
>
> Outputting a raw pointer doesn't match the format and is
> also useless. Output offset instead.

Except missing SOB, Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

