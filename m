Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MQmN5-0003jb-1k
	for mharc-grub-devel@gnu.org; Tue, 14 Jul 2009 14:04:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MQmN2-0003f1-3r
	for grub-devel@gnu.org; Tue, 14 Jul 2009 14:04:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MQmMw-0003Ur-TF
	for grub-devel@gnu.org; Tue, 14 Jul 2009 14:04:51 -0400
Received: from [199.232.76.173] (port=43293 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MQmMw-0003UY-OT
	for grub-devel@gnu.org; Tue, 14 Jul 2009 14:04:46 -0400
Received: from mail-ew0-f217.google.com ([209.85.219.217]:35623)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MQmMw-0004fo-8W
	for grub-devel@gnu.org; Tue, 14 Jul 2009 14:04:46 -0400
Received: by ewy17 with SMTP id 17so3844276ewy.42
	for <grub-devel@gnu.org>; Tue, 14 Jul 2009 11:04:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=3oxRe6kygAU29150hylxJSS08Fbj2fl2yT6oqsCpIdM=;
	b=ZVKjQsr4RQ+99AIVngg6G2eor/0jqR1YjDc+r8T+fdEivOE0OjXGA79hbY8khrUP0s
	m/xmG+MV2Dgd6FOW1USlUJZRlPl03zm6dos1gRM3uWPAU4s0yd1gh9iI2qdAQDdLRzPq
	LRYVN7vBYeQVMzWs6wDhhydtjbQ2baqFLOBrc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=seAQ74a1z0xclA77P9UZpVLhukJP4xQ64O48y/TdA+I5rfga2YG1KMHyzF7KvtSong
	f+Gbh1nQHPQeVVBc8YzG3QPMc1RmfQ7WBBog3BM27481ysgbTuVWLtOmjYFQWjE+3BKR
	LWJYFvbccnF9VqX9h4IwrGpmm8ZwVMm9mQiro=
MIME-Version: 1.0
Received: by 10.211.180.15 with SMTP id h15mr851985ebp.72.1247594685194; Tue, 
	14 Jul 2009 11:04:45 -0700 (PDT)
In-Reply-To: <7fd3376f0907141044i6622b992x56251270a068d0a7@mail.gmail.com>
References: <7fd3376f0907141044i6622b992x56251270a068d0a7@mail.gmail.com>
Date: Tue, 14 Jul 2009 20:04:45 +0200
Message-ID: <d7ead6de0907141104p42579b3fuc65a5c0879ffc2f7@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Grub change direcional KEYS F9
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
X-List-Received-Date: Tue, 14 Jul 2009 18:04:52 -0000

On Tue, Jul 14, 2009 at 7:44 PM, Gilberto
Fenix<gilberto@sistemafenix.com.br> wrote:
> Hi, People Anybody, know how I can put one key to entry automatic in grub
> option, for example if I push F9 in my keyboard automatic the grub will
> execute teste in file menu.lst.
This list is for grub2 and developement exclusively nothing about
grub-legacy is accepted. Neither are support requests
> See bellow.
>
> # menu.lst - See: grub(8), info grub, update-grub(8)
> #=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 grub-install(8), grub-floppy(8),
> #=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 grub-md5-crypt, /usr/share/doc/grub
> #=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 and /usr/share/doc/grub-legacy-doc/.
>
> timeout=A0=A0=A0 =A0=A0=A0 5
>
>
> title=A0=A0=A0 =A0=A0=A0 Debian GNU/Linux, kernel 2.6.26-2-686
> root=A0=A0=A0 =A0=A0=A0 (hd0,1)
> kernel=A0=A0=A0 =A0=A0=A0 /boot/vmlinuz-2.6.26-2-686 root=3D/dev/sda2 ro =
quiet
> initrd=A0=A0=A0 =A0=A0=A0 /boot/initrd.img-2.6.26-2-686
>
> ## DO NOT UNCOMMENT THEM, Just edit them to your needs
>
>
> title=A0=A0=A0 =A0=A0=A0 Teste
> root=A0=A0=A0 =A0=A0=A0 (hd0,1)
> kernel=A0=A0=A0 =A0=A0=A0 /boot/vmlinuz-2.6.26-1-686-bigmem root=3D/dev/s=
da2 ro
> initrd=A0=A0=A0 =A0=A0=A0 /boot/initrd-2.6.26-1-686-bigmem
>
> ### END DEBIAN AUTOMAGIC KERNELS LIST
>
> I need push F9 and execute Title Teste
>
> What I do this?
>
> Thanks
>
> Regards
>
> Gilberto
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


