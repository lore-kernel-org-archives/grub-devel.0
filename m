Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K4Xkn-00071O-G3
	for mharc-grub-devel@gnu.org; Fri, 06 Jun 2008 04:56:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K4Xkm-0006zk-1J
	for grub-devel@gnu.org; Fri, 06 Jun 2008 04:56:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K4Xkk-0006yr-MI
	for grub-devel@gnu.org; Fri, 06 Jun 2008 04:56:55 -0400
Received: from [199.232.76.173] (port=45343 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K4Xkk-0006yo-Hc
	for grub-devel@gnu.org; Fri, 06 Jun 2008 04:56:54 -0400
Received: from ti-out-0910.google.com ([209.85.142.187]:3452)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K4Xkk-0001ZN-0F
	for grub-devel@gnu.org; Fri, 06 Jun 2008 04:56:54 -0400
Received: by ti-out-0910.google.com with SMTP id u5so318741tia.10
	for <grub-devel@gnu.org>; Fri, 06 Jun 2008 01:56:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=CSpfolPp8lqQqZlCNWbAuahOz67SINXgty5X7iyUg2k=;
	b=cLHdHXcQqStc5xnjuTBuRxyy9UBIX6ql3oQf1W8JXdvUglftnJ9B4+9rE9wtIEXEwX
	+bKcLACU1yznHZLs4lDzsI/Gf1zYYK1a9xlgcQHYpG7A9x5vKLiEDcAK3qxuI+ZBlmza
	sEsG58cZzIXRz3X+2BDcjaKYBKdzSqUq9Qb7o=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=W5l0qLtnXQrYn/TdKXD1Lp4ipCmVBCilo0PECixBE6bScPV5cOnMdTEcCU80s+66/E
	w3AZfyET80X1UTvotj22MzQgjaOBNBPy0AVNt5YSqwgQudUQO1kKARHZSmzv425yncCA
	KRAMXg4o49fRNX8r/BblQx3U7ErfHx6d6x244=
Received: by 10.110.15.9 with SMTP id 9mr620851tio.50.1212742610591;
	Fri, 06 Jun 2008 01:56:50 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Fri, 6 Jun 2008 01:56:50 -0700 (PDT)
Message-ID: <ca0f59980806060156m4f994907ge632d63b5213570b@mail.gmail.com>
Date: Fri, 6 Jun 2008 16:56:50 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <4848F5C6.1060706@gup.uni-linz.ac.at>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <4848F5C6.1060706@gup.uni-linz.ac.at>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Grub-2 Multiboot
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
X-List-Received-Date: Fri, 06 Jun 2008 08:56:56 -0000

On Fri, Jun 6, 2008 at 4:31 PM, Christian Schaubschlaeger
<cs@gup.uni-linz.ac.at> wrote:
> Good morning,
>
> I'm using grub-1.96. Today I tried to boot grub with grub itself
> using the multiboot mechanism. For that I made this entry in
> grub.cfg:
>
> menuentry "GRUB"
> {
>        multiboot (hd0,1)/boot/kernel.exec
> }
>
> where kernel.exec is the grub-2 binary (including the multiboot header)
> which can be found in the grub-2 source directory after building grub.
>
> Now when I try to boot this, I get the following error message:
>
> error: segment doesn't fit in memory reserved for the OS (0x8200 < 0x100000)
>
> In kern/i386/pc/startup.S the multiboot header is defined, along with this
> comment:
>
> /*
>  * Support for booting GRUB from a Multiboot boot loader (e.g. GRUB itself).
>  * This uses the a.out kludge to load raw binary to the area starting at 1MB,
>  * and relocates itself after loaded.
>  */
>
> which made me think that it should be possible to boot grub with grub.
> Am I doing something wrong?

Hi,

you should use core.img created by grub-mkimage.

-- 
Bean


