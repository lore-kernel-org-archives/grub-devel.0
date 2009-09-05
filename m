Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mjv9f-0005Jh-3d
	for mharc-grub-devel@gnu.org; Sat, 05 Sep 2009 09:18:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mjv9a-0005JN-Q2
	for grub-devel@gnu.org; Sat, 05 Sep 2009 09:18:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mjv9Y-0005JA-2P
	for grub-devel@gnu.org; Sat, 05 Sep 2009 09:18:04 -0400
Received: from [199.232.76.173] (port=40108 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mjv9X-0005J7-4m
	for grub-devel@gnu.org; Sat, 05 Sep 2009 09:18:03 -0400
Received: from mx20.gnu.org ([199.232.41.8]:55213)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <hramrach@gmail.com>) id 1Mjv9W-0006Lg-MU
	for grub-devel@gnu.org; Sat, 05 Sep 2009 09:18:02 -0400
Received: from fg-out-1718.google.com ([72.14.220.153])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1Mjv9V-0002TG-6x
	for grub-devel@gnu.org; Sat, 05 Sep 2009 09:18:01 -0400
Received: by fg-out-1718.google.com with SMTP id 22so1164246fge.12
	for <grub-devel@gnu.org>; Sat, 05 Sep 2009 06:17:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=jqG1EqkyL+HytpbdYHMRrWUxbaUj/x0FVzSPAdLFijY=;
	b=cdcK0q1q1tG0a+Rac0e5bGwEu13y3wp3wi4mzXbLaQIZbryHUV3SEmtYxz6bw9IrpU
	LctELSprM4/DzMpzgDxEVRrHSN+UzKpGvm+3TKi4clYpg4j3JKyrRkxl/KWHe3w+1wjK
	OWmu6KVC/YHd8SRCYiDSce/p5s+Dc45/hfh2o=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=yGzCvNVekQrGMJ8N0NfUH4+WnjoBSIUqH44Tk/RYGRRgj6DNLPS8/HXvUoGIGY//xO
	HoYbkXLN1OaahJHVkP3Mut1RKch1gs29GievSutT8ShfE/7/Q4NmO/44ZNSs34ET2G2J
	fXrXInRjqhupOPr31V31k8Mgc80dV6dOQ1eas=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.221.25 with SMTP id t25mr6037341fgg.19.1252156679113; Sat, 
	05 Sep 2009 06:17:59 -0700 (PDT)
In-Reply-To: <20090904115930.GB6825@thorin>
References: <A0F6CD8D-6607-43E6-8299-4F7B8045F47A@zetam.org>
	<ca0f59980908080744v688846e4sa81881ec7cded995@mail.gmail.com>
	<20090810114103.GG9344@thorin>
	<d7ead6de0908221100r6d51bf63pff37697b5763c5e4@mail.gmail.com>
	<d7ead6de0908281029g33910217r33ac9a10bd5f8d3b@mail.gmail.com>
	<A7A1EA35-A1C7-4E33-85F9-6D6B26DBA606@zetam.org>
	<20090901114643.GB25290@thorin>
	<d7ead6de0909031433n5029a7c4obebe520e71108536@mail.gmail.com>
	<20090904115930.GB6825@thorin>
Date: Sat, 5 Sep 2009 15:17:58 +0200
X-Google-Sender-Auth: ac387d9f4088de49
Message-ID: <a5d587fb0909050617l15e987a0n2d430d0ab2394cae@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: Report: compil error on OSX for target=i386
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
X-List-Received-Date: Sat, 05 Sep 2009 13:18:08 -0000

2009/9/4 Robert Millan <rmh@aybabtu.com>:
> On Thu, Sep 03, 2009 at 11:33:51PM +0200, Vladimir 'phcoder' Serbinenko w=
rote:
>> > It's much easier to make official GCC a build requirement. =C2=A0Peopl=
e hacking
>> > on GRUB source, or distributors (e.g. Fink) should have no problem wit=
h a
>> > dependency on GCC.
>> >
>> It won't do a lot of difference for people really wanting to compile
>> GRUB. However it makes entry barrier higher.
>
> I can't participate in a debate about an entry barrier which hasn't been
> explained. =C2=A0Installing GCC is a requirement, among others (autoconf,=
 ruby,
> bison...) which are no problem at all on other platforms.
>
> Is there any reason why having build requirements is a problem on MacOS? =
=C2=A0If
> there is, how come this is not a problem for e.g. autoconf?
>
> Does installing GCC on MacOS require significant expertise that someone w=
ho
> wants to compile GRUB from source wouldn't be able to deal with?

Hello,

I think that the expertise required to build gcc on a somewhat exotic
platform (OS X) is more than what is required to build a small package
(grub).

Typically the compilation of another C compiler is considered somewhat
advanced while building a package is the common way of installing
opensource software.

I have built gcc a few times as a last resort when the compiler
variant I wanted was not available prepackaged for my platform and I
must say that it is not too difficult when building only well tested
features for well tested architecture combination (C/C++ compiler i386
GNU/Linux -> i386 GNU/Linux).

Still the time and space required to build GCC is much larger than
that required for building grub. The OS X platform is somewhat exotic
because it uses different object format and non-gnu linker so it is
more likely there will be issues with building GCC. Since the time I
tried GCC is no longer self-containded but relies on additional
libraries that have to be installed separately so the user has to
compile several interdependent packages from source which certainly
requires more planning than just building a single package.

As for autoconf it is probably not required for building releases with
pre-generated scripts and may be already present on OS X.

The question here is if grub is supposed to be compatible with GNU
systems only (in which case we may as well throw it away because there
is no GNU system yet) or if it should follow the lead of software like
emacs or gcc and try to be compatible with as many different systems
as possible (within reason).

In the later case using an exotic feature like nested functions might
pose a problem on other systems as well and should be probably avoided
to improve portability in general.


Thanks

Michal


