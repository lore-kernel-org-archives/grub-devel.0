Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KhcHn-0008Tc-3w
	for mharc-grub-devel@gnu.org; Sun, 21 Sep 2008 23:40:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KhcHl-0008Su-DU
	for grub-devel@gnu.org; Sun, 21 Sep 2008 23:40:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KhcHk-0008S2-NG
	for grub-devel@gnu.org; Sun, 21 Sep 2008 23:40:28 -0400
Received: from [199.232.76.173] (port=34257 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KhcHk-0008Rz-Bz
	for grub-devel@gnu.org; Sun, 21 Sep 2008 23:40:28 -0400
Received: from rv-out-0708.google.com ([209.85.198.248]:65528)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KhcHk-0005c9-1H
	for grub-devel@gnu.org; Sun, 21 Sep 2008 23:40:28 -0400
Received: by rv-out-0708.google.com with SMTP id k29so1575202rvb.6
	for <grub-devel@gnu.org>; Sun, 21 Sep 2008 20:40:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=sUHNjvGkAs8yrBclVkkjaoQufGAaWIAVy8sDUyKLImo=;
	b=O74ARzcyM4R3UL1ZBktAPxxKONV8ExgAJTQWUTkWdRhLUwYdO2OaKvkVBdMDa515jw
	qE9ZUTdeNA7wM8oU+cVgajP1NAnhImOF/IbRFgylhei7977CNZ5Mozl+LViD9aqezFqu
	XLQuLcHHo60deCT1o+Mnh59YB5DKxygWVD43c=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=YtdUl3OWBJXtoJnRpxmhMTraSvTM2gUjoNsIt5DSGk1/86vQrVY0Macq2sr1jF2gYF
	Kk4Ef+eU5BJt7/cGhLlaOn0G6Ye6aXJoEok5dOSw+mfJhyDVo/BlcTbmP8wCKjKL17DY
	dNWBTSfg7hEcAtdLORJvewdUjBlfQZYLaYYZs=
Received: by 10.115.16.14 with SMTP id t14mr3896886wai.55.1222054826559;
	Sun, 21 Sep 2008 20:40:26 -0700 (PDT)
Received: by 10.115.22.4 with HTTP; Sun, 21 Sep 2008 20:40:26 -0700 (PDT)
Message-ID: <ca0f59980809212040t53837d65gf1ddc59d30a6460e@mail.gmail.com>
Date: Mon, 22 Sep 2008 11:40:26 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <298286.18774.qm@web31601.mail.mud.yahoo.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <298286.18774.qm@web31601.mail.mud.yahoo.com>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Windows,grub and grub2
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
X-List-Received-Date: Mon, 22 Sep 2008 03:40:29 -0000

On Tue, Sep 9, 2008 at 2:00 PM, Viswesh S <viswesh_vichu@yahoo.com> wrote:
> Below is the dump of screen output while chainloading the ntfsnew file.
> ***************************************
> DI=CFF0 SI=07EE BP=1FF0 SP=1FE8 BX=0000 DX=0000 CX=0000 AX=0000
> CS=0000 SS=0000 DS=0000 ES=0000 FG=0246 IP=7C57
>
> DI=7FF0 SI=07EE BP=1FF0 SP=7BF4 BX=55AA DX=0000 CX=0000 AX=0100 CX=07C0
> DS=07C0 ES=0000 FG=0007 IP=0082
> ******************************************
> Could you please let me know the way to disassemble the binary file without
> any header.The way in which you decoded the boot record.
>
> Also one more thing to let you know is that,
>
> with the grub-1.96 ( without the chainloader patch of disk->dev->read() ) ,
> with windows2003 in partition 1 and linux in partition 3, when we chainload,
> if we look at the partition table passed to another bootloader ie location
> 0x7be - we can see that it is junk, but the surprising point is that, in
> this case as I have mentioned in my first mail, windows boots up from
> grub2.So it is that the partition table is not required for the chainloader
> thing and just the boot record is sufficient

Hi,

Oh, sorry for another long delay. I disassemble the file with ida,
which is an amazing tool. I don't know if there is open source
alternative, please let me know if you find one.

The output from ida is in masm format, I modify it a bit so that it
can be compiled using nasm. Please note that nasm doesn't generate the
same binary file as original one, but you can get an idea what it
does.

From the output, the program fails at the second int 13 call, int
13/ah = 48h. Although I notice that DL=0, which is not supposed to
happen. Perhaps you can add a grub_printf in grub_chainloader_boot to
show the value of boot drive:

static grub_err_t
grub_chainloader_boot (void)
{
  grub_printf ("boot_drive=%d\n", boot_drive);
  grub_chainloader_real_boot (boot_drive, boot_part_addr);

  /* Never reach here.  */
  return GRUB_ERR_NONE;
}

-- 
Bean


