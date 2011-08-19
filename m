Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QuPRu-00080L-9E
	for mharc-grub-devel@gnu.org; Fri, 19 Aug 2011 09:49:26 -0400
Received: from eggs.gnu.org ([140.186.70.92]:33787)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hramrach@gmail.com>) id 1QuPRs-00080F-03
	for grub-devel@gnu.org; Fri, 19 Aug 2011 09:49:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <hramrach@gmail.com>) id 1QuPRq-0008Jy-VZ
	for grub-devel@gnu.org; Fri, 19 Aug 2011 09:49:23 -0400
Received: from mail-qw0-f41.google.com ([209.85.216.41]:35273)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hramrach@gmail.com>) id 1QuPRq-0008Jl-TS
	for grub-devel@gnu.org; Fri, 19 Aug 2011 09:49:22 -0400
Received: by qwa26 with SMTP id 26so2548192qwa.0
	for <grub-devel@gnu.org>; Fri, 19 Aug 2011 06:49:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:from:date
	:x-google-sender-auth:message-id:subject:to:content-type
	:content-transfer-encoding;
	bh=QcZdjT4Vjq/u75TNQ7dTRxDRYJDi9duKJMnZhT6S1g8=;
	b=IdjtaADCLGrMZi9EhhoYlyk8XANBD9434DGwbC7G6OnPrhVngGY/RW8D3g6LfQVPGK
	rbEV22suqhIcOTYsC/jzhbrnsxIhKpgVVq+sdBE04Aj4RwoD1EjVbdQf61eO3ZeGYtmD
	OqHDjEnfLZH/RxeY6PCg1BSjXSdKaZkOU3hzY=
Received: by 10.224.214.3 with SMTP id gy3mr1972809qab.106.1313761761178; Fri,
	19 Aug 2011 06:49:21 -0700 (PDT)
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.224.46.21 with HTTP; Fri, 19 Aug 2011 06:49:01 -0700 (PDT)
In-Reply-To: <20110819171610.77d53c2d@shiva.selfip.org>
References: <20110819171610.77d53c2d@shiva.selfip.org>
From: Michal Suchanek <hramrach@centrum.cz>
Date: Fri, 19 Aug 2011 15:49:01 +0200
X-Google-Sender-Auth: ti80RPRM7qDUYXuBfd71W-Pwi4c
Message-ID: <CAOMqctR95KvK-tbuP73zQexWVkwjwVCSp6Jn7VqbZeSrOSSEZw@mail.gmail.com>
Subject: Re: can grub boot isolinux.bin file ?
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.216.41
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 19 Aug 2011 13:49:24 -0000

On 19 August 2011 13:46, J. Bakshi <bakshi12@gmail.com> wrote:
> Hello list,
>
> I am trying to boot acronics true image .iso from grub. The .iso has inbu=
ilt syslinux.
> After mounting the .iso with loopback I get a folder called isolinux and =
within
> that I get the following
>
> boot.cat =C2=A0 =C2=A0 =C2=A0isolinux.bin =C2=A0kernel.dat =C2=A0 =C2=A0s=
pl.lss
> bootmsg.txt =C2=A0 isolinux.cfg =C2=A0ramdisk.da
>
> To call the syslinux , I have added the following in the grub.cfg
>
> menuentry "Acronics" {
> set isofile=3D"/ATIBCD2010E.iso"
> loopback loop $isofile
> linux =C2=A0(loop)/isolinux/isolinux.bin
> }
>
> But during boot it shows
>
> error: file not found
>

You probably want to look at the syslinux.cfg and use whatever is in
there to construct the grub menu entry.

HTH

Michal

