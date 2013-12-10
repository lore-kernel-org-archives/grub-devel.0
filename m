Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VqCZ3-0002H5-Vd
	for mharc-grub-devel@gnu.org; Mon, 09 Dec 2013 20:56:45 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60309)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VqCYv-0002Gi-Bw
	for grub-devel@gnu.org; Mon, 09 Dec 2013 20:56:44 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VqCYo-0001nC-0Z
	for grub-devel@gnu.org; Mon, 09 Dec 2013 20:56:37 -0500
Received: from [50.115.112.57] (port=38671 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VqCYn-0001lg-NX
	for grub-devel@gnu.org; Mon, 09 Dec 2013 20:56:29 -0500
Received: from c-50-183-15-223.hsd1.co.comcast.net ([50.183.15.223]:63092
	helo=[192.168.1.145])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.82) (envelope-from <lists@colorremedies.com>)
	id 1VqCYj-003ytM-V3
	for grub-devel@gnu.org; Mon, 09 Dec 2013 18:56:26 -0700
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: grub mishandles corrupt/missing primary GPT
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <52A66678.4040900@gmail.com>
Date: Mon, 9 Dec 2013 18:56:24 -0700
Content-Transfer-Encoding: quoted-printable
Message-Id: <F5C8E1D9-8D4A-4821-8357-935278865600@colorremedies.com>
References: <9DB3EF6D-6E26-4A9F-BB2D-07CCEF378D7A@colorremedies.com>
	<52687CC7.4010605@gmail.com> <52A5E1A1.3000103@ubuntu.com>
	<52A5E7A2.6060104@gmail.com>
	<50736662-98F2-4F6B-AC7F-E93885391F26@colorremedies.com>
	<52A66678.4040900@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1510)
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
X-List-Received-Date: Tue, 10 Dec 2013 01:56:44 -0000


On Dec 9, 2013, at 5:55 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko =
<phcoder@gmail.com> wrote:

> On 10.12.2013 01:11, Chris Murphy wrote:
>>=20
>> Technically if the alternate is invalid by being in the wrong =
location (either end of disk or where the primary header says it should =
be located), and the header is also invalid because the header is =
corrupt, then the disk has an invalid GPT. So long as GRUB knows a valid =
MBR without an 0xEE entry means any found GPT is stale (or rather, =
simply doesn't go looking for the GPT), it seems possibly reasonable for =
GRUB to blindly use the primary partition table. If it fails, it fails, =
even if it's unfortunate there's no fallback to a valid alternate GPT.
> It's already the case.
> Probably the real remaining points are:
> - Should we use backup headers under some conditions?

It would be nice. But if not by validating at least the table checksum, =
how? I don't know how big the CRC32 code is in comparison to code needed =
to evaluate the table some with some heuristic approach. Also it seems =
like a bit flip of the most important partition data, the needed =
partition's start sector value (is the end value needed?) is a really =
rare case. The more likely scenario is some software alters the GPT and =
has a bad write or crash at that moment, in which case the cause of boot =
failure isn't a complete mystery.

> - Should msdos partitions be visible? Always? When it's not a PMBR? Or
> when GPT is corrupt?

I suggest parsing LBA 0 first for a conventional MBR, if it is, don't =
even parse LBA1 looking for a GPT. If the MBR is either hybrid or PMBR, =
then parse the GPT. I don't think it's a good idea to get into a case =
where GRUB looks at both MBR and GPT and has to figure out which =
partitions to honor or ignore if they aren't in sync. Even in the =
constrained Apple OS X Boot Camp implementation there has been a lot of =
data loss due to missteps in interpreting hybrid MBRs.


>> So maybe it can be argued the firmware has a role to play in fixing =
up GPT? Or maybe this is a hideously bad idea for firmware, which as we =
know is slightly less than massively bug ridden, to have such write =
privileges to the disk.
>>=20
> Firmware writing to disk without being explicitly asked for it is a
> bugware or spyware.


Yes I definitely find this really interesting behavior. If the firmware =
does have the ability to write, I wonder if an arbitrary EFI application =
could have write permission? If so, it seems like a potentially huge =
attack vector. I don't see what else could be repairing the GPT: =
computer firmware, SSD firmware, GRUB, linux kernel. I think GRUB and =
linux are out, otherwise one of them would have fixed the GPT on other =
hardware that used an identical installation source.


Chris Murphy=

