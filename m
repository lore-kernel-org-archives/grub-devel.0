Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jKOfk-00035r-CQ
	for mharc-grub-devel@gnu.org; Fri, 03 Apr 2020 11:55:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59305)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jKOff-00035W-Ie
 for grub-devel@gnu.org; Fri, 03 Apr 2020 11:55:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jKOfe-0002Kv-Bw
 for grub-devel@gnu.org; Fri, 03 Apr 2020 11:55:51 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:49768)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jKOfe-0002HE-0m
 for grub-devel@gnu.org; Fri, 03 Apr 2020 11:55:50 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:45876 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1944910AbgDCPzp (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 3 Apr 2020 17:55:45 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 3 Apr 2020 17:55:41 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Olaf Hering <olaf@aepfle.de>
Cc: Thomas Frauendorfer <thomas.frauendorfer@gmail.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: does grub2 support proxy dhcp?
Message-ID: <20200403155541.3xxkfuqiroxdmhjg@tomti.i.net-space.pl>
References: <20200330135435.4ef9490d.olaf@aepfle.de>
 <CAChj19PKz8uRcgtB3JgDAZZnUgD3g1wdui4ZRaAsCYuoPQBEgg@mail.gmail.com>
 <20200402173949.wvl3wmznrsxk4db6@tomti.i.net-space.pl>
 <20200402204028.3374598f.olaf@aepfle.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200402204028.3374598f.olaf@aepfle.de>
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
X-List-Received-Date: Fri, 03 Apr 2020 15:55:55 -0000

On Thu, Apr 02, 2020 at 08:40:28PM +0200, Olaf Hering wrote:
> Am Thu, 2 Apr 2020 19:39:49 +0200
> schrieb Daniel Kiper <dkiper@net-space.pl>:
>
> > I use such configuration an UEFI platform and it works without any
> > issue. However, pxelinux.0 above suggests that you are playing with
> > legacy BIOS PC platform.
>
> This may depend on the firmware.
> With two BIOS systems grub does not load from the proxy DHCP.
> In Hyper-V Gen2 UEFI VMs not even the bootfile is loaded from proxy DHCP.
> I think my Dell laptop with UEFI does also not like proxy DHCP,
> here the real DHCP server has to provide the TFTP server address?!
>
> In the end I had to change my setup and removed the proxy DHCP from the network.

Could you send me your config file with proxy DHCP?

Daniel

