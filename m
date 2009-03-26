Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lms9H-0000c8-6O
	for mharc-grub-devel@gnu.org; Thu, 26 Mar 2009 12:09:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lms9E-0000aB-Q6
	for grub-devel@gnu.org; Thu, 26 Mar 2009 12:09:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lms9D-0000Z6-Kc
	for grub-devel@gnu.org; Thu, 26 Mar 2009 12:09:40 -0400
Received: from [199.232.76.173] (port=57381 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lms9D-0000Yx-Cj
	for grub-devel@gnu.org; Thu, 26 Mar 2009 12:09:39 -0400
Received: from fg-out-1718.google.com ([72.14.220.155]:49851)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <florian.idelberger@gmail.com>) id 1Lms9C-0000zz-Ti
	for grub-devel@gnu.org; Thu, 26 Mar 2009 12:09:39 -0400
Received: by fg-out-1718.google.com with SMTP id l27so879410fgb.7
	for <grub-devel@gnu.org>; Thu, 26 Mar 2009 09:09:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=IAWFbCV7zuX+RAm9Mlslyi2lq4phel0pkEypn/4jBOo=;
	b=j2uez487Y30BFE/RFfHFYb/LCkdn8Sm+/BUrTly1Dqb6ePysD8CqQvzQbI5UX/OdQD
	aqKSs0mxodOqPEjOquZ6dEKF1DYLCFY8pDxD87OCDb4uoTozRGZHwAF1+RqLW3OWtGaI
	BB1sv+iK2TfkdG7rVTHXDkL5N1kE0cFnBueR8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=jhvXrXhkoy2kPrlktH9bAXUFCgrqLLI8VTEjoXI4FOOVYcWxDm1ZkLBSur3sInw2jy
	0lWZc2O2TF4X/TlXeQ6XNdXSkrBTBzJcWYsuOok2uMdoxe8Mwca9hXFqHEHdMCSK94R5
	njhzJLMcAJjerku/D4m8TlDk6+IGZ8S2FHK1w=
MIME-Version: 1.0
Sender: florian.idelberger@gmail.com
Received: by 10.86.54.3 with SMTP id c3mr1291869fga.63.1238083777125; Thu, 26 
	Mar 2009 09:09:37 -0700 (PDT)
In-Reply-To: <ca0f59980903252356h38e34110tfb67603ee42a69bf@mail.gmail.com>
References: <ca0f59980903210338t7e479dhf2ce69207c450c62@mail.gmail.com>
	<48f46e890903240716x4aec7666i6c256865934dee6e@mail.gmail.com>
	<ca0f59980903250842h658bde1ei15ae90de2c18193c@mail.gmail.com>
	<ca0f59980903252356h38e34110tfb67603ee42a69bf@mail.gmail.com>
Date: Thu, 26 Mar 2009 17:09:37 +0100
X-Google-Sender-Auth: c736cbed1c397da7
Message-ID: <acc911d90903260909v32628808q2ca057e520050d3@mail.gmail.com>
From: step21 <flo@terrorpop.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] New frame buffer detection algorithm and loadrom
	command for efi platform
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
X-List-Received-Date: Thu, 26 Mar 2009 16:09:41 -0000

hi,
why did you scrap ivt.bin loading ... seems much more complicated now.
I'm not sure if I remeber right, but I think ivt.bin worked best for me ...

2009/3/26 Bean <bean123ch@gmail.com>:
> Hi,
>
> This is another update, it contains the following changes with regards
> to the previous one:
>
> 1, Move loadbios command to commands/efi directory.
> 2, loadbios support an optional second parameter which is the int10
> vector dump file.
> 3, The linux command enables frame buffer by default, so you don't
> need video= option anymore.
> 4. New command fix_video to fix video register issue with efi. With
> this, you can boot to console mode with agp enabled.
> 5, New shell script grub-dumpbios which can be used to generate the
> bios dump from pc mode.
>
> As the commands usage have changed in the previous patches, here is a
> summary of what you should do with this latest patch:
>
> 1, Boot without bios dump.
>
> This is the commands to use:
>
> search --set /vmlinuz
> fix_video
> fakebios
> linux /vmlinuz root=/dev/sdb1
> initrd /initrd.img
>
> 2, Boot with bios dump.
>
> First, boot to pc mode, then use script grub-dumpbios to generate the
> dump files:
>
> sudo grub-dumpbios -o /boot/
>
> video bios dump is in vbios.bin, int10 vector is in int10.bin. /boot/
> is the output directory.
>
> Then, use the following commands in grub2:
> search --set /vmlinuz
> fix_video
> loadbios /boot/vbios.bin /boot/int10.bin
> linux /vmlinuz root=/dev/sdb1
> initrd /initrd.img
>
> Moreover, if you're booting 2.6.27-28, amd64 kernel, you need to add
> noefi option.
>
> --
> Bean
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>


