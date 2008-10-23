Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KssiF-0007XZ-8d
	for mharc-grub-devel@gnu.org; Thu, 23 Oct 2008 01:26:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KssiD-0007WY-R2
	for grub-devel@gnu.org; Thu, 23 Oct 2008 01:26:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KssiC-0007V8-19
	for grub-devel@gnu.org; Thu, 23 Oct 2008 01:26:21 -0400
Received: from [199.232.76.173] (port=36025 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KssiB-0007Uz-Pl
	for grub-devel@gnu.org; Thu, 23 Oct 2008 01:26:19 -0400
Received: from c60.cesmail.net ([216.154.195.49]:46750)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1KssiB-0000Jx-Cp
	for grub-devel@gnu.org; Thu, 23 Oct 2008 01:26:19 -0400
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 23 Oct 2008 01:26:01 -0400
Received: from pool-96-227-17-203.phlapa.east.verizon.net
	(pool-96-227-17-203.phlapa.east.verizon.net [96.227.17.203]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Thu, 23 Oct 2008
	01:25:58 -0400
Message-ID: <20081023012558.mlk1yefps0ws4k4c-cebfxv@webmail.spamcop.net>
Date: Thu, 23 Oct 2008 01:25:58 -0400
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>, Hollis Blanchard
	<hollisb@us.ibm.com>
References: <1224622323.31194.81.camel@localhost.localdomain>
	<1224626697.3267.19.camel@dv>
	<1224628806.31194.99.camel@localhost.localdomain>
In-Reply-To: <1224628806.31194.99.camel@localhost.localdomain>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: Manoel <mrabran@linux.vnet.ibm.com>,
	Carlos Roberto do Nascimento Costa <crncosta@linux.vnet.ibm.com>
Subject: Re: PPC64
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 23 Oct 2008 05:26:22 -0000

Quoting Hollis Blanchard <hollisb@us.ibm.com>:

> On Tue, 2008-10-21 at 18:04 -0400, Pavel Roskin wrote:
>>
>> util/ieee1275/grub-install.in is not suitable for PowerPC.
>
> It worked great for me. :)

OK, I should have said that it's not suitable as a drop-in replacement =20
for yaboot on PowerMACs.

>> It assumes that /boot is on the HFS boot partition.
>
> I documented the partitioning assumptions it uses:
> http://grub.enbug.org/TestingOnPowerPC

Actually, that page doesn't mention grub-install at all.  It suggests =20
merging all modules with the core and installing it on the boot =20
partition.

>> It's not the case for Fedora
>> and perhaps any distro.  The HFS boot partition is not mounted and
>> should be accessed by hfstools.  The modules should be installed
>> under /boot/grub.  The path to /boot/grub should be embedded into the
>> core image.  We have support for embedding the default module path now.
>> We need a better script that would not put all modules on the short HFS
>> boot partition.  Considering that the SPARC port is defunct, I would
>> just rewrite util/ieee1275/grub-install.in.
>
> The "boot partition" is an unnecessary hack instituted by a particularly
> opinionated ybin developer, and a great inconvenience. It's ridiculous
> to have scripts to copy and convert yaboot.conf files into a "secret"
> partition, especially since the bootloader is perfectly capable of
> discovering files at run time (unlike lilo, where the ybin model came
> from). Also, have you looked at those scripts? <shudder>

I don't quite understand what you mean here.  I don't care where =20
yaboot looks for its configuration files.  I mean that GRUB should not =20
rely on the kernel support for HFS and that the HFS boot partition =20
should be used sparingly (it's a separate question whether yaboot does =20
the best effort, but yaboot is small).

> On IBM POWER servers, there is no HFS partition at all. Instead, there
> is a "raw" partition onto which you dd an ELF file. Firmware loads the
> whole thing into memory and jumps at offset 0. Traditionally, yaboot is
> installed there, and when it runs it does a shoddy job of trying to walk
> the (DOS) partition table, searching for /etc/yaboot.conf.
>
> Once GRUB replaces yaboot/ybin we can happily wave both of these
> anachronisms goodbye. Firmware on both systems is fully capable of
> loading ELF files from a filesystem, and since it's on a filesystem
> there is no need to embed anything or search anywhere: all files
> (grub.cfg and the modules) should be placed adjacent to the executable.

Actually, I would prefer all files that don't have to be on HFS or on =20
the raw partition to be on the native partition, so that they can be =20
easily accessed.  That includes grub.cfg.

> As for embedding the path in the executable itself, that's a nice idea
> until you copy the executable to another system or move your hard disk
> to another system where devices have different Open Firmware paths and
> aliases. Another big pain point is building bootable CDs, since these
> also unfortunately cannot make assumptions about the Open Firmware
> devices available.

We can use UUIDs now.  That should alleviate most issues.

> Just put all the files in the same directory on a real filesystem and be
> happy. I know I am. :)

I'm afraid I'm missing something.

Anyway, I think it's too much to ask from users to change the existing =20
partitioning or mount points.  GRUB can be more compatible with both =20
its i386 implementation and with yaboot by keeping modules in =20
/boot/grub on ext2 or another native filesystem and placing the =20
minimal core to the machine specific boot partition (whether it's HFS =20
or raw or something else).

The goal of my previous message was to list the issues I ran into.  =20
Inability to use grub-install as is was one of them, and it has not =20
been addressed.

--=20
Regards,
Pavel Roskin


