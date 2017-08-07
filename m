Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dekba-0004x9-8M
	for mharc-grub-devel@gnu.org; Mon, 07 Aug 2017 12:10:10 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38372)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dekbS-0004pH-5y
	for grub-devel@gnu.org; Mon, 07 Aug 2017 12:10:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dekbM-0007ay-Ez
	for grub-devel@gnu.org; Mon, 07 Aug 2017 12:10:02 -0400
Received: from mail-yw0-x22e.google.com ([2607:f8b0:4002:c05::22e]:33586)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1dekbM-0007aY-9o
	for grub-devel@gnu.org; Mon, 07 Aug 2017 12:09:56 -0400
Received: by mail-yw0-x22e.google.com with SMTP id p68so5633385ywg.0
	for <grub-devel@gnu.org>; Mon, 07 Aug 2017 09:09:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=RRgtx8PxQojDDiPE9dg8cu8lL+mKzxkDmzYEZC78vX4=;
	b=RhULOZRnxfxr3VUSk9ZShP8nRXA+UuWHKvqeEDsvu7cNbKzG9rYA8RDjU+P470CMBz
	JCS8S5g14mjCIwxOFu2do5NiA5rPx/6TY6fWgQEhlr77XoegTpGcKgMEMuF57tvMz3tm
	HWQ9VhaNSlO/Al2TPE55989ECKz9VnDDkRgQisa3lhj7+EDNEEYhQsBuAJbdgu27zFuT
	fGUnMfwPKJOyQh7wByYsUClBrKydYbgkYUYc/RyDYhDLfIh9Lf6WTRbijrZm6VCUQNAM
	GxLdBapHZdJRexb4LF5+L3x57JSDtp5Us/aDvsMvSGe4JDeIZe2DyqFXisM5GAAAQVEc
	NBWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=RRgtx8PxQojDDiPE9dg8cu8lL+mKzxkDmzYEZC78vX4=;
	b=jtGCyhttwvdhtOC8hXdJ7rzqYgNZSL6C2tngHEWpDE5ha1mnMkYtayPQ2SytNyFe/5
	RZNmbPVLqlveyclRqcrMrq91Reo4K6NIgcR7R6BXV/nI24Gnwyq6qGlV/969Zm86+DeN
	OJPGbOpQ4hbY+ZHRAFJ5hBYSlQW4Zhngq4sRBEik/pDwn1v+aHoC9+pQrvD6EyxzRXYo
	jv7XttuQy5KPXT8ncDpPZDC0LEZiMM2nrsaIN6sURrBO94ObjlVmgPhC+ZpTxyWC24A3
	WnXnzjhoE1E85ucCsxmqnisIfMmsCV6I7m5oH61vEsbMuC9BvX3gu2mzY4dsuYH74eeX
	CE8g==
X-Gm-Message-State: AHYfb5jQd/55z7l9BbyTUpbvgKcTiYP9iiNOdVVUtX7AR4YJ3h9mvnGU
	WACLBPAPauCBqksfsh+U8lMW8bO83xfa
X-Received: by 10.129.177.4 with SMTP id p4mr883298ywh.23.1502122195469; Mon,
	07 Aug 2017 09:09:55 -0700 (PDT)
MIME-Version: 1.0
References: <24380769927419764858@scdbackup.webframe.org>
	<31472768394924736204@scdbackup.webframe.org>
In-Reply-To: <31472768394924736204@scdbackup.webframe.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 07 Aug 2017 16:09:45 +0000
Message-ID: <CAEaD8JOdNDAuPpiF-F+RF3FBtoFp_d6YeciqjAb3BPoTRrbJtA@mail.gmail.com>
Subject: Re: grub-mkrescue reacts vaguely on xorriso problems
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="94eb2c145a58ded73f05562c13fa"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::22e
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
X-List-Received-Date: Mon, 07 Aug 2017 16:10:08 -0000

--94eb2c145a58ded73f05562c13fa
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Fixed both problems

Le Sat, Jul 15, 2017 =C3=A0 12:26 PM, Thomas Schmitt <scdbackup@gmx.net> a
=C3=A9crit :

> Hi,
>
> Ping.
>
> (Bug or feature ? If bug: what exactly would be the desirable behavior ?)
>
> -------------------------------------------------------------------------=
-
> Date: Wed, 14 Jun 2017 11:37:11 +0200
> From: Thomas Schmitt <scdbackup@gmx.net>
> To: grub-devel@gnu.org
> Subject: grub-mkrescue reacts vaguely on xorriso problems
>
> Hi,
>
> on occasion of
>
>   https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=3D864701
>   "grub-common: grub-mkrescue does nothing, successfully"
>
> i wonder whether the reaction of grub-mkrescue on xorriso problems
> is intended and appropriate. E.g. with:
>
>   grub-mkrescue -o output.iso SOURCE
>
> -------------------------------------------------------------------------=
-
>
> If xorriso is missing, then grub-mkrescue reports
>
>   grub-mkrescue: warning: Your xorriso doesn't support
> `--grub2-boot-info'. Some features are disabled. Please use xorriso 1.2.9
> or later..
>
> and returns exit value 0.
> I.e. it does not say that xorriso does not work at all and it does not
> indicate the failure to its caller.
>
> I understand from
>   http://git.savannah.gnu.org/cgit/grub.git/tree/util/grub-mkrescue.c#n57=
1
> that the warning is only emitted if the ISO gets prepared for x86 BIOS.
> So in other cases the run might be totally silent (did not test).
>
> Several distros ship grub-mkrescue in packages which do not mandatorily
> depend on xorriso. So a clearer message from upstream about the necessity
> of xorriso seems desirable.
>
> -------------------------------------------------------------------------=
-
>
> If xorriso is executable and of sufficient version but the user makes a
> mistake with grub-mkrescue argument SOURCE (or with some added xorrisofs
> options), then xorriso aborts with e.g.
>
>   xorriso : FAILURE : Cannot determine attributes of source file '...' :
> No such file or directory
>   ...
>   xorriso : aborting : -abort_on 'FAILURE' encountered 'FAILURE'
>
> no ISO image emerges but grub-mkrescue exits with value 0.
>
> A xorriso batch run returns exit value 5 if it aborts due to the -abort_o=
n
> threshold. But grub-mkrescue ignores the exit value of xorriso in
>   http://git.savannah.gnu.org/cgit/grub.git/tree/util/grub-mkrescue.c#n96=
3
>
> -------------------------------------------------------------------------=
-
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

--94eb2c145a58ded73f05562c13fa
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Fixed both problems</div><br><div class=3D"gmail_quote"><d=
iv dir=3D"ltr">Le=C2=A0Sat, Jul 15, 2017 =C3=A0=C2=A012:26 PM, Thomas Schmi=
tt &lt;<a href=3D"mailto:scdbackup@gmx.net">scdbackup@gmx.net</a>&gt; a =C3=
=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0=
 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Hi,<br>
<br>
Ping.<br>
<br>
(Bug or feature ? If bug: what exactly would be the desirable behavior ?)<b=
r>
<br>
--------------------------------------------------------------------------<=
br>
Date: Wed, 14 Jun 2017 11:37:11 +0200<br>
From: Thomas Schmitt &lt;<a href=3D"mailto:scdbackup@gmx.net" target=3D"_bl=
ank">scdbackup@gmx.net</a>&gt;<br>
To: <a href=3D"mailto:grub-devel@gnu.org" target=3D"_blank">grub-devel@gnu.=
org</a><br>
Subject: grub-mkrescue reacts vaguely on xorriso problems<br>
<br>
Hi,<br>
<br>
on occasion of<br>
<br>
=C2=A0 <a href=3D"https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=3D86470=
1" rel=3D"noreferrer" target=3D"_blank">https://bugs.debian.org/cgi-bin/bug=
report.cgi?bug=3D864701</a><br>
=C2=A0 &quot;grub-common: grub-mkrescue does nothing, successfully&quot;<br=
>
<br>
i wonder whether the reaction of grub-mkrescue on xorriso problems<br>
is intended and appropriate. E.g. with:<br>
<br>
=C2=A0 grub-mkrescue -o output.iso SOURCE<br>
<br>
--------------------------------------------------------------------------<=
br>
<br>
If xorriso is missing, then grub-mkrescue reports<br>
<br>
=C2=A0 grub-mkrescue: warning: Your xorriso doesn&#39;t support `--grub2-bo=
ot-info&#39;. Some features are disabled. Please use xorriso 1.2.9 or later=
..<br>
<br>
and returns exit value 0.<br>
I.e. it does not say that xorriso does not work at all and it does not<br>
indicate the failure to its caller.<br>
<br>
I understand from<br>
=C2=A0 <a href=3D"http://git.savannah.gnu.org/cgit/grub.git/tree/util/grub-=
mkrescue.c#n571" rel=3D"noreferrer" target=3D"_blank">http://git.savannah.g=
nu.org/cgit/grub.git/tree/util/grub-mkrescue.c#n571</a><br>
that the warning is only emitted if the ISO gets prepared for x86 BIOS.<br>
So in other cases the run might be totally silent (did not test).<br>
<br>
Several distros ship grub-mkrescue in packages which do not mandatorily<br>
depend on xorriso. So a clearer message from upstream about the necessity<b=
r>
of xorriso seems desirable.<br>
<br>
--------------------------------------------------------------------------<=
br>
<br>
If xorriso is executable and of sufficient version but the user makes a<br>
mistake with grub-mkrescue argument SOURCE (or with some added xorrisofs<br=
>
options), then xorriso aborts with e.g.<br>
<br>
=C2=A0 xorriso : FAILURE : Cannot determine attributes of source file &#39;=
...&#39; : No such file or directory<br>
=C2=A0 ...<br>
=C2=A0 xorriso : aborting : -abort_on &#39;FAILURE&#39; encountered &#39;FA=
ILURE&#39;<br>
<br>
no ISO image emerges but grub-mkrescue exits with value 0.<br>
<br>
A xorriso batch run returns exit value 5 if it aborts due to the -abort_on<=
br>
threshold. But grub-mkrescue ignores the exit value of xorriso in<br>
=C2=A0 <a href=3D"http://git.savannah.gnu.org/cgit/grub.git/tree/util/grub-=
mkrescue.c#n963" rel=3D"noreferrer" target=3D"_blank">http://git.savannah.g=
nu.org/cgit/grub.git/tree/util/grub-mkrescue.c#n963</a><br>
<br>
--------------------------------------------------------------------------<=
br>
<br>
Have a nice day :)<br>
<br>
Thomas<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--94eb2c145a58ded73f05562c13fa--

