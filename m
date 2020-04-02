Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jK3ov-0000wM-1P
	for mharc-grub-devel@gnu.org; Thu, 02 Apr 2020 13:40:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48956)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jK3or-0000sy-QD
 for grub-devel@gnu.org; Thu, 02 Apr 2020 13:39:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jK3oq-0002DU-Ow
 for grub-devel@gnu.org; Thu, 02 Apr 2020 13:39:57 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:48114)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jK3oq-0002Cr-E6
 for grub-devel@gnu.org; Thu, 02 Apr 2020 13:39:56 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:44126 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1944770AbgDBRjw (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 2 Apr 2020 19:39:52 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 2 Apr 2020 19:39:49 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Thomas Frauendorfer <thomas.frauendorfer@gmail.com>, olaf@aepfle.de
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: does grub2 support proxy dhcp?
Message-ID: <20200402173949.wvl3wmznrsxk4db6@tomti.i.net-space.pl>
References: <20200330135435.4ef9490d.olaf@aepfle.de>
 <CAChj19PKz8uRcgtB3JgDAZZnUgD3g1wdui4ZRaAsCYuoPQBEgg@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAChj19PKz8uRcgtB3JgDAZZnUgD3g1wdui4ZRaAsCYuoPQBEgg@mail.gmail.com>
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
X-List-Received-Date: Thu, 02 Apr 2020 17:39:59 -0000

On Wed, Apr 01, 2020 at 11:08:07PM +0200, Thomas Frauendorfer wrote:
> Hi Olaf,
>
> Current Grub does not handle proxy DHCP correctly.
> There is a patch to add support for proxy DHCP in the mailing list
> archives, but it was never merged.
> I did some adjustments to make it apply to 2.04 for work which I could
> share if you are interested.

Yes, please share it...

> On Mon, Mar 30, 2020 at 1:55 PM Olaf Hering <olaf@aepfle.de> wrote:
> >
> > According to dnsmasq(8) one host can act as a plain DHCP server, while another one supplies TFTP. Apparently this is called "proxy-DHCP", and happens to work just fine with the ordinary 'pxelinux.0' bootfile from syslinux.
> >
> > With grub2 it fails because all the relevant variables for TFTP point to the IP address of the DHCP server.
> >
> > Is this just a regression in grub.git#master, or does/did this work for anyone?

I use such configuration an UEFI platform and it works without any
issue. However, pxelinux.0 above suggests that you are playing with
legacy BIOS PC platform. Are not you?

Daniel

