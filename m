Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PLE9k-0007GC-Mu
	for mharc-grub-devel@gnu.org; Wed, 24 Nov 2010 07:09:00 -0500
Received: from [140.186.70.92] (port=56257 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PLE9d-0007F0-1b
	for grub-devel@gnu.org; Wed, 24 Nov 2010 07:08:57 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1PLE9b-0008FF-Mv
	for grub-devel@gnu.org; Wed, 24 Nov 2010 07:08:52 -0500
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:46129)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1PLE9b-0008Eu-IH
	for grub-devel@gnu.org; Wed, 24 Nov 2010 07:08:51 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1PLE9Z-0005J2-R1
	for grub-devel@gnu.org; Wed, 24 Nov 2010 12:08:49 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1PLE9Z-0002sm-00; Wed, 24 Nov 2010 12:08:49 +0000
Date: Wed, 24 Nov 2010 12:08:49 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20101124120849.GA10958@riva.ucam.org>
References: <20101123162113.GG21862@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20101123162113.GG21862@riva.ucam.org>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: powerpc/emu build failure
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 24 Nov 2010 12:08:57 -0000

On Tue, Nov 23, 2010 at 04:21:14PM +0000, Colin Watson wrote:
> It seems to me that we should probably include the emu implementation of
> grub_arch_sync_caches in the kernel when building for the emu platform.
> Does this patch look sane?
> 
> 2010-11-23  Colin Watson  <cjwatson@ubuntu.com>
> 
> 	* grub-core/Makefile.core.def (kernel): Add kern/emu/cache.S for emu
> 	platforms.
> 	(grub-emu-lite): Remove kern/emu/cache.S.

I went ahead and committed this; Manoel Rebelo Abranches seemed keen on
IRC, and it certainly doesn't break anything on x86 since the object is
essentially empty there.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

