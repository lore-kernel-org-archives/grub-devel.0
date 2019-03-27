Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h98uM-0005UE-Gn
	for mharc-grub-devel@gnu.org; Wed, 27 Mar 2019 09:47:58 -0400
Received: from eggs.gnu.org ([209.51.188.92]:56346)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h98uK-0005Sq-PL
	for grub-devel@gnu.org; Wed, 27 Mar 2019 09:47:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h98uJ-0005mj-DF
	for grub-devel@gnu.org; Wed, 27 Mar 2019 09:47:56 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:60755)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1h98uH-0005kA-FF
	for grub-devel@gnu.org; Wed, 27 Mar 2019 09:47:55 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34178 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1000422AbfC0Nru (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 27 Mar 2019 14:47:50 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Wed, 27 Mar 2019 14:47:48 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: [PATCH] Pair -Qn with -Qunused-arguments.
Message-ID: <20190327134748.kymd6j5yupwql7fx@tomti.i.net-space.pl>
References: <CAEaD8JM0hX6=4+xDGnRt5PW0yA8=59LDnaGHSedOMhqi_aeosQ@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAEaD8JM0hX6=4+xDGnRt5PW0yA8=59LDnaGHSedOMhqi_aeosQ@mail.gmail.com>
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
X-List-Received-Date: Wed, 27 Mar 2019 13:47:57 -0000

On Tue, Mar 26, 2019 at 03:11:16PM +0100, Vladimir 'phcoder' Serbinenko wrote:
> >From fb3c8789bba1ef744acf950b0a36345d9d04e2e6 Mon Sep 17 00:00:00 2001
> From: Vladimir Serbinenko <phcoder@google.com>
> Date: Mon, 25 Mar 2019 17:43:18 +0100
> Subject: [PATCH] Pair -Qn with -Qunused-arguments.
>
> When assembling module wirh clang -Qn ends up on command line but later ignored
> To avoid it breaking the compile, add -Qunused-arguments.
>
> Signed-off-by: Vladimir Serbinenko <phcoder@google.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

