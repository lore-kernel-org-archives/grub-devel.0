Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MuHIe-0006hb-D9
	for mharc-grub-devel@gnu.org; Sat, 03 Oct 2009 22:58:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MuHIc-0006fm-BQ
	for grub-devel@gnu.org; Sat, 03 Oct 2009 22:58:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MuHIX-0006b9-J5
	for grub-devel@gnu.org; Sat, 03 Oct 2009 22:58:13 -0400
Received: from [199.232.76.173] (port=36689 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MuHIX-0006b5-Et
	for grub-devel@gnu.org; Sat, 03 Oct 2009 22:58:09 -0400
Received: from mail-vw0-f201.google.com ([209.85.212.201]:41387)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1MuHIX-0004BB-0u
	for grub-devel@gnu.org; Sat, 03 Oct 2009 22:58:09 -0400
Received: by vws39 with SMTP id 39so1158228vws.26
	for <grub-devel@gnu.org>; Sat, 03 Oct 2009 19:58:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=io1fpvlxJJ2n4LPA1s7sMhIzob1ObSjb2y6qJ29TVGQ=;
	b=FQsWuE3LpgiKWDY+NZ4aizHVJABryABdf4RChVZFccEtNmgkLVLabVBK4E5GDlpMia
	v4SWIKor3vIbHyn6WknRf+cubhKpH49VTDwgLHhUmn92R0TxzOnqu++nfA20BG82Zgbz
	Qdk0m4jL72Y/DRi9zAAs5ZXva5xTnhOu4hVHg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=OTK42t6dLJYH1YyXMEe7HDpdjt7ro0ZVGzLxp7t4E1RK8gijahaxy0m8jw/W0sjN/1
	Fwo+8AD57RdbeEIHfZXFzUW5Zx8hAnLcfgVAHWUGCH9oeL61Sr+8qncl/fehnvpHM56h
	KngQQ0UgBkMJeSdQ/PNizzsziFd8XPzE4IzRA=
MIME-Version: 1.0
Received: by 10.220.79.140 with SMTP id p12mr7475133vck.57.1254625086817; Sat, 
	03 Oct 2009 19:58:06 -0700 (PDT)
In-Reply-To: <4AC7BA2D.20106@zbh.uni-hamburg.de>
References: <4AB65A8C.9020809@zbh.uni-hamburg.de>
	<a5d587fb0909270448q69762f3eu1a3c86273f3c9a37@mail.gmail.com>
	<4ABF6203.1040009@zbh.uni-hamburg.de>
	<ca0f59980909270811s65329138p582754540f5c5903@mail.gmail.com>
	<4ABF884F.2080502@zbh.uni-hamburg.de>
	<ca0f59980909271139l166097d9vaa50ea2ceabc6971@mail.gmail.com>
	<4ABFB39E.8020105@zbh.uni-hamburg.de>
	<4AC7A1A8.6080901@zbh.uni-hamburg.de>
	<ca0f59980910031317u58bced91y1331165aaaf7cc93@mail.gmail.com>
	<4AC7BA2D.20106@zbh.uni-hamburg.de>
Date: Sun, 4 Oct 2009 13:58:06 +1100
Message-ID: <48f46e890910031958u6f91e482t3bbad03bdd327257@mail.gmail.com>
From: Peter Cros <pxwpxw8@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0016e6477a10a046860475132a07
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Macbook, Efi, Display mode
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
X-List-Received-Date: Sun, 04 Oct 2009 02:58:14 -0000

--0016e6477a10a046860475132a07
Content-Type: text/plain; charset=ISO-8859-1

There is a grub.efi binary with the double buffering fix and menutest  from
Bean here on Ubuntuforms.org apple mac subforum thread

grub2 EFI boot loader internal/external booting post #1054

http://ubuntuforums.org/showpost.php?p=8034856&postcount=1054


On Sun, Oct 4, 2009 at 7:55 AM, Stefan Bienert
<bienert@zbh.uni-hamburg.de>wrote:

> Hi again,
>
> sorry, my git-foo is not that good, can you help me getting into testing
> the demo from you menu branch?
>
> I already cloned a copy of your repo, but I do not know how to get into
> a particular branch, there.
>
> greetings,
>
> Stefan
>
> > Hi,
> >
> > Oh, that could be the double buffer problem, perhaps you can try my
> > latest graphic menu test demo in the menu branch.
>
>
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Cros (pxw)

--0016e6477a10a046860475132a07
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

There is a grub.efi binary with the double buffering fix and menutest=A0 fr=
om Bean here on Ubuntuforms.org apple mac subforum thread<br>=A0 <br>grub2 =
EFI boot loader internal/external booting post #1054<br><br><a href=3D"http=
://ubuntuforums.org/showpost.php?p=3D8034856&amp;postcount=3D1054">http://u=
buntuforums.org/showpost.php?p=3D8034856&amp;postcount=3D1054</a><br>
<br><br><div class=3D"gmail_quote">On Sun, Oct 4, 2009 at 7:55 AM, Stefan B=
ienert <span dir=3D"ltr">&lt;<a href=3D"mailto:bienert@zbh.uni-hamburg.de">=
bienert@zbh.uni-hamburg.de</a>&gt;</span> wrote:<br><blockquote class=3D"gm=
ail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt =
0pt 0pt 0.8ex; padding-left: 1ex;">
Hi again,<br>
<br>
sorry, my git-foo is not that good, can you help me getting into testing<br=
>
the demo from you menu branch?<br>
<br>
I already cloned a copy of your repo, but I do not know how to get into<br>
a particular branch, there.<br>
<br>
greetings,<br>
<font color=3D"#888888"><br>
Stefan<br>
</font><div class=3D"im"><br>
&gt; Hi,<br>
&gt;<br>
&gt; Oh, that could be the double buffer problem, perhaps you can try my<br=
>
&gt; latest graphic menu test demo in the menu branch.<br>
<br>
<br>
<br>
<br>
<br>
</div><div><div></div><div class=3D"h5">___________________________________=
____________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br><br clear=3D"all"><br>-- <br>Cros (pxw)<=
br><br><br>

--0016e6477a10a046860475132a07--


