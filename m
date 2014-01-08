Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W0qxZ-0006zw-JH
	for mharc-grub-devel@gnu.org; Wed, 08 Jan 2014 06:06:05 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38622)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1W0qxT-0006um-Ba
	for grub-devel@gnu.org; Wed, 08 Jan 2014 06:06:00 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1W0qxO-00070B-NK
	for grub-devel@gnu.org; Wed, 08 Jan 2014 06:05:59 -0500
Received: from v6.chiark.greenend.org.uk ([2001:ba8:1e3::]:50594
	helo=chiark.greenend.org.uk) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1W0qxO-000705-HV
	for grub-devel@gnu.org; Wed, 08 Jan 2014 06:05:54 -0500
Received: from [172.20.153.9] (helo=riva.pelham.vpn.ucam.org)
	by chiark.greenend.org.uk (Debian Exim 4.72 #1) with esmtps
	(return-path cjwatson@ubuntu.com) id 1W0qxM-0002yU-LG
	for grub-devel@gnu.org; Wed, 08 Jan 2014 11:05:53 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtps
	(TLS1.2:DHE_RSA_AES_128_CBC_SHA1:128) (Exim 4.80)
	(envelope-from <cjwatson@ubuntu.com>) id 1W0qxD-0005Ch-Vt
	for grub-devel@gnu.org; Wed, 08 Jan 2014 11:05:44 +0000
Date: Wed, 8 Jan 2014 11:05:42 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: Re: grub-macbless installdir/mansection mismatch
Message-ID: <20140108110542.GA19891@riva.ucam.org>
References: <20131227024909.GA24618@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20131227024909.GA24618@riva.ucam.org>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2001:ba8:1e3::
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 08 Jan 2014 11:06:00 -0000

On Fri, Dec 27, 2013 at 02:49:10AM +0000, Colin Watson wrote:
> I think the current installdir is correct: grub-macbless feels fairly
> sbinish to me.  Any objections to me moving it to mansection = 8?

Not hearing any objections, I've done this.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

