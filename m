Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OYU2h-0007VI-Nc
	for mharc-grub-devel@gnu.org; Mon, 12 Jul 2010 21:12:15 -0400
Received: from [140.186.70.92] (port=38683 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OYU2e-0007Sw-VN
	for grub-devel@gnu.org; Mon, 12 Jul 2010 21:12:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OYU2d-0005h4-L8
	for grub-devel@gnu.org; Mon, 12 Jul 2010 21:12:12 -0400
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:59196)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OYU2d-0005gx-Gq
	for grub-devel@gnu.org; Mon, 12 Jul 2010 21:12:11 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1OYU2a-0005ai-IZ; Tue, 13 Jul 2010 01:12:09 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) id 1OYU2V-0000HI-00; Tue, 13 Jul 2010 02:12:03 +0100
Date: Tue, 13 Jul 2010 02:12:03 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20100713011203.GA1008@riva.ucam.org>
References: <20100202200622.28744.65677.reportbug@tux64.internal.ucko.debian.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20100202200622.28744.65677.reportbug@tux64.internal.ucko.debian.net>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: "Aaron M. Ucko" <ucko@debian.org>, 568160-forwarded@bugs.debian.org
Subject: Re: grub-common: wrongly sorts 2.6.32-trunk ahead of 2.6.32-1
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
X-List-Received-Date: Tue, 13 Jul 2010 01:12:14 -0000

On Tue, Feb 02, 2010 at 03:06:22PM -0500, Aaron M. Ucko wrote:
> In the rush to make official 2.6.32 kernel packages available in
> Debian, the maintainers initially used image names of the form
> vmlinuz-2.6.32-trunk-FLAVOR to indicate that they hadn't yet reached a
> final -1 ABI.  They now have, but grub's version comparison function
> incorrectly treats the older -trunk packages as newer.  (I'm not sure
> why the maintainers chose -trunk rather than -0 or ~trunk, but what's
> done is done.)
> 
> The good news is that the relevant shell function (version_test_gt
> from grub-mkconfig_lib) already has a provision for sorting some
> suffixes early, so I propose simply adjusting it to do the same for
> -trunk:
> 
> --- /usr/lib/grub/grub-mkconfig_lib	2010-01-28 11:05:49.000000000 -0500
> +++ /home/amu/tmp/grub-mkconfig_lib	2010-02-02 14:38:27.000000000 -0500
> @@ -163,8 +163,9 @@
>  
>  version_test_gt ()
>  {
> -  local a=`echo $1 | sed -e "s/[^-]*-//;s/[._-]\(pre\|rc\|test\|git\|old\)/~\1/g"`
> -  local b=`echo $2 | sed -e "s/[^-]*-//;s/[._-]\(pre\|rc\|test\|git\|old\)/~\1/g"`
> +  local sedexp="s/[^-]*-//;s/[._-]\(pre\|rc\|test\|git\|old\|trunk\)/~\1/g"
> +  local a=`echo $1 | sed -e "$sedexp"`
> +  local b=`echo $2 | sed -e "$sedexp"`
>    local cmp=gt
>    if [ "x$b" = "x" ] ; then
>      return 0
> 
> Could you please do so?

This patch looks reasonable to me (although sorry that I'm late in
paying attention to it).  grub-devel, any objections?

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

