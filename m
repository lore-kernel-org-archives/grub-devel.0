Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bYnaP-0007Ro-Oc
	for mharc-grub-devel@gnu.org; Sun, 14 Aug 2016 01:03:49 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58647)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1bYnaM-0007RQ-PO
	for grub-devel@gnu.org; Sun, 14 Aug 2016 01:03:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1bYnaK-0006Ks-Cf
	for grub-devel@gnu.org; Sun, 14 Aug 2016 01:03:45 -0400
Received: from mail-wm0-x235.google.com ([2a00:1450:400c:c09::235]:37339)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1bYnaK-0006Kn-1Z
	for grub-devel@gnu.org; Sun, 14 Aug 2016 01:03:44 -0400
Received: by mail-wm0-x235.google.com with SMTP id i5so46168940wmg.0
	for <grub-devel@gnu.org>; Sat, 13 Aug 2016 22:03:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=8++LTHj8J5wtHMgfOyeB2kDuWaGOprjvk/5s4aWTTCc=;
	b=ttza2ALKrC8ePhc3ZgkmWq2GpqQzxVneKkVYUrLNigIAupNeLM/r/MihzZC0jnUs0b
	5SQRdQRU0Nna/XNBkuIVuOib0wxkGLrQ5gMhR57iCKSXBiywjK0mkftlt6rc8Hqnc3dG
	GblWCvns3oExtEjZFtjxE//X1Mdy+4/i+4/pYQE1Omqp0tHoR6UoXheBWMdn96DoxQO7
	8rQzBnk+tRAJC1lyjyVqq90hnykr0BR/hpQ7Hs6qBXHWs00jdbaxetGuhJ9la4Rzc6Hl
	zrw32l/Hd/+tDLI/aD5geIP10QFi8WLlXI3eKXPhlrctFJNs3tfbjMuzPKKwYsM7f7i9
	iykA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=8++LTHj8J5wtHMgfOyeB2kDuWaGOprjvk/5s4aWTTCc=;
	b=DywfosSs0lHjR8ZRR2fnjHdJRpkruXRn/fxGus3B9fJpzXdahWNKEEYN86uNECtFjI
	XYgbzRueDOciDzxADK+HNQXkpyncOFQzhD/EBnGSGlweaPSPqzMCWgcWKi5EcrjS54pr
	enqwsESByqnYhflLkjWLKOVwxOqpN2t5oyNTROUQ1L3T8NuwAbI8BwXh5CulSM2VDuvJ
	iTKSchydL/49d4WWZGh5NsKfCU/YdLl10O5608K/DrQw0rC/GLJpDsYmLsf+UHSyQ+3d
	b+n1ZEv7kR36X5uu4WXklgb7wxw22s+3c3sBO2pPPoPD88idfRXw8DvUWP3e7mH4C9G8
	ZHkQ==
X-Gm-Message-State: AEkooutnocCHPAbNOSl14JLRaStQWdbbf7nALBf5+Y907biEWBgdIlLPQMrv03o3YG94N5oDLZH8mZTTl7ghPQ==
X-Received: by 10.194.120.129 with SMTP id lc1mr23054500wjb.131.1471151022926; 
	Sat, 13 Aug 2016 22:03:42 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.28.238.198 with HTTP; Sat, 13 Aug 2016 22:03:42 -0700 (PDT)
In-Reply-To: <8455587854707933842@scdbackup.webframe.org>
References: <8455587854707933842@scdbackup.webframe.org>
From: Michael Zimmermann <sigmaepsilon92@gmail.com>
Date: Sun, 14 Aug 2016 07:03:42 +0200
Message-ID: <CAN9vWDJS0-K=FF45z0jW33dMzViY55J6LQ1u6_hSg=5Ys3Upng@mail.gmail.com>
Subject: Re: Do grub-mkrescue GPT GUIDs need more entropy than --fs-uuid gets ?
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=089e01227b1221f25e053a010a5a
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::235
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 14 Aug 2016 05:03:48 -0000

--089e01227b1221f25e053a010a5a
Content-Type: text/plain; charset=UTF-8

couldn't we generate GUID's based on the current git revision?
this way you reproduce the ISO without even looking at the timestamp.

I don't know anything about the entropy requirements though. Lets wait for
a reply of the maintainers about that.

Thanks
Michael

On Thu, Aug 11, 2016 at 9:55 PM, Thomas Schmitt <scdbackup@gmx.net> wrote:

> Hi,
>
> i am discussing with Chris Lamb on reproducible-builds@lists.
> alioth.debian.org
> how to make production of bootable ISOs reproducible. The last (yet known)
> obstacle are the pseudo-random GUIDs of the GPT which is produced for EFI
> bootability.
>
> Up to this obstacle it turned out that it will suffice to use the same
> input file tree and the same overall timestamp with xorriso -as mkisofs
> option
>   --modification-date=YYYYMMDDhhmmsscc
> which was originally introduced for grub-mkrescue to match in grub.cfg
>   search --fs-uuid --set YYYY-MM-DD-hh-mm-ss-cc
>
> I am now wondering whether it would be ok for grub-mkrescue if the GUIDs
> of the GPT would be derived reproducibly from this timestamp by default.
> (Currently they stem from /dev/urandom.)
>
> These GUIDs will of course be unique inside the GPT. But their entropy
> will be low and collisions with other ISOs could happen systematically
> because of nearly identical production times.
> Well, this can happen to the ISO 9660 --fs-uuid string under the same
> circumstances.
>
>
> So my question:
> Is there any reason known why the GPT GUID needs to have better randomness
> than the "search --fs-uuid" string ?
>
>
> Have a nice day :)
>
> Thomas
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--089e01227b1221f25e053a010a5a
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">couldn&#39;t we generate GUID&#39;s based on the current g=
it revision?<div>this way you reproduce the ISO without even looking at the=
 timestamp.</div><div><br></div><div>I don&#39;t know anything about the=C2=
=A0entropy requirements though. Lets wait for a reply of the maintainers ab=
out that.</div><div><br></div><div>Thanks</div><div>Michael</div></div><div=
 class=3D"gmail_extra"><br><div class=3D"gmail_quote">On Thu, Aug 11, 2016 =
at 9:55 PM, Thomas Schmitt <span dir=3D"ltr">&lt;<a href=3D"mailto:scdbacku=
p@gmx.net" target=3D"_blank">scdbackup@gmx.net</a>&gt;</span> wrote:<br><bl=
ockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #=
ccc solid;padding-left:1ex">Hi,<br>
<br>
i am discussing with Chris Lamb on <a href=3D"mailto:reproducible-builds@li=
sts.alioth.debian.org">reproducible-builds@lists.<wbr>alioth.debian.org</a>=
<br>
how to make production of bootable ISOs reproducible. The last (yet known)<=
br>
obstacle are the pseudo-random GUIDs of the GPT which is produced for EFI<b=
r>
bootability.<br>
<br>
Up to this obstacle it turned out that it will suffice to use the same<br>
input file tree and the same overall timestamp with xorriso -as mkisofs<br>
option<br>
=C2=A0 --modification-date=3D<wbr>YYYYMMDDhhmmsscc<br>
which was originally introduced for grub-mkrescue to match in grub.cfg<br>
=C2=A0 search --fs-uuid --set YYYY-MM-DD-hh-mm-ss-cc<br>
<br>
I am now wondering whether it would be ok for grub-mkrescue if the GUIDs<br=
>
of the GPT would be derived reproducibly from this timestamp by default.<br=
>
(Currently they stem from /dev/urandom.)<br>
<br>
These GUIDs will of course be unique inside the GPT. But their entropy<br>
will be low and collisions with other ISOs could happen systematically<br>
because of nearly identical production times.<br>
Well, this can happen to the ISO 9660 --fs-uuid string under the same<br>
circumstances.<br>
<br>
<br>
So my question:<br>
Is there any reason known why the GPT GUID needs to have better randomness<=
br>
than the &quot;search --fs-uuid&quot; string ?<br>
<br>
<br>
Have a nice day :)<br>
<br>
Thomas<br>
<br>
<br>
______________________________<wbr>_________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/<wbr>listinfo/grub-de=
vel</a><br>
</blockquote></div><br></div>

--089e01227b1221f25e053a010a5a--

