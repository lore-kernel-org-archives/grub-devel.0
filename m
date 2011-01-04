Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PZulH-0001sz-FO
	for mharc-grub-devel@gnu.org; Mon, 03 Jan 2011 19:28:27 -0500
Received: from [140.186.70.92] (port=46583 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PZulF-0001ss-IO
	for grub-devel@gnu.org; Mon, 03 Jan 2011 19:28:26 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1PZulE-0005xQ-6g
	for grub-devel@gnu.org; Mon, 03 Jan 2011 19:28:25 -0500
Received: from rcsinet10.oracle.com ([148.87.113.121]:60872)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1PZulD-0005uN-Sf
	for grub-devel@gnu.org; Mon, 03 Jan 2011 19:28:24 -0500
Received: from rcsinet13.oracle.com (rcsinet13.oracle.com [148.87.113.125])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.2) with ESMTP id
	p040RsTR010698
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Tue, 4 Jan 2011 00:27:56 GMT
Received: from acsmt353.oracle.com (acsmt353.oracle.com [141.146.40.153])
	by rcsinet13.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	p03NtHdB015389; Tue, 4 Jan 2011 00:27:53 GMT
Received: from abhmt019.oracle.com by acsmt354.oracle.com
	with ESMTP id 895605321294100791; Mon, 03 Jan 2011 16:26:31 -0800
Received: from [192.168.2.5] (/71.254.183.228)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Mon, 03 Jan 2011 16:26:30 -0800
References: <4D1FBA58.7040408@nac.net> <20110101235739.GA15590@riva.ucam.org>
	<20110102001459.GD9915@einval.com>
	<20110102181808.GD15590@riva.ucam.org>
	<20110102224150.GH9915@einval.com>
	<20110103001300.GF15590@riva.ucam.org>
	<20110104000653.GA11198@riva.ucam.org>
In-Reply-To: <20110104000653.GA11198@riva.ucam.org>
Mime-Version: 1.0 (iPhone Mail 8C148)
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=us-ascii
Message-Id: <8092666B-507B-4C9C-A673-2328D7A9089F@oracle.com>
X-Mailer: iPhone Mail (8C148)
From: Seth Goldberg <seth.goldberg@oracle.com>
Date: Mon, 3 Jan 2011 16:26:25 -0800
To: The development of GNU GRUB <grub-devel@gnu.org>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>, Nuutti Kotivuori <naked@iki.fi>,
	"P. J. McDermott" <pjm@nac.net>,
	"594967@bugs.debian.org" <594967@bugs.debian.org>,
	Steve McIntyre <steve@einval.com>,
	"David A. Greene" <greened@obbligato.org>,
	Matt Zagrabelny <mzagrabe@d.umn.edu>
Subject: Re: Bug#594967: Bug #594967: [poulsbo] grub-pc Hangs After "Welcome
	to GRUB!"
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 04 Jan 2011 00:28:26 -0000



On Jan 3, 2011, at 4:06 PM, Colin Watson <cjwatson@debian.org> wrote:

> On Mon, Jan 03, 2011 at 12:13:01AM +0000, Colin Watson wrote:
>> On Sun, Jan 02, 2011 at 10:41:50PM +0000, Steve McIntyre wrote:
>>> 2.iso:
>>>=20
>>>  goes all the way through to bus ff and returns to a grub prompt
>>=20
>> This is interesting and suggests a measure of coincidence.  What that
>> patch did was skip remaining functions on a device that doesn't
>> implement function 0, taking that as an indication that it doesn't
>> exist.  This was based on:
>>=20
>>  http://en.wikipedia.org/wiki/PCI_configuration_space#Bus_enumeration
>>=20
>> Vladimir, are you OK with this change to trunk?
>>=20
>> 2011-01-02  Colin Watson  <cjwatson@ubuntu.com>
>>=20
>>    * grub-core/bus/pci.c (grub_pci_iterate): Skip remaining functions
>>    on devices that do not implement function 0.
>=20
> I've applied this patch to trunk following an ack from Vladimir on IRC.
> I'll prepare an updated package for unstable shortly.
>=20
>> Nevertheless, I'm not confident that this will fix the problem on all
>> machines, so I would like to sort out the bridge handling as well.
>=20
> This may be more complicated than I thought.  Seth Goldberg pointed out
> that my approach fails to deal with peer host bridges correctly (i.e.
> cases where there are multiple trees, not just a single one rooted at
> bus 0).  Linux deals with this by asking the PCI BIOS for the last bus
> number, but at this point things get complicated as you have to do
> things in different ways for different firmware.
>=20

  The proper way to do this on modern systems is to traverse the system's [D=
SDT/SSDT] ACPI tables looking for Device objects with the host bridge HID/CI=
D and evaluate the BBN object (which can be a method), if it exists (which i=
t must if there are multiple host bridges).  Since grub2 does not have a ful=
l ACPI interpreter (pulling in Intel's acpica would work ;), though the lice=
nse may force it to be a grub-extra), going that route with anything less wo=
uld never cover all systems' BBNs, so PCI BIOS would be simplest.  Things ge=
t a bit more complicated when a system has multiple PCI segments (i.e.: usin=
g the MCFG table, MMIO addresses that may be >4G, etc.), but that can be tac=
kled later.

  --S



> I am inclined to try the first piece alone and see how this works out,
> and if we can fix the affected systems by just probing function 0 on
> every device on every bus then let it stand at that, even if it feels
> less elegant.  Inventing new piles of infrastructure to handle a case
> I'm unsure about in a subsystem I don't know well isn't my idea of a
> good time.
>=20
> --=20
> Colin Watson                                       [cjwatson@debian.org]
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel

