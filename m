Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1V6Od9-0004wE-D0
	for mharc-grub-devel@gnu.org; Mon, 05 Aug 2013 13:31:39 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56945)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <chris@colorremedies.com>) id 1V6Od0-0004q4-Ji
	for grub-devel@gnu.org; Mon, 05 Aug 2013 13:31:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <chris@colorremedies.com>) id 1V6Oct-0002S7-Ad
	for grub-devel@gnu.org; Mon, 05 Aug 2013 13:31:30 -0400
Received: from [50.115.112.57] (port=46869 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <chris@colorremedies.com>) id 1V6Oct-0002RO-1C
	for grub-devel@gnu.org; Mon, 05 Aug 2013 13:31:23 -0400
Received: from c-67-165-243-162.hsd1.co.comcast.net ([67.165.243.162]:60051
	helo=[192.168.1.126])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.80.1) (envelope-from <chris@colorremedies.com>)
	id 1V6O3v-001cOq-DH
	for grub-devel@gnu.org; Mon, 05 Aug 2013 10:55:15 -0600
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 6.5 \(1508\))
Subject: Re: Why special linux code in grub2/util/grub-setup.c
From: Chris Murphy <chris@colorremedies.com>
In-Reply-To: <51F195D2.1070007@gmail.com>
Date: Mon, 5 Aug 2013 10:55:13 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <3EE519E1-EDE9-4D41-B510-B7BD729E915F@colorremedies.com>
References: <8513f87fd2e877871174acaf00583071.squirrel@bubecks.de>
	<51DFAAB0.2040908@gmail.com> <51DFF9EC.7010801@bubecks.de>
	<51F14448.2050103@gmail.com> <51F17F1E.4050400@bubecks.de>
	<51F195D2.1070007@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1508)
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
X-List-Received-Date: Mon, 05 Aug 2013 17:31:38 -0000

Summary: a way for grub-install to support installation to a partition =
when formatted ext[234], without --force and blocklists.


On Jul 25, 2013, at 3:17 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko =
<phcoder@gmail.com> wrote:
>>=20
>> The embedding zone is not accessible and could not be changed. This
>> ensure, that block lists keep stable.
>>=20
>> If you want to change the content, then you have to install a new =
file
>> using IOCTL (and you will get back the previous embedded file in =
exchange).
>>=20
> That's a problem since the old zone will stay here and it's one of big =
vectors of problems with blocklists. This approach actually *ensures* =
that blocklist will *change* every time so it makes some simultaneous =
installations impossible and will create an illusion that any lingering =
bootsector is still active. Better way would be:
> 1) have a way to reserve some space, near the beginning. E.g. IOCTL =
CREATE_EMBEDDING_ZONE with argument size=3D5M (number coming from my =
draft on LVM zones). This has to have synchronous semantics. Blocklist =
is fixed after this operation.
> 2) A way to retrieve its blocklist
> 3) A way to overwrite parts of its contents in a way that ensures =
bypassing journal, COW, compression, encryption, hyperspace or any other =
advanced features.

5MB? The current BIOS Boot is 1MB. And the Btrfs pad is 64KB. Are these =
still sufficient?

I'm uncertain of the scope, but the following bug indicates potentially =
widespread use of LBA 36 as a start LBA by Dell, which leaves a totally =
insufficiently sized MBR gap to install GRUB:

https://bugzilla.redhat.com/show_bug.cgi?id=3D986431

It seems there should be a way to accommodate this automagically by any =
installer, presently they'll fail when installing to the disk device, =
i.e. /dev/sda, where --force isn't applicable. It seems there'd need to =
be a test for a sufficiently large MBR gap, and if not fallback to a way =
to embed into a boot partition.


Chris Murphy=

