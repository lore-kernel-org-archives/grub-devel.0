Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NHnkh-00082Y-Ip
	for mharc-grub-devel@gnu.org; Mon, 07 Dec 2009 19:16:27 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NHnkf-00080H-AZ
	for grub-devel@gnu.org; Mon, 07 Dec 2009 19:16:25 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NHnka-0007tc-8K
	for grub-devel@gnu.org; Mon, 07 Dec 2009 19:16:24 -0500
Received: from [199.232.76.173] (port=38954 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NHnka-0007tM-11
	for grub-devel@gnu.org; Mon, 07 Dec 2009 19:16:20 -0500
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:56196)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1NHnka-0008Mq-5t
	for grub-devel@gnu.org; Mon, 07 Dec 2009 19:16:20 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1NHnkW-0000aq-Sd
	for grub-devel@gnu.org; Tue, 08 Dec 2009 00:16:19 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1NHnkP-0003Hc-00; Tue, 08 Dec 2009 00:16:09 +0000
Date: Tue, 8 Dec 2009 00:16:09 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091208001609.GR6439@riva.ucam.org>
References: <4B1D3D7E.5000909@gmail.com> <4B1D5C89.8080104@gmail.com>
	<4B1D6AB9.8070105@gmail.com> <4B1D8664.4070403@gmail.com>
	<20091207235455.GL6439@riva.ucam.org> <4B1D9758.1020303@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4B1D9758.1020303@gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: autogen.sh warnings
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
X-List-Received-Date: Tue, 08 Dec 2009 00:16:25 -0000

On Tue, Dec 08, 2009 at 01:01:28AM +0100, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> Why can't Makefile.in moved to Makefile.am and then just let automake
> mostly copy Makefile.am to Makefile.in ? (I'm automake newbie), just an idea

I wouldn't recommend it. The syntax looks similar, but there are some
slight differences, and Automake has its own ideas of what rules and
variables you are and aren't allowed to override. Besides, there's quite
a lot of stuff that Automake will output even with an entirely blank
Makefile.am; I doubt it would be very much fun to try to merge that into
the current Makefile.in without essentially doing a full port to
Automake.

(Now if only I had time to actually do such a port ...)

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


