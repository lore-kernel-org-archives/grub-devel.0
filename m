Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YriZl-0005Ro-SM
	for mharc-grub-devel@gnu.org; Mon, 11 May 2015 03:56:33 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52363)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YriZk-0005Rf-Db
	for grub-devel@gnu.org; Mon, 11 May 2015 03:56:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YriZj-0005nN-6Z
	for grub-devel@gnu.org; Mon, 11 May 2015 03:56:32 -0400
Received: from mail-wi0-x229.google.com ([2a00:1450:400c:c05::229]:37205)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YriZi-0005nI-Vu
	for grub-devel@gnu.org; Mon, 11 May 2015 03:56:31 -0400
Received: by widdi4 with SMTP id di4so86258517wid.0
	for <grub-devel@gnu.org>; Mon, 11 May 2015 00:56:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=cm0QJJXRQOCNyYVp6/UNhmIoEBSN8+hcdkIbnO6vo+4=;
	b=rsYHR2tgiMYVX02FBkq1YZ39lRA+3pGTvIgBA982PiEJiIU7FW19woStKp+wgLLN4K
	08Wn5NYXR13GJo3rn2WFofa1uwd5u0Iktnn57xgo0HLgYCb9wDEsVQk+k8ViyBY/wFad
	bKrDRK3FU/VuPeAn5nctBdBN4X91HQ7rVG7gxSHDpWNP+c6/k6BAFgYBRaxdDCr++yG/
	hBW/CScqO2gmb3tLKDSLECIB8YERzWWmCfGvBjl8l8PUog4Ul5+DIoMzz9udyY+8h76m
	ZOHq47qhAHpJJ48LLw/rq1fnOguGau5VMISnPUFYAKiRQUXShMDTCbG9Z3T2Qk3l7+XY
	SVoQ==
MIME-Version: 1.0
X-Received: by 10.194.82.38 with SMTP id f6mr17209828wjy.16.1431330990119;
	Mon, 11 May 2015 00:56:30 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Mon, 11 May 2015 00:56:29 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Mon, 11 May 2015 00:56:29 -0700 (PDT)
In-Reply-To: <20150511074550.GA20847@aepfle.de>
References: <20150508180551.GA3996@aepfle.de>
	<20150511074550.GA20847@aepfle.de>
Date: Mon, 11 May 2015 09:56:29 +0200
Message-ID: <CAEaD8JMyVw63WP10cgtvu+pRSWXXc11x8p=r8QAm=AMzaDVj5w@mail.gmail.com>
Subject: Re: cursor position does not follow output
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7bf0bfc238e1920515c9b7e4
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::229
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
X-List-Received-Date: Mon, 11 May 2015 07:56:33 -0000

--047d7bf0bfc238e1920515c9b7e4
Content-Type: text/plain; charset=UTF-8

It's not forced, it's default. Unfortunately there is no way to know
terminal size on xen, so we assume 80x24 size. You cab specify a different
size with terminfo -g parameter
On May 11, 2015 9:52 AM, "Olaf Hering" <olaf@aepfle.de> wrote:

> On Fri, May 08, Olaf Hering wrote:
>
> > Where is the code which controls the cursor position?
>
> Looks like the issue is this forced size:
> struct grub_terminfo_output_state grub_console_terminfo_output = {
>   .put = put,
>   .size = {80, 24}
> };
>
> Is grub supposed to do all its scrolling within those margins?
> If so that is likely broken.
>
> Olaf
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--047d7bf0bfc238e1920515c9b7e4
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">It&#39;s not forced, it&#39;s default. Unfortunately there i=
s no way to know terminal size on xen, so we assume 80x24 size. You cab spe=
cify a different size with terminfo -g parameter</p>
<div class=3D"gmail_quote">On May 11, 2015 9:52 AM, &quot;Olaf Hering&quot;=
 &lt;<a href=3D"mailto:olaf@aepfle.de">olaf@aepfle.de</a>&gt; wrote:<br typ=
e=3D"attribution"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .=
8ex;border-left:1px #ccc solid;padding-left:1ex">On Fri, May 08, Olaf Herin=
g wrote:<br>
<br>
&gt; Where is the code which controls the cursor position?<br>
<br>
Looks like the issue is this forced size:<br>
struct grub_terminfo_output_state grub_console_terminfo_output =3D {<br>
=C2=A0 .put =3D put,<br>
=C2=A0 .size =3D {80, 24}<br>
};<br>
<br>
Is grub supposed to do all its scrolling within those margins?<br>
If so that is likely broken.<br>
<br>
Olaf<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div>

--047d7bf0bfc238e1920515c9b7e4--

