Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hlak4-0001bp-HM
	for mharc-grub-devel@gnu.org; Thu, 11 Jul 2019 11:12:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:47305)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <dkiper@net-space.pl>) id 1hlak1-0001YS-VL
 for grub-devel@gnu.org; Thu, 11 Jul 2019 11:12:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1hlak0-0001fS-SO
 for grub-devel@gnu.org; Thu, 11 Jul 2019 11:12:13 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:35352)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hlak0-0001YK-Eq
 for grub-devel@gnu.org; Thu, 11 Jul 2019 11:12:12 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54692 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1914713AbfGKPL7 (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 11 Jul 2019 17:11:59 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 11 Jul 2019 17:10:56 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: David Michael <fedora.dm0@gmail.com>
Cc: grub-devel@gnu.org, paravoid@debian.org
Subject: Re: [PATCH v7 2/2] Add a module for retrieving SMBIOS information
Message-ID: <20190711151056.ml7f5n3cydtoium6@tomti.i.net-space.pl>
References: <87ef34zm0i.fsf@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87ef34zm0i.fsf@gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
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
X-List-Received-Date: Thu, 11 Jul 2019 15:12:15 -0000

On Fri, Jul 05, 2019 at 08:47:09AM -0400, David Michael wrote:
> The following are two use cases from Rajat Jain <rajatjain@juniper.net>:
>
> 1) We have a board that boots Linux and this board itself can be plugged into one of different chassis types. We need to pass different parameters to the kernel based on the "CHASSIS_TYPE" information that is passed by the bios in the DMI / SMBIOS tables.
>
> 2) We may have a USB stick that can go into multiple boards, and the exact kernel to be loaded depends on the machine information (PRODUCT_NAME etc) passed via the DMI.
>
> Signed-off-by: David Michael <fedora.dm0@gmail.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

There are some nitpicks but I fix them before committing.

Daniel

