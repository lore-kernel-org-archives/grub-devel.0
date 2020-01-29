Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iwmUh-0003LM-5y
	for mharc-grub-devel@gnu.org; Wed, 29 Jan 2020 07:30:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33406)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1iwmUe-0003Im-O3
 for grub-devel@gnu.org; Wed, 29 Jan 2020 07:30:53 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1iwmUd-0007Zm-LJ
 for grub-devel@gnu.org; Wed, 29 Jan 2020 07:30:52 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:41422)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1iwmUd-0007Yi-Aj
 for grub-devel@gnu.org; Wed, 29 Jan 2020 07:30:51 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57660 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1939934AbgA2Mau (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 29 Jan 2020 13:30:50 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 29 Jan 2020 13:30:46 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, Peter Jones <pjones@redhat.com>
Subject: Re: [PATCH v2] Update to minilzo-2.08
Message-ID: <20200129123046.bz2pxb2einfps4ni@tomti.i.net-space.pl>
References: <20200120140749.3797541-1-javierm@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200120140749.3797541-1-javierm@redhat.com>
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
X-List-Received-Date: Wed, 29 Jan 2020 12:30:54 -0000

On Mon, Jan 20, 2020 at 03:07:49PM +0100, Javier Martinez Canillas wrote:
> From: Peter Jones <pjones@redhat.com>
>
> This patch updates the miniLZO library to a newer version, which among other
> things fixes "CVE-2014-4607 - lzo: lzo1x_decompress_safe() integer overflow"
> that is present in the current used in GRUB.
>
> It also updates the "GRUB Developers Manual", to mention that the library is
> used and describes the process to update it to a newer release when needed.
>
> Resolves: http://savannah.gnu.org/bugs/?42635
>
> Signed-off-by: Peter Jones <pjones@redhat.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

