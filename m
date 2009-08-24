Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfXpi-0001dG-7T
	for mharc-grub-devel@gnu.org; Mon, 24 Aug 2009 07:35:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfXpe-0001bE-O5
	for grub-devel@gnu.org; Mon, 24 Aug 2009 07:35:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfXpd-0001aX-KU
	for grub-devel@gnu.org; Mon, 24 Aug 2009 07:35:25 -0400
Received: from [199.232.76.173] (port=54765 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfXpd-0001aQ-Et
	for grub-devel@gnu.org; Mon, 24 Aug 2009 07:35:25 -0400
Received: from ey-out-1920.google.com ([74.125.78.150]:23988)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MfXpc-00048U-Ug
	for grub-devel@gnu.org; Mon, 24 Aug 2009 07:35:25 -0400
Received: by ey-out-1920.google.com with SMTP id 5so686147eyb.24
	for <grub-devel@gnu.org>; Mon, 24 Aug 2009 04:35:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=dYM8dadqcHqdHvCQ7ueI1pyatQYzrp706km8j6ZNLDc=;
	b=ikL08I6nKijtCuTSrvv+sNq54seZVOkpggOC49qVXVdJts5q+iXHuVDJkigBFTIn+A
	+HRo5TY02rvkPXObq/oOD4UX0sxKi5GGJvI+tkZG27SO+2Q4dMfU756VoA1tT4ZZl8EZ
	xU61UIseULDwcSJlTG3wDY115daOIgvoQuEtg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=Qel6FpAcj82LUgHfrdyALJ1PF4QDcTIExx2RMKVgM5UTjBP2qi7nL1TaYFBu+XLpEF
	J9z2k5ha69ZHGI89H3HVhByrD44Q1BfM+yjbnSpUuVSWzCsuguOySuWD1Ccouu9g5VKl
	rASbmDjCG55BNSxs8rR62iFVzHgozGDYEO5p0=
MIME-Version: 1.0
Received: by 10.210.19.16 with SMTP id 16mr4307018ebs.25.1251113723855; Mon, 
	24 Aug 2009 04:35:23 -0700 (PDT)
In-Reply-To: <20090823103905.GE4130@thorin>
References: <d7ead6de0908190454p48dc43fche73e968f8523e835@mail.gmail.com>
	<20090819153453.GG7859@thorin>
	<d7ead6de0908190838n635efb79hbfb4b3b45c410885@mail.gmail.com>
	<20090820162856.GE10903@thorin>
	<d7ead6de0908201356w28b393d2pd4982b09fa26289e@mail.gmail.com>
	<20090823103905.GE4130@thorin>
Date: Mon, 24 Aug 2009 13:35:23 +0200
Message-ID: <d7ead6de0908240435y14077305p93248c85264abdea@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=000e0cd1e0281583910471e19d54
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] import multiboot1 specification in grub trunk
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
X-List-Received-Date: Mon, 24 Aug 2009 11:35:27 -0000

--000e0cd1e0281583910471e19d54
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

On Sun, Aug 23, 2009 at 12:39 PM, Robert Millan<rmh@aybabtu.com> wrote:
> On Thu, Aug 20, 2009 at 10:56:09PM +0200, Vladimir 'phcoder' Serbinenko w=
rote:
>> On Thu, Aug 20, 2009 at 6:28 PM, Robert Millan<rmh@aybabtu.com> wrote:
>> > On Wed, Aug 19, 2009 at 05:38:58PM +0200, Vladimir 'phcoder' Serbinenk=
o wrote:
>> >> On Wed, Aug 19, 2009 at 5:34 PM, Robert Millan<rmh@aybabtu.com> wrote=
:
>> >> > On Wed, Aug 19, 2009 at 01:54:46PM +0200, Vladimir 'phcoder' Serbin=
enko wrote:
>> >> >> This is a dirty import of multiboot specification from grub1. It
>> >> >> doesn't compile it unless explicitly requested since we don't have
>> >> >> appropriate autoconf tests yet. The main goal is to leave no curre=
nt
>> >> >> documentation in grub1 trunk. Everything in this patch is copy-pas=
ted
>> >> >> from grub1
>> >> >
>> >> > Actually, my plan was to move this to a separate module. =A0I even =
sent a patch,
>> >> > long ago.
>> >> It would be ok with me to do so.
>> >
>> > Yes. =A0Would you like to review my patch?
>> >
>> +AC_INIT([Multiboot], [1], address@hidden)
>> Current version of multiboot spec is 0.69. If we want to increase
>> version we need to clarify few aspects first but I feel like its
>> discussion should be a separate thread.
>
> Agreed.
>
>> Patch on ML archive is garbled (address@hidden around every @). Can
>> you resend it?
>
> Here you are.
>
1) deleting files fails because of .svn directories
2) One of the hunks for configure.ac was rejected.
3) Is there any reason for keeping following line:
 HELP2MAN =3D help2man
4) version is still wrong.
5) It looks like --with-binutils can be kept but not necessary to do
so since it's effect is the same as calling configure with
CFLAGS=3D"-B<dir>"
6) INSTALL, NEWS and README are out of sync
7) AUTHORS seem empty. At least following author must be added:
* docs/multiboot.texi: New file. From Kunihiro Ishiguro.
8) COPYING contains GPLv2. fdl.texi isn't imported.
9) ChangeLog contains whole history of grub1, not just multiboot.
Attached python file cleans it up (output still contains some junk but
it's feasible to remove it by hand)
10) autogen.sh doesn't generate configure.
> --
> Robert Millan
>
> =A0The DRM opt-in fallacy: "Your data belongs to us. We will decide when =
(and
> =A0how) you may access your data; but nobody's threatening your freedom: =
we
> =A0still allow you to remove your data and not access it at all."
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

--000e0cd1e0281583910471e19d54
Content-Type: text/x-python; charset=US-ASCII; name="convert.py"
Content-Disposition: attachment; filename="convert.py"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fyr4ajut1

aW1wb3J0IHJlCgp3aXRoIG9wZW4gKCJDaGFuZ2VMb2ciLCAiciIpIGFzIGY6CiAgICB3aXRoIG9w
ZW4gKCJDaGFuZ2VMb2cubXVsdGlib290IiwgInciKSBhcyBmdzoKICAgICAgICBlbnRyeSA9ICIi
CiAgICAgICAgZm9yIGxpbmUgaW4gZjoKICAgICAgICAgICAgaWYgcmUubWF0Y2ggKCIoMTk5fDIw
MClbMC05XSIsIGxpbmUpIDoKICAgICAgICAgICAgICAgIGlmIHJlLnNlYXJjaCAoIlwqIChkb2Nz
L2Jvb3QuU3xkb2NzL2hlbHAybWFufGRvY3Mva2VybmVsLmN8ZG9jcy9NYWtlZmlsZS5hbXxkb2Nz
L211bHRpYm9vdC5ofGRvY3MvbXVsdGlib290LnRleGl8ZG9jcy9zcmMydGV4aXxBVVRIT1JTfGF1
dG9nZW4uc2h8Y29uZmlndXJlLmFjfENPUFlJTkd8SU5TVEFMTHxNYWtlZmlsZS5hbXxORVdTfFJF
QURNRSkiLCBlbnRyeSk6CiAgICAgICAgICAgICAgICAgICAgZncud3JpdGUgKGVudHJ5KQogICAg
ICAgICAgICAgICAgZW50cnkgPSAiIgogICAgICAgICAgICBlbnRyeSA9IGVudHJ5ICsgbGluZQo=
--000e0cd1e0281583910471e19d54--


