Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JTpRk-0004Vz-Bl
	for mharc-grub-devel@gnu.org; Mon, 25 Feb 2008 21:21:32 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JTpRi-0004U3-NT
	for grub-devel@gnu.org; Mon, 25 Feb 2008 21:21:30 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JTpRh-0004Sh-CK
	for grub-devel@gnu.org; Mon, 25 Feb 2008 21:21:30 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JTpRh-0004SU-7q
	for grub-devel@gnu.org; Mon, 25 Feb 2008 21:21:29 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1JTpRh-0005L7-0b
	for grub-devel@gnu.org; Mon, 25 Feb 2008 21:21:29 -0500
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 25 Feb 2008 21:21:27 -0500
Received: from pool-96-227-20-21.phlapa.east.verizon.net
	(pool-96-227-20-21.phlapa.east.verizon.net [96.227.20.21]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Mon, 25 Feb 2008
	21:21:27 -0500
Message-ID: <20080225212127.ayy6mxrq80soscks@webmail.spamcop.net>
Date: Mon, 25 Feb 2008 21:21:27 -0500
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>, shirish
	<shirishag75@gmail.com>
References: <511f47f50802251806w6ed7e8f3wafd658a2de73cc18@mail.gmail.com>
In-Reply-To: <511f47f50802251806w6ed7e8f3wafd658a2de73cc18@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=UTF-8;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: 
Subject: Re: grub2 doesn't parse .jpeg files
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
X-List-Received-Date: Tue, 26 Feb 2008 02:21:30 -0000

Quoting shirish <shirishag75@gmail.com>:

> I'm guessing this is the reason those are parsed while others are not.
> And I can see all the other images in the browser.  Maybe there needs
> to be svg.mod & jpg.mod . There are no modules with this name in the
> /boot/grub/ directory.

jpeg.mod is there, and it needs to be loaded for JPEG files.  SVG is  
not supported yet, I believe.

-- 
Regards,
Pavel Roskin


