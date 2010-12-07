Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PPzVF-00054O-D4
	for mharc-grub-devel@gnu.org; Tue, 07 Dec 2010 10:30:53 -0500
Received: from [140.186.70.92] (port=52620 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PPzVD-00053J-KI
	for grub-devel@gnu.org; Tue, 07 Dec 2010 10:30:52 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1PPzVC-0003Xq-C2
	for grub-devel@gnu.org; Tue, 07 Dec 2010 10:30:51 -0500
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:46381)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1PPzVC-0003Xc-7e
	for grub-devel@gnu.org; Tue, 07 Dec 2010 10:30:50 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1PPzVA-0002ms-M1
	for grub-devel@gnu.org; Tue, 07 Dec 2010 15:30:48 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1PPzV9-0007qb-00; Tue, 07 Dec 2010 15:30:47 +0000
Date: Tue, 7 Dec 2010 15:30:47 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20101207153047.GM21862@riva.ucam.org>
References: <AANLkTincDFOfi1uhknchFrD_oOBncqLyGwk3BQqBN4r5@mail.gmail.com>
	<20101207144253.GK21862@riva.ucam.org>
	<AANLkTima12UJP6X3hjKOtQxYjAEXz5qHzGXNMTqds4OO@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <AANLkTima12UJP6X3hjKOtQxYjAEXz5qHzGXNMTqds4OO@mail.gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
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
X-List-Received-Date: Tue, 07 Dec 2010 15:30:52 -0000

On Tue, Dec 07, 2010 at 11:48:42PM +0900, yannubuntu@gmail.com wrote:
>    Does GRUB2 check the position of the 1st partition (number of sectors
>    before the 1st partition) in order to avoid writing on the 1st partition ?

Yes.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

