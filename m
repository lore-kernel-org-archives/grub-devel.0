Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NuQ9p-0002NX-4q
	for mharc-grub-devel@gnu.org; Wed, 24 Mar 2010 08:58:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NuQ9m-0002M1-H0
	for grub-devel@gnu.org; Wed, 24 Mar 2010 08:57:58 -0400
Received: from [140.186.70.92] (port=49158 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NuQ9l-0002L3-74
	for grub-devel@gnu.org; Wed, 24 Mar 2010 08:57:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1NuQ9j-000063-LT
	for grub-devel@gnu.org; Wed, 24 Mar 2010 08:57:57 -0400
Received: from smarthost01.mail.zen.net.uk ([212.23.3.140]:41279)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1NuQ9j-00005m-H4
	for grub-devel@gnu.org; Wed, 24 Mar 2010 08:57:55 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost01.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1NuQ9h-0003sV-9M
	for grub-devel@gnu.org; Wed, 24 Mar 2010 12:57:53 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1NuQ9g-0008SU-00; Wed, 24 Mar 2010 12:57:52 +0000
Date: Wed, 24 Mar 2010 12:57:51 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100324125751.GN20777@riva.ucam.org>
References: <20100323164535.GC27981@physik.fu-berlin.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20100323164535.GC27981@physik.fu-berlin.de>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost01-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Grammar fix for loadable module support
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 24 Mar 2010 12:57:59 -0000

On Tue, Mar 23, 2010 at 05:45:35PM +0100, Adrian Glaubitz wrote:
> my machine just stopped at boot because of a GRUB error with the error
> message:
> 
> "error: the symbol 'grub_env_find' not found."

(This probably means that you didn't run grub-install properly, so the
core image has got out of sync with your filesystem.)

> The grammar of that error message is a bit weird so I changed the
> sentence into a more common grammar for error messages:
> 
> "error: symbol not found: 'grub_env_find'."
> 
> Please find the attached mini patch ;).

Makes sense to this native speaker, thanks!  I've committed your patch.
Please include a ChangeLog entry next time.

Regards,

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


