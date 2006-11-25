Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GnpHC-0005C1-4d
	for mharc-grub-devel@gnu.org; Fri, 24 Nov 2006 23:36:30 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GnpH9-0005Ai-Ty
	for grub-devel@gnu.org; Fri, 24 Nov 2006 23:36:27 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GnpH8-0005AR-H1
	for grub-devel@gnu.org; Fri, 24 Nov 2006 23:36:26 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GnpH8-0005AO-B0
	for grub-devel@gnu.org; Fri, 24 Nov 2006 23:36:26 -0500
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GnpH8-000873-7t
	for grub-devel@gnu.org; Fri, 24 Nov 2006 23:36:26 -0500
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id B86213C79B06D
	for <grub-devel@gnu.org>; Sat, 25 Nov 2006 08:25:56 +0100 (CET)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 8FDBF3C79B06C
	for <grub-devel@gnu.org>; Sat, 25 Nov 2006 08:25:56 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 25 Nov 2006 05:36:24 +0100
User-Agent: KMail/1.8.2
References: <iss.8f960c3c.4ebf.45648480.44026.78@relay0i.sun.com>
	<200611250446.13574.okuji@enbug.org>
	<1164427712.3827.33.camel@diesel>
In-Reply-To: <1164427712.3827.33.camel@diesel>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-6"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200611250536.24471.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.446303, version=0.17.2
Subject: Re: multiboot2: variable data size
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
X-List-Received-Date: Sat, 25 Nov 2006 04:36:28 -0000

On Saturday 25 November 2006 05:08, Hollis Blanchard wrote:
> OK, I don't have a problem with this. We should clarify the spec.
> It will limit e.g. module sizes and addresses to less than 4GB, but
> practically speaking I don't think that is too big a deal.

I agree, although I don't know what will happen in the future. ;)

> However, there are 32-bit architectures that support 36-bit addressing
> (PowerPC is one of them). In some cases, physical IO is above 4GB, so
> some other data structure would be required to identify those devices.
> So we must remember that multiboot will not be adequate to describe an
> entire system like the Open Firmware device tree does.

I am afraid that you misunderstand the meaning of the addressing size in the 
Multiboot Spec. It only means how a boot loader should inspect memory-related 
values. For instance, the addresses in a Multiboot header. You can still pass 
arbitrary size of values in Multiboot information, regardless of 32-bit or 
64-bit.

> Do we really need x86_64-pc's "bit 17", which specifies that 64-bit
> addresses are required?

I don't know, for x86_64. The idea is to pass something "natural". My 
assumption was that, if an image is ELF64, the user wants to use 64-bit 
pointers, even if real addresses never be over 4GB. Someone who has 
experience should tell us.

Okuji


