Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Tx48C-0004IR-8s
	for mharc-grub-devel@gnu.org; Sun, 20 Jan 2013 18:16:52 -0500
Received: from eggs.gnu.org ([208.118.235.92]:41037)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Tx489-0004IK-Qw
	for grub-devel@gnu.org; Sun, 20 Jan 2013 18:16:51 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Tx488-0005Ip-Q8
	for grub-devel@gnu.org; Sun, 20 Jan 2013 18:16:49 -0500
Received: from v6.chiark.greenend.org.uk ([2001:ba8:1e3::]:42432
	helo=chiark.greenend.org.uk) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Tx488-0005Ii-K8
	for grub-devel@gnu.org; Sun, 20 Jan 2013 18:16:48 -0500
Received: from [172.20.153.9] (helo=riva.pelham.vpn.ucam.org)
	by chiark.greenend.org.uk (Debian Exim 4.72 #1) with esmtps
	(return-path cjwatson@ubuntu.com) id 1Tx488-0007zS-5l
	for grub-devel@gnu.org; Sun, 20 Jan 2013 23:16:48 +0000
Received: from localhost ([127.0.0.1] helo=sarantium.pelham.vpn.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtp (Exim 4.72)
	(envelope-from <cjwatson@ubuntu.com>) id 1Tx487-0000qj-F9
	for grub-devel@gnu.org; Sun, 20 Jan 2013 23:16:47 +0000
Received: from riva.dynamic.greenend.org.uk (localhost [127.0.0.1])
	by sarantium.pelham.vpn.ucam.org (Postfix) with ESMTPS id 5FDFD3E41DA
	for <grub-devel@gnu.org>; Sun, 20 Jan 2013 23:16:45 +0000 (GMT)
Date: Sun, 20 Jan 2013 23:16:44 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] grub-mkimage: postpone free(arguments.output)
Message-ID: <20130120231644.GB22706@riva.dynamic.greenend.org.uk>
References: <50853BBE.2010703@arm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <50853BBE.2010703@arm.com>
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
X-List-Received-Date: Sun, 20 Jan 2013 23:16:51 -0000

On Mon, Oct 22, 2012 at 01:27:42PM +0100, Leif Lindholm wrote:
> The output filename is currently free()d before the call to generate_image(),
> which takes this as a parameter.
> 
> This patch delays the free until after generate_image returns.

Looks correct.  Committed with an added ChangeLog entry; thanks.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

