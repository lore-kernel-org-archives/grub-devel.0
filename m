Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NSu3f-0005DK-3z
	for mharc-grub-devel@gnu.org; Thu, 07 Jan 2010 10:13:55 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NSu3d-0005Au-F6
	for grub-devel@gnu.org; Thu, 07 Jan 2010 10:13:53 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NSu3Y-00055a-P5
	for grub-devel@gnu.org; Thu, 07 Jan 2010 10:13:53 -0500
Received: from [199.232.76.173] (port=59026 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NSu3Y-00055P-HI
	for grub-devel@gnu.org; Thu, 07 Jan 2010 10:13:48 -0500
Received: from mta2.srv.hcvlny.cv.net ([167.206.4.197]:57117)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjns1989@gmail.com>) id 1NSu3X-00027i-Is
	for grub-devel@gnu.org; Thu, 07 Jan 2010 10:13:47 -0500
Received: from turki.gavron.org
	(ool-45704694.dyn.optonline.net [69.112.70.148]) by
	mta2.srv.hcvlny.cv.net
	(Sun Java System Messaging Server 6.2-8.04 (built Feb 28 2007))
	with ESMTP id <0KVV001YRUAXEQD0@mta2.srv.hcvlny.cv.net> for
	grub-devel@gnu.org; Thu, 07 Jan 2010 10:13:46 -0500 (EST)
Received: from gavron by turki.gavron.org with local (Exim 4.69)
	(envelope-from <cjns1989@gmail.com>)
	id 1NSu3V-0007zr-Kf	for grub-devel@gnu.org;
	Thu, 07 Jan 2010 10:13:45 -0500
Date: Thu, 07 Jan 2010 10:13:45 -0500
From: Chris Jones <cjns1989@gmail.com>
In-reply-to: <20100107195957.793f75e7@shiva.selfip.org>
To: grub-devel@gnu.org
Mail-followup-to: grub-devel@gnu.org
Message-id: <20100107151345.GE3010@turki.gavron.org>
MIME-version: 1.0
Content-type: text/plain; charset=us-ascii
Content-transfer-encoding: 7BIT
Content-disposition: inline
References: <20100107195957.793f75e7@shiva.selfip.org>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: GRUB 1.98 available in debian lenny, How to get fancy terminal	?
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
X-List-Received-Date: Thu, 07 Jan 2010 15:13:53 -0000

On Thu, Jan 07, 2010 at 09:29:57AM EST, J. Bakshi wrote:

> Hello everyone,
> 
> I am happy to see the availability of grub 1.98 in debian lenny after
> the up-gradation I did yesterday night. The /boot/grub folder now
> contains  unicode.pf2, unicode.ppf as well as GRUBtheme folder
> containing winter etc. theme. Is there any doc to configure the
> themes, vga terminal etc, so that I can do some experiment with all
> these cool features ?

debian lenny?

| $ apt-get update
| ...
| $ apt-show-versions grub-pc
| grub-pc/lenny uptodate 1.96+20080724-16
| $ apt-show-versions grub2
| grub2/lenny uptodate 1.96+20080724-16
| $ apt-show-versions grub-common
| grub-common/lenny uptodate 1.96+20080724-16
| $ apt-get install grub2
| Reading package lists... Done
| Building dependency tree
| Reading state information... Done
| grub2 is already the newest version.
| 0 upgraded, 0 newly installed, 0 to remove and 12 not upgraded.

or are you talking about testing or unstable?

CJ


