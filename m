Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Ubyw5-0005Al-05
	for mharc-grub-devel@gnu.org; Mon, 13 May 2013 16:01:29 -0400
Received: from eggs.gnu.org ([208.118.235.92]:34471)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1Ubyw0-00052X-Oq
	for grub-devel@gnu.org; Mon, 13 May 2013 16:01:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1Ubyvy-0008Dp-JV
	for grub-devel@gnu.org; Mon, 13 May 2013 16:01:24 -0400
Received: from [50.115.112.57] (port=42985 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1Ubyvy-0008DG-Bl
	for grub-devel@gnu.org; Mon, 13 May 2013 16:01:22 -0400
Received: from c-67-165-243-162.hsd1.co.comcast.net ([67.165.243.162]:52436
	helo=[192.168.1.126])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.80) (envelope-from <lists@colorremedies.com>)
	id 1Ubxeu-001Fzr-56
	for grub-devel@gnu.org; Mon, 13 May 2013 12:39:40 -0600
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Mac OS X Mail 6.3 \(1503\))
Subject: Re: Where is GRUB development?
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <20130513181650.GD14305@csclub.uwaterloo.ca>
Date: Mon, 13 May 2013 12:39:39 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <8128A0F8-F629-413E-BA71-C2F180172551@colorremedies.com>
References: <CAKRnqN+x-DHm69TyKM-XCPQ6MeJWpa29ALe77o5aLGh+sFTd8w@mail.gmail.com>
	<20130513170714.GC14305@csclub.uwaterloo.ca>
	<20130513220941.391f464d@opensuse.site>
	<20130513181650.GD14305@csclub.uwaterloo.ca>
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
X-List-Received-Date: Mon, 13 May 2013 20:01:27 -0000


On May 13, 2013, at 12:16 PM, Lennart Sorensen =
<lsorense@csclub.uwaterloo.ca> wrote:
>>=20
>=20
> Not really.  Editing in grub2 is not that different from grub 0.97
> (although it is slightly different).

Slightly different are the syntax changes between versions of GRUB 1.xx =
that caused even grubby to puke. The difference in syntax between 0.97 =
and 2 are monumental, unless you're a scripting nerd. If you're a =
regular user, the whole linux boot loader experience is offensive. It's =
extraordinarily user hostile.


>=20
> I have never used gfxmenu, so no idea what it looks like.
>=20
>> For them doing anything in grub2 (even as much as forcing system into
>> single user) is shocking experience.=20
>=20
> I think you are the one that is being entirely unfair.
>=20
> Debian auto generates a grub.cfg just fine with a rescue option for =
each
> kernel detected which does single user mode.  It does other options =
too
> if you ask it to.  Pretty darn simple to use.

Simple is pressing and holding an s key during boot to get single user =
mode.


Chris Murphy=

