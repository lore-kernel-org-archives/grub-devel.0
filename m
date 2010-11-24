Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PLCQx-0003Pz-3c
	for mharc-grub-devel@gnu.org; Wed, 24 Nov 2010 05:18:39 -0500
Received: from [140.186.70.92] (port=52425 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PLCQm-000144-S5
	for grub-devel@gnu.org; Wed, 24 Nov 2010 05:18:37 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1PLCMv-0000Wd-Il
	for grub-devel@gnu.org; Wed, 24 Nov 2010 05:15:29 -0500
Received: from smarthost01.mail.zen.net.uk ([212.23.3.140]:56897)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1PLCMv-0000VU-CI
	for grub-devel@gnu.org; Wed, 24 Nov 2010 05:14:29 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost01.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1PLCMp-0007Wb-UE
	for grub-devel@gnu.org; Wed, 24 Nov 2010 10:14:24 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1PLCMg-0002GM-00; Wed, 24 Nov 2010 10:14:14 +0000
Date: Wed, 24 Nov 2010 10:14:14 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20101124101413.GH21862@riva.ucam.org>
References: <AANLkTi=dO6dkWZKPKiMw5vkWm1CHB5rEa8LdLncX43Kt@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <AANLkTi=dO6dkWZKPKiMw5vkWm1CHB5rEa8LdLncX43Kt@mail.gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost01-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: grubenv file format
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
X-List-Received-Date: Wed, 24 Nov 2010 10:18:37 -0000

On Wed, Nov 24, 2010 at 10:44:31AM +0530, Gnanasekar Loganathan wrote:
>    What is the grubenv format?

Currently, it is a 1024-byte file beginning with "# GRUB Environment
Block\n".  Entries are written as "NAME=VALUE\n".  The file is
fixed-size, and free space up to the end of the file is filled with '#'
characters.

However, the format is not documented, and so if you write any code
outside GRUB to edit these files it is subject to breaking with future
versions of GRUB.  Use the grub-editenv utility instead.

>    I'm try to saving an environment variable in file, i'm getting "invalid
>    environment variable" or "environment block too small".
> 
>    grubenv file contains:
> 
>    # GRUB Environment block
>    ############################# --> continues.....

If that's exactly as written, then the signature is incorrect ("block"
instead of "Block").

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

