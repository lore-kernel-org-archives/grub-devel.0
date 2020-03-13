Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jCkys-0007Z1-Ul
	for mharc-grub-devel@gnu.org; Fri, 13 Mar 2020 10:08:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53908)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jCkyq-0007Ua-7v
 for grub-devel@gnu.org; Fri, 13 Mar 2020 10:08:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jCkyp-0003yr-7G
 for grub-devel@gnu.org; Fri, 13 Mar 2020 10:08:04 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:35044)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jCkyo-0003nI-Sd
 for grub-devel@gnu.org; Fri, 13 Mar 2020 10:08:03 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46254 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S168261AbgCMOH7 (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 13 Mar 2020 15:07:59 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 13 Mar 2020 15:07:57 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Olaf Hering <olaf@aepfle.de>
Cc: grub-devel@gnu.org
Subject: Re: avoiding quotes in kernel cmdline
Message-ID: <20200313140757.jsdm4c66ag6pozir@tomti.i.net-space.pl>
References: <20200313120250.7d0eb886.olaf@aepfle.de>
 <20200313115932.4dgu3plhwdovmy7r@tomti.i.net-space.pl>
 <20200313133212.0671603c.olaf@aepfle.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200313133212.0671603c.olaf@aepfle.de>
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
X-List-Received-Date: Fri, 13 Mar 2020 14:08:05 -0000

On Fri, Mar 13, 2020 at 01:32:12PM +0100, Olaf Hering wrote:
> Am Fri, 13 Mar 2020 12:59:32 +0100
> schrieb Daniel Kiper <dkiper@net-space.pl>:
>
> > Both var="\"str\"" and var="'str'" should work. Does not they? Do you
> > still get backslashes in ${cmdline}?
>
> Yes. I think the issue might be the "final expansion" in the menuentry and/or linux command?
>
> # grub.cfg
> insmod part_msdos
> insmod ext2
> serial --unit=0 --speed=115200
> terminal_input serial
> terminal_output serial
>
> var="\"str\""
> cmdline="${var} console=ttyS0,115200 quiet"
> menuentry 'ROOT' {
>  search --no-floppy --label --set=root ROOT
> linux ($root)/boot/vmlinuz ${cmdline}
> initrd ($root)/boot/initrd
> }
>
> BOOT_IMAGE=(hd0,msdos2)/boot/vmlinuz \"str\" console=ttyS0,115200 quiet

Hmmm... Strange... When I was testing similar thing some time ago it
worked without any issue. However, IIRC, I was just testing how it works
with the echo command. Anyway, could you check what is going on and
prepare a patch if needed?

Daniel

