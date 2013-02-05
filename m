Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1U2d3s-0007EE-AK
	for mharc-grub-devel@gnu.org; Tue, 05 Feb 2013 02:35:24 -0500
Received: from eggs.gnu.org ([208.118.235.92]:60739)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1U2d3o-0007AN-NJ
	for grub-devel@gnu.org; Tue, 05 Feb 2013 02:35:21 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1U2d3m-0006aC-OW
	for grub-devel@gnu.org; Tue, 05 Feb 2013 02:35:20 -0500
Received: from [50.115.112.57] (port=12858 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1U2d3m-0006Yk-Ap
	for grub-devel@gnu.org; Tue, 05 Feb 2013 02:35:18 -0500
Received: from c-24-9-205-42.hsd1.co.comcast.net ([24.9.205.42]:58895
	helo=mingisapsycho.hsd1.co.comcast.net)
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.80) (envelope-from <lists@colorremedies.com>)
	id 1U2d3k-001rA4-Ap
	for grub-devel@gnu.org; Tue, 05 Feb 2013 00:35:16 -0700
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Mac OS X Mail 6.2 \(1499\))
Subject: Re: Console Resolution with GRUB2
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <7f2421a7-875f-4289-8b7d-901c887372f3@email.android.com>
Date: Tue, 5 Feb 2013 00:35:15 -0700
Content-Transfer-Encoding: quoted-printable
Message-Id: <5E61D223-586A-490F-8BBC-5E178E8C78C0@colorremedies.com>
References: <CADO5Rbh-=WhzRaJ3kX8KPNcoOwQDnWQ-9vUykOPYPYmRn9b55w@mail.gmail.com>
	<5110AAE4.2040302@gmail.com>
	<7f2421a7-875f-4289-8b7d-901c887372f3@email.android.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1499)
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
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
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
X-List-Received-Date: Tue, 05 Feb 2013 07:35:22 -0000


On Feb 5, 2013, at 12:29 AM, "David J. J. Ring, Jr." <n1ea@arrl.net> =
wrote:

> Can a line be included in default /etc/default/grub to automatically =
impliment this in the next release of GRUB2?
>=20
> It would help many.

It would hurt more. This is a file distributions are expected to write =
to for customization for their target market.


Chris Murphy=

