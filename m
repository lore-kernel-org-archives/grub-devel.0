Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LeplQ-0004u2-1x
	for mharc-grub-devel@gnu.org; Wed, 04 Mar 2009 06:59:52 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LeplN-0004ti-Un
	for grub-devel@gnu.org; Wed, 04 Mar 2009 06:59:49 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LeplL-0004tW-Jq
	for grub-devel@gnu.org; Wed, 04 Mar 2009 06:59:48 -0500
Received: from [199.232.76.173] (port=53279 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LeplL-0004tT-Ez
	for grub-devel@gnu.org; Wed, 04 Mar 2009 06:59:47 -0500
Received: from mta-out.inet.fi ([195.156.147.13]:38991 helo=jenni1.inet.fi)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <chaac@nic.fi>) id 1LeplK-0006M2-Rg
	for grub-devel@gnu.org; Wed, 04 Mar 2009 06:59:47 -0500
Received: from [192.168.1.102] (84.248.105.254) by jenni1.inet.fi (8.5.014)
	id 49ACEA30000F9F0F for grub-devel@gnu.org;
	Wed, 4 Mar 2009 13:59:45 +0200
Message-ID: <49AE6D2F.1030402@nic.fi>
Date: Wed, 04 Mar 2009 13:59:43 +0200
From: =?ISO-8859-1?Q?Vesa_J=E4=E4skel=E4inen?= <chaac@nic.fi>
User-Agent: Thunderbird 2.0.0.19 (Windows/20081209)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20090304.011221.191351907.davem@davemloft.net>
In-Reply-To: <20090304.011221.191351907.davem@davemloft.net>
X-Enigmail-Version: 0.95.7
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH]: Strip boot block built objects.
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 04 Mar 2009 11:59:50 -0000

David Miller wrote:
> In order for the boot block images for sparc to work properly,
> we have to strip them out before doing the objcopy.
> 
> This is harmless on i386-pc and some other future grub
> targets might need this too, so do it universally.

Please have a look at mail from me with subject "qemu + gdb
debugging..." on 22.2.2009 17:34.


