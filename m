Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cCrrF-00022F-6H
	for mharc-grub-devel@gnu.org; Fri, 02 Dec 2016 12:42:49 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34706)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cCrrC-00020f-4G
	for grub-devel@gnu.org; Fri, 02 Dec 2016 12:42:47 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cCrrB-0003kn-3L
	for grub-devel@gnu.org; Fri, 02 Dec 2016 12:42:46 -0500
Received: from mail-io0-x231.google.com ([2607:f8b0:4001:c06::231]:34435)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1cCrrA-0003kb-Rp
	for grub-devel@gnu.org; Fri, 02 Dec 2016 12:42:45 -0500
Received: by mail-io0-x231.google.com with SMTP id c21so450896739ioj.1
	for <grub-devel@gnu.org>; Fri, 02 Dec 2016 09:42:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=LyD8XgyCab7PZhgeXLcuR75zaK2wNiY0WhVyAyeOfFY=;
	b=CjMDxDQTdmENbHMslMgFZWo1taKrXI4/bPMXUfU+44PFWDjJVJ7BsYdt2+HASNZ52s
	LoVS0cLDGIPoXmbufTqsTCkL5XqSF2ZUTROQv6/1ZfGjxtGjWvK5YXOSpFladGTu2KjM
	8IdRcOJQW4BfzziWAnJ0IZiH52sqf0mxIrBhdxvudaQUFZltJYUWPTpcqUM3XQUK8lMO
	2VEASHX0Jy3ZindBCUBcM2pt0s5Jb2NCJY+vZ4CY51pQWoTy7xOoHHsqu7dCOBMGKNWm
	7bb/njR52efTPDk+/FtlHhZWQg6sBsKa3l/2NzGXpLZ6+NVy/1IfUTzQDJDKvKwf6men
	kLoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=LyD8XgyCab7PZhgeXLcuR75zaK2wNiY0WhVyAyeOfFY=;
	b=GV3vwAJJNPYOqQ0qEUm1kO676DiB4RybAccrXIzf2ybAUvsII3EQSwLZyTAKwaerCn
	sFciay8zcHK38kgmvLzRbns3iOXGe5VrdXd3HEP4SUXC1s//12WwP/NTQa4J/C0Av/nc
	zrFpFF11+w79eqveSFFKiV+A7tqYsd1m8gOeLvQiNUfm2YsU2EjuS/VP0PY/0ZsJakc2
	1HQHOcpYBP9yLONuWjr5PkONNDoUnle1VKshQW66cLPRCBs8RB8MvEUxRtLyunXQiWE6
	wDn8yOwuZr8EmmrbowIx6QpSveqKtAbtvejzBbLmHJJ3yupTJOWnlCszuWfKHL/rp53o
	bi5Q==
X-Gm-Message-State: AKaTC03nhfmgLJGeYvNmdcYPxpOhKifzL9+ssz0CIVhcz+7rM4yD88TZ5iYszKDPjf8Ye3yOGvHIgdDAic1chQ==
X-Received: by 10.107.6.10 with SMTP id 10mr6787211iog.78.1480700560912; Fri,
	02 Dec 2016 09:42:40 -0800 (PST)
MIME-Version: 1.0
References: <20161202145154.GA8718@aepfle.de>
	<e3982756-3887-7d3b-6efb-2c680a0ed52f@gmail.com>
In-Reply-To: <e3982756-3887-7d3b-6efb-2c680a0ed52f@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 02 Dec 2016 17:42:30 +0000
Message-ID: <CAEaD8JNT4XAwHj-0epDyZCo=qmoy73yPiQFBHxsK6VRaXZfTrA@mail.gmail.com>
Subject: Re: consumer of mtime in grub-mkstandalone.c:add_tar_file
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a113e00a0f3b77b0542b076b6
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c06::231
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
X-List-Received-Date: Fri, 02 Dec 2016 17:42:47 -0000

--001a113e00a0f3b77b0542b076b6
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

By default grub doesn't care about mtime but you can use -nt syntax in test
command. This is useful to e.g. find the newest kernel. This being said,
it's fine to have an override flag or environment variable to change the
mtime to some fixed value

Le ven. 2 d=C3=A9c. 2016 09:39, Andrei Borzenkov <arvidjaar@gmail.com> a =
=C3=A9crit :

> 02.12.2016 17:51, Olaf Hering =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> > Who is the consumer of the tar archive generated in
> util/grub-mkstandalone.c?
>
> It is stored as memory disk inside grub image and $prefix is set to
> point to it.
>
> > Why would that consumer need the current mtime of the added file?
>
> Well ... grub itself most likely does not (at least I do not remember
> any place where grub would depend on it). OTOH grub-mkstandalone
> provides for including of arbitrary files into archive and these files
> can be referenced by grub.cfg which also can be added to archive and
> contain arbitrary code (and theoretically also out-of-tree modules).
>
> > It breaks what Debian sells as "reproducible builds".
> > I think the call to grub_util_get_mtime in add_tar_file should be
> removed.
> >
>
> I think we could set fake mtime for grub own components (we already fake
> it in mkimage - STABLE_EMBEDDING_TIMESTAMP). For any additional file I
> would leave it up to user to set desired mtime in advance.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a113e00a0f3b77b0542b076b6
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

By default grub doesn&#39;t care about mtime but you can use -nt syntax in =
test command. This is useful to e.g. find the newest kernel. This being sai=
d, it&#39;s fine to have an override flag or environment variable to change=
 the mtime to some fixed value<br><br><div class=3D"gmail_quote"><div dir=
=3D"ltr">Le ven. 2 d=C3=A9c. 2016 09:39, Andrei Borzenkov &lt;<a href=3D"ma=
ilto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<b=
r></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border=
-left:1px #ccc solid;padding-left:1ex">02.12.2016 17:51, Olaf Hering =D0=BF=
=D0=B8=D1=88=D0=B5=D1=82:<br class=3D"gmail_msg">
&gt; Who is the consumer of the tar archive generated in util/grub-mkstanda=
lone.c?<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
It is stored as memory disk inside grub image and $prefix is set to<br clas=
s=3D"gmail_msg">
point to it.<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
&gt; Why would that consumer need the current mtime of the added file?<br c=
lass=3D"gmail_msg">
<br class=3D"gmail_msg">
Well ... grub itself most likely does not (at least I do not remember<br cl=
ass=3D"gmail_msg">
any place where grub would depend on it). OTOH grub-mkstandalone<br class=
=3D"gmail_msg">
provides for including of arbitrary files into archive and these files<br c=
lass=3D"gmail_msg">
can be referenced by grub.cfg which also can be added to archive and<br cla=
ss=3D"gmail_msg">
contain arbitrary code (and theoretically also out-of-tree modules).<br cla=
ss=3D"gmail_msg">
<br class=3D"gmail_msg">
&gt; It breaks what Debian sells as &quot;reproducible builds&quot;.<br cla=
ss=3D"gmail_msg">
&gt; I think the call to grub_util_get_mtime in add_tar_file should be remo=
ved.<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
I think we could set fake mtime for grub own components (we already fake<br=
 class=3D"gmail_msg">
it in mkimage - STABLE_EMBEDDING_TIMESTAMP). For any additional file I<br c=
lass=3D"gmail_msg">
would leave it up to user to set desired mtime in advance.<br class=3D"gmai=
l_msg">
<br class=3D"gmail_msg">
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div>

--001a113e00a0f3b77b0542b076b6--

