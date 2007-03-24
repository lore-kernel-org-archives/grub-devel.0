Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HVFHF-0003rU-PN
	for mharc-grub-devel@gnu.org; Sat, 24 Mar 2007 19:04:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HVFHC-0003kP-Tr
	for grub-devel@gnu.org; Sat, 24 Mar 2007 19:03:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HVFHB-0003gN-6G
	for grub-devel@gnu.org; Sat, 24 Mar 2007 19:03:58 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HVFHB-0003fn-0g
	for grub-devel@gnu.org; Sat, 24 Mar 2007 18:03:57 -0500
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1HVFF6-00052W-8F
	for grub-devel@gnu.org; Sat, 24 Mar 2007 19:01:48 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id A70663CF02C89
	for <grub-devel@gnu.org>; Sun, 25 Mar 2007 04:43:02 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 3F4493CEF9F2E
	for <grub-devel@gnu.org>; Sun, 25 Mar 2007 04:43:01 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sun, 25 Mar 2007 00:01:45 +0100
User-Agent: KMail/1.8.2
References: <e12e59640703240526g5e9c112di550962f312f910b8@mail.gmail.com>
	<1174743325.22414.4.camel@colyT43.site>
	<F17A2FE4-7241-4E1A-A437-8F629FA79B3F@gmail.com>
In-Reply-To: <F17A2FE4-7241-4E1A-A437-8F629FA79B3F@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-6"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200703250001.45797.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.000007, version=0.17.2
X-detected-kernel: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: Two SoC ideas (comments are welcome!)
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
X-List-Received-Date: Sat, 24 Mar 2007 23:03:59 -0000

On Saturday 24 March 2007 21:14, Andrei E. Warkentin wrote:
> Actually, even now a Multiboot kernel has to do way too much work in
> terms of memory initialization. The real problem is that GRUB only
> gives you the BIOS memory map and the lowmem/highmem, which means you
> need to figure out an  "in use" memory map for yourself, by seeing if
> any kernel modules are present, if any ELF section headers  +
> sections have been loaded, etc.
>
> It would be nicer if the memory map passed by GRUB was a bit more
> complete than listing generally-available memory. If I could find out
> which memory is used by GRUB structures, which memory is used to load
> my kernel (+ modules), that would be much better.

Could you suggest an example? How should information be passed to make it 
easy?

Okuji


