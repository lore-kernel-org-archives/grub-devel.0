Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h8k5s-0001Wy-OA
	for mharc-grub-devel@gnu.org; Tue, 26 Mar 2019 07:18:12 -0400
Received: from eggs.gnu.org ([209.51.188.92]:45489)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h8k5q-0001TV-7I
	for grub-devel@gnu.org; Tue, 26 Mar 2019 07:18:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h8k5n-0003lT-0Z
	for grub-devel@gnu.org; Tue, 26 Mar 2019 07:18:07 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:58241)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1h8k5m-0003kc-Lf
	for grub-devel@gnu.org; Tue, 26 Mar 2019 07:18:06 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:60516 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1894439AbfCZLSC (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 26 Mar 2019 12:18:02 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Tue, 26 Mar 2019 12:17:58 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: [PATCH v2] POTFILES: Don't include gnulib in grub.pot
Message-ID: <20190326111758.5z57a7hzd4hmny5p@tomti.i.net-space.pl>
References: <CAEaD8JPM0qev-C0QuosBDAzE0yswOY3W6Ekd21g5ayskqfP0_w@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAEaD8JPM0qev-C0QuosBDAzE0yswOY3W6Ekd21g5ayskqfP0_w@mail.gmail.com>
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
X-List-Received-Date: Tue, 26 Mar 2019 11:18:11 -0000

On Mon, Mar 25, 2019 at 04:23:05PM +0100, Vladimir 'phcoder' Serbinenko wrote:
> >From 25923d90b80709b11969cd56baddd8e898d7b9b5 Mon Sep 17 00:00:00 2001
> From: Vladimir Serbinenko <phcoder@gmail.com>
> Date: Fri, 22 Mar 2019 16:06:18 +0100
> Subject: [PATCH] POTFILES: Don't include gnulib in grub.pot
>
> They're translated as a separate project, so we
> don't want to submit them again.
>
> Signed-off-by: Vladimir Serbinenko <phcoder@google.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

