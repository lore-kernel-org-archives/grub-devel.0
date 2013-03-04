Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UCfav-0000tC-6T
	for mharc-grub-devel@gnu.org; Mon, 04 Mar 2013 19:19:01 -0500
Received: from eggs.gnu.org ([208.118.235.92]:43053)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1UCfar-0000sE-K9
	for grub-devel@gnu.org; Mon, 04 Mar 2013 19:18:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1UCfap-0008Uj-Tt
	for grub-devel@gnu.org; Mon, 04 Mar 2013 19:18:57 -0500
Received: from [50.115.112.57] (port=16615 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1UCfap-0008UG-Kw
	for grub-devel@gnu.org; Mon, 04 Mar 2013 19:18:55 -0500
Received: from c-24-9-205-42.hsd1.co.comcast.net ([24.9.205.42]:59742
	helo=mingisapsycho.hsd1.co.comcast.net)
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.80) (envelope-from <lists@colorremedies.com>)
	id 1UCecW-00182y-92
	for grub-devel@gnu.org; Mon, 04 Mar 2013 16:16:36 -0700
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 6.2 \(1499\))
Subject: Re: USB3 3TB HDD boot
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <20130304194307.GJ20462@csclub.uwaterloo.ca>
Date: Mon, 4 Mar 2013 16:16:37 -0700
Content-Transfer-Encoding: quoted-printable
Message-Id: <DA9F8AC9-ACE8-4028-A3C6-A699F0402B7E@colorremedies.com>
References: <CAN+r_45iPQV6yKAopDX4L5i3-E3AOttVtsYSzWz9dRZ0nsYQoQ@mail.gmail.com>
	<1360696755.21718.53.camel@pracovna>
	<CAN+r_44uOX0WarOGAu8XhbyZUfEohxzSBScB+it_woKUR0sfoQ@mail.gmail.com>
	<20130304191935.GF20462@csclub.uwaterloo.ca>
	<5134F71F.1040300@gmail.com>
	<20130304194307.GJ20462@csclub.uwaterloo.ca>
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
X-List-Received-Date: Tue, 05 Mar 2013 00:18:59 -0000


On Mar 4, 2013, at 12:43 PM, "Lennart Sorensen" =
<lsorense@csclub.uwaterloo.ca> wrote:

> On Mon, Mar 04, 2013 at 08:33:51PM +0100, Vladimir '=CF=86-coder/phcoder=
' Serbinenko wrote:
>> Not necessarily. 3T drives often use msdos, just with 4K sectors =
which
>> increases the range of msdos to 16T.
>=20
> Hmm, I suppose that would work.  I have never seen one that did that =
yet,
> but I don't have that many 3TB drives either.

I wonder what the BIOS does when it "asks" the drive for LBA 0, and =
receives 4096 bytes instead of 512 bytes. I'd think the BIOS would have =
to tolerate receiving 8x the data. I didn't know 4Kn drives were =
shipping yet. I'm not finding anything remotely recent about this when =
googling it.

Chris Murphy=

