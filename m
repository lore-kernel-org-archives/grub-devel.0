Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mg5Ck-0008LF-LL
	for mharc-grub-devel@gnu.org; Tue, 25 Aug 2009 19:13:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mg5Cj-0008JT-0j
	for grub-devel@gnu.org; Tue, 25 Aug 2009 19:13:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mg5Ce-0008DQ-9Y
	for grub-devel@gnu.org; Tue, 25 Aug 2009 19:13:28 -0400
Received: from [199.232.76.173] (port=35634 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mg5Ce-0008DE-5Q
	for grub-devel@gnu.org; Tue, 25 Aug 2009 19:13:24 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:36612 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Mg5Cd-0003ki-S5
	for grub-devel@gnu.org; Tue, 25 Aug 2009 19:13:24 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Mg5CV-0000Ye-SC
	for grub-devel@gnu.org; Wed, 26 Aug 2009 01:13:16 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Mg5CV-0006P9-08
	for grub-devel@gnu.org; Wed, 26 Aug 2009 01:13:15 +0200
Date: Wed, 26 Aug 2009 01:13:14 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090825231314.GC24477@thorin>
References: <d7ead6de0908251552o3fb751fcw52ee00845ce688be@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d7ead6de0908251552o3fb751fcw52ee00845ce688be@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] NetBSD mmap support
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
X-List-Received-Date: Tue, 25 Aug 2009 23:13:29 -0000

On Wed, Aug 26, 2009 at 12:52:47AM +0200, Vladimir 'phcoder' Serbinenko wrote:
>  2009-08-25  Vladimir Serbinenko  <phcoder@gmail.com>
>  
> +	NetBSD memory map support.
> +
> +	* include/grub/i386/bsd.h (NETBSD_BTINFO_MEMMAP): New definition.
> +	(grub_netbsd_btinfo_mmap_header): New structure.
> +	(grub_netbsd_btinfo_mmap_entry): Likewise.
> +	* loader/i386/bsd.c (grub_netbsd_boot): Pass memory map.

Didn't NetBSD move to Multiboot?  I thought our NetBSD loader was only for
legacy versions.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


