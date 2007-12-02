Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IycSD-0007cp-5W
	for mharc-grub-devel@gnu.org; Sat, 01 Dec 2007 19:13:01 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IycSB-0007cL-40
	for grub-devel@gnu.org; Sat, 01 Dec 2007 19:12:59 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IycS9-0007c4-9G
	for grub-devel@gnu.org; Sat, 01 Dec 2007 19:12:57 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IycS9-0007c1-3y
	for grub-devel@gnu.org; Sat, 01 Dec 2007 19:12:57 -0500
Received: from ns39764.ovh.net ([91.121.25.85] helo=nexedi.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1IycS8-0003je-QE
	for grub-devel@gnu.org; Sat, 01 Dec 2007 19:12:56 -0500
Received: from [10.8.0.46] (unknown [10.8.0.46])
	by nexedi.com (Postfix) with ESMTP id 54BB63F12E
	for <grub-devel@gnu.org>; Sun,  2 Dec 2007 01:11:13 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sun, 2 Dec 2007 01:12:53 +0100
User-Agent: KMail/1.9.4
References: <2ed765c35bb7a3e57d19e67c0ee96cce@boeglin.org>
In-Reply-To: <2ed765c35bb7a3e57d19e67c0ee96cce@boeglin.org>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200712020112.53541.okuji@enbug.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: Additional EFI definitions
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
X-List-Received-Date: Sun, 02 Dec 2007 00:12:59 -0000

On Saturday 01 December 2007 15:33, Alexandre Boeglin wrote:
> I'll repost them as a patch once I get a use of them, as I'm not sure if
> 100% EFI support is exactly one of grub's goals.

100% is surely not our goal (e.g. we are not interested in providing a 
framework to build an EFI Application), but if anything is relavant to 
booting, it should be supported.

> If someone wants to review them, the specs are available at
> http://www.intel.com/technology/framework/download.htm
>
> Also, enabling legacy bios protocol in Apple EFI depends on a few drivers
> that need to be scheduled and dispatched using dxe table functions. On my
> machine (mac pro 1.1), the GUIDs of these drivers are:
>   {0x6229630c, 0x32c3, 0x4638, {0x80, 0x91, 0x83, 0x8d, 0x98, 0x5d, 0xfa,
> 0x82}},
>   {0x5479662b, 0x6ae4, 0x49e8, {0xa6, 0xbd, 0x6d, 0xe4, 0xb6, 0x25, 0x81,
> 0x1f}},
>   {0xf122a15c, 0xc10b, 0x4d54, {0x8f, 0x48, 0x60, 0xf4, 0xf0, 0x6d, 0xd1,
> 0xad}},
>   {0xbc6d08dc, 0x865d, 0x4ffe, {0x8b, 0x7a, 0xfb, 0x5f, 0xb0, 0x4f, 0x12,
> 0xf1}},
>   {0xd3709bb4, 0xb194, 0x4b71, {0xb9, 0xc0, 0xdb, 0xd8, 0xd2, 0xda, 0x97,
> 0xad}},
>   {0x208117f2, 0x25f8, 0x479d, {0xb7, 0x26, 0x10, 0xc1, 0xb, 0xed, 0x6d,
> 0xc1}},
>   {0xef33c296, 0xf64c, 0x4146, {0xad, 0x4, 0x34, 0x78, 0x99, 0x70, 0x2c,
> 0x84}},
>   {0x1f36527e, 0xa97c, 0x45f8, {0xb2, 0x4a, 0x9d, 0x95, 0xb0, 0xa9, 0x40,
> 0xfe}},
>   {0x9f2a114a, 0x834b, 0x4916, {0x94, 0x5c, 0x1c, 0x9, 0xf4, 0x94, 0x48,
> 0x19}},
>   {0x29cf55f8, 0xb675, 0x4f5d, {0x8f, 0x2f, 0xb8, 0x7a, 0x3e, 0xcf, 0xd0,
> 0x63}}

Do you know what these drivers are? Also, if I want to confirm what are 
required on my machine (the first generation of Mac Mini), what should I 
perform? I expect that they must be identical among different models more or 
less, but I think it would be better to verify it on some models.

Thanks,
Okuji


