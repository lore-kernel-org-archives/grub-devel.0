Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZIahH-0006DI-Oh
	for mharc-grub-devel@gnu.org; Fri, 24 Jul 2015 06:59:23 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43839)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZIahE-00065w-O4
	for grub-devel@gnu.org; Fri, 24 Jul 2015 06:59:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZIahC-0001cE-So
	for grub-devel@gnu.org; Fri, 24 Jul 2015 06:59:20 -0400
Received: from mail-lb0-x229.google.com ([2a00:1450:4010:c04::229]:36531)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZIahC-0001bO-LE
	for grub-devel@gnu.org; Fri, 24 Jul 2015 06:59:18 -0400
Received: by lbbqi7 with SMTP id qi7so12714481lbb.3
	for <grub-devel@gnu.org>; Fri, 24 Jul 2015 03:59:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=H+A3nAyp9U8SfuanQaSMYr4wQAYdpHfhpy1XS3Rc858=;
	b=nh1mvAjNxPJJbbCxCW+EgaonI/YZ+wMmB4H6Gps2IyIbjTITAULF3u4CzjNetPMHGN
	JI59I17reH9NsAeK11TkGEZKAuPCjvNv49OkdRL8OxdWoej6r1mqbJfuKwI7xRks3v0q
	9KJquvLYuJYLK3roF/i74U7o3P2u6duGXCdVVd/xMrFeYJXtYFbCOZhJsTDmJkfJYci3
	4lky1TfeIyXoAxQA4dkC9CS9q3bU7bnDT0IfzrDygUPmVLyqCNsoqCe0IEYMpgaaoWez
	/RcOIBqVVhHXOAJVfPyqVfdLIuOYQaGxOq0toppF0Jnry2cAct00yzhK8Nd3lBK9fIT3
	CaIQ==
MIME-Version: 1.0
X-Received: by 10.112.199.133 with SMTP id jk5mr13353322lbc.32.1437735557572; 
	Fri, 24 Jul 2015 03:59:17 -0700 (PDT)
Received: by 10.112.168.202 with HTTP; Fri, 24 Jul 2015 03:59:17 -0700 (PDT)
In-Reply-To: <CAEaD8JMpQHkpqxx9qRoneFdLXp3KMUg7VdT2qS55domPpHyO=Q@mail.gmail.com>
References: <20150720182245.GC14894@redhat.com>
	<20150724072015.0a5ac66a@opensuse.site>
	<CAEaD8JMpQHkpqxx9qRoneFdLXp3KMUg7VdT2qS55domPpHyO=Q@mail.gmail.com>
Date: Fri, 24 Jul 2015 13:59:17 +0300
Message-ID: <CAA91j0XxA7SssY7HvOezTqi=g32qfd5Br0q2dr9FFQFBjbfU2w@mail.gmail.com>
Subject: Re: GRUB release schedule?
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::229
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
X-List-Received-Date: Fri, 24 Jul 2015 10:59:22 -0000

On Fri, Jul 24, 2015 at 11:03 AM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
>
> Le 24 juil. 2015 06:20, "Andrei Borzenkov" <arvidjaar@gmail.com> a =C3=A9=
crit :
>>
>> =D0=92 Mon, 20 Jul 2015 14:22:45 -0400
>> Peter Jones <pjones@redhat.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>>
>> > Hi everyone,
>> > Is there a plan for when upcoming GNU GRUB releases will happen?
>> >
>> > As far as I can tell, the last official release on
>> > ftp://ftp.gnu.org/gnu/grub/ was 2.00 on 28-Jun-2012, and the last beta
>> > on http://alpha.gnu.org/pub/gnu/grub/ for the next version was
>> > 2.02~beta2 on 24-Dec-2013 .  There are (give or take) 471 patches
>> > committed since that beta 18 months ago.
>> >
>> > In the mean time, nearly every Linux distro is shipping a package
>> > derived from the 2.02~beta2 release plus some number of patches,
>> > some from the upstream repo and some not, and it's cumbersome to recti=
fy
>> > which ones aren't upstream vs which ones have been fixed upstream with
>> > /nearly/ the same patch, etc., with all the noise of so many patches
>> > since the release.
>> >
>> > I suspect this would be better for a lot of GRUB users if releases
>> > happened on a regular schedule, or if, relatively often (say once or
>> > twice per year), a release schedule that spans several weeks and
>> > organized some kind of alpha->beta->release progression were decided
>> > upon and followed.
>> >
>> > So, can we make a release process that happens according to some regul=
ar
>> > cadence?  What needs to be done to make regular releases happen?
>>
>> Apart from having more active contributors? :) Automating build and
>> regression tests would definitely help it.
>>
> Actually there is something more useful: code review system like gerrit.
> Does Savannah have one?

It does not look so. Wikipedia says "yes" but author probably confused
initial project code review with normal collaboration.

Savannah seems to offer build farm for GNU projects; according to it

Currently it can build software on GNU/Linux (i686 and x86_64) as well
as FreeBSD, Darwin, Solaris, and Cygwin, and can cross-build for
GNU/Hurd, GNU/Linux on other architectures, and MinGW.


Is github mirror together with gerrithub an option?

