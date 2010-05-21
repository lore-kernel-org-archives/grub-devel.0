Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OFGCL-0000uo-M0
	for mharc-grub-devel@gnu.org; Thu, 20 May 2010 20:34:45 -0400
Received: from [140.186.70.92] (port=49700 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OFGCI-0000sc-N2
	for grub-devel@gnu.org; Thu, 20 May 2010 20:34:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1OFGCG-0000c9-D3
	for grub-devel@gnu.org; Thu, 20 May 2010 20:34:42 -0400
Received: from rcsinet10.oracle.com ([148.87.113.121]:33774)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1OFGCG-0000c0-7w
	for grub-devel@gnu.org; Thu, 20 May 2010 20:34:40 -0400
Received: from acsinet15.oracle.com (acsinet15.oracle.com [141.146.126.227])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o4L0YZ7Z010872
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Fri, 21 May 2010 00:34:36 GMT
Received: from acsmt355.oracle.com (acsmt355.oracle.com [141.146.40.155])
	by acsinet15.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o4L04Z01007281
	for <grub-devel@gnu.org>; Fri, 21 May 2010 00:34:34 GMT
Received: from abhmt007.oracle.com by acsmt355.oracle.com
	with ESMTP id 286397771274401998; Thu, 20 May 2010 17:33:18 -0700
Received: from bergsoft (/129.153.3.87)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 20 May 2010 17:33:18 -0700
Date: Thu, 20 May 2010 17:32:38 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft.local
To: grub-devel@gnu.org
Message-ID: <alpine.GSO.2.00.1005201729130.102552@oretfbsg.ybpny>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; format=flowed; charset=US-ASCII
X-Auth-Type: Internal IP
X-Source-IP: acsinet15.oracle.com [141.146.126.227]
X-CT-RefId: str=0001.0A090209.4BF5D51E.0198:SCFMA922111,ss=1,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Revised Amendment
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
X-List-Received-Date: Fri, 21 May 2010 00:34:44 -0000

Hi,

   I've revised the UEFI System Table portion of my previous amendment proposal 
to include flags that specify a 32- or 64-bit UEFI system (it's essential to 
know this if the OS is 64-bit and will be doing EFI Runtime calls).  Vladimir 
suggested that instead of flags in this tag, another tag should be created 
that specifies the firmware type and architecture.  I'm OK with either way.

  Thanks,
  --S

---------------------------8<----------------------------

@(#)mb2_amendment.txt [1.10  10/05/20]

Multiboot 2 Amendment Proposal
------------------------------

1. Firmware-provided Data Structures

    GRUB2 should be able to include information in the multiboot information
    structure that specifies the addresses of certain firmware data structures
    that the platform makes available.  To support this, I propose 3 new tags,
    __types 11-13__ with the following form:

    a. UEFI System Table

         +---------------------------+
    u32  | type = 11                 |
    u32  | size = 8 + 12             |
    u64  | UEFI System Table address |
    u32  | flags                     |
         +---------------------------+

    flags are (mutually-exclusive):
    GRUB_UEFI_INFO_UEFI32 = 0x00000001
    GRUB_UEFI_INFO_UEFI64 = 0x00000002


    b. ACPI Table

         +---------------------------+
    u32  | type = 12                 |
    u32  | size = 8 + 8              |
    u64  | RSDP structure address    |
         +---------------------------+

    c. SMBIOS Information

         +--------------------------------------+
    u32  | type = 13                            |
    u32  | size = 8 + 8                         |
    u64  | SMBIOS Entry Point structure address |
         +--------------------------------------+

     See section 2.1.1 of the SMBIOS Reference Specification (DSP0134)
     version 2.6.1 (dated March 17, 2009) for details of the SMBIOS
     entry point structure.


    Note: On UEFI systems, the ACPI RSDP and SMBIOS entry point structure are
    available via the UEFI System Table.


2. Memory tags for UEFI (or, more generally, "Firmware runtime support")

    Some firmware types support providing extended information on memory
    regions, including cacheability attributes as well as denoting
    regions as being required for runtime firmware invokations.
    To support runtime firmware invocations, the operating system must carefully
    construct a proper virtual address environment.  To construct the proper
    environment for runtime firmware calls, the operating system needs to know
    which memory areas firmware defines as required for runtime. This proposal
    adds a new entry version and format to the existing tag 6 (Memory Map) to
    identify these regions.

    a. entry_version = 1
         Memory regions that are described by system firmware with details
         such as cacheability attributes and/or firmware runtime memory must
         use this entry_version and format to convey the information to the
         operating system.

         +------------------------------------+
    u32  | type = 6 (Memory Map)              |
    u32  | size = 8 + entry_size * <N>        |
    u32  | entry_size = 24                    |
    u32  | entry_version = 1                  |
    u64  | entry#1:base_physaddr              |
    u64  | entry#1:length                     |
    u32  | entry#1:type                       |
    u32  | entry#1:attributes                 |
    ...    ...
    u64  | entry#N:base_physaddr              |
    u64  | entry#N:length                     |
    u32  | entry#N:type                       |
    u32  | entry#N:attributes                 |
         +------------------------------------+

    attributes are a set of flags, bitwise-ORed together (the meaning of each
    flag is that the memory region _supports_ the particular attribute (not that
    one MUST use that attribute when accessing it)):
    MB2_MEMATTR_CACHE_UC   = 0x00000001 (Uncacheable)
    MB2_MEMATTR_CACHE_WC   = 0x00000002 (Write combining)
    MB2_MEMATTR_CACHE_WT   = 0x00000004 (Write through)
    MB2_MEMATTR_CACHE_WB   = 0x00000008 (Write back)
    MB2_MEMATTR_PROT_WP    = 0x00000100 (Write-protected)
    MB2_MEMATTR_PROT_RP    = 0x00000200 (Read-protected)
    MB2_MEMATTR_PROT_XP    = 0x00000400 (Execute-protected)
    MB2_MEMATTR_FW_RUNTIME = 0x00010000 (Required for runtime firmware calls)

    Note that the form of the entry is such that code that only knows how
    to deal with entry_version 0 entries should still work (assuming that
    code uses entry_size to traverse the entries).


3. Network information

    Network information is noticeable absent from the multiboot specs.  This
    proposal aims to start its inclusion by enabling the boot loader to pass
    information about the network configuration via a DHCP ACK structure (which
    may be real or faked). This proposal adds a new tag, __type=14__.

    b. DHCP ACK packet

         +--------------------------+
    u32  | type = 14                |
    u32  | size = 8 + 4 + <N>       |  <N> is the packet length, rounded up to
    u32  | flags                    |      a 4-byte boundary.
    u8[1]| DHCP ACK packet - Byte 1 |
    ...    ...
    u8[N]| DHCP ACK packet - Byte N |
         +--------------------------+

    The packet is stored in network byte order.  Note that this can be a DHCPv4
    or DHCPv6 packet.  It is the consumer's responsibility to decode the packet.

    flags are currently defined as:
    0 = Real DHCP ACK (this DHCP ACK was received during system boot)
    1 = Fake DHCP ACK (this DHCP ACK contains information that should be used
        to statically configure the packet-specified NIC)

