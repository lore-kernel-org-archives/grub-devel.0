Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QlkMp-0005id-42
	for mharc-grub-devel@gnu.org; Tue, 26 Jul 2011 12:20:23 -0400
Received: from eggs.gnu.org ([140.186.70.92]:49892)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1QlkMm-0005iI-Kw
	for grub-devel@gnu.org; Tue, 26 Jul 2011 12:20:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1QlkMl-0001kV-IB
	for grub-devel@gnu.org; Tue, 26 Jul 2011 12:20:20 -0400
Received: from chiark.greenend.org.uk ([212.13.197.229]:38446)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1QlkMl-0001kO-Ah
	for grub-devel@gnu.org; Tue, 26 Jul 2011 12:20:19 -0400
Received: from [172.20.153.9] (helo=riva.pelham.vpn.ucam.org)
	by chiark.greenend.org.uk (Debian Exim 4.69 #1) with esmtp
	(return-path cjwatson@ubuntu.com) id 1QlkMk-0002PM-IL
	for grub-devel@gnu.org; Tue, 26 Jul 2011 17:20:18 +0100
Received: from [2001:41b8:203:dc11:21c:26ff:fe49:dd4d]
	(helo=sarantium.pelham.vpn.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtp (Exim 4.72)
	(envelope-from <cjwatson@ubuntu.com>) id 1QlkMj-00008j-Uf
	for grub-devel@gnu.org; Tue, 26 Jul 2011 17:20:18 +0100
Received: from riva.dynamic.greenend.org.uk (localhost [127.0.0.1])
	by sarantium.pelham.vpn.ucam.org (Postfix) with ESMTPS id 248233E4132
	for <grub-devel@gnu.org>; Tue, 26 Jul 2011 17:20:11 +0100 (BST)
Date: Tue, 26 Jul 2011 17:20:09 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: Re: Loongson 2E boot failure
Message-ID: <20110726161932.GB3028@riva.dynamic.greenend.org.uk>
References: <20110726131229.GA30427@riva.dynamic.greenend.org.uk>
	<20110726152502.GA3028@riva.dynamic.greenend.org.uk>
	<4E2EE59C.8080305@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4E2EE59C.8080305@gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 212.13.197.229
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
X-List-Received-Date: Tue, 26 Jul 2011 16:20:22 -0000

On Tue, Jul 26, 2011 at 06:04:44PM +0200, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> On 26.07.2011 17:25, Colin Watson wrote:
> > Given the lack of output, we've been narrowing down the problem by
> > inserting infinite loops at strategic points and testing whether we g=
et
> > back to a PMON prompt or not.  So far it looks as though the failure =
is
> > somewhere in grub_font_init.
>=20
> Looks like memory allocations are wrong. Try hardcoding heap at e.g.
> 81000000-82000000

Sorry, I've not had to mess with this before.  Can you point me to what
I'd need to change to hardcode a specific heap region?

Thanks,

--=20
Colin Watson                                       [cjwatson@ubuntu.com]

