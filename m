Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Ztkdn-0004Gn-Hn
	for mharc-grub-devel@gnu.org; Tue, 03 Nov 2015 18:05:23 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35442)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mattroisang@gmail.com>) id 1Ztkdl-0004GX-IM
	for grub-devel@gnu.org; Tue, 03 Nov 2015 18:05:22 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mattroisang@gmail.com>) id 1Ztkdk-0005w5-IM
	for grub-devel@gnu.org; Tue, 03 Nov 2015 18:05:21 -0500
Received: from mail-io0-x229.google.com ([2607:f8b0:4001:c06::229]:35664)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mattroisang@gmail.com>) id 1Ztkdk-0005vm-DD
	for grub-devel@gnu.org; Tue, 03 Nov 2015 18:05:20 -0500
Received: by iofz202 with SMTP id z202so35731997iof.2
	for <grub-devel@gnu.org>; Tue, 03 Nov 2015 15:05:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=SkQXIYKKSjqpEwMzPGmxrYL/qW3vgcZVBQTRYcTMA40=;
	b=UbgFJtJwbTZCAX+IjSJ99nVScR/ibVBfNwjBTW6bb4QpPDa9HSEc84daZoMLa+80M5
	Vf8KRrtTwe4jy0yOjdOvstO68lIN/MgkTQPXVCbBVUc5lLpDV2hEgZv3AN7HDqGIOGIm
	zrCtpk0Q6rGf4Hw1at6fGi1o602TevFJ9r5y/miSvCwZLHJLhwvSlHGsM21u6ugJsbxy
	Di1H5WVycV8w6wmY+tnzhGtwO5lE6k7WUvqMvdrsBxVsDPuD77S1czW+gqo7it2UlbyQ
	30mKAOurLi5BrGy6vEiiZ1gMTePEFkcooqijG0XOko9/9H3UsBn3/7LM/dgQV0nctEtX
	biWg==
MIME-Version: 1.0
X-Received: by 10.107.3.79 with SMTP id 76mr30544120iod.30.1446591919859; Tue,
	03 Nov 2015 15:05:19 -0800 (PST)
Received: by 10.36.51.74 with HTTP; Tue, 3 Nov 2015 15:05:19 -0800 (PST)
In-Reply-To: <CAKCeAn8DGnLv41=06=mQ7kA0wp=E7_nRWKq9TK7Hf16PB4M_iA@mail.gmail.com>
References: <CAA0a8nXjwS-uRZnTsVL4_-k_N=_USkJ+_19SJrv8Wic6HdmWvg@mail.gmail.com>
	<CAKCeAn8DGnLv41=06=mQ7kA0wp=E7_nRWKq9TK7Hf16PB4M_iA@mail.gmail.com>
Date: Tue, 3 Nov 2015 15:05:19 -0800
Message-ID: <CAA0a8nUtS1TQBPpY2qaRfz3KmrwSFWZJDCWBCu9rAXn424E4oQ@mail.gmail.com>
Subject: Re: Grub get and set efi variables
From: Mat Troi <mattroisang@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a113ea6c284aff80523aaed48
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c06::229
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
X-List-Received-Date: Tue, 03 Nov 2015 23:05:22 -0000

--001a113ea6c284aff80523aaed48
Content-Type: text/plain; charset=UTF-8

Hi SevenBits,

Thanks for letting me know.  Out of curiosity, any particular reason why
this patch did not get merged?  It looks to be a useful feature.

Thanks,
Mat

On Tue, Nov 3, 2015 at 12:12 PM, SevenBits <sevenbitstech@gmail.com> wrote:

> On Tuesday, November 3, 2015, Mat Troi <mattroisang@gmail.com> wrote:
>
>> Hi,
>>
>> Searching through google, I see there was an email thread to add a patch
>> for getting and setting efi variable in GRUB2.
>> https://lists.gnu.org/archive/html/grub-devel/2013-11/msg00328.html
>>
>> However, looking at the tree, it doesn't look like this patch was added,
>> am I missing something?  Does anyone know if we have command to get/set efi
>> variables in GRUB2?
>>
>>
>> http://git.savannah.gnu.org/gitweb/?p=grub.git;a=tree;f=grub-core/commands/efi;h=005fd2efc9a2eede2a1eb1cab8081c360219107b;hb=HEAD
>>
>>
> I'm the author of that patch. No, it was never merged into the tree. As
> far as I know, there is no equivalent functionality; GRUB does not support
> this feature.
>
>
>> Thanks,
>> Mat
>>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--001a113ea6c284aff80523aaed48
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div><div><div>Hi SevenBits,<br><br></div>Thanks for letti=
ng me know.=C2=A0 Out of curiosity, any particular reason why this patch di=
d not get merged?=C2=A0 It looks to be a useful feature.<br><br></div>Thank=
s,<br></div>Mat<br></div><div class=3D"gmail_extra"><br><div class=3D"gmail=
_quote">On Tue, Nov 3, 2015 at 12:12 PM, SevenBits <span dir=3D"ltr">&lt;<a=
 href=3D"mailto:sevenbitstech@gmail.com" target=3D"_blank">sevenbitstech@gm=
ail.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D=
"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><span class=
=3D"">On Tuesday, November 3, 2015, Mat Troi &lt;<a href=3D"mailto:mattrois=
ang@gmail.com" target=3D"_blank">mattroisang@gmail.com</a>&gt; wrote:<br><b=
lockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px =
#ccc solid;padding-left:1ex"><div dir=3D"ltr"><div><div><div><div>Hi,<br><b=
r></div>Searching through google, I see there was an email thread to add a =
patch for getting and setting efi variable in GRUB2.<br><a href=3D"https://=
lists.gnu.org/archive/html/grub-devel/2013-11/msg00328.html" target=3D"_bla=
nk">https://lists.gnu.org/archive/html/grub-devel/2013-11/msg00328.html</a>=
<br><br></div>However, looking at the tree, it doesn&#39;t look like this p=
atch was added, am I missing something?=C2=A0 Does anyone know if we have c=
ommand to get/set efi variables in GRUB2?</div><div><br><a href=3D"http://g=
it.savannah.gnu.org/gitweb/?p=3Dgrub.git;a=3Dtree;f=3Dgrub-core/commands/ef=
i;h=3D005fd2efc9a2eede2a1eb1cab8081c360219107b;hb=3DHEAD" target=3D"_blank"=
>http://git.savannah.gnu.org/gitweb/?p=3Dgrub.git;a=3Dtree;f=3Dgrub-core/co=
mmands/efi;h=3D005fd2efc9a2eede2a1eb1cab8081c360219107b;hb=3DHEAD</a><br><b=
r></div></div></div></blockquote><div><br></div></span><div>I&#39;m the aut=
hor of that patch. No, it was never merged into the tree. As far as I know,=
 there is no equivalent functionality; GRUB does not support this feature.<=
/div><div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0=
 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div dir=3D"ltr"><div>=
Thanks,<br></div>Mat<br></div>
</blockquote>
<br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
<br></blockquote></div><br></div>

--001a113ea6c284aff80523aaed48--

