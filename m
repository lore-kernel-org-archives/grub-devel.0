Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aZIl6-0004ld-Ae
	for mharc-grub-devel@gnu.org; Fri, 26 Feb 2016 08:48:40 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42168)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aZIl1-0004lL-2j
	for grub-devel@gnu.org; Fri, 26 Feb 2016 08:48:39 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aZIkz-0005i1-On
	for grub-devel@gnu.org; Fri, 26 Feb 2016 08:48:35 -0500
Received: from mail-ig0-x22c.google.com ([2607:f8b0:4001:c05::22c]:35076)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aZIkz-0005hv-HF
	for grub-devel@gnu.org; Fri, 26 Feb 2016 08:48:33 -0500
Received: by mail-ig0-x22c.google.com with SMTP id hb3so34706243igb.0
	for <grub-devel@gnu.org>; Fri, 26 Feb 2016 05:48:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-transfer-encoding;
	bh=W3b7cd6KyNGJg1l9dFaC9BcKckhOwPAUXyejJxlk+bE=;
	b=dI6s2133RPbGZZbAEr97LqWvebHbaHZ6/6xVO1m2MP+iUug9+GFbj1OyZjyT4jupW4
	GfSvhTqEhMIpBF7+TFTr5nRWNWMrAgSpSRpRmVZR6PIB5KEujOxH7GiaH5W6sGXBMUM0
	8Cow1cAJjSbFol5x+h3KJQUrAzR4g9bu6aJT2RfOI3xVKIu2nMJEALe26zy20tLTMyB6
	2EewDdcOnZK8DbS7WEvlcO45O531K+XnRmNAd6JjAR/Jgemh4/GPFpGKGfgsvpegRUM4
	9FCiZFCE4E9zC0yUcJ+J1uDhsAwIXJSmRACDKN+e1dNYJ5zEmRh4TA3deMPBY+p7ckNA
	0QfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-transfer-encoding;
	bh=W3b7cd6KyNGJg1l9dFaC9BcKckhOwPAUXyejJxlk+bE=;
	b=kC601XIHFN0trXWcPWJXHMxXCh2IWKbBClAIMndoEDRYPhXu3dwdFhr8fymRVr6b6X
	omkaQRAChzBB7GwvQTawg03i52MCRSJNyNSeiu1FT+6W6WSO9cQhoBvCzw3Xnsq4dj9A
	3oLpnZWPTKxNyv8y7UB3hf9lMWHLGfHzSuTIHFt8fR6x01tOtEWVt97QmMIzwShDur0p
	GUde5qONJuctTo9m3WA45iDH9o+g9ZlBL3Xefi/EdOI2MDwAlWN7tpRF/QpCwtBMb3S+
	WUrQnG77lj4WRYCtY4ecCuccfFVRfLAa+KXdddtz4t2rQILt5577rcVRzH5k9UZdfYor
	/81g==
X-Gm-Message-State: AD7BkJJm090+lM2ofO38WkpU1v3fJGWyNDGltpjb4326jnNhUGg7iL7hDbw95FdujYd+fVM9JxP/fUUfju9xHQ==
MIME-Version: 1.0
X-Received: by 10.50.64.178 with SMTP id p18mr2869694igs.55.1456494512924;
	Fri, 26 Feb 2016 05:48:32 -0800 (PST)
Received: by 10.107.141.71 with HTTP; Fri, 26 Feb 2016 05:48:32 -0800 (PST)
In-Reply-To: <CAEaD8JPZv1mj7wV14zW0uNR_=8CrrrDgYnY0uzwxcNXRZ9s+AQ@mail.gmail.com>
References: <1455898714-25127-1-git-send-email-leif.lindholm@linaro.org>
	<1455898714-25127-2-git-send-email-leif.lindholm@linaro.org>
	<56CABF64.7020003@gmail.com>
	<20160222140255.GO1159@bivouac.eciton.net>
	<56CB3DB9.4050102@gmail.com>
	<20160224115921.GU1159@bivouac.eciton.net>
	<CAA91j0XqTGQ1jGB7AhJ7GKyn2EumdzYR+-SBty+uF3wz+oCj8Q@mail.gmail.com>
	<20160224135738.GV1159@bivouac.eciton.net>
	<56CDEB27.6060606@gmail.com> <56CDFEB2.5010104@gmail.com>
	<CAEaD8JPZv1mj7wV14zW0uNR_=8CrrrDgYnY0uzwxcNXRZ9s+AQ@mail.gmail.com>
Date: Fri, 26 Feb 2016 16:48:32 +0300
Message-ID: <CAA91j0WsGA5nO=uX-unHMg6RwFOi7vHCft1txR3JpMpib933mQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] disk: Add support for device-specific malloc function
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c05::22c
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
X-List-Received-Date: Fri, 26 Feb 2016 13:48:39 -0000

On Fri, Feb 26, 2016 at 4:27 PM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> Andrei, your patch is pretty complicated and would be a subject to puttin=
g
> into next branch because of its breakage potential. Issue at hand affects
> x86 as well. Can we split the solution from radical rework of disk.c with
> optimisations?
>

Then we need to add additional small read to for unaligned beginning
of user supplied buffer in main agglomeration loop. It is doable I
think.

> Le mer. 24 f=C3=A9vr. 2016 20:04, Andrei Borzenkov <arvidjaar@gmail.com> =
a =C3=A9crit
> :
>>
>> 24.02.2016 20:40, Andrei Borzenkov =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>> > 24.02.2016 16:57, Leif Lindholm =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>> >> On Wed, Feb 24, 2016 at 03:09:13PM +0300, Andrei Borzenkov wrote:
>> >>>>> Could you test attached patch with your alignment fixes on top. Th=
is
>> >>>>> implements my idea of using shared buffers. Seems to work in naive
>> >>>>> testing.
>> >>>>
>> >>>> Testing this with a grub-mkstandalone image, I get:
>> >>>>
>> >>>> kern/dl.c:556: flushing 0x10f1 bytes at 0x9ffb5ac20
>> >>>> kern/dl.c:649: module name: tar
>> >>>> kern/dl.c:650: init function: 0x9ffb5b220
>> >>>> kern/disk.c:217: Opening `memdisk'...
>> >>>> kern/fs.c:56: Detecting tarfs...
>> >>>>
>> >>>> And then spectacular crash in UEFI due to an EL2 translation fault.
>> >>>
>> >>> To be sure - is it with my patch alone or with your patches? If some
>> >>> more patches are used - could you send exact diff to trunk to avoid
>> >>> misunderstanding?
>> >>
>> >> Double checked with only your patch on top of
>> >> 1b782e902e69516f82158203674d4951a40c82d4 (previously running with
>> >> _only_ my alignment fixup in efidisk.c). Same behaviour.
>> >
>> > I cannot reproduce it on x86_64 (also with mm-debug enabled) and I do
>> > not know how to load standalone image on ppc; is it possible to use QE=
MU
>> > to run ARM64 (I assume you have it)? If not what are options to test i=
t?
>> >
>> > Anyway, there was one problem I fixed later (although I did not get an=
y
>> > issue before as well), I attach updated version. Thank you for testing=
!
>> >
>>
>> I still cannot reproduce it with either patch version using current GIT
>> QEMU + binary QEMU_EFI.fd from
>>
>> http://snapshots.linaro.org/components/kernel/leg-virt-tianocore-edk2-up=
stream/554/QEMU-AARCH64/RELEASE_GCC49/QEMU_EFI.fd;
>> I run it as
>>
>> aarch64-softmmu/qemu-system-aarch64  -m 1024 -cpu cortex-a57 -M virt
>> -bios ~/vm/QEMU_EFI.fd -cdrom /tmp/grub.iso -serial stdio
>>
>> Where grub.iso is built
>>
>> pkgdatadir=3D$PWD ./grub-mkstandalone -d grub-core -O arm64-efi -o
>> /tmp/grub.efi
>> pkgdatadir=3D$PWD ./grub-mkrescue -d grub-core -o /tmp/grub.iso
>> /grub.efi=3D/tmp/grub.efi
>>
>> and I do
>>
>> chainloader /grub.efi
>> boot
>>
>> after that.
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

