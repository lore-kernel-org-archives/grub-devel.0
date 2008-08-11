Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KSOol-0003bQ-6d
	for mharc-grub-devel@gnu.org; Mon, 11 Aug 2008 00:15:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KSOok-0003ap-C2
	for grub-devel@gnu.org; Mon, 11 Aug 2008 00:15:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KSOoi-0003YE-O3
	for grub-devel@gnu.org; Mon, 11 Aug 2008 00:15:37 -0400
Received: from [199.232.76.173] (port=46081 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KSOoi-0003Y2-Es
	for grub-devel@gnu.org; Mon, 11 Aug 2008 00:15:36 -0400
Received: from ti-out-0910.google.com ([209.85.142.188]:53086)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KSOoi-0005oh-0A
	for grub-devel@gnu.org; Mon, 11 Aug 2008 00:15:36 -0400
Received: by ti-out-0910.google.com with SMTP id u5so882192tia.10
	for <grub-devel@gnu.org>; Sun, 10 Aug 2008 21:15:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=n0ghv2LKZLQhdW6rgBcgm3Mwe03U3z54X30Ym4fPqeg=;
	b=D3C1pd0roi9QSyIzkkW+EkDngiWvoftcy4LmiOlgkxXL7cikZcLbE3ZJX3+tOlzJ16
	70lxzZSRWWy+Eam7VQmmAhkFxBT34/JN+iNrGcWuVhc4KsLdae1h9S3oPuOgZ9kl9L1B
	P/4bZvB62/VBLSSV0fQ0gjK4pnM9gGJhbKDao=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=DAtH+B7X59lB3aGmftWs7/R6DQp5dKGX02it8o1F6lwiwAtaxwtviRN58ztrQGqngA
	nWUq2ISU5jxuZm8yuDjnZg8x6G0kZf/DaE/9Qv7kED39w1j0R3wWwngk+lp4TVLYI6mj
	kGhWml4yz8ULpBE3oEWuW38KR8dehIflyL/4E=
Received: by 10.110.50.19 with SMTP id x19mr9030958tix.36.1218428133615;
	Sun, 10 Aug 2008 21:15:33 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sun, 10 Aug 2008 21:15:33 -0700 (PDT)
Message-ID: <ca0f59980808102115n7e370cfcj1842282b2d3e3799@mail.gmail.com>
Date: Mon, 11 Aug 2008 12:15:33 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <332861.24819.qm@web31606.mail.mud.yahoo.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <332861.24819.qm@web31606.mail.mud.yahoo.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Windows boot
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
X-List-Received-Date: Mon, 11 Aug 2008 04:15:38 -0000

On Mon, Aug 11, 2008 at 10:48 AM, Viswesh S <viswesh_vichu@yahoo.com> wrote:
> Hi,
>
> I tried the loadbin,according to the instructions which you had given in
> osdir.com
>
> "
> linux loadbin.bin
> initrd ntldr
>
> This method is not limited to grub2, it can also be used in boot
> loaders which support the linux kernel format, such as
> syslinux/lilo/grub.
>
> To compile loadbin.bin, use the following commands:
>
> gcc -nostdlib -DLOADBIN -Wl,-N -o lnxhdr lnxhdr.S
> objcopy -O binary lnxhdr lnxhdr.bin
> "
>
> Are you sure, this is the procedure ? Dont we need to generate loadbin ?
>
> Could you please confirm ?

Hi,

You don't need to do this manually, just download the latest version
from http://download.gna.org/grubutil/, then use make to compile it.

-- 
Bean


