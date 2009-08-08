Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MZn9u-0008Ay-1S
	for mharc-grub-devel@gnu.org; Sat, 08 Aug 2009 10:44:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MZn9s-0008AT-FR
	for grub-devel@gnu.org; Sat, 08 Aug 2009 10:44:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MZn9o-000894-1g
	for grub-devel@gnu.org; Sat, 08 Aug 2009 10:44:31 -0400
Received: from [199.232.76.173] (port=58581 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MZn9n-00088z-Hy
	for grub-devel@gnu.org; Sat, 08 Aug 2009 10:44:27 -0400
Received: from rv-out-0708.google.com ([209.85.198.245]:57621)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MZn9n-0005H4-63
	for grub-devel@gnu.org; Sat, 08 Aug 2009 10:44:27 -0400
Received: by rv-out-0708.google.com with SMTP id f25so834378rvb.6
	for <grub-devel@gnu.org>; Sat, 08 Aug 2009 07:44:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=VvNwmPw1yujwg5C9Oe+tcNAum+GeP72kTpfUVcMQ+zM=;
	b=ahCk30CxCpqHdkxgb/Mg0z72r6i1/yJeHOBKZD9jCO9Yy/0V2M+Sc5s/3OjZJI8MPy
	vvy6BOpZaCAtvw0uXiYvXQrDdHmnCd1rhFDGdQix33MYSurKbfM0/qfHu2qosatAFUri
	vYROpF3gUgdTuljUlz1Gd1UybWq6vaiYehmXQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=YSgtIPvf5HPREMv51XgD2OVjV3x46/h3/v8s4Wl1efMChFGP8/Hoch+iixUeNKpJBW
	1XcPqLvsNYpMfPVrC0uFld0CQ9ZjlXGgTPGnnXpZOKuKi1e46mxggDU+PjXkfeWV5Qbt
	Y6klUXd5C+oZD6HQVJU0ybhHH2OuPmgvCi5WA=
MIME-Version: 1.0
Received: by 10.140.199.16 with SMTP id w16mr178580rvf.233.1249742665773; Sat, 
	08 Aug 2009 07:44:25 -0700 (PDT)
In-Reply-To: <A0F6CD8D-6607-43E6-8299-4F7B8045F47A@zetam.org>
References: <A0F6CD8D-6607-43E6-8299-4F7B8045F47A@zetam.org>
Date: Sat, 8 Aug 2009 22:44:25 +0800
Message-ID: <ca0f59980908080744v688846e4sa81881ec7cded995@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=windows-1252
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Report: compil error on OSX for target=i386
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
X-List-Received-Date: Sat, 08 Aug 2009 14:44:32 -0000

Hi,

I also encounter this problem with apple gcc 4.0, the fix is to replace:

asm volatile ("jmp *%2" : : "b" (0), "S" (real_mode_mem), "g"
(params->code32_start));

With:
  asm volatile ("movl %0, %%ecx" : : "m" (params->code32_start));
  asm volatile ("movl %0, %%esi" : : "m" (real_mode_mem));

  asm volatile ("xorl %%ebx, %%ebx" : : );
  asm volatile ("jmp *%%ecx" : : );

On Sat, Aug 8, 2009 at 10:34 PM, Yves Blusseau<blusseau@zetam.org> wrote:
> Hi,
>
> can't compil grub2 on OSX with target=3Di386:
>
> ./configure --prefix=3D/opt --target=3Di386
>
> *******************************************************
> GRUB2 will be compiled with following components:
> Platform: i386-pc
> grub-emu: Yes
> USB support for grub-emu: No (need libusb library)
> With memory debugging: No
> grub-pe2elf will not be built
> efiemu runtime: No (cannot compile with -m64 -mcmodel=3Dlarge -mno-red-zo=
ne
> -nostdlib)
> grub-fstest: Yes
> grub-mkfont: Yes
> *******************************************************
>
> make
>
> loader/i386/linux.c: In function =91grub_linux_boot=92:
> loader/i386/linux.c:563: error: can't find a register in class =91BREG=92=
 while
> reloading =91asm=92
> make: *** [linux_mod-loader_i386_linux.o] Error 1
>
> Yves Blusseau
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Bean


