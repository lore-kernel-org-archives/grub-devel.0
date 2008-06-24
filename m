Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KBFH2-0004xj-SZ
	for mharc-grub-devel@gnu.org; Tue, 24 Jun 2008 16:37:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KBFH0-0004t9-Jx
	for grub-devel@gnu.org; Tue, 24 Jun 2008 16:37:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KBFGz-0004rp-Li
	for grub-devel@gnu.org; Tue, 24 Jun 2008 16:37:54 -0400
Received: from [199.232.76.173] (port=38874 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KBFGz-0004rU-Cl
	for grub-devel@gnu.org; Tue, 24 Jun 2008 16:37:53 -0400
Received: from fk-out-0910.google.com ([209.85.128.185]:16989)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <trantorvega@gmail.com>) id 1KBFGx-0007R2-U8
	for grub-devel@gnu.org; Tue, 24 Jun 2008 16:37:52 -0400
Received: by fk-out-0910.google.com with SMTP id 18so2960426fkq.10
	for <grub-devel@gnu.org>; Tue, 24 Jun 2008 13:37:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type:references;
	bh=iRjYFXWoHggK4SclthLkvu8bB6+iWZcm7yUSpdnaEig=;
	b=fK+P/c31q4cQrOSRp6ZbP00EGLT/BD93LfRZC131w4IBS9Hklut9orccYEVxQR9Ayy
	gJC3+a6yyGCst6RQ343EO/h0txdTtKQFr9G92F0lfxZvc3WOWhMnwEFOZop9Pj2ynna1
	g96K0Gth9rlfCkk0P94L2R5BggoVxiP25NzUs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:references;
	b=NqvczGAHr9/48DmXHhST+4AVGDoDLYxRx48c8IWNcI4/sQMEAfu2vKQg5HerMD6xn7
	rpZmbcTjBIqCSldlumOv+WXWoVLK5eTh+Q5ilKSqfdyIc1lQCT/JmKBEgQV/s5gHhJYO
	iMaY+LJnDPn0A9K+COmbp4nJuyAYDcf5nVxW4=
Received: by 10.78.121.2 with SMTP id t2mr3529879huc.50.1214339870246;
	Tue, 24 Jun 2008 13:37:50 -0700 (PDT)
Received: by 10.78.129.5 with HTTP; Tue, 24 Jun 2008 13:37:50 -0700 (PDT)
Message-ID: <10d077c60806241337k444198dale41e1bf8edba9ae7@mail.gmail.com>
Date: Tue, 24 Jun 2008 22:37:50 +0200
From: "Fulvio Scapin" <trantorvega@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <ca0f59980806232045sa001ae0xbfe2bc1f04819edd@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_27375_11187851.1214339870243"
References: <48601E23.7040009@gmail.com>
	<ca0f59980806232045sa001ae0xbfe2bc1f04819edd@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Grub2 usb stick boot error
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
X-List-Received-Date: Tue, 24 Jun 2008 20:37:54 -0000

------=_Part_27375_11187851.1214339870243
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

2008/6/24 Bean <bean123ch@gmail.com>:

>
>
> Hi,
>
> First, you can check the size of partition, for example, does the ones
> that doesn't boot cross any boundary, like 4G/2G ?
>
> Also, you mention it apply to qemu as well, how do you test it, can
> you produce a qemu image that illustrate the problem ?
>
> --
> Bean
>
Output of parted on the GPT labeled stick:

Model: USB Flash Disk (scsi)
Disco /dev/sdc: 8120MB
Dimensione del settore (logica/fisica): 512B/512B
Tabella delle partizioni: gpt

Numero  Inizio  Fine    Dimensione  File System  Nome               Flag

 1      17,4kB  6000kB  5983kB
bios_grub
 3      6000kB  32,0MB  26,0MB      ext2         grub               avvio

 2      32,0MB  433MB   401MB       fat16        clonezilla-sysrsc  msftres

 4      433MB   532MB   99,0MB      fat16        puppylinux         msftres

 5      532MB   650MB   118MB                                       msftres

 6      650MB   800MB   150MB       fat16                           msftres



Partitions 4 and 6 contain  the same data, a syslinux-booted puppylinux.
4 chainloads correctly, 6 gives me "Boot error".
Interestingly, using Grub Legacy, chainloaded from Grub2, I can't boot the
4th partition either.

About qemu, I simply use the device as a raw disk with qemu and boot it.

------=_Part_27375_11187851.1214339870243
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

<br><br><div class="gmail_quote">2008/6/24 Bean &lt;<a href="mailto:bean123ch@gmail.com">bean123ch@gmail.com</a>&gt;:<br><blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<div><div></div><div class="Wj3C7c"><br>
<br>
</div></div>Hi,<br>
<br>
First, you can check the size of partition, for example, does the ones<br>
that doesn&#39;t boot cross any boundary, like 4G/2G ?<br>
<br>
Also, you mention it apply to qemu as well, how do you test it, can<br>
you produce a qemu image that illustrate the problem ?<br>
<font color="#888888"><br>
--<br>
Bean<br>
</font></blockquote><div>Output of parted on the GPT labeled stick:<br><br>Model: USB Flash Disk (scsi)<br>Disco /dev/sdc: 8120MB<br>Dimensione del settore (logica/fisica): 512B/512B<br>Tabella delle partizioni: gpt<br><br>
Numero&nbsp; Inizio&nbsp; Fine&nbsp;&nbsp;&nbsp; Dimensione&nbsp; File System&nbsp; Nome&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Flag&nbsp;&nbsp;&nbsp;&nbsp; <br>&nbsp;1&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 17,4kB&nbsp; 6000kB&nbsp; 5983kB&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; bios_grub<br>&nbsp;3&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 6000kB&nbsp; 32,0MB&nbsp; 26,0MB&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ext2&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; grub&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; avvio&nbsp;&nbsp;&nbsp; <br>
&nbsp;2&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 32,0MB&nbsp; 433MB&nbsp;&nbsp; 401MB&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; fat16&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; clonezilla-sysrsc&nbsp; msftres&nbsp; <br>&nbsp;4&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 433MB&nbsp;&nbsp; 532MB&nbsp;&nbsp; 99,0MB&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; fat16&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; puppylinux&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; msftres&nbsp; <br>&nbsp;5&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 532MB&nbsp;&nbsp; 650MB&nbsp;&nbsp; 118MB&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; msftres&nbsp; <br>
&nbsp;6&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 650MB&nbsp;&nbsp; 800MB&nbsp;&nbsp; 150MB&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; fat16&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; msftres&nbsp; <br><br><br>Partitions 4 and 6 contain&nbsp; the same data, a syslinux-booted puppylinux.<br>4 chainloads correctly, 6 gives me &quot;Boot error&quot;.<br>
Interestingly, using Grub Legacy, chainloaded from Grub2, I can&#39;t boot the 4th partition either.<br><br>About qemu, I simply use the device as a raw disk with qemu and boot it.<br></div></div>

------=_Part_27375_11187851.1214339870243--


