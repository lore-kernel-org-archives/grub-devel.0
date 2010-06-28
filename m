Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OTHj5-0001MW-88
	for mharc-grub-devel@gnu.org; Mon, 28 Jun 2010 13:02:31 -0400
Received: from [140.186.70.92] (port=60371 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OTHj1-0001KT-47
	for grub-devel@gnu.org; Mon, 28 Jun 2010 13:02:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OTHim-00008d-Fn
	for grub-devel@gnu.org; Mon, 28 Jun 2010 13:02:13 -0400
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:41950)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OTHim-00008S-8w
	for grub-devel@gnu.org; Mon, 28 Jun 2010 13:02:12 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1OTHil-0001IC-1F
	for grub-devel@gnu.org; Mon, 28 Jun 2010 17:02:11 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1OTHik-0005lu-00; Mon, 28 Jun 2010 18:02:10 +0100
Date: Mon, 28 Jun 2010 18:02:10 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100628170210.GD21862@riva.ucam.org>
References: <841040.37429.qm@web24906.mail.ird.yahoo.com>
	<AANLkTinWUiNSbqv8RPr9cAHLxLf5nkz4Ctm-0C0YcMfI@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <AANLkTinWUiNSbqv8RPr9cAHLxLf5nkz4Ctm-0C0YcMfI@mail.gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Support Fedora 13 initrd filenames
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
X-List-Received-Date: Mon, 28 Jun 2010 17:02:28 -0000

On Wed, Jun 23, 2010 at 08:00:27PM +0100, Piscium wrote:
> It would be good also to boot Fedora partitions that lack Grub. In
> order to do that (with initrd) I have modified 90fallback, a file from
> os-prober v. 1.38. I am attaching the original file and a patch file.
> My changes were few: I added one line, changed another and added one
> comment line.

I applied this to os-prober's revision control system today.  Thanks!

> I am not sure where upstream for os-prober is. I downloaded 1.38 from
> Debian Sid. So if this is not the right mailing list to propose
> changes to os-prober, please let me know where I should go.

os-prober is maintained as part of the debian-installer project.  Please
file bugs about it on the os-prober package in Debian.

> Note that there have been other requests for changes to this same
> file. For example, see this:
> https://bugs.launchpad.net/ubuntu/+source/os-prober/+bug/420900

I've arranged for that bug to be closed once this change reaches Ubuntu.

Regards,

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

