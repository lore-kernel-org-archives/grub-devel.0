Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJAod-0005Oh-H7
	for mharc-grub-devel@gnu.org; Sun, 27 Jan 2008 11:57:07 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJAoa-0005NY-UP
	for grub-devel@gnu.org; Sun, 27 Jan 2008 11:57:04 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJAoX-0005KW-AC
	for grub-devel@gnu.org; Sun, 27 Jan 2008 11:57:03 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJAoX-0005KT-4t
	for grub-devel@gnu.org; Sun, 27 Jan 2008 11:57:01 -0500
Received: from wa-out-1112.google.com ([209.85.146.177])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JJAoW-0000U3-Pm
	for grub-devel@gnu.org; Sun, 27 Jan 2008 11:57:00 -0500
Received: by wa-out-1112.google.com with SMTP id k34so3190775wah.10
	for <grub-devel@gnu.org>; Sun, 27 Jan 2008 08:56:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=asQS/C4lVD1BARynaw7UdPZAFP4DCT9XeaZ4953rBas=;
	b=eAxB6ZQdnFLI4zlh4bSdz75jK9eeQn3d5p0lw2GVo139zUtRbd/1Wf773zdFBCh1XndfeD/K3E93o9rEDqYo4k8MSsom8eIa6TPxVCwCxl2Zxf5x6klaBHgOCN2BX7xY4719HvxKc+EXAZos15nbw3ODgO0Z4Nso3cv6BAsRc/Q=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=HI5D8s+kbRCD2eRFcRgdcrnIroJGrAzi+JzS/fZgfEFP+mjeYjls5zNE8E0pZJUgYW267kUuxxWEQ8hbnbsPlhHbth3pUIAH5YroduG4ZCid174hf8GennIN9CcHNrFiyfv7CwYwX3SWANXwTGwzbqfTPp2KoKcu4e88edwU8Tg=
Received: by 10.110.39.16 with SMTP id m16mr1726466tim.59.1201453016579;
	Sun, 27 Jan 2008 08:56:56 -0800 (PST)
Received: by 10.110.31.8 with HTTP; Sun, 27 Jan 2008 08:56:56 -0800 (PST)
Message-ID: <ca0f59980801270856m4d46cc25q5146057fad7c710f@mail.gmail.com>
Date: Mon, 28 Jan 2008 00:56:56 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <479C9A92.70109@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
References: <479C9A92.70109@nic.fi>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Odd behavior in x86/pc booting process with minor modifications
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
X-List-Received-Date: Sun, 27 Jan 2008 16:57:05 -0000

On Jan 27, 2008 10:52 PM, Vesa J=E4=E4skel=E4inen <chaac@nic.fi> wrote:
> Hi,
>
> I was playing around with IDT and needed some code space in startup.S
> and in realmode.S. GRUB just hanged for some reason during the bootup
> when I just had query instruction for current IDT descriptor and some
> storage for it after GDT tables.
>
> I then reverted that code and added as many NOPs as that code would take
> there and it was still hanging... then I removed some NOPs and hang went
> away. I don't have good debugging capabilities other than qemu's log,
> but it would seem like when grub is decompressing itself there is minor
> code flow difference, though this could only be because binary is a bit
> different... so I am not sure about that theory... anyway if there are
> good ideas on how to debug this, or even better solutions to possible
> problem :). Any ideas are welcome.
>
> So how to reproduce this problem:
>
> 1. open kern/i386/pc/startup.S
> 2. find codestart
>
> // actual location is not so important
> 3. find first sti instruction
> 4. go 1 line backwards
>
> 5. add about 15 NOP's
>
> 6. recompile and make image
> 7. try it out, it should hang without displaying grub shell or menu.

This is actually caused by memory overlap. in grub-mkimage, it will
compress from offset 0x4A0 (GRUB_KERNEL_MACHINE_RAW_SIZE), which
corresponds to 0x6A0 of core.img. this is inside of lzo decompression
code which ends at 0x6A2 (you can verify this by adding a text string
at the end of lzo1x.S). it's a very delicate situation. when you add
more code, it push the lzo decompression code further back, making
more code inside compression zone, and it's bound to go wrong. The fix
is to increase the value of GRUB_KERNEL_MACHINE_RAW_SIZE.

--=20
Bean


