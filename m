Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UGKEQ-0003NP-Bm
	for mharc-grub-devel@gnu.org; Thu, 14 Mar 2013 22:18:54 -0400
Received: from eggs.gnu.org ([208.118.235.92]:46987)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1UGKEO-0003N5-Eu
	for grub-devel@gnu.org; Thu, 14 Mar 2013 22:18:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1UGKEN-0006hU-8k
	for grub-devel@gnu.org; Thu, 14 Mar 2013 22:18:52 -0400
Received: from qmta03.emeryville.ca.mail.comcast.net ([76.96.30.32]:38733)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1UGKEM-0006gR-Tr
	for grub-devel@gnu.org; Thu, 14 Mar 2013 22:18:51 -0400
Received: from omta09.emeryville.ca.mail.comcast.net ([76.96.30.20])
	by qmta03.emeryville.ca.mail.comcast.net with comcast
	id BPvK1l0020S2fkCA3eJoXt; Fri, 15 Mar 2013 02:18:48 +0000
Received: from mingisapsycho.hsd1.co.comcast.net ([24.9.205.42])
	by omta09.emeryville.ca.mail.comcast.net with comcast
	id BeJm1l00R0vQSkg8VeJny3; Fri, 15 Mar 2013 02:18:47 +0000
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 6.2 \(1499\))
Subject: Re: USB3 3TB HDD boot
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <51359D36.1040105@gmail.com>
Date: Thu, 14 Mar 2013 20:18:46 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <4C3F5BBE-86BD-488F-A5FE-9D834B428189@colorremedies.com>
References: <CAN+r_45iPQV6yKAopDX4L5i3-E3AOttVtsYSzWz9dRZ0nsYQoQ@mail.gmail.com>
	<1360696755.21718.53.camel@pracovna>
	<CAN+r_44uOX0WarOGAu8XhbyZUfEohxzSBScB+it_woKUR0sfoQ@mail.gmail.com>
	<20130304191935.GF20462@csclub.uwaterloo.ca>
	<5134F71F.1040300@gmail.com>
	<20130304194307.GJ20462@csclub.uwaterloo.ca>
	<DA9F8AC9-ACE8-4028-A3C6-A699F0402B7E@colorremedies.com>
	<51359D36.1040105@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1499)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=comcast.net;
	s=q20121106; t=1363313928;
	bh=jmAh8xRILg7ejpY7l0+bYwYDBIOKrgDEyvPhLEqAiuo=;
	h=Received:Received:Content-Type:Mime-Version:Subject:From:Date:
	Message-Id:To;
	b=fvzuvNT1irOyiSTkjtN4UNw2RiyvqPMct+Bh2XsbD6TBuRvoKnCsZAhAasTsHX0o4
	d/YUDeW3I9UL89iVYx/VuByBEAiqkyGGn1PAUAJpWuo7AXkB8QA69tp6JXsvynTNcV
	FnLNTepv66sBzmq3776aZHfvBArtkvi9OpKWEUl6AvOYDZq4Zchy4lqHyPgmpYWUPi
	uTHUWoJ9sXoOV7sxd0LpPnBXJoWmygIMvMzMueBGm6KxHYIfXqqaDbGuXP97jkyJ+H
	vizvSJhiuncTDFLiA4FhaMwCpvpXqSPuGEol2PjgpC3RazKiAGEhiMGNecHz8f45M2
	ZvpDcrqia/Cnw==
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 76.96.30.32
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
X-List-Received-Date: Fri, 15 Mar 2013 02:18:53 -0000


On Mar 5, 2013, at 12:22 AM, Vladimir '=CF=86-coder/phcoder' Serbinenko =
<phcoder@gmail.com> wrote:

> On 05.03.2013 00:16, Chris Murphy wrote:
>=20
>>=20
>> On Mar 4, 2013, at 12:43 PM, "Lennart Sorensen" =
<lsorense@csclub.uwaterloo.ca> wrote:
>>=20
>>> On Mon, Mar 04, 2013 at 08:33:51PM +0100, Vladimir =
'=CF=86-coder/phcoder' Serbinenko wrote:
>>>> Not necessarily. 3T drives often use msdos, just with 4K sectors =
which
>>>> increases the range of msdos to 16T.
>>>=20
>>> Hmm, I suppose that would work.  I have never seen one that did that =
yet,
>>> but I don't have that many 3TB drives either.
>>=20
>> I wonder what the BIOS does when it "asks" the drive for LBA 0, and =
receives 4096 bytes instead of 512 bytes.
>=20
> It doesn't get that far. Most likely it bails out after reading SCSI
> descriptor.

I have anecdotal evidence these drives are now in the wild. Mac user =
with a new 3TB Seagate USB 3 external drive:
Device / Media Name:      Seagate Backup+ Desk Media

This is not very descriptive. But when I ask the user to display the GPT =
with gdisk, there's normal output, except for this line:
Logical sector size: 4096 bytes

Next, when I have him report the result from:
sudo dd if=3D/dev/disk3 count=3D2 2>/dev/null | hexdump -C

The 1st 512 bytes reported is the PMBR, but the 2nd 512 bytes is =
garbage, not the GPT header as expected.

When this drive is connected to the computer and he tries to boot =
Windows, the system hangs at a black screen. That's kinda =
interesting/concerning, if even CSM-BIOS implementations on recent EFI =
firmware can have problems with such drives.


Chris Murphy=

