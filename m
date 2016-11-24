Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cA1s9-0004BH-3T
	for mharc-grub-devel@gnu.org; Thu, 24 Nov 2016 16:48:01 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47818)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1cA1s6-0004B8-O4
	for grub-devel@gnu.org; Thu, 24 Nov 2016 16:48:00 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1cA1s3-0004Xv-Hb
	for grub-devel@gnu.org; Thu, 24 Nov 2016 16:47:58 -0500
Received: from st13p35im-asmtp003.me.com ([17.164.199.66]:58736)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <tsoome@me.com>) id 1cA1s3-0004WX-AD
	for grub-devel@gnu.org; Thu, 24 Nov 2016 16:47:55 -0500
Received: from process-dkim-sign-daemon.st13p35im-asmtp003.me.com by
	st13p35im-asmtp003.me.com
	(Oracle Communications Messaging Server 7.0.5.38.0 64bit (built Feb 26
	2016))
	id <0OH600G001VH8E00@st13p35im-asmtp003.me.com> for grub-devel@gnu.org;
	Thu, 24 Nov 2016 21:47:52 +0000 (GMT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=me.com; s=4d515a;
	t=1480024072; bh=CP/wLQBbI8Nwb+yLYI5tTC/8Sz6tdPHNw4n27Sfmq7Q=;
	h=Content-type:MIME-version:Subject:From:Date:Message-id:To;
	b=iQ97KSERA79GPfc+XP86f9oLP6sHA67FXVPgGQsZScqGjEm7XuX/XgnP2TrJl7AXZ
	4CnrrGrXgZeeLJ4kzHhqx/dSlBONUxHXYr9I758sBCNyRSTQF2+QJLsNQZ+Ea9jW+A
	ImeKQOkZ6O4A3iiVj8vrBiIgPmde4EQBE7ygotMBpoQNi1BoXmdFLIBkuJ3QQeiDEx
	B1H+oLhAE9diye2lXjXiCUsksL01zOyxnAL/cSmfKamfPYcZ1MvyoNejnpkyW1aLMa
	Z3C2EFD/a5YuISgsvWLktzivWhDWbR53+ia7w4UPIpogKy0lPCncG7Hivl7JMvF5Qn
	Fwkz+Ia9P8tHQ==
Received: from nazgul.lan (220-90-235-80.dyn.estpak.ee [80.235.90.220])
	by st13p35im-asmtp003.me.com
	(Oracle Communications Messaging Server 7.0.5.38.0 64bit (built Feb 26
	2016))
	with ESMTPSA id <0OH600BOW1VPXB30@st13p35im-asmtp003.me.com>; Thu,
	24 Nov 2016 21:47:52 +0000 (GMT)
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10432:,,
	definitions=2016-11-24_09:,, signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
	clxscore=1034 suspectscore=2 malwarescore=0 phishscore=0 adultscore=0
	bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1603290000 definitions=main-1611240378
Content-type: text/plain; charset=utf-8
MIME-version: 1.0 (Mac OS X Mail 10.1 \(3251\))
Subject: Re: [MULTIBOOT2 DOC PATCH v2 05/11] multiboot2: Add description of
	support for EFI boot services
From: Toomas Soome <tsoome@me.com>
In-reply-to: <1480020010-18421-6-git-send-email-daniel.kiper@oracle.com>
Date: Thu, 24 Nov 2016 23:47:48 +0200
Cc: xen-devel@lists.xenproject.org, jgross@suse.com, eric.snowberg@oracle.com, 
	Andrei Borzenkov <arvidjaar@gmail.com>, andrew.cooper3@citrix.com,
	seth.goldberg@oracle.com, phcoder@gmail.com
Content-transfer-encoding: quoted-printable
Message-id: <BAA7C4EA-0E4D-4466-B9A0-2743D898DBE7@me.com>
References: <1480020010-18421-1-git-send-email-daniel.kiper@oracle.com>
	<1480020010-18421-6-git-send-email-daniel.kiper@oracle.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3251)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 17.164.199.66
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 24 Nov 2016 21:48:00 -0000


There is still the same confusion as with entry address tag 7; the =
diagram has u_virt, yet the text does claim it is physical address. =
Sure, it is assumed the identity mapping, but still those names are =
creating confusion.

Moreover, the EFI32 and EFI64 have different address sizes (32 versus 64 =
bit), yet there is the same type: u_virt - so it hints the upper part of =
the 64bit address is ignored, but its not really clear from the text=E2=80=
=A6

rgds,
toomas


> On 24. nov 2016, at 22:40, Daniel Kiper <daniel.kiper@oracle.com> =
wrote:
>=20
> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
> v2 - suggestions/fixes:
>   - clarify physical address meaning for EFI amd64
>     mode with boot services enabled
>     (suggested by Andrew Cooper).
> ---
> doc/multiboot.texi |  115 =
+++++++++++++++++++++++++++++++++++++++++++++++++++-
> doc/multiboot2.h   |    2 +
> 2 files changed, 115 insertions(+), 2 deletions(-)
>=20
> diff --git a/doc/multiboot.texi b/doc/multiboot.texi
> index f0f167e..cc1edab 100644
> --- a/doc/multiboot.texi
> +++ b/doc/multiboot.texi
> @@ -534,6 +534,66 @@ The physical address to which the boot loader =
should jump in order to
> start running the operating system.
> @end table
>=20
> +@subsection EFI i386 entry address tag of Multiboot2 header
> +
> +@example
> +@group
> +        +-------------------+
> +u16     | type =3D 8          |
> +u16     | flags             |
> +u32     | size              |
> +u_virt  | entry_addr        |
> +        +-------------------+
> +@end group
> +@end example
> +
> +All of the address fields in this tag are physical addresses.
> +The meaning of each is as follows:
> +
> +@table @code
> +
> +@item entry_addr
> +The physical address to which the boot loader should jump in order to
> +start running EFI i386 compatible operating system code.
> +@end table
> +
> +This tag is taken into account only on EFI i386 platforms
> +when Multiboot2 image header contains EFI boot services tag.
> +Then entry point specified in ELF header and the entry address
> +tag of Multiboot2 header are ignored.
> +
> +@subsection EFI amd64 entry address tag of Multiboot2 header
> +
> +@example
> +@group
> +        +-------------------+
> +u16     | type =3D 9          |
> +u16     | flags             |
> +u32     | size              |
> +u_virt  | entry_addr        |
> +        +-------------------+
> +@end group
> +@end example
> +
> +All of the address fields in this tag are physical addresses (paging
> +mode is enabled and any memory space defined by the UEFI memory map
> +is identity mapped, hence, virtual address equals physical address;
> +Unified Extensible Firmware Interface Specification, Version 2.6,
> +section 2.3.4, x64 Platforms, boot services). The meaning of each
> +is as follows:
> +
> +@table @code
> +
> +@item entry_addr
> +The physical address to which the boot loader should jump in order to
> +start running EFI amd64 compatible operating system code.
> +@end table
> +
> +This tag is taken into account only on EFI amd64 platforms
> +when Multiboot2 image header contains EFI boot services tag.
> +Then entry point specified in ELF header and the entry address
> +tag of Multiboot2 header are ignored.
> +
> @node Console header tags
> @subsection Flags tag
>=20
> @@ -714,12 +774,63 @@ The OS image must leave interrupts disabled =
until it sets up its own
>=20
> On EFI system boot services must be terminated.
>=20
> +@section EFI i386 machine state with boot services enabled
> +
> +When the boot loader invokes the 32-bit operating system on EFI i386
> +platform and EFI boot services tag together with EFI i386 entry =
address
> +tag are present in the image Multiboot2 header, the machine must have =
the
> +following state:
> +
> +@table @samp
> +@item EAX
> +Must contain the magic value @samp{0x36d76289}; the presence of this
> +value indicates to the operating system that it was loaded by a
> +Multiboot-compliant boot loader (e.g. as opposed to another type of
> +boot loader that the operating system can also be loaded from).
> +
> +@item EBX
> +Must contain the 32-bit physical address of the Multiboot2
> +information structure provided by the boot loader (@pxref{Boot
> +information format}).
> +@end table
> +
> +All other processor registers, flag bits and state are set =
accordingly
> +to Unified Extensible Firmware Interface Specification, Version 2.6,
> +section 2.3.2, IA-32 Platforms, boot services.
> +
> +@section EFI amd64 machine state with boot services enabled
> +
> +When the boot loader invokes the 64-bit operating system on EFI amd64
> +platform and EFI boot services tag together with EFI amd64 entry =
address
> +tag are present in the image Multiboot2 header, the machine must have =
the
> +following state:
> +
> +@table @samp
> +@item RAX
> +Must contain the magic value @samp{0x36d76289}; the presence of this
> +value indicates to the operating system that it was loaded by a
> +Multiboot-compliant boot loader (e.g. as opposed to another type of
> +boot loader that the operating system can also be loaded from).
> +
> +@item RBX
> +Must contain the 64-bit physical address (paging mode is enabled and =
any
> +memory space defined by the UEFI memory map is identity mapped, =
hence,
> +virtual address equals physical address; Unified Extensible Firmware
> +Interface Specification, Version 2.6, section 2.3.4, x64 Platforms, =
boot
> +services) of the Multiboot2 information structure provided by the =
boot
> +loader (@pxref{Boot information format}).
> +@end table
> +
> +All other processor registers, flag bits and state are set =
accordingly
> +to Unified Extensible Firmware Interface Specification, Version 2.6,
> +section 2.3.4, x64 Platforms, boot services.
> +
> @node Boot information format
> @section Boot information
> @subsection Boot information format
>=20
> -Upon entry to the operating system, the @code{EBX} register contains =
the
> -physical address of a @dfn{Multiboot2 information} data structure,
> +Upon entry to the operating system, the @code{R5/EBX/RBX} register =
contains
> +the physical address of a @dfn{Multiboot2 information} data =
structure,
> through which the boot loader communicates vital information to the
> operating system. The operating system can use or ignore any parts of
> the structure as it chooses; all information passed by the boot loader
> diff --git a/doc/multiboot2.h b/doc/multiboot2.h
> index 78337f5..240400d 100644
> --- a/doc/multiboot2.h
> +++ b/doc/multiboot2.h
> @@ -69,6 +69,8 @@
> #define MULTIBOOT_HEADER_TAG_FRAMEBUFFER  5
> #define MULTIBOOT_HEADER_TAG_MODULE_ALIGN  6
> #define MULTIBOOT_HEADER_TAG_EFI_BS        7
> +#define MULTIBOOT_HEADER_TAG_ENTRY_ADDRESS_EFI32  8
> +#define MULTIBOOT_HEADER_TAG_ENTRY_ADDRESS_EFI64  9
>=20
> #define MULTIBOOT_ARCHITECTURE_I386  0
> #define MULTIBOOT_ARCHITECTURE_MIPS32  4
> --=20
> 1.7.10.4
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


