Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PPykv-0001l8-IC
	for mharc-grub-devel@gnu.org; Tue, 07 Dec 2010 09:43:01 -0500
Received: from [140.186.70.92] (port=43677 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PPykt-0001kg-1M
	for grub-devel@gnu.org; Tue, 07 Dec 2010 09:42:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1PPykr-0005dM-D8
	for grub-devel@gnu.org; Tue, 07 Dec 2010 09:42:58 -0500
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:32906)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1PPykr-0005ch-8n
	for grub-devel@gnu.org; Tue, 07 Dec 2010 09:42:57 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1PPyko-0003jq-Pu
	for grub-devel@gnu.org; Tue, 07 Dec 2010 14:42:54 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1PPykn-0007UV-00; Tue, 07 Dec 2010 14:42:53 +0000
Date: Tue, 7 Dec 2010 14:42:53 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20101207144253.GK21862@riva.ucam.org>
References: <AANLkTincDFOfi1uhknchFrD_oOBncqLyGwk3BQqBN4r5@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <AANLkTincDFOfi1uhknchFrD_oOBncqLyGwk3BQqBN4r5@mail.gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Linux Uninstaller + GRUB on 1st track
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
X-List-Received-Date: Tue, 07 Dec 2010 14:43:00 -0000

On Tue, Dec 07, 2010 at 11:20:13PM +0900, yannubuntu@gmail.com wrote:
>    - I observed that GRUB2 writes on the 50 first sectors of my disk, can it
>    write between the 50th and 63th sectors ?

That depends entirely on the size of the core image, which in turn
depends on how many modules you (need to) build into it.  It's certainly
possible for the core image size to exceed the 50-sector mark.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

