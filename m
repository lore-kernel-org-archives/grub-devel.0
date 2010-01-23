Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NYcqp-0007ml-7h
	for mharc-grub-devel@gnu.org; Sat, 23 Jan 2010 05:04:19 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NYcql-0007ka-Ru
	for grub-devel@gnu.org; Sat, 23 Jan 2010 05:04:15 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NYcqg-0007hj-9h
	for grub-devel@gnu.org; Sat, 23 Jan 2010 05:04:14 -0500
Received: from [199.232.76.173] (port=52971 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NYcqg-0007hV-1X
	for grub-devel@gnu.org; Sat, 23 Jan 2010 05:04:10 -0500
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:59848)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1NYcqf-0004FO-GP
	for grub-devel@gnu.org; Sat, 23 Jan 2010 05:04:09 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1NYcqe-0008CP-0g
	for grub-devel@gnu.org; Sat, 23 Jan 2010 10:04:08 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1NYcqd-0008N4-00; Sat, 23 Jan 2010 10:04:07 +0000
Date: Sat, 23 Jan 2010 10:04:07 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100123100407.GE6676@riva.ucam.org>
References: <d019d53c1001222206w396d466fj964773040a2607c4@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d019d53c1001222206w396d466fj964773040a2607c4@mail.gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Fix for "underquoted definition of grub_*" in acinclude.m4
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
X-List-Received-Date: Sat, 23 Jan 2010 10:04:16 -0000

On Sat, Jan 23, 2010 at 11:36:58AM +0530, BVK Chaitanya wrote:
> Attached patch fixes the underquoted definition warning (as in below
> example) generated during autogen.sh phase.

Looks good to me.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


