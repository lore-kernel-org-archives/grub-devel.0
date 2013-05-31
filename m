Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UiTYP-00052q-RZ
	for mharc-grub-devel@gnu.org; Fri, 31 May 2013 13:55:54 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58722)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1UiTYN-00052k-CR
	for grub-devel@gnu.org; Fri, 31 May 2013 13:55:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1UiTYM-0001IW-Fl
	for grub-devel@gnu.org; Fri, 31 May 2013 13:55:51 -0400
Received: from [50.115.112.57] (port=18513 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1UiTYL-0001IE-TD
	for grub-devel@gnu.org; Fri, 31 May 2013 13:55:50 -0400
Received: from cablestat1-27.stoweaccess.com ([199.188.177.155]:49546
	helo=[192.168.21.121])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.80) (envelope-from <lists@colorremedies.com>)
	id 1UiTYI-001xAD-UA
	for grub-devel@gnu.org; Fri, 31 May 2013 11:55:47 -0600
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 6.3 \(1503\))
Subject: Re: [RFC] Support for UEFI ESP in os-prober
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <51A8D7E6.8030501@gmail.com>
Date: Fri, 31 May 2013 13:55:45 -0400
Content-Transfer-Encoding: quoted-printable
Message-Id: <300479AA-2DDE-4CAC-BA0F-4AAE53F2C93B@colorremedies.com>
References: <1348931070.2008.14.camel@opensuse.site>
	<CAEaD8JPoYzrKdG1uw6pfV_iFeeLEAvK7bbAqXCJiEv6UyikyYQ@mail.gmail.com>
	<20130531184843.235759e8@opensuse.site>
	<51A8CC08.8060303@gmail.com> <51A8D7E6.8030501@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1503)
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - slmp-550-94.slc.westdc.net
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - colorremedies.com
X-Get-Message-Sender-Via: slmp-550-94.slc.westdc.net: authenticated_id:
	whatever@colorremedies.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 50.115.112.57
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
X-List-Received-Date: Fri, 31 May 2013 17:55:52 -0000

On May 31, 2013, at 1:03 PM, Bruce Dubbs <bruce.dubbs@gmail.com> wrote:

> Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
>=20
>> I must say I'm generally disappointed with os-prober and have
>> ideas to move away from it. I'll start another topic for it.
>=20
> I agree.  I would prefer adding an include command so grub.cfg could =
just do something like:
>=20
> include /boot/grub/grub.d/*.cfg
>=20
> and have an install procedure drop in one or more menu items instead =
of every os install or update rewriting the entire grub.cfg every time.

Or for GRUB to be a lot more dynamic by scanning the EFI System =
partition for bootloaders it recognizes, an effectively creates a =
grub.cfg on the fly based on ESP contents, and NVRAM contents. I think =
the present behavior is unreliable, and makes GRUB a very narrowly =
useful boot manager. So the question is, does GRUB want to grow into a =
more capable boot manager rather than just a collection of bootloaders =
for different OS's.


Chris Murphy=

