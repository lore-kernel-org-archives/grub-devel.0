Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fnVzO-0005D6-0z
	for mharc-grub-devel@gnu.org; Wed, 08 Aug 2018 17:27:30 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55577)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <paulkoning@comcast.net>) id 1fnVzL-0005Bw-NX
	for grub-devel@gnu.org; Wed, 08 Aug 2018 17:27:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <paulkoning@comcast.net>) id 1fnVzI-0002gU-9c
	for grub-devel@gnu.org; Wed, 08 Aug 2018 17:27:27 -0400
Received: from resqmta-po-02v.sys.comcast.net
	([2001:558:fe16:19:96:114:154:161]:34536)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <paulkoning@comcast.net>)
	id 1fnVzI-0002g4-2u
	for grub-devel@gnu.org; Wed, 08 Aug 2018 17:27:24 -0400
Received: from resomta-po-12v.sys.comcast.net ([96.114.154.236])
	by resqmta-po-02v.sys.comcast.net with ESMTP
	id nQ4YfcMySru1AnVzGfswLG; Wed, 08 Aug 2018 21:27:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=comcast.net;
	s=q20161114; t=1533763642;
	bh=bF5W3Y4cS3WrMBQsIgGMGv0RP0Y+aLGKjouWN0Y+Hb0=;
	h=Received:Received:Content-Type:Mime-Version:Subject:From:Date:
	Message-Id:To;
	b=fucbHGYGTUGlwHelZRqfIftkoD1LiLURXp3ux/aeWeNAaDb2h1nVkuVKG+yDvXo7u
	YkZH73p3J5SvNquqY9zjNq9AXqEbxuPUq2MmcLMMrchHW+tkSTiZQ4rUBoEWnnfCK7
	NtFjqG1m+g/cZ1Eg4QT0Z3kIw3DGYv0iZH2NEWXNtqNnf2+4jIaWhrIFZjK1y4/Ljz
	IKV48UDx4Tiz5ZDc/BLzDRKNhJes2PbJCV6DuyPNoqMLm/A//V+j9OMCSFuRiQ9UVE
	u+snz7KVCrqRM4l6v4Bxjt+TpygXpnfSoWFVwILgTPVdOggQowweHQlXlkLmGeKH/z
	BBgIQ2RmaTizw==
Received: from [192.168.10.125] ([73.60.223.101])
	by resomta-po-12v.sys.comcast.net with ESMTPA
	id nVzFfVEyEsqnRnVzFf6YO3; Wed, 08 Aug 2018 21:27:22 +0000
Content-Type: text/plain;
	charset=us-ascii
Mime-Version: 1.0 (Mac OS X Mail 11.5 \(3445.9.1\))
Subject: Re: Recent removal of a.out and COFF support for sparc
From: Paul Koning <paulkoning@comcast.net>
In-Reply-To: <e52e64e1-c770-e7bd-3877-2c409bec92d9@physik.fu-berlin.de>
Date: Wed, 8 Aug 2018 17:27:19 -0400
Cc: "Maciej W. Rozycki" <macro@linux-mips.org>,
	Cary Coutant <ccoutant@gmail.com>, Alan Modra <amodra@gmail.com>,
	Binutils <binutils@sourceware.org>,
	The development of GNU GRUB <grub-devel@gnu.org>
Content-Transfer-Encoding: quoted-printable
Message-Id: <6F5DD3AB-F40F-4353-B7DB-1C8C2B30EF87@comcast.net>
References: <2d2f1c2a-1715-1348-c35a-ad562a3acbb2@physik.fu-berlin.de>
	<27449274-9250-97a3-1ff9-8b9c818659d4@physik.fu-berlin.de>
	<20180808015529.GP26457@bubble.grove.modra.org>
	<a6b5b9d3-b30c-deff-7496-5ff21e34f549@physik.fu-berlin.de>
	<20180808131659.GA1544@bubble.grove.modra.org>
	<643f686e-d568-978d-07ab-31a62336966f@physik.fu-berlin.de>
	<CAJimCsF6t4Py4wdAt0FevvO=E8RAEmfpKh0zFGLE5z12yxd7qA@mail.gmail.com>
	<91ae25c5-4af2-575f-b167-7e46027de7df@physik.fu-berlin.de>
	<CAJimCsG4ZhU0ftFGhPtAzpss7eE+D4YGFEH0rKOKEFMA5rckHQ@mail.gmail.com>
	<f13572f7-ffbd-fd17-11d0-56663dcdd7de@physik.fu-berlin.de>
	<alpine.LFD.2.21.1808081919380.18023@eddie.linux-mips.org>
	<e52e64e1-c770-e7bd-3877-2c409bec92d9@physik.fu-berlin.de>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
X-Mailer: Apple Mail (2.3445.9.1)
X-CMAE-Envelope: MS4wfB2VVWpo4WJNMP+N6M432e8Mt/Gbv40seljGpTzwuiWzmywNzHiNLl4MKKb+R99oipcXRH6GP7Y6OXiS9HH8xG/YwgtQMgQuOU0oi9XYXyH/SAreISvk
	yG1yoHbN/OyNgql6ePb1+6zLDsI0Ie2LCbzB/WppSaeOcchLcZfJd6p6RVifBS13Cs3OhJnvcZvrrXuSWlrIrVcSg2Ot/NphHD0r33lADls1smUz1YG2NYgl
	CkAqckNPYhQoPRefzWYnCMLQrUxUtFPcftB+DUK6qYPD1Au+4TS0l5cFcOAXaUtsDL434K/ZhviXH+uWQhT/8B9xXs/35KTUlqUBadVioy0=
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2001:558:fe16:19:96:114:154:161
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 08 Aug 2018 21:27:28 -0000



> On Aug 8, 2018, at 5:23 PM, John Paul Adrian Glaubitz =
<glaubitz@physik.fu-berlin.de> wrote:
>=20
> On 08/08/2018 08:27 PM, Maciej W. Rozycki wrote:
>> On Wed, 8 Aug 2018, John Paul Adrian Glaubitz wrote:
>>=20
>>>> Gold supports only a small fraction of the platforms that BFD does,
>>>=20
>>> Which of the platforms that are still relevant for commercial =
applications
>>> are supported by BFD which are not supported by Gold?
>>>=20
>>> As far as I know, Gold support x86*, POWER*, ARM*, s390* and MIPS* =
which
>>> covers all of the targets that distributions like Fedora, openSUSE =
and
>>> Debian consider as supported release architectures.
>>=20
>> We have dozens of bare metal targets which only have support in BFD.
>=20
> Which is my whole point. If you remove all these targets from BFD, =
what
> would be the point of still using it over Gold or LLVM's LLD?
>=20
> It's the same argument I see with gcc. One of it's huge selling points
> is the plethora of targets it supports. If you go ahead now and cut
> out all targets except for the current mainstream targets, you are
> removing one huge advantage that gcc has over LLVM.

I don't quite understand.

The original discussion seemed to be the removal of the a.out and coff =
output options specifically for sparc.  In other words, a target which =
used to support ELF along with some other formats now supports ELF only.

There are also targets that do not support ELF.  And I know of no plans =
to remove those targets, or to remove the a.out support they rely on.  =
I'm maintainer for one of them.  Nor are there plans to trim the target =
set of gcc down to "current mainstream targets", whatever that might =
mean.

	paul


