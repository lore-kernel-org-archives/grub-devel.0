Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jH9pp-0003Ez-Vy
	for mharc-grub-devel@gnu.org; Wed, 25 Mar 2020 13:28:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60265)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jH9pn-0003En-0w
 for grub-devel@gnu.org; Wed, 25 Mar 2020 13:28:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jH9pm-0007lU-2P
 for grub-devel@gnu.org; Wed, 25 Mar 2020 13:28:54 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:34335)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jH9pl-0007jK-MV
 for grub-devel@gnu.org; Wed, 25 Mar 2020 13:28:54 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:55214 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S709108AbgCYR2u (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 25 Mar 2020 18:28:50 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 25 Mar 2020 18:28:47 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Simon Hardy <simon.hardy@itdev.co.uk>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] Fix GRUB i386-pc build with Ubuntu gcc
Message-ID: <20200325172847.vezsk3n5kwcvovqh@tomti.i.net-space.pl>
References: <20200324132911.GA358144@itdev.co.uk>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200324132911.GA358144@itdev.co.uk>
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
X-List-Received-Date: Wed, 25 Mar 2020 17:28:56 -0000

On Tue, Mar 24, 2020 at 01:29:12PM +0000, Simon Hardy wrote:
> With recent versions of gcc on Ubuntu a very large lzma_decompress.img file is
> output. (e.g. 134479600 bytes instead of 2864.) This causes grub-mkimage to
> fail with: "error: Decompressor is too big."
>
> This seems to be caused by a section .note.gnu.property that is placed at an
> offset such that objcopy needs to pad the img file with zeros.
>
> This issue is present on:
> Ubuntu 19.10 with gcc (Ubuntu 8.3.0-26ubuntu1~19.10) 8.3.0
> Ubuntu 19.10 with gcc (Ubuntu 9.2.1-9ubuntu2) 9.2.1 20191008
>
> This issue is not present on:
> Ubuntu 19.10 with gcc (Ubuntu 7.5.0-3ubuntu1~19.10) 7.5.0
> RHEL 8.0 with gcc 8.3.1 20190507 (Red Hat 8.3.1-4)
>
> The issue can be fixed by removing the section using objcopy as shown in this
> patch:
>
> Signed-off-by: Simon Hardy <simon.hardy@itdev.co.uk>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

