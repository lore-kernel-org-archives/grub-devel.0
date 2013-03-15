Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UGX2W-0000LV-IC
	for mharc-grub-devel@gnu.org; Fri, 15 Mar 2013 11:59:28 -0400
Received: from eggs.gnu.org ([208.118.235.92]:55353)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1UGX2T-0000Hv-QZ
	for grub-devel@gnu.org; Fri, 15 Mar 2013 11:59:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1UGX2R-00024T-Js
	for grub-devel@gnu.org; Fri, 15 Mar 2013 11:59:25 -0400
Received: from qmta14.emeryville.ca.mail.comcast.net ([76.96.27.212]:53976)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1UGX2R-00024E-B9
	for grub-devel@gnu.org; Fri, 15 Mar 2013 11:59:23 -0400
Received: from omta21.emeryville.ca.mail.comcast.net ([76.96.30.88])
	by qmta14.emeryville.ca.mail.comcast.net with comcast
	id BrhK1l0011u4NiLAErzMty; Fri, 15 Mar 2013 15:59:21 +0000
Received: from mingisapsycho.hsd1.co.comcast.net ([24.9.205.42])
	by omta21.emeryville.ca.mail.comcast.net with comcast
	id BrzK1l00V0vQSkg8hrzLq5; Fri, 15 Mar 2013 15:59:21 +0000
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Mac OS X Mail 6.2 \(1499\))
Subject: Re: USB3 3TB HDD boot
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <20130315145129.GA1271@csclub.uwaterloo.ca>
Date: Fri, 15 Mar 2013 09:59:22 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <318BCF38-E9A6-4AE3-907B-21F22CC00A4B@colorremedies.com>
References: <1360696755.21718.53.camel@pracovna>
	<CAN+r_44uOX0WarOGAu8XhbyZUfEohxzSBScB+it_woKUR0sfoQ@mail.gmail.com>
	<20130304191935.GF20462@csclub.uwaterloo.ca>
	<5134F71F.1040300@gmail.com>
	<20130304194307.GJ20462@csclub.uwaterloo.ca>
	<DA9F8AC9-ACE8-4028-A3C6-A699F0402B7E@colorremedies.com>
	<51359D36.1040105@gmail.com>
	<4C3F5BBE-86BD-488F-A5FE-9D834B428189@colorremedies.com>
	<20130315063812.4b84a40f@opensuse.site>
	<F2178D57-BC75-441E-A02C-7CF32A94C0FB@colorremedies.com>
	<20130315145129.GA1271@csclub.uwaterloo.ca>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1499)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=comcast.net;
	s=q20121106; t=1363363161;
	bh=jIOCK5ldt69RFYFujQiuNpZrTXpOX7g8nIZjUpPvQNs=;
	h=Received:Received:Content-Type:Mime-Version:Subject:From:Date:
	Message-Id:To;
	b=m9H4S92xp6ObFMIdAxbHnA7aviC3o9QFBAjZxRTaP8nM+izLtToHmybKSHdinpIsi
	f8OSUR0hArB0jlPxoNt/UwSf1dq18+HZ4fYxHU54ZALdOLdO6zdamALZwl2FXVqzHI
	AS6y3hGxUShurEBHB8gOMa2NJfQX96ag6wiMhxy/hKRjcrFyqoQ6aNx/WRnA8ukD5k
	nR5afJ5XypUsokA5GDokrDkzcPXz+6jRFGqg/Rcdq++wgxIyfB8nxDahr/PSw4AZhv
	IJgOB9mdjJPze2VzAiJwQLcxrbUCaRgnK6n74q1ysaKK2qaaJaCBagdrd4lwvEt+Tb
	ReAInqsFaV1yg==
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 76.96.27.212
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
X-List-Received-Date: Fri, 15 Mar 2013 15:59:27 -0000


On Mar 15, 2013, at 8:51 AM, Lennart Sorensen =
<lsorense@csclub.uwaterloo.ca> wrote:

> On Thu, Mar 14, 2013 at 08:56:18PM -0600, Chris Murphy wrote:
>> Right, for a 4Kn drive, to read LBA 1 and get the GPT header I'd =
need:
>>=20
>> sudo dd if=3D/dev/disk3 skip=3D8 count=3D1 2>/dev/null | hexdump -C
>=20
> Wouldn't using 'bs=3D4096' make things simpler and more obvious?

How would it?

These structures are still predicated on a 512 byte block. The MBR is =
always 512 bytes, but on a 4096/4096 4Kn drive, LBA 0 is 4096 bytes. So =
if I don't want to see 3584 bytes of useless garbage, I can't set the dd =
block size to 4096, or I get extra information.

If I want to see just the GPT header, which while only ~92 bytes, by =
spec it gets its own sector, there's far less superfluous information =
using a bs of 512 bytes than 4096 bytes.


Chris Murphy=

