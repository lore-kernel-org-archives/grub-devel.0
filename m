Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XYejQ-0002r7-2S
	for mharc-grub-devel@gnu.org; Mon, 29 Sep 2014 13:27:28 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35547)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1XYej8-0002W8-5B
	for grub-devel@gnu.org; Mon, 29 Sep 2014 13:27:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1XYeip-0001by-OQ
	for grub-devel@gnu.org; Mon, 29 Sep 2014 13:27:10 -0400
Received: from mail-wi0-x231.google.com ([2a00:1450:400c:c05::231]:49531)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1XYeip-0001Z7-Hr
	for grub-devel@gnu.org; Mon, 29 Sep 2014 13:26:51 -0400
Received: by mail-wi0-f177.google.com with SMTP id cc10so1607480wib.16
	for <grub-devel@gnu.org>; Mon, 29 Sep 2014 10:26:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=gLUWebTfwf91wMIyvP/JINGfv/bGmyJqF80oi3VLv7Y=;
	b=oZW/VDGicBwypN80ungIKKbsXUnGLjUZwz4Jo8s7GHyYYwO/wNRmGwJ3u3a+iqpMfJ
	SzMLGabpay6J9hEeACD4S+Ldc3p88OHyrBiZhZGC7xHCf9hkiIbCOK6ZSouvMe+IebYE
	tsmyaOhG849q5Md4pxXUljszYCBTwuPqd67CzfB9iRkm9DeGFFSRsmJN6uhYVIQeoRZz
	iweF6JzSTjVX+6I4xvmjq808mpt3DJHRg9K4HpGelrAr+pllfUMVHRX3jd6D/+08nqne
	bRI06gzbdepyQqVaWmmzjM8/L58bj2BGuWcvSbE+EbKwmFPgtsPmPD6N3lVqdB9TtGOC
	woQA==
MIME-Version: 1.0
X-Received: by 10.194.157.230 with SMTP id wp6mr29062969wjb.15.1412011207202; 
	Mon, 29 Sep 2014 10:20:07 -0700 (PDT)
Received: by 10.194.192.132 with HTTP; Mon, 29 Sep 2014 10:20:07 -0700 (PDT)
In-Reply-To: <20140929110401.GA10711@riva.ucam.org>
References: <CAN9vWD+Trv9D3VAQzBUPo-6XqmQEY5==+y2hZ64BgfXyB4UT0A@mail.gmail.com>
	<20140929110401.GA10711@riva.ucam.org>
Date: Mon, 29 Sep 2014 19:20:07 +0200
Message-ID: <CAN9vWD+VbyKV_Qi609W+0QZ_aXS6p55xeHJ+uEq011Aaht5LSQ@mail.gmail.com>
Subject: Re: get partition by name
From: Michael Zimmermann <sigmaepsilon92@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=089e013c64686c9c7b0504377ab8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::231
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
X-List-Received-Date: Mon, 29 Sep 2014 17:27:26 -0000

--089e013c64686c9c7b0504377ab8
Content-Type: text/plain; charset=UTF-8

as it seems this commands looks for some filesystem specific label only.
What I need is the partition name set in the GPT/MBR partition table.

On Mon, Sep 29, 2014 at 1:04 PM, Colin Watson <cjwatson@ubuntu.com> wrote:

> On Mon, Sep 29, 2014 at 10:25:51AM +0200, Michael Zimmermann wrote:
> > currently GRUB allows selecting partitions by the partition number only -
> > like (hd0,11).
> > Sometimes - especially for embedded systems it would be useful to be able
> > to select them by the name define in the partition table. like:
> (hd0,boot)
> > or (hd0,rootfs).
> >
> > Are they any plans(or existing features which I missed) for this?
>
> Use the "search" command.
>
>   https://www.gnu.org/software/grub/manual/grub.html#search
>
> --
> Colin Watson                                       [cjwatson@ubuntu.com]
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--089e013c64686c9c7b0504377ab8
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">as it seems this commands looks for some filesystem specif=
ic label only. What I need is the partition name set in the GPT/MBR partiti=
on table.</div><div class=3D"gmail_extra"><br><div class=3D"gmail_quote">On=
 Mon, Sep 29, 2014 at 1:04 PM, Colin Watson <span dir=3D"ltr">&lt;<a href=
=3D"mailto:cjwatson@ubuntu.com" target=3D"_blank">cjwatson@ubuntu.com</a>&g=
t;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0=
 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div class=3D"HOEnZb"><d=
iv class=3D"h5">On Mon, Sep 29, 2014 at 10:25:51AM +0200, Michael Zimmerman=
n wrote:<br>
&gt; currently GRUB allows selecting partitions by the partition number onl=
y -<br>
&gt; like (hd0,11).<br>
&gt; Sometimes - especially for embedded systems it would be useful to be a=
ble<br>
&gt; to select them by the name define in the partition table. like: (hd0,b=
oot)<br>
&gt; or (hd0,rootfs).<br>
&gt;<br>
&gt; Are they any plans(or existing features which I missed) for this?<br>
<br>
</div></div>Use the &quot;search&quot; command.<br>
<br>
=C2=A0 <a href=3D"https://www.gnu.org/software/grub/manual/grub.html#search=
" target=3D"_blank">https://www.gnu.org/software/grub/manual/grub.html#sear=
ch</a><br>
<span class=3D"HOEnZb"><font color=3D"#888888"><br>
--<br>
Colin Watson=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0[<a href=3D"mailto:cjwatson@ubuntu.com">cjwatson@ubuntu.com</a>]<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</font></span></blockquote></div><br></div>

--089e013c64686c9c7b0504377ab8--

