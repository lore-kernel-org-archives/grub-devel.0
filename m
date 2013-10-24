Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VZPUB-0002le-Hs
	for mharc-grub-devel@gnu.org; Thu, 24 Oct 2013 14:18:19 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58217)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VZPU4-0002kS-Hz
	for grub-devel@gnu.org; Thu, 24 Oct 2013 14:18:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VZPTy-0004Z8-2B
	for grub-devel@gnu.org; Thu, 24 Oct 2013 14:18:12 -0400
Received: from [50.115.112.57] (port=48022 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VZPTx-0004Xr-Pk
	for grub-devel@gnu.org; Thu, 24 Oct 2013 14:18:06 -0400
Received: from c-67-165-243-162.hsd1.co.comcast.net ([67.165.243.162]:56844
	helo=[192.168.1.126])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.80.1) (envelope-from <lists@colorremedies.com>)
	id 1VZPTr-003FST-Pi
	for grub-devel@gnu.org; Thu, 24 Oct 2013 12:18:00 -0600
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: grub mishandles corrupt/missing primary GPT
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <20131024133902.GS13097@csclub.uwaterloo.ca>
Date: Thu, 24 Oct 2013 12:17:56 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <01317010-522C-4C11-9105-0D536426EE36@colorremedies.com>
References: <9DB3EF6D-6E26-4A9F-BB2D-07CCEF378D7A@colorremedies.com>
	<52687CC7.4010605@gmail.com>
	<6400C778-E3A3-42FD-ABF7-E15DF635FC40@colorremedies.com>
	<20131024133902.GS13097@csclub.uwaterloo.ca>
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
X-List-Received-Date: Thu, 24 Oct 2013 18:18:18 -0000


On Oct 24, 2013, at 7:39 AM, "Lennart Sorensen" =
<lsorense@csclub.uwaterloo.ca> wrote:

> On Wed, Oct 23, 2013 at 09:07:21PM -0600, Chris Murphy wrote:
>> While technically a violation of the UEFI spec, I think this can be =
worked around by considering the disk GPT if the first entry in the MBR =
is type 0xEE. I don't know of a hybrid MBR implementation where an entry =
other than the first is 0xEE.=20
>=20
> Well everyone other than Microsoft seems to understand how useful =
support
> for hybrid setups can be and hence support them.

Support is a very strong word. They're basically a craptastic workaround =
for prior unfortunate choices.

Apple uses them, it hardly supports them. Their tools routinely nuke =
hybrid MBRs in favor of PMBRs rendering the secondary OS unbootable; if =
the MBR and GPT aren't sync'd, they will bone the correct MBR with wrong =
GPT information, rendering the secondary OS unbootable and data =
inaccessible. And it does this silently.

I think it's OK to tiptoe around hybrid MBRs, and do something sensible, =
if possible. Supporting them is out of scope because there's no standard =
or agreed upon way to interpret them.



>=20
>> But if there is no 0xEE entry at all, this is identical to a formerly =
GPT disk repartitioned as MBR by a utility that doesn't know anything =
about GPT, and thus doesn't erase the stale GPT data - and therefore =
must be treated as MBR.
>=20
> That is true.  That does not mean there must ONLY be a 0xEE entry.

Well, there must be only an 0xEE entry to treat the disk as a pure GPT =
disk.

Once there's 0xEE and 1-3 additional entries, it's a hybrid logic, very =
few combinations of which are sane. When the MBR and GPT don't agree =
with each other, which on Macs is actually somewhat common once you've =
used Bootcamp Assistant, because users think it's OK to resize OS X =
volumes in OS X Disk Utility, and then use free space to either create =
an additional OS X partition, or grow an existing Windows partition from =
within Windows. Oops, now the MBR and GPT don't agree with each other, =
so which one is correct? Well, it's ambiguous.

With a few exceptions, there's actually no way to know what's correct, =
which is why hybrid MBRs are ultimately shit. But again, I'm fine =
dodging piles of crap rather than cleaning up other people's messes.

>=20
> I do wonder how Windows handles booting with a corrupt primary GPT.
> Would you happen to know? (A quick google search didn't find an answer
> to the question unfortunately).

I haven't tested it because I don't have a UEFI machine here, only Apple =
EFI. So I'm stuck with CSM-BIOS mode booting of Windows, which means it =
will only use MBR. I haven't figured out UEFI within qemu/kvm, and if =
that can boot Windows in UEFI mode.



>=20
>> The UEFI spec says "Software should ask a user for confirmation =
before restoring the primary GPT" and yet it also requires the =
unspecified software fix the primary GPT if corrupt. The spec actually =
uses the word "must". So per usual, the spec has rather lofty demands.
>=20
> So it must fix it after asking the user for confirmation?

Yes it's just being silly. But the take away is that (partitioning) =
tools are behaving wrongly if they understand GPT, yet ignore or can't =
fix problems with either GPT. The spec only says software, it doesn't =
specify what software, so I'm assuming partitioning tools. Obviously the =
kernel is software, but it's not in a position to ask the user anything.

Chris Murphy=

