Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HWdBf-0006lk-O6
	for mharc-grub-devel@gnu.org; Wed, 28 Mar 2007 14:47:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HWdBe-0006lc-Gc
	for grub-devel@gnu.org; Wed, 28 Mar 2007 14:47:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HWdBa-0006lB-Ng
	for grub-devel@gnu.org; Wed, 28 Mar 2007 14:47:58 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HWdBa-0006l8-Jg
	for grub-devel@gnu.org; Wed, 28 Mar 2007 13:47:54 -0500
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1HWd95-0004lR-Bo
	for grub-devel@gnu.org; Wed, 28 Mar 2007 14:45:19 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 95AC73CF23078
	for <grub-devel@gnu.org>; Thu, 29 Mar 2007 00:28:11 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 2AA9D3CEF9F34
	for <grub-devel@gnu.org>; Thu, 29 Mar 2007 00:28:11 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Wed, 28 Mar 2007 19:45:13 +0100
User-Agent: KMail/1.8.2
References: <e12e59640703240526g5e9c112di550962f312f910b8@mail.gmail.com>
	<200703250001.45797.okuji@enbug.org>
	<E78E9A1A-D550-4C82-B0C4-D2F054D1DC22@gmail.com>
In-Reply-To: <E78E9A1A-D550-4C82-B0C4-D2F054D1DC22@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-6"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200703282045.14142.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.000000, version=0.17.2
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
X-List-Received-Date: Wed, 28 Mar 2007 18:47:58 -0000

On Sunday 25 March 2007 00:38, Andrei E. Warkentin wrote:
> I was thinking something along an array of memory descriptor structs,
> listing -
> - Base
> - Length
> - Type (Conventional memory, Kernel + Modules, GRUB structures like
> the MBI
> - Attributes (read protected, write protected, cacheability attributes)
>
> The advantages over the old mmap_ entries being that the kernel has a
> clear idea
> of what is available memory, what is memory used by the bootloader
> (and its structures like the MBI), and what
> memory is used by everything associated with the loaded kernel (which
> includes modules, additional ELF sections and the section headers
> loaded).

I understand your idea. This looks good to me. Does anybody object to making 
this change?

Okuji


