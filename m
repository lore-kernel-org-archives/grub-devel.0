Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Tx43x-0003dG-Oz
	for mharc-grub-devel@gnu.org; Sun, 20 Jan 2013 18:12:29 -0500
Received: from eggs.gnu.org ([208.118.235.92]:40310)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Tx43v-0003d8-RT
	for grub-devel@gnu.org; Sun, 20 Jan 2013 18:12:28 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Tx43u-00048f-N6
	for grub-devel@gnu.org; Sun, 20 Jan 2013 18:12:27 -0500
Received: from v6.chiark.greenend.org.uk ([2001:ba8:1e3::]:42204
	helo=chiark.greenend.org.uk) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Tx43u-00048T-Hk
	for grub-devel@gnu.org; Sun, 20 Jan 2013 18:12:26 -0500
Received: from [172.20.153.9] (helo=riva.pelham.vpn.ucam.org)
	by chiark.greenend.org.uk (Debian Exim 4.72 #1) with esmtps
	(return-path cjwatson@ubuntu.com) id 1Tx43s-0007Yo-Oy
	for grub-devel@gnu.org; Sun, 20 Jan 2013 23:12:24 +0000
Received: from localhost ([127.0.0.1] helo=sarantium.pelham.vpn.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtp (Exim 4.72)
	(envelope-from <cjwatson@ubuntu.com>) id 1Tx43r-0000pw-Ip
	for grub-devel@gnu.org; Sun, 20 Jan 2013 23:12:23 +0000
Received: from riva.dynamic.greenend.org.uk (localhost [127.0.0.1])
	by sarantium.pelham.vpn.ucam.org (Postfix) with ESMTPS id 7B12F3E41DA
	for <grub-devel@gnu.org>; Sun, 20 Jan 2013 23:12:21 +0000 (GMT)
Date: Sun, 20 Jan 2013 23:12:20 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: Re: [PATCH] Incorrect initrd minimum address calculation
Message-ID: <20130120231220.GA22706@riva.dynamic.greenend.org.uk>
References: <20121013084143.GM29365@riva.dynamic.greenend.org.uk>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20121013084143.GM29365@riva.dynamic.greenend.org.uk>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2001:ba8:1e3::
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 20 Jan 2013 23:12:28 -0000

On Sat, Oct 13, 2012 at 09:41:43AM +0100, Colin Watson wrote:
> 	* grub-core/loader/i386/linux.c (grub_cmd_initrd): Don't add the
> 	initrd size to addr_min, since the initrd will be allocated
> 	after this address.

Committed following discussion on IRC.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

