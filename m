Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TyrQ8-0004ws-9A
	for mharc-grub-devel@gnu.org; Fri, 25 Jan 2013 17:06:48 -0500
Received: from eggs.gnu.org ([208.118.235.92]:48189)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1TyrQ1-0004wY-CU
	for grub-devel@gnu.org; Fri, 25 Jan 2013 17:06:46 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1TyrPx-0002hP-4B
	for grub-devel@gnu.org; Fri, 25 Jan 2013 17:06:41 -0500
Received: from qmta10.emeryville.ca.mail.comcast.net ([76.96.30.17]:37083)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1TyrPw-0002hI-Qr
	for grub-devel@gnu.org; Fri, 25 Jan 2013 17:06:37 -0500
Received: from omta06.emeryville.ca.mail.comcast.net ([76.96.30.51])
	by qmta10.emeryville.ca.mail.comcast.net with comcast
	id sMZ61k00416AWCUAAN6akE; Fri, 25 Jan 2013 22:06:34 +0000
Received: from mingisapsycho.hsd1.co.comcast.net ([24.9.205.42])
	by omta06.emeryville.ca.mail.comcast.net with comcast
	id sN6Y1k0130vQSkg8SN6Z8l; Fri, 25 Jan 2013 22:06:34 +0000
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Mac OS X Mail 6.2 \(1499\))
Subject: Re: SCO Unix
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <20130125215414.GK1767@csclub.uwaterloo.ca>
Date: Fri, 25 Jan 2013 15:06:32 -0700
Content-Transfer-Encoding: quoted-printable
Message-Id: <CB60CB1A-B47D-4710-9C7A-BBCC5B3833EE@colorremedies.com>
References: <op.wrg22kxixh0hze@dell>
	<20130125215414.GK1767@csclub.uwaterloo.ca>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1499)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=comcast.net;
	s=q20121106; t=1359151594;
	bh=pIA4Vwd5dYVB8NXSKa2EI4JvjQe/rY5VswkqnrvujDk=;
	h=Received:Received:Content-Type:Mime-Version:Subject:From:Date:
	Message-Id:To;
	b=DmEaSGqDMbYwcUk7sXEJ7NXPU78YYVfoNFMb/nkyJ8uyOUV5jJOEH7tNsVVaHNyah
	kZkD8Rqpc8t+F42NF+BIH0NaPA200SJV8yfnHSscvjJxG4077w9IUCx4kyANu87av3
	E377BOMEu3CbL5KiW/oISVjy3HJa9O8LYtiikN80UVEfJrm3g/gYYkfiaCNsgetQXt
	jrIuF2zP6vZDEt2jecQOY2BZpgxVDBolD27M4G/lNfJR/jeF/t0Lao+ULAmHY9qjfv
	pbS4/y/u86zba9Qy7gkd5bezdtgSK8ddD/xL4rZePqsZc6W+Xvn5Jdkq1J5wH+MkUW
	74AbJ1BhL2GSA==
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 76.96.30.17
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
X-List-Received-Date: Fri, 25 Jan 2013 22:06:46 -0000


On Jan 25, 2013, at 2:54 PM, Lennart Sorensen =
<lsorense@csclub.uwaterloo.ca> wrote:

> On Fri, Jan 25, 2013 at 04:09:46PM +0100, GervanDijck wrote:
>> Why does FC18 not detect an installed SCO Unix OS , Windows gives no
>> problems.
>>=20
>> Can you inform me ?
>>=20
>> Everything with the bootloader goes fine till FC15. With FC16 ,17,
>> and 18 the problems start.
>=20
> Grub does what it is told in the config.
>=20
> If fedora doesn't put it in the config, then that's fedora's choice.
>=20
> I suspect given no one uses SCI unix anymore, fedora stopped probing
> for it, or at least stopped testing that it worked.

Fedora 15 and older, is GRUB 0.9x, and the grub.conf was manually =
produced except for the Fedora entries (initially anaconda, and then =
after that for kernel updates, grubby).

Fedora 16 and newer, it's GRUB 2, and anaconda calls grub-mkconfig to =
produce the initial grub.cfg, and uses grubby to add entries for kernel =
updates.

So actually I don't understand the question because Fedora itself would =
not ever have detected another OS. Either it's manually added to =
grub.conf in the old days, or it's autodetected (or not autodetected) by =
os-prober via grub-mkconfig on more recent Fedoras.

Chris Murphy=

