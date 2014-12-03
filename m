Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XwEH2-0005vJ-WE
	for mharc-grub-devel@gnu.org; Wed, 03 Dec 2014 13:03:37 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47878)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <aperry@snowmoose.com>) id 1XwEGu-0005uv-In
	for grub-devel@gnu.org; Wed, 03 Dec 2014 13:03:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <aperry@snowmoose.com>) id 1XwEGn-0000Ax-8k
	for grub-devel@gnu.org; Wed, 03 Dec 2014 13:03:28 -0500
Received: from outbound-relay.guardedhost.com ([2607:fe90:1:1::51]:4745)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <aperry@snowmoose.com>) id 1XwEGn-0000A3-12
	for grub-devel@gnu.org; Wed, 03 Dec 2014 13:03:21 -0500
Received: from relay.omnis.com (ten-mx02.omnis.com [216.239.133.142])
	by outbound-relay.guardedhost.com (Postfix) with ESMTP id
	3jt7MS2JB8z3yTP; Wed,  3 Dec 2014 18:03:16 +0000 (GMT)
Received: from [10.60.51.62] (mobile-166-171-251-075.mycingular.net
	[166.171.251.75]) (Authenticated sender: aperry@snowmoose.com)
	by relay.omnis.com (Postfix) with ESMTPSA id 3jt7MQ3X1Czyn8;
	Wed,  3 Dec 2014 18:03:14 +0000 (GMT)
Content-Type: text/plain;
	charset=us-ascii
Mime-Version: 1.0 (1.0)
Subject: Re: Autopilot, a module for remotely doing things
From: Alan Perry <aperry@snowmoose.com>
X-Mailer: iPhone Mail (11D257)
In-Reply-To: <CAODAU+qMbqkeK3qZSHqH8jQ7yfAps3KwbQSWtEBbypu=O-19LQ@mail.gmail.com>
Date: Wed, 3 Dec 2014 10:03:10 -0800
Content-Transfer-Encoding: quoted-printable
Message-Id: <CF1979BC-8B07-46FF-B718-36FF3C6D7CDA@snowmoose.com>
References: <CAODAU+pn9LOJV=j+QmgqzytZY8wmWxRQwJ_y1ToV_3bQnSO5iA@mail.gmail.com>
	<CAODAU+rMwEDi8w9M0GWEs9gf41hWrFSQsqYmv1LW-hON-xdQdg@mail.gmail.com>
	<CAA91j0WGnEXuMYePjNXr9pFGwxdvjewTFYZhHUkfYGBfwiKuNA@mail.gmail.com>
	<CAODAU+r4jxMv_CVgG+muyFqMZLkdSgr46L6gJgOr9zy1mcMgTw@mail.gmail.com>
	<CAA91j0XCUF62U0bBb2+Ki_jN73Hq87WhE=VXZRMdA-aiMXRJQQ@mail.gmail.com>
	<CAODAU+qMbqkeK3qZSHqH8jQ7yfAps3KwbQSWtEBbypu=O-19LQ@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Virus-Scanned: clamav-milter 0.98.4 at ten-mx02.omnis.com
X-Virus-Status: Clean
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse-Id: 2b081dd1-fd29-40b6-8ff2-5caa5741f966
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:fe90:1:1::51
Cc: Andrei Borzenkov <arvidjaar@gmail.com>,
	Brugnara Daniele <daniele@brugnara.me>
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
X-List-Received-Date: Wed, 03 Dec 2014 18:03:36 -0000



> On Dec 3, 2014, at 9:00 AM, Brugnara Daniele <daniele@brugnara.me> wrote:
>=20
> source (http,http://192.168.1.70:1273)/
> source (http:http://192.168.1.70:1273)/
> source (http,192.168.1.70,1273)/
> source (http:192.168.1.70:1273:/)
> [...]
>=20
>=20

The syntax for a net device is (<protocol>, <server>).  <protocol> in your c=
ase would be 'http'.  <server> would be 192.168.1.170. The http module is ha=
rd-coded to use port 80.

I am in the process of extending the syntax to allow the port to be specifie=
d (with syntax (<protocol>, <server>, <port>)). Working through a bug in my c=
ode.

alan


