Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VqAva-0006in-V2
	for mharc-grub-devel@gnu.org; Mon, 09 Dec 2013 19:11:54 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53138)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VqAvR-0006iA-5S
	for grub-devel@gnu.org; Mon, 09 Dec 2013 19:11:52 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VqAvJ-0005lw-RH
	for grub-devel@gnu.org; Mon, 09 Dec 2013 19:11:45 -0500
Received: from [50.115.112.57] (port=11419 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VqAvJ-0005kE-HD
	for grub-devel@gnu.org; Mon, 09 Dec 2013 19:11:37 -0500
Received: from c-50-183-15-223.hsd1.co.comcast.net ([50.183.15.223]:62825
	helo=[192.168.1.145])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.82) (envelope-from <lists@colorremedies.com>)
	id 1VqAvF-003Qdp-23
	for grub-devel@gnu.org; Mon, 09 Dec 2013 17:11:33 -0700
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: grub mishandles corrupt/missing primary GPT
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <52A5E7A2.6060104@gmail.com>
Date: Mon, 9 Dec 2013 17:11:30 -0700
Content-Transfer-Encoding: quoted-printable
Message-Id: <50736662-98F2-4F6B-AC7F-E93885391F26@colorremedies.com>
References: <9DB3EF6D-6E26-4A9F-BB2D-07CCEF378D7A@colorremedies.com>
	<52687CC7.4010605@gmail.com> <52A5E1A1.3000103@ubuntu.com>
	<52A5E7A2.6060104@gmail.com>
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
X-List-Received-Date: Tue, 10 Dec 2013 00:11:53 -0000


On Dec 9, 2013, at 8:54 AM, Vladimir '=CF=86-coder/phcoder' Serbinenko =
<phcoder@gmail.com> wrote:

> On 09.12.2013 16:28, Phillip Susi wrote:
>> On 10/23/2013 9:49 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko =
wrote:
>>> partmap module is size-critical and CRC32 verification is pretty
>>> big. There are 3 problems with backup header:
>>=20
>> The grub core no longer fits in 63 sectors in all but the most =
trivial
>> configurations as it is,
> Not true. I've checked: all configs not involving compressed fs or
> diskfilter fit in 31K.
>> and a 2048 sector embed area has been
>> standard now for several years, so I don't think size is a problem.
>>=20
> We're speaking abut GPT, nothing to do with MBR embed area.
>=20
> My problem with that is that it increases complexity a lot in =
currently
> simple code.
> And also I had experience with backup header out of place due to disk
> reconfiguration and primary header corrupted but still well enough to
> have valid partitions. I could boot this system by using "gpt" linux
> option. With proposed changes this system would become unbootable.

Technically if the alternate is invalid by being in the wrong location =
(either end of disk or where the primary header says it should be =
located), and the header is also invalid because the header is corrupt, =
then the disk has an invalid GPT. So long as GRUB knows a valid MBR =
without an 0xEE entry means any found GPT is stale (or rather, simply =
doesn't go looking for the GPT), it seems possibly reasonable for GRUB =
to blindly use the primary partition table. If it fails, it fails, even =
if it's unfortunate there's no fallback to a valid alternate GPT.

Maybe someone could argue it's a security problem for an invalid GPT =
being used despite being invalid?

Also, I have some evidence that newer Apple EFI firmware are repairing =
these cases. I have one older computer that I can consistently corrupt, =
and it remains corrupted through boot, even to the degree the (linux) =
kernel face plants by default if the primary header or table is corrupt, =
unless the gpt kernel parameter is used. Yet a newer computer boots =
without the kernel complaining, and upon startup completion the GPT is =
fixed. Identically performed installations were performed in those =
cases.

So maybe it can be argued the firmware has a role to play in fixing up =
GPT? Or maybe this is a hideously bad idea for firmware, which as we =
know is slightly less than massively bug ridden, to have such write =
privileges to the disk.


Chris Murphy=

