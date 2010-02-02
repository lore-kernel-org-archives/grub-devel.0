Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NcDYp-0008TN-1f
	for mharc-grub-devel@gnu.org; Tue, 02 Feb 2010 02:52:35 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NcDYn-0008T4-92
	for grub-devel@gnu.org; Tue, 02 Feb 2010 02:52:33 -0500
Received: from [140.186.70.92] (port=34272 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NcDYl-0008Sw-Nt
	for grub-devel@gnu.org; Tue, 02 Feb 2010 02:52:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <karvonen.jorma@gmail.com>) id 1NcDYh-00021e-H7
	for grub-devel@gnu.org; Tue, 02 Feb 2010 02:52:31 -0500
Received: from mail-fx0-f215.google.com ([209.85.220.215]:54028)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <karvonen.jorma@gmail.com>) id 1NcDYg-00021N-Rz
	for grub-devel@gnu.org; Tue, 02 Feb 2010 02:52:27 -0500
Received: by fxm7 with SMTP id 7so5274009fxm.8
	for <grub-devel@gnu.org>; Mon, 01 Feb 2010 23:52:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=5B4BXKwg9CIP2LfrS9BWt9aAf1spxW0BQmy+tarJiYo=;
	b=AsyDVg8YwzQ2VUto/TxF8npWEWg2nL7zugw+tfBFUaZdRdtZlbjdyICEU4ACQlMcC3
	/1mo0Wp+raYRgg+tDh2e8Ckqrezw9uwDb2QQDxJVe0HGY9/YjsJn+vmTBiiVFOGZq2py
	72cui9y2cw/iNh3J57r6fs9K+j45ZH+h2Fl8o=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Q0EtMP5eQEU9MpUv8KV7HHp4e6ihyKgOa6MEAMKqVNkvMJ66zK4FkYhu+QuAaLgrnl
	S78EznkVKWfiM2IMN2JEdfNyJgGzHRmSPezEslegyIDpWQVHcrr1vPuVl/QF8WsuRQKx
	x6CXDfdFU9Oj7qe4kswSTaDLAOaN1EPxn95AE=
MIME-Version: 1.0
Received: by 10.223.10.220 with SMTP id q28mr157561faq.46.1265097144458; Mon, 
	01 Feb 2010 23:52:24 -0800 (PST)
In-Reply-To: <20100201211035.GB25239@pina.cat>
References: <79829cc61002011021w333fc348i194b1093db9896e4@mail.gmail.com>
	<20100201200719.GA24156@pina.cat>
	<79829cc61002011220s5d9a661bg1eea6f82c112b89@mail.gmail.com>
	<20100201211035.GB25239@pina.cat>
Date: Tue, 2 Feb 2010 09:52:24 +0200
Message-ID: <79829cc61002012352x3253ca0q1220f80b5c173110@mail.gmail.com>
From: Jorma Karvonen <karvonen.jorma@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: The next TestGettext step?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 02 Feb 2010 07:52:33 -0000

OK,

this move to help-grub is OK. I will subscribe it too. After .iso file
downloading I made the following linking in img directory (it is a
subdirectory for Desktop):

ln -s ../../Downloads/kubuntu-kde4-8.04.1-desktop-i386.iso test.iso

then I run the command:

sudo ./test.sh
sudo ./test.sh
Enabling BIOS support ...
(null): error: cannot open .///moddep.lst.
Could not open '/dev/kqemu' - QEMU acceleration layer not activated:
No such file or directory

Now I can start kubuntu-kde4 but it takes hours to open (because of
missing /dev/kqemu) and I can't really run that .iso distro. I'll try
to find what is wrong with my QEMU. Still wondering that moddep.lst
line, too.

br,

Jorma K.

2010/2/1 Carles Pina i Estany <carles@pina.cat>:
>
> Hi,
>
> Do you mind if we move this thread to help-grub mailing list?:
> http://lists.gnu.org/mailman/listinfo/help-grub
>
> (I've updated the Wiki according to it too)
>
> Sorry for the subscribes-unsubscribes cycle. I send this mail CCed
> there, from now on I will reply in this thread only there.
>
> On Feb/01/2010, Jorma Karvonen wrote:
>
>> I had already installed grub2 with ./configure -prefix=3D/usr/local and
>> could not find grub-mkrescue in img directory.
>
> grub-mkrescue should not be in img/ directory, it should be in
> /usr/local/bin or in the same directory that you compiled Grub.
>
> Could you repeat the steps and same time copying-pasting what you type
> to an email?
>
> And try to use exactly the same steps that I described on the Wiki
> unless you have some reason to try something else. Or do the same steps
> and if you want to adjust something we do it after that.
>
> More people used that and worked fine, but of course, but it was with
> another Ubuntu or Debian.
>
> Thanks!
>
> --
> Carles Pina i Estany
> =A0 =A0 =A0 =A0http://pinux.info
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


