Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jCiyf-0004oU-1O
	for mharc-grub-devel@gnu.org; Fri, 13 Mar 2020 07:59:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54150)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jCiyb-0004iK-Sr
 for grub-devel@gnu.org; Fri, 13 Mar 2020 07:59:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jCiyb-00068B-1e
 for grub-devel@gnu.org; Fri, 13 Mar 2020 07:59:41 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:34788)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jCiya-00061I-N1
 for grub-devel@gnu.org; Fri, 13 Mar 2020 07:59:40 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46028 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S188167AbgCML7g (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 13 Mar 2020 12:59:36 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 13 Mar 2020 12:59:32 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Olaf Hering <olaf@aepfle.de>
Cc: grub-devel@gnu.org
Subject: Re: avoiding quotes in kernel cmdline
Message-ID: <20200313115932.4dgu3plhwdovmy7r@tomti.i.net-space.pl>
References: <20200313120250.7d0eb886.olaf@aepfle.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200313120250.7d0eb886.olaf@aepfle.de>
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
X-List-Received-Date: Fri, 13 Mar 2020 11:59:42 -0000

On Fri, Mar 13, 2020 at 12:02:50PM +0100, Olaf Hering wrote:
> With code like this, the resulting kernel cmdline has backslashes before either ' or ".
> I think var="\"str\"" or var="'str'" has to be used to place either " or ' into the variable.
> How can I avoid the backslash in the kernel cmdline?
>
> udev_rule="udev.rule=\"mac=${net_default_mac},name=uplink\""
> udev_rule="udev.rule='mac=${net_default_mac},name=uplink'"
> cmdline="${udev_rule} install=${install} start_shell linemode=1 console=ttyS0,115200"
> menuentry "boot" {
>  linux  (http,${ip})/path/to/linux ${cmdline}
>  initrd (http,${ip})/path/to/initrd
> }

Both var="\"str\"" and var="'str'" should work. Does not they? Do you
still get backslashes in ${cmdline}?

Daniel

