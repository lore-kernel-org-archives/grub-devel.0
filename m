Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OCTGe-0006oA-SP
	for mharc-grub-devel@gnu.org; Thu, 13 May 2010 03:55:40 -0400
Received: from [140.186.70.92] (port=36286 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OCTGZ-0006mt-NP
	for grub-devel@gnu.org; Thu, 13 May 2010 03:55:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OCTGY-0005yU-65
	for grub-devel@gnu.org; Thu, 13 May 2010 03:55:35 -0400
Received: from smarthost01.mail.zen.net.uk ([212.23.3.140]:50140)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OCTGY-0005yA-00
	for grub-devel@gnu.org; Thu, 13 May 2010 03:55:34 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost01.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1OCTGV-0006UK-Sj
	for grub-devel@gnu.org; Thu, 13 May 2010 07:55:32 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1OCTGT-0002U0-00; Thu, 13 May 2010 08:55:29 +0100
Date: Thu, 13 May 2010 08:55:29 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20100513075528.GD21862@riva.ucam.org>
References: <AANLkTilP6B7FC_-a5ag1JbwqlEaDUY7RJ74Jjs34H1GM@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <AANLkTilP6B7FC_-a5ag1JbwqlEaDUY7RJ74Jjs34H1GM@mail.gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost01-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: grub-mkrescue without --image-type=floppy?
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
X-List-Received-Date: Thu, 13 May 2010 07:55:39 -0000

On Wed, May 12, 2010 at 08:31:12PM +0200, C. P. Ghost wrote:
> How does one create a floppy image with grub-mkrescue?
> 
> Old documentation says that there's a --image-type=floppy
> option, but it isn't there on grub-1.98. Do I have to use the
> grub-mkrescue script from an older version (say, grub-1.96)
> to create floppy images, or is there a better way?

You don't need an option any more - the images produced by grub-mkrescue
in 1.98 are valid floppy images as well as CD-ROM images.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

