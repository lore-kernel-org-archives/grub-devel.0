Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N353X-0006hx-VW
	for mharc-grub-devel@gnu.org; Wed, 28 Oct 2009 05:43:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N353W-0006hA-4t
	for grub-devel@gnu.org; Wed, 28 Oct 2009 05:43:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N353R-0006d2-22
	for grub-devel@gnu.org; Wed, 28 Oct 2009 05:43:01 -0400
Received: from [199.232.76.173] (port=60815 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N34ip-0001m0-D9
	for grub-devel@gnu.org; Wed, 28 Oct 2009 05:21:39 -0400
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:46471)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1N34ip-0007Sh-3R
	for grub-devel@gnu.org; Wed, 28 Oct 2009 05:21:39 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1N34in-0002Iv-S1
	for grub-devel@gnu.org; Wed, 28 Oct 2009 09:21:37 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1N34in-0000fz-00; Wed, 28 Oct 2009 09:21:37 +0000
Date: Wed, 28 Oct 2009 09:21:36 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20091028092136.GT28534@riva.ucam.org>
References: <4AE7A573.4030002@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4AE7A573.4030002@gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: grub-1.97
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
X-List-Received-Date: Wed, 28 Oct 2009 09:43:02 -0000

On Tue, Oct 27, 2009 at 08:59:15PM -0500, Bruce Dubbs wrote:
> I do have a question.  After building a package, we like to test it for 
> those packages that have tests built in.  When I tried `make test`, I got 
> an error about missing m2c.  I then went to the Debian repository and 
> built m2c.  Now I get the error:

I don't see the string "m2c" anywhere in GRUB. This is part of the
default 'make' rule for building Modula-2 programs, which is irrelevant
here; it's an accident of how files happen to be named that it's used at
all.

GRUB does not have a regression test suite.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


