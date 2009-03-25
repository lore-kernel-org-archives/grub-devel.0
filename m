Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LmKIn-0000WS-EL
	for mharc-grub-devel@gnu.org; Wed, 25 Mar 2009 00:01:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LmKIm-0000WM-E5
	for grub-devel@gnu.org; Wed, 25 Mar 2009 00:01:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LmKIi-0000UN-Us
	for grub-devel@gnu.org; Wed, 25 Mar 2009 00:01:16 -0400
Received: from [199.232.76.173] (port=36937 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LmKIi-0000UH-Qr
	for grub-devel@gnu.org; Wed, 25 Mar 2009 00:01:12 -0400
Received: from c60.cesmail.net ([216.154.195.49]:48454)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1LmKIi-0004RJ-DY
	for grub-devel@gnu.org; Wed, 25 Mar 2009 00:01:12 -0400
Received: from unknown (HELO epsilon2) ([192.168.1.60])
	by c60.cesmail.net with ESMTP; 25 Mar 2009 00:01:09 -0400
Received: from c-69-141-194-35.hsd1.pa.comcast.net
	(c-69-141-194-35.hsd1.pa.comcast.net [69.141.194.35]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Wed, 25 Mar 2009
	00:01:09 -0400
Message-ID: <20090325000109.in304oxsrcc4oks0-cebfxv@webmail.spamcop.net>
Date: Wed, 25 Mar 2009 00:01:09 -0400
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
References: <1237932765.14567.19.camel@jcollier-work-laptop>
In-Reply-To: <1237932765.14567.19.camel@jcollier-work-laptop>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Overlaying default grub.cfg makes qemu "fat:" partition
	inaccessible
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
X-List-Received-Date: Wed, 25 Mar 2009 04:01:16 -0000

Quoting James Collier <james.collier412@gmail.com>:

> In the case of option 1, grub2 boots straight to the menu as expected.
> Typeing 'c' to get to the prompt then 'ls' at the prompt reveals only
> the (memdisk) device.
> It was expected that at least (hd0,1) for the -hda fat: partition would
> be available

Even without the -hda option, you should get (fd0).  I can reproduce  
the problem with the current GRUB.

My impression is that loading grub.cfg stops the initial automatic  
loading of the modules for the existing hardware.  You still can load  
such modules manually:

insmod biosdisk
insmod pc

After that, ls will show (fd0) and other devices.

It looks like a bug to me.

-- 
Regards,
Pavel Roskin


