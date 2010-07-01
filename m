Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OUJ30-0008B8-Mj
	for mharc-grub-devel@gnu.org; Thu, 01 Jul 2010 08:39:18 -0400
Received: from [140.186.70.92] (port=60042 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OUJ2x-000880-CU
	for grub-devel@gnu.org; Thu, 01 Jul 2010 08:39:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OUJ2v-00060T-TP
	for grub-devel@gnu.org; Thu, 01 Jul 2010 08:39:15 -0400
Received: from smarthost01.mail.zen.net.uk ([212.23.3.140]:38730)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OUJ2v-0005zh-P2
	for grub-devel@gnu.org; Thu, 01 Jul 2010 08:39:13 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost01.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1OUJ2t-0004Uv-96
	for grub-devel@gnu.org; Thu, 01 Jul 2010 12:39:11 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1OUJ2s-000333-00; Thu, 01 Jul 2010 13:39:10 +0100
Date: Thu, 1 Jul 2010 13:39:10 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20100701123909.GT21862@riva.ucam.org>
References: <841040.37429.qm@web24906.mail.ird.yahoo.com>
	<AANLkTinWUiNSbqv8RPr9cAHLxLf5nkz4Ctm-0C0YcMfI@mail.gmail.com>
	<20100628170210.GD21862@riva.ucam.org>
	<AANLkTim-fQ6FxQEV3UfbqpNPvTWw5bCH8bvbAOobQ5QS@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <AANLkTim-fQ6FxQEV3UfbqpNPvTWw5bCH8bvbAOobQ5QS@mail.gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost01-IP: [82.69.40.219]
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
X-List-Received-Date: Thu, 01 Jul 2010 12:39:17 -0000

On Thu, Jul 01, 2010 at 01:07:06PM +0100, Piscium wrote:
> On 28 June 2010 18:02, Colin Watson <cjwatson@ubuntu.com> wrote:
> > On Wed, Jun 23, 2010 at 08:00:27PM +0100, Piscium wrote:
> >> I am not sure where upstream for os-prober is. I downloaded 1.38 from
> >> Debian Sid. So if this is not the right mailing list to propose
> >> changes to os-prober, please let me know where I should go.
> >
> > os-prober is maintained as part of the debian-installer project.  Please
> > file bugs about it on the os-prober package in Debian.
> 
> I was wondering, what is the status of os-prober vis–à–vis grub2? Is
> it a required package or optional package? Is it considered part of
> grub2 or is it an external package?

It's an optional (though very useful) add-on.  It is not part of GRUB;
it is part of the Debian installer project.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

