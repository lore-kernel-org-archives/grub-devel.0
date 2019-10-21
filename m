Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iMZYF-00056x-K2
	for mharc-grub-devel@gnu.org; Mon, 21 Oct 2019 11:24:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:57522)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1iMZYA-00054B-0J
 for grub-devel@gnu.org; Mon, 21 Oct 2019 11:24:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1iMZY8-00067I-Ug
 for grub-devel@gnu.org; Mon, 21 Oct 2019 11:24:49 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:52698)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1iMZY8-000676-Ju
 for grub-devel@gnu.org; Mon, 21 Oct 2019 11:24:48 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:59544 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1928904AbfJUPJR (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 21 Oct 2019 17:09:17 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 21 Oct 2019 17:09:15 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Eli Schwartz <eschwartz@archlinux.org>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] grub-mkconfig: use portable 'command -v' to detect
 installed programs
Message-ID: <20191021150915.f4zqxv6uqrjfj3hs@tomti.i.net-space.pl>
References: <20191017030306.369509-1-eschwartz@archlinux.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20191017030306.369509-1-eschwartz@archlinux.org>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 21 Oct 2019 15:24:51 -0000

On Wed, Oct 16, 2019 at 11:03:06PM -0400, Eli Schwartz wrote:
> The 'which' utility is not guaranteed to be installed either, and if it
> is, its behavior is not portable either.
>
> Conversely, the 'command -v' shell builtin is required to exist in all
> POSIX 2008 compliant shells, and is thus guaranteed to work everywhere.
>
> Examples of open-source shells likely to be installed as /bin/sh on
> linux, which implement the 11-year-old standard:
> bash, dash, busybox ash, ksh, mksh, zsh
>
> A side benefit of using the POSIX portable option is that it requires
> neither an external disk executable, nor (because unlike 'which', the
> exit code is reliable) a subshell fork. This therefore represents a mild
> speedup.

Missing SOB. I can add it in your behalf if this not a problem for you.
Otherwise Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

