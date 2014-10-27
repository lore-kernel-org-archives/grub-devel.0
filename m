Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Xieto-0000uA-Hl
	for mharc-grub-devel@gnu.org; Mon, 27 Oct 2014 03:39:32 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39665)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Xietk-0000ss-NE
	for grub-devel@gnu.org; Mon, 27 Oct 2014 03:39:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Xietj-0007yl-Gc
	for grub-devel@gnu.org; Mon, 27 Oct 2014 03:39:28 -0400
Received: from mail-qc0-x234.google.com ([2607:f8b0:400d:c01::234]:40161)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Xietj-0007yZ-Cg
	for grub-devel@gnu.org; Mon, 27 Oct 2014 03:39:27 -0400
Received: by mail-qc0-f180.google.com with SMTP id o8so1434794qcw.39
	for <grub-devel@gnu.org>; Mon, 27 Oct 2014 00:39:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=uMi3HlVrqS3Gp1lCvLTJMcov5icdxneyCBtVG5clkAA=;
	b=jtEihbZ8QZDIDNuOCt99Yas/1HS1osIb3nm7lmZp7g/VIBrIhJTTGATRpC8ODiQPtt
	ETXv4LLRpcqBO40WeUqC0mo1gQHCGeSD3Ij1vbpsmiGXtxoTOr8XqBAvIxIFeg6GDIOw
	aGQnRfpVByQLd02eBXSah9oJZml3REjWgjnfumphfm8DWPnCyoY7asxcMQVFVqEDS4ph
	EvwwMbXCSKVUQA3g7Iupklwgu8H6iOalvrhAhruWr/FeOFAmh/w20T6HhWSJ/pMaFZ2B
	Mu8uRqfOz0RjiBg8rAQfy2E4xMt4xi0s7OeViZrIMLrQHcNAioRbdM82YdtCsFFrWbd2
	elUg==
MIME-Version: 1.0
X-Received: by 10.224.5.130 with SMTP id 2mr30625656qav.77.1414395566576; Mon,
	27 Oct 2014 00:39:26 -0700 (PDT)
Received: by 10.140.225.136 with HTTP; Mon, 27 Oct 2014 00:39:26 -0700 (PDT)
In-Reply-To: <316FFE5F-DCA3-49F3-BE9F-82E57514DA55@colorremedies.com>
References: <23F75FF8-A1AA-4BE0-9CB6-1AC8C7F78CD3@colorremedies.com>
	<CAKCeAn80Td8z4jCaCYVei9GX0OgChfkKSO3eg6VpRA1-OzCC4w@mail.gmail.com>
	<B84E13ED-CAA6-42B3-97D1-E3A68A65CCC9@colorremedies.com>
	<20141026095305.6a6adea9@opensuse.site>
	<A86CFE4B-B909-4C7F-A85B-A844C5844BC8@colorremedies.com>
	<316FFE5F-DCA3-49F3-BE9F-82E57514DA55@colorremedies.com>
Date: Mon, 27 Oct 2014 10:39:26 +0300
Message-ID: <CAA91j0XWDG2c8_fCTe6Y-91fz1SwVfsiighNqapcCNmryr1K=Q@mail.gmail.com>
Subject: Re: GRUB booting Mac OS X (xnu)
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c01::234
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
X-List-Received-Date: Mon, 27 Oct 2014 07:39:30 -0000

On Mon, Oct 27, 2014 at 7:06 AM, Chris Murphy <lists@colorremedies.com> wro=
te:
> OK I've got this working. The problem was user error. Explicitly setting =
root is necessary, and I've updated the bug.
> https://savannah.gnu.org/bugs/index.php?42954
>
> So the approach of chainloading Apple's boot.efi is valid. What's needed =
is to consider Recovery HD (Apple Boot partitiontype GUID) to be the partit=
ion searched by os-prober, figure out its UUID so that set root can be done=
 by UUID.
>

Given that xnu loader apparently never worked on native EFI grub, I
think that would be good idea. It does not look like anything needs to
be changed in grub2 though. You will need to modify os-prober to
return efi loader type in this case; grub2 already supports
chainloading EFI binary in 30_os-prober.

You still need to keep current xnu loader (and macosx os-prober type)
for the case of CSM boot though. The simplest way is to emit either
efi or macosx similar to what windows script does. It is not fool
proof, but in practice seems to work - users rarely jump between CSM
to EFI so it is reasonable to expect that they want to boot in the
same mode as is currently used.

> The Apple Boot [1] is used by OS X 10.7 through 10.10, so it's a good sta=
rt point to search for OS X since it won't be anywhere else.
>

give grub device name; it is file system and has UUID right? So it is
going to find it during boot just fine.

> Going forward, any conventional HFS+ partition [2] isn't going to be OS X=
, but instead will be any distribution using mactel boot, since putting gru=
bx64.efi on the FAT32 ESP is *not* picked up by Apple's firmware as a legit=
 bootloader. Only if there is an NVRAM entry for it, and bootcurrent has it=
 listed first, can it be used. By putting grubx64.efi on hfsplus, and trick=
ing the firmware into thinking it's an OS X bootloader, we get a prettier u=
ser friendly linux boot experience on Macs.
>
>
> [1] partitiontype GUID 426F6F74-0000-11AA-AA11-00306543ECAC
> [2] partitiontype GUID 48465300-0000-11AA-AA11-00306543ECAC
>
>
> Chris Murphy
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

