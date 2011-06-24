Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Qa4bR-0007X3-Tq
	for mharc-grub-devel@gnu.org; Fri, 24 Jun 2011 07:31:14 -0400
Received: from eggs.gnu.org ([140.186.70.92]:35453)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <btrotter@gmail.com>) id 1Qa4bN-0007Vn-MN
	for grub-devel@gnu.org; Fri, 24 Jun 2011 07:31:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <btrotter@gmail.com>) id 1Qa4bL-00013S-T9
	for grub-devel@gnu.org; Fri, 24 Jun 2011 07:31:09 -0400
Received: from mail-vw0-f41.google.com ([209.85.212.41]:35148)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <btrotter@gmail.com>) id 1Qa4bL-000135-CO
	for grub-devel@gnu.org; Fri, 24 Jun 2011 07:31:07 -0400
Received: by vws4 with SMTP id 4so2505316vws.0
	for <grub-devel@gnu.org>; Fri, 24 Jun 2011 04:31:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type;
	bh=1Dkkr2bJBYOYdTsvEwKDBEoC/LUe7v0XINBHPzPb34o=;
	b=pWHf++fKWxin8jqiTTw93ttRH4YKdN4bxBlYNOTBzvVV+GdVdwgDSrRbwRJjYf6EHW
	sJYsKbDePKNQCxaJi1YxqPXpJegankgiJ6mfA5PvjLp8T6wE2qyjINFH6nnRaXVsFMgL
	YCjn/kwF9kWq0/CW8p0k+87ikju6hx1iJ3ELQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=U+nCSBXV8dJnpY2XvslVWDoSics6f2eCM98e2p3lqyesNP0tyveduXkD2UeNJa/rd5
	NDZgTPwPMpf90pCKugXfx5f3KeMP9nGeTx4zZRHhJ67XYaNcM1efwJgHbEs5RnwSzNOk
	vd2IOqti7nBlH7vAnffieyUlGOdQ7HehZMyf8=
MIME-Version: 1.0
Received: by 10.220.7.143 with SMTP id d15mr1191015vcd.20.1308915065433; Fri,
	24 Jun 2011 04:31:05 -0700 (PDT)
Received: by 10.220.80.200 with HTTP; Fri, 24 Jun 2011 04:31:05 -0700 (PDT)
In-Reply-To: <BANLkTinkK3yxjxsrkTZMBbECDbr+vGzdLg@mail.gmail.com>
References: <BANLkTikOnfjuu-7z-pYDFQuA-J2gpkUDPg@mail.gmail.com>
	<4E035EF8.8050803@gmail.com>
	<BANLkTinXi9LyQ81hyQxmgJZd4Y121sqtHg@mail.gmail.com>
	<4E039AB8.1050701@gmail.com>
	<BANLkTik3cnia7oJ4-haxbb4kYu2pQGB7Jw@mail.gmail.com>
	<4E03B7A3.3080200@gmail.com>
	<BANLkTinkK3yxjxsrkTZMBbECDbr+vGzdLg@mail.gmail.com>
Date: Fri, 24 Jun 2011 21:01:05 +0930
Message-ID: <BANLkTikWO=uRmTGK5C=pGsLbcOZd+7i6kg@mail.gmail.com>
Subject: Re: Contribution: a file loading module
From: Brendan Trotter <btrotter@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.212.41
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
X-List-Received-Date: Fri, 24 Jun 2011 11:31:11 -0000

Hi,

Note: I am me. I speak on behalf of myself only, and don't represent
the views of the GRUB team in any way.

On Fri, Jun 24, 2011 at 7:03 PM, Pierre-Nicolas Clauss
<pini@tuxfamily.org> wrote:
> Are you saying that :
>
> kernel /my_multiboot_kernel
> chainloader /my_chainloader
> boot
>
> will load the kernel as per the multiboot header and then call the chainloader ?
> does grub guarantee that the kernel will be kept in memory ?

The terminology GRUB uses is very misleading. What they call "kernel"
really means "the module that the boot loader should pass control to",
and it does not need to be a kernel as such. The "kernel" may just be
a layer that sets things up for the real kernel, where the real kernel
is loaded by GRUB as a module (or possibly not loaded by GRUB at all).

For example, if your chainloader is happy to relocate itself and then
copy the real kernel to 0x00100000, then you might do:

kernel /boot/my_chainloader
module /boot/my_kernel
boot

Otherwise, if you want to keep your chainloader "as is" for other
reasons, then you might want an extra layer ("thunk code") to set
things up in the state your chainloader expects (e.g. relocate things,
potentially switch CPU modes, etc):

kernel /boot/my_thunk_code
module /boot/my_chainloader
module /boot/my_kernel
boot

In GRUB, "chainloading" is chainloading in the old MBR partition way -
e.g. loading a 512-byte boot sector from the start of a partition and
passing control to it (in real mode). GRUB can't pass control to a
512-byte boot sector while also passing control to "the module that
the boot loader should pass control to" (what GRUB incorrectly calls
"kernel") - it simply doesn't make sense.

If your chainloader actually is an old MBR partition style
chainloader, then you're not really using GRUB at all (you're using
the de facto boot method that's been standard for about 30 years,
which GRUB and just about every other boot manager for "80x86 PC BIOS"
happens to support).If your chainloader isn't an old MBR partition
style chainloader, then you should call it something different to
avoid confusion (maybe "<your OS name> stage 1".or something).



Cheers,

Brendan

