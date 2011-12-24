Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ReJGK-0000Es-4q
	for mharc-grub-devel@gnu.org; Fri, 23 Dec 2011 23:31:12 -0500
Received: from eggs.gnu.org ([140.186.70.92]:60396)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1ReJGG-0000AD-Td
	for grub-devel@gnu.org; Fri, 23 Dec 2011 23:31:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1ReJGF-0003BN-Jl
	for grub-devel@gnu.org; Fri, 23 Dec 2011 23:31:08 -0500
Received: from acsinet15.oracle.com ([141.146.126.227]:64064)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1ReJGF-00036P-EE
	for grub-devel@gnu.org; Fri, 23 Dec 2011 23:31:07 -0500
Received: from acsinet21.oracle.com (acsinet21.oracle.com [141.146.126.237])
	by acsinet15.oracle.com (Switch-3.4.4/Switch-3.4.4) with ESMTP id
	pBO4V3r1004274
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Sat, 24 Dec 2011 04:31:04 GMT
Received: from acsmt357.oracle.com (acsmt357.oracle.com [141.146.40.157])
	by acsinet21.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	pBO4V2FJ018630
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Sat, 24 Dec 2011 04:31:03 GMT
Received: from abhmt111.oracle.com (abhmt111.oracle.com [141.146.116.63])
	by acsmt357.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	pBO4V2rg015188
	for <grub-devel@gnu.org>; Fri, 23 Dec 2011 22:31:02 -0600
Received: from dhcp-whq-twvpn-1-vpnpool-10-159-220-168.vpn.oracle.com
	(/10.159.220.168) by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 23 Dec 2011 20:31:02 -0800
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Apple Message framework v1084)
Subject: Re: RFC: New multiboot2 memory map entry type
From: Seth Goldberg <seth.goldberg@oracle.com>
In-Reply-To: <4ECF98BC.4050106@gmail.com>
Date: Fri, 23 Dec 2011 20:31:02 -0800
Content-Transfer-Encoding: quoted-printable
Message-Id: <1B5AE297-7721-42A2-8F65-E2929E2877C5@oracle.com>
References: <alpine.GSO.2.00.1111082122560.9801@oretfbsg>
	<4ECF98BC.4050106@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1084)
X-Source-IP: acsinet21.oracle.com [141.146.126.237]
X-Auth-Type: Internal IP
X-CT-RefId: str=0001.0A020202.4EF55588.003F,ss=1,re=0.000,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 1)
X-Received-From: 141.146.126.227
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
X-List-Received-Date: Sat, 24 Dec 2011 04:31:10 -0000


On Nov 25, 2011, at 5:31 AM, Vladimir '=CF=86-coder/phcoder' Serbinenko =
wrote:

> On 09.11.2011 06:25, Seth Goldberg wrote:
>> Hi,
>>=20
>> The multiboot2 spec currently says the following regarding memory map =
entries (tag type 6 in the multiboot2 info tag stack):
>>=20
>>             +-------------------+
>>     u64     | base_addr         |
>>     u64     | length            |
>>     u32     | type              |
>>     u32     | reserved          |
>>             +-------------------+
>>=20
>>   `size' contains the size of current entry including this field
>> itself. It may be bigger than 24 bytes in future versions but is
>> guaranteed to be `base_addr' is the starting physical address. =
`length'
>> is the size of the memory region in bytes.  `type' is the variety of
>> address range represented, where a value of 1 indicates available =
RAM,
>> value of 3 indicates usable memory holding ACPI information, value of =
4
>> indicates reserved memory which needs to be preserved on hibernation,
>> value of 5 indicates a memory which is occupied by defective RAM
>> modules and all other values currently indicated a reserved area.
>> `reserved' is set to `0' by bootloader and must be ignored by the OS
>> image.
>>=20
>>=20
>> The proposal is to add an additional type (value =3D 6) that denotes =
runtime memory that some firmware marks as required to be mapped to take =
advantage of services after the end of boot (UEFI is the canonical =
example).  Without this information, it's impossible for a =
multiboot2-compliant OS to set up proper mappings for this memory.
> Fine with it. Can you supply the patch for texinfo and GRUB?

Hi,

   I'm actually withdrawing this request in exchange for a multiboot2 =
info tag that includes the EFI memory map (as returned by =
GetMemoryMap()).  I think this is better because it's more complete and =
provides an OS with a much more complete set of map information (an =
array of EFI_MEMORY_DESCRIPTOR structures, as per the UEFI 2.0 spec) for =
UEFI systems (and considering the workarounds required to fully utilize =
UEFI, this is a necessity), so the proposal is (based on the =
http://bzr.savannah.gnu.org/r/grub/branches/multiboot2/ repo):

=3D=3D=3D modified file 'doc/multiboot.texi'
--- doc/multiboot.texi  2011-12-24 04:13:58 +0000
+++ doc/multiboot.texi  2011-12-24 04:21:59 +0000
@@ -1127,6 +1127,20 @@
=20
 This tag contains network information in the format specified as DHCP. =
It may b
e either a real DHCP reply or just the configuration info in the same =
format. Th
is tag appears once per card.
=20
+@subsection UEFI Memory Map
+@example
+@group
+        +-------------------+
+u32     | type =3D 17         |
+u32     | size              |
+u32     | DescriptorSize    |
+u32     | DescriptorVersion |
+        | Memory Map        |
+        +-------------------+
+@end group
+@end example
+
+This tag contains the UEFI memory map (Memory Map is the buffer =
returned by the
 UEFI firmware call to GetMemoryMap()) and memory descriptor (the =
component unit
 of the Memory Map) size and version so that a compliant operating =
system can pr
operly decode the memory map.
=20
 @node Examples
 @chapter Examples

=3D=3D=3D modified file 'doc/multiboot2.h'
--- doc/multiboot2.h    2010-09-20 23:52:25 +0000
+++ doc/multiboot2.h    2011-12-24 04:23:31 +0000
@@ -361,6 +361,15 @@
   multiboot_uint8_t dhcpack[0];
 };
=20
+struct multiboot_tag_uefi_mmap
+{
+  multiboot_uint32_t type;
+  multiboot_uint32_t size;
+  multiboot_uint32_t descr_size;
+  multiboot_uint32_t descr_vers;
+  multiboot_uint8_t uefi_mmap[0];
+};
+
 #endif /* ! ASM_FILE */
=20
 #endif /* ! MULTIBOOT_HEADER */




