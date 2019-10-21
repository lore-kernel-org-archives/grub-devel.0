Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iMZGj-00072u-76
	for mharc-grub-devel@gnu.org; Mon, 21 Oct 2019 11:06:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54620)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1iMZGg-0006zx-2k
 for grub-devel@gnu.org; Mon, 21 Oct 2019 11:06:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1iMZGf-0000Fd-1Q
 for grub-devel@gnu.org; Mon, 21 Oct 2019 11:06:45 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:52654)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1iMZGe-0000DH-Me
 for grub-devel@gnu.org; Mon, 21 Oct 2019 11:06:44 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:59518 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1929235AbfJUOsT (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 21 Oct 2019 16:48:19 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 21 Oct 2019 16:48:15 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, Peter Jones <pjones@redhat.com>
Subject: Re: [PATCH] Update to minilzo-2.08
Message-ID: <20191021144815.pbp4r4lecm4nm66z@tomti.i.net-space.pl>
References: <20191018124513.17492-1-javierm@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20191018124513.17492-1-javierm@redhat.com>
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
X-List-Received-Date: Mon, 21 Oct 2019 15:06:47 -0000

On Fri, Oct 18, 2019 at 02:45:13PM +0200, Javier Martinez Canillas wrote:
> From: Peter Jones <pjones@redhat.com>
>
> This fixes CVE-2014-4607 - lzo: lzo1x_decompress_safe() integer overflow
>
> Resolves: http://savannah.gnu.org/bugs/?42635

OK but I would like to know how did you come up with that patch.
Please describe the process in docs/grub-dev.texi. Good example is
in commit 35b909062 (gnulib: Upgrade Gnulib and switch to bootstrap
tool). You can also look at commit 461f1d8af (zstd: Import upstream
zstd-1.3.6).

Daniel

