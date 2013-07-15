Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UyWUS-0003rr-PW
	for mharc-grub-devel@gnu.org; Sun, 14 Jul 2013 20:18:08 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45010)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1UyWUQ-0003nY-Fm
	for grub-devel@gnu.org; Sun, 14 Jul 2013 20:18:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1UyWUN-00088N-Pw
	for grub-devel@gnu.org; Sun, 14 Jul 2013 20:18:06 -0400
Received: from mail-vb0-x234.google.com ([2607:f8b0:400c:c02::234]:63472)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1UyWUN-00088C-Mb
	for grub-devel@gnu.org; Sun, 14 Jul 2013 20:18:03 -0400
Received: by mail-vb0-f52.google.com with SMTP id f12so2722488vbg.25
	for <grub-devel@gnu.org>; Sun, 14 Jul 2013 17:18:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=A9SeHGinFKAnDguwmPC8wGLfWiqgZGg2zvEV2wW1hRA=;
	b=ikkji9W0v7DcAXzpRM/yqdqwe8IqMJll8uNPTVL/QhmS8wf4fp5Ovn3CtWm6SLR8+O
	SO/LMlKqtjpNZW6fLsEknw42i8fUE/8R7zWhEvL7icHHck/FWWpfrUbPJnbOvb5SRdlG
	lnetFoPMra/97iv+2W58CnSWhMMkzVAMBXkHdmIfqsJ29+qKYAcY4pZa4zMjQMHneVh+
	hxpUSVhwcMP4MP0Ap/nPZG/gtg1VN2OtKPGYmYdtOHwm7jbaxGbP0UIpZ4Npt7NnzEHm
	0vL3gueT425pUi8U4dWvFMCqqrceqv3rj+b5/a3f0RY9T7YOezDc071zI+NNJAA1lxLl
	N62A==
MIME-Version: 1.0
X-Received: by 10.58.223.238 with SMTP id qx14mr27315409vec.98.1373847482912; 
	Sun, 14 Jul 2013 17:18:02 -0700 (PDT)
Received: by 10.220.163.70 with HTTP; Sun, 14 Jul 2013 17:18:02 -0700 (PDT)
In-Reply-To: <51E1C52B.10204@volny.cz>
References: <CALUrRGf91+tjCd99Vo=900=7JStbEaOqmGsF7babf-C_f3=zvg@mail.gmail.com>
	<508D6906.5000100@gmail.com>
	<CALUrRGdndtiR60Sut5yHn20v90UOkeUOgK59vOQPStfCsgTnew@mail.gmail.com>
	<1351547244.2511.11.camel@king.jenpiliny.cz>
	<CALUrRGd9Z8B+xka5-9b5bpLMEf7ymYyUHb13=wqGw681hzbFYA@mail.gmail.com>
	<1351628069.2535.33.camel@king.jenpiliny.cz>
	<CALUrRGcU=ou9DnYMcaxnHjWLGgxMHBBPZbFhwiTut8-4mFeEjQ@mail.gmail.com>
	<51E00C7F.6080700@gmail.com> <51E02E16.5020404@volny.cz>
	<51E10C46.2070605@gmail.com> <51E197FC.7060905@volny.cz>
	<51E1B066.4010800@gmail.com> <51E1C52B.10204@volny.cz>
Date: Sun, 14 Jul 2013 18:18:02 -0600
Message-ID: <CALUrRGeqT560KmT6-Y_o62-v34Z8M4KM1yD2NgLcZinYP2Qz2g@mail.gmail.com>
Subject: Re: [grub-devel] loongson-2f mini-pc (fuloong) elf image generation.
From: Javier Vasquez <j.e.vasquez.v@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c02::234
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
X-List-Received-Date: Mon, 15 Jul 2013 00:18:07 -0000

On 7/13/13, Ale=C5=A1 Nesrsta <starous@volny.cz> wrote:
>> You have to use nativedisk command which reloads disk drivers all at
>> once as BIOS disk services are disables when *hci or pata is loaded.
>
> Thanks, it works - it looks like I missed some important change in GRUB..=
.
>
> BR,
> Ales

Does this mean that if do the following:

bzr branch http://bzr.savannah.gnu.org/r/grub/trunk/grub

Or "bzr pull" if having already a local repo...
And then:

cd grub
./autogen.sh
./configure --prefix=3D/usr --sysconfdir=3D/etc
make
sudo make install

And then after removing old grub generated stuff:

sudo grub-install --boot-directory=3D/boot --target=3Dmipsel-loongson
--recheck /dev/sda

That automatically will generate a /boot/grub.elf image for me?

Just to make sure, :-)

BTW, I didn't find the rc version in here:

ftp://ftp.gnu.org/gnu/grub

Thanks,

--=20
Javier.

