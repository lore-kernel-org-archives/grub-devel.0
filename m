Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EVKqX-0000zR-67
	for mharc-grub-devel@gnu.org; Thu, 27 Oct 2005 23:24:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EVKqW-0000zK-35
	for grub-devel@gnu.org; Thu, 27 Oct 2005 23:24:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EVKqU-0000z8-La
	for grub-devel@gnu.org; Thu, 27 Oct 2005 23:23:59 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EVKqU-0000z5-HY
	for grub-devel@gnu.org; Thu, 27 Oct 2005 23:23:58 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EVKqU-00073k-FY
	for grub-devel@gnu.org; Thu, 27 Oct 2005 23:23:58 -0400
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 73D073C32E16F
	for <grub-devel@gnu.org>; Fri, 28 Oct 2005 05:24:55 +0200 (CEST)
Received: from 127.0.0.1 ([127.0.0.1] helo=ip6-localhost) by ASSP-nospam ;
	28 Oct 05 03:24:54 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Fri, 28 Oct 2005 05:23:56 +0200
User-Agent: KMail/1.7.2
References: <1129923494.2588.21.camel@compaq.thuisdomein>
	<200510220023.41732.okuji@enbug.org>
	<1130103538.2713.10.camel@compaq.thuisdomein>
In-Reply-To: <1130103538.2713.10.camel@compaq.thuisdomein>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-2022-jp"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200510280523.57094.okuji@enbug.org>
Subject: Re: grub-setup: --no-boot option?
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
X-List-Received-Date: Fri, 28 Oct 2005 03:24:00 -0000

On Sunday 23 October 2005 11:38 pm, Paul Bolle wrote:
> No. The problem was that I had installed the GRUB files not in the
> default directory (but in /boot/grub2) while grub-mkimage will not
> change the grub_prefix variable found in the kernel.img.
>
> This might suggest to add an option to grub-mkimage (say:
> "--runtime-dir") to overrule the grub_prefix variable set in the image.
> (This option would  then sort of correspond with the "--directory"
> option of grub-setup.) Not that important, though ...

I'd say, this is against the philosophy of GRUB: everything should be dynamic 
at run time. So the best way is to make it possible to pass an optional 
argument which specifies a prefix to GRUB. For example:

kernel /boot/grub2/core.img prefix=(hd0,2)/boot/grub2

Okuji


