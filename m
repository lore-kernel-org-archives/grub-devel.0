Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1X6ezR-0005f7-AI
	for mharc-grub-devel@gnu.org; Mon, 14 Jul 2014 08:04:17 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59393)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1X6ezJ-0005dZ-Td
	for grub-devel@gnu.org; Mon, 14 Jul 2014 08:04:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1X6ezE-0002vT-4L
	for grub-devel@gnu.org; Mon, 14 Jul 2014 08:04:09 -0400
Received: from b.b.painless.aa.net.uk ([81.187.30.62]:47597)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1X6ezD-0002uN-US
	for grub-devel@gnu.org; Mon, 14 Jul 2014 08:04:04 -0400
Received: from
	3.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.4.1.b.e.2.f.f.b.0.b.8.0.1.0.0.2.ip6.arpa
	([2001:8b0:bff2:eb14::3] helo=riva.pelham.vpn.ucam.org)
	by b.painless.aa.net.uk with esmtps (TLSv1:AES128-SHA:128)
	(Exim 4.72) (envelope-from <cjwatson@ubuntu.com>) id 1X6ez5-00035r-FE
	for grub-devel@gnu.org; Mon, 14 Jul 2014 13:04:01 +0100
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtps
	(TLS1.2:DHE_RSA_AES_128_CBC_SHA1:128) (Exim 4.80)
	(envelope-from <cjwatson@ubuntu.com>) id 1X6ez4-0008RV-Oo
	for grub-devel@gnu.org; Mon, 14 Jul 2014 13:03:54 +0100
Date: Mon, 14 Jul 2014 13:03:53 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: Re: Environment block and LVM
Message-ID: <20140714120353.GA32372@riva.ucam.org>
References: <1144594563.117221.1405322508517.JavaMail.zimbra@opinsys.fi>
	<616962202.117314.1405325936382.JavaMail.zimbra@opinsys.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <616962202.117314.1405325936382.JavaMail.zimbra@opinsys.fi>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 81.187.30.62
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
X-List-Received-Date: Mon, 14 Jul 2014 12:04:15 -0000

On Mon, Jul 14, 2014 at 08:18:56AM +0000, Tuomas Räsänen wrote:
> The GRUB manual says:
> > For safety reasons, this storage is only available when installed on a
> > plain disk (no LVM or RAID), using a non-checksumming filesystem (no
> > ZFS), and using BIOS or EFI functions (no ATA, USB or IEEE1275).
> 
> However, in our systems, load_env seems to load the environment block
> from LVM without any problems. On the other hand, save_env fails.
> 
> Is load_env + LVM now supported or is there something weird going on and
> it works by accident?

This section of the manual is referring to the whole feature, including
saving.  It's true that load_env will work as long as GRUB is able to
understand the device and filesystem; but save_env has the constraints
above.

At least on checksumming filesystems and on RAID, the main reason for
not supporting this is that we have to be rather conservative about what
writes we do to avoid breaking things.  save_env is a very useful
feature, but it's not actually required to boot the system and so we
should only support it where it's safe.

In some other environments, the main reason we don't support this is
simply that it's a non-trivial amount of code that we haven't written
yet and that isn't needed for anything else.

I suspect that LVM falls into the second category rather than the first,
but Vladimir might overrule me.  If we did implement this, we would need
to be careful to ensure that the code is structured to make it very
difficult to make the mistake of writing to the wrong part of the disk
and to put suitable automatic tests in place, since we can't expect the
writing paths in GRUB to be exercised as frequently as the reading
paths.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

