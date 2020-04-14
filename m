Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jOQed-0004Bh-V5
	for mharc-grub-devel@gnu.org; Tue, 14 Apr 2020 14:51:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35476)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jOQeZ-0004BX-E5
 for grub-devel@gnu.org; Tue, 14 Apr 2020 14:51:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jOQeY-0001eH-C2
 for grub-devel@gnu.org; Tue, 14 Apr 2020 14:51:23 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:39640)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jOQeY-0001ci-19
 for grub-devel@gnu.org; Tue, 14 Apr 2020 14:51:22 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:55606 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S81290AbgDNSvR (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 14 Apr 2020 20:51:17 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 14 Apr 2020 20:51:12 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Daniel Axtens <dja@axtens.net>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] mkimage: powerpc: fix CHRP note descsz
Message-ID: <20200414185112.xx4qasbr7bxy6ybr@tomti.i.net-space.pl>
References: <20200407061726.18460-1-dja@axtens.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200407061726.18460-1-dja@axtens.net>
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
X-List-Received-Date: Tue, 14 Apr 2020 18:51:24 -0000

On Tue, Apr 07, 2020 at 04:17:26PM +1000, Daniel Axtens wrote:
> Currently, an image generated with 'grub-mkimage -n' causes an error when
> read with 'readelf -a':
>
> Displaying notes found at file offset 0x000106f0 with length 0x0000002c:
>   Owner                Data size        Description
> readelf: Warning: note with invalid namesz and/or descsz found at offset 0x0
> readelf: Warning:  type: 0x1275, namesize: 0x00000008, descsize: 0x0000002c, alignment: 4
>
> This is because the descsz of the CHRP note is set to
>  sizeof (struct grub_ieee1275_note)
> which is the size of the entire note, including name and elf header. The
> desczs should contain only the contents, not the name and header sizes.
>
> Set the descsz instead to 'sizeof (struct grub_ieee1275_note_desc)'
>
> Resultant readelf output:
>
> Displaying notes found at file offset 0x00010710 with length 0x0000002c:
>   Owner                Data size        Description
>   PowerPC              0x00000018       Unknown note type: (0x00001275)
>    description data: ff ff ff ff 00 c0 00 00 ff ff ff ff ff ff ff ff ff ff ff ff 00 00 40 00
>
> So far as I can tell this issue has existed for as long as the note
> generation code has existed, but I guess nothing really checks descsz.
>
> Signed-off-by: Daniel Axtens <dja@axtens.net>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

