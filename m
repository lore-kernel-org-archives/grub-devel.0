Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JRzRo-000587-Fh
	for mharc-grub-devel@gnu.org; Wed, 20 Feb 2008 19:38:00 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JRzRn-00057k-9G
	for grub-devel@gnu.org; Wed, 20 Feb 2008 19:37:59 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JRzRl-00057J-NY
	for grub-devel@gnu.org; Wed, 20 Feb 2008 19:37:58 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JRzRl-00057G-KV
	for grub-devel@gnu.org; Wed, 20 Feb 2008 19:37:57 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1JRzRk-0002gM-U9
	for grub-devel@gnu.org; Wed, 20 Feb 2008 19:37:57 -0500
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 20 Feb 2008 19:37:55 -0500
Received: from static-72-92-88-10.phlapa.fios.verizon.net
	(static-72-92-88-10.phlapa.fios.verizon.net [72.92.88.10]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Wed, 20 Feb 2008
	19:37:55 -0500
Message-ID: <20080220193755.yyuvzz28g8c480so@webmail.spamcop.net>
Date: Wed, 20 Feb 2008 19:37:55 -0500
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
References: <fpigjk$s32$1@ger.gmane.org>
In-Reply-To: <fpigjk$s32$1@ger.gmane.org>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Anyone using the new aout support?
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
X-List-Received-Date: Thu, 21 Feb 2008 00:37:59 -0000

Quoting walt <wa1ter@myrealbox.com>:

> I just built grub2 from cvs to try all of Bean's wonderful work
> with BSD/UFS and aout.  I added no patches, and built on linux.
>
> Everything seems to work very well indeed, except that the 'aout'
> command is still not available to me at the grub2 shell prompt.
> It just doesn't appear on the list of available commands when I
> hit 'tab'.

But you should have "freebsd", "netbsd" and "openbsd".  Try one of them.

-- 
Regards,
Pavel Roskin


