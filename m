Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NbOvw-0005An-J5
	for mharc-grub-devel@gnu.org; Sat, 30 Jan 2010 20:49:04 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NbOvs-00059u-7R
	for grub-devel@gnu.org; Sat, 30 Jan 2010 20:49:00 -0500
Received: from [199.232.76.173] (port=53414 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NbOvr-00059Z-Tb
	for grub-devel@gnu.org; Sat, 30 Jan 2010 20:48:59 -0500
Received: from Debian-exim by monty-python.gnu.org with spam-scanned (Exim
	4.60) (envelope-from <cjwatson@ubuntu.com>) id 1NbOvq-0007QX-Fc
	for grub-devel@gnu.org; Sat, 30 Jan 2010 20:48:59 -0500
Received: from smarthost01.mail.zen.net.uk ([212.23.3.140]:53603)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1NbOvq-0007Q1-35
	for grub-devel@gnu.org; Sat, 30 Jan 2010 20:48:58 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost01.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1NbOvo-0007Gy-RG
	for grub-devel@gnu.org; Sun, 31 Jan 2010 01:48:56 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1NbOvo-00007i-00; Sun, 31 Jan 2010 01:48:56 +0000
Date: Sun, 31 Jan 2010 01:48:56 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100131014856.GO4409@riva.ucam.org>
References: <4B64DC0B.2030809@earthlink.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4B64DC0B.2030809@earthlink.net>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost01-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Building Grub2 manual?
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
X-List-Received-Date: Sun, 31 Jan 2010 01:49:00 -0000

On Sat, Jan 30, 2010 at 08:25:31PM -0500, BandiPat wrote:
> Quick question guys!  I notice there is a grub.texi file that is suppose  
> to be built as a grub.info.gz during the build, which gives you the new  
> manual?
>
> I'm not getting that with my build.  Now maybe I don't have a program  
> installed it needs to make that conversion, but I do not get any  
> complaints from the build about something missing.

You need the 'makeinfo' program installed.  It's optional, so the build
won't fail if it's missing.

> Normally there is a manual file in different form which creates  
> something you can read using the "man grub" command, but it appears you  
> guys went another way?

info and man are different styles of documentation.  Manual pages tend
to have a quick-reference flavour, whereas info pages are a bit closer
to short books describing the program.

If you have the 'help2man' program installed, then you'll also get
manual pages, albeit only ones generated automatically from the --help
output so they aren't really as good as proper hand-written manual
pages.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


