Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Ulwqa-0003Q7-1q
	for mharc-grub-devel@gnu.org; Mon, 10 Jun 2013 03:49:00 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59463)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pskirann@gmail.com>) id 1UlwqV-0003Pq-A4
	for grub-devel@gnu.org; Mon, 10 Jun 2013 03:48:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pskirann@gmail.com>) id 1UlwqS-0002wJ-G0
	for grub-devel@gnu.org; Mon, 10 Jun 2013 03:48:55 -0400
Received: from mail-qa0-x231.google.com ([2607:f8b0:400d:c00::231]:53061)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pskirann@gmail.com>) id 1UlwqS-0002wB-A5
	for grub-devel@gnu.org; Mon, 10 Jun 2013 03:48:52 -0400
Received: by mail-qa0-f49.google.com with SMTP id hu16so2132810qab.1
	for <grub-devel@gnu.org>; Mon, 10 Jun 2013 00:48:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=5G1f2h0vIRWoE4gTYApeC7GtO88wxn7XEtH1D3oZjY4=;
	b=AL8KtfSgd2HB0NvA/lESr3BU7/HirUPJQPoJ8wb8o6+Sutpjbl6gnfPPUNFbkKwuWX
	mj7FhfSGfMw/2jULwLoB8uTNT6ld9wfnKS5zcgQMzDzRXL1oRX5/8yDZjYhBwRQ8mh+e
	CJTeIYfwq/RE37fEEJ/RlouNcN+SW+twmGphs498C7TPbEqQw2PT2IsfxgtrpZbZs2Ks
	vQy0nQtbKEr0oQWrhfC9E8Od8tWhfAdge8jME4ff8thLOKy4Mk+1f96+H4lZ/A5M5jti
	1Aw+7moP/ZgZXyGjhR2KhtdtxOcPAooHT3dR+fdllAksjnIGLRcx6mPrst6aPXBkoZhS
	wkjQ==
MIME-Version: 1.0
X-Received: by 10.224.60.195 with SMTP id q3mr1209283qah.82.1370850531720;
	Mon, 10 Jun 2013 00:48:51 -0700 (PDT)
Received: by 10.49.0.66 with HTTP; Mon, 10 Jun 2013 00:48:51 -0700 (PDT)
In-Reply-To: <BLU173-W1964F1E2660BF6D495D25AFD9B0@phx.gbl>
References: <CADqfLFpN0upVjHr2zHevOi_+AJTVriTChwho1uZOk=qepRVPow@mail.gmail.com>
	<BLU173-W1964F1E2660BF6D495D25AFD9B0@phx.gbl>
Date: Mon, 10 Jun 2013 13:18:51 +0530
Message-ID: <CADqfLFq3Y4hRHtwG8vOrceKNY8aPcZCZ9oS2ODKEuNKcrtujRg@mail.gmail.com>
Subject: Re: selected item highlight styled box
From: kiran ps <pskirann@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a1132e184fbdf8d04dec8025f
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c00::231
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
X-List-Received-Date: Mon, 10 Jun 2013 07:48:59 -0000

--001a1132e184fbdf8d04dec8025f
Content-Type: text/plain; charset=ISO-8859-1

in my boot menu selected items frame overlaps adjacent items
if the dimension of selected items frame is that of item height
as mentioned in the grub theme guide
sizes of selected item's frame is full item's height
full item's height =item_height + pad_top + pad_bottom - 1.
i think overlap is caused due to pad_top and pad_bottom
is there way set the value of pad_top and pad_bottom
i want it to set to zero


On 10 June 2013 01:01, Gerard Butler <legendary_bibo@hotmail.com> wrote:

> The dimension is the value of the item height
>
> ------------------------------
> Date: Sun, 9 Jun 2013 13:50:21 +0530
> Subject: selected item highlight styled box
> From: pskirann@gmail.com
> To: Grub-devel@gnu.org
>
> what is dimension of selected item highlight styled box when it is
> appears in boot menu
>
> _______________________________________________ Grub-devel mailing list
> Grub-devel@gnu.org https://lists.gnu.org/mailman/listinfo/grub-devel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--001a1132e184fbdf8d04dec8025f
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div style><font color=3D"#000000" face=3D"sans-serif"><sp=
an style=3D"line-height:19.1875px">in my=A0boot menu=A0selected items frame=
 overlaps adjacent items</span></font></div><div style><span style=3D"color=
:rgb(0,0,0);font-family:sans-serif;font-size:13px;line-height:19.1875px">if=
 the dimension of=A0</span><span style=3D"font-size:13px;color:rgb(0,0,0);f=
ont-family:sans-serif;line-height:19.1875px">selected items frame is that o=
f item height</span></div>
<div style><span style=3D"font-size:13px;color:rgb(0,0,0);font-family:sans-=
serif;line-height:19.1875px">as mentioned in the grub theme guide</span></d=
iv><div style><span style=3D"color:rgb(0,0,0);font-family:sans-serif;font-s=
ize:13px;line-height:19.1875px">sizes of selected item&#39;s frame is full =
item&#39;s height</span></div>
<div style><span style=3D"color:rgb(0,0,0);font-family:sans-serif;font-size=
:13px;line-height:19.1875px">full item&#39;s height =3D</span><tt style=3D"=
font-size:13px;font-family:monospace,&#39;Courier New&#39;;color:rgb(0,0,0)=
;line-height:19.1875px">item_height + pad_top + pad_bottom - 1</tt><span st=
yle=3D"font-size:13px;color:rgb(0,0,0);font-family:sans-serif;line-height:1=
9.1875px">.</span></div>
<div style><span style=3D"font-size:13px;color:rgb(0,0,0);font-family:sans-=
serif;line-height:19.1875px">i think overlap is caused due to pad_top and p=
ad_bottom</span></div><div style><span style=3D"font-size:13px;color:rgb(0,=
0,0);font-family:sans-serif;line-height:19.1875px">is there way set the val=
ue of pad_top and pad_bottom=A0</span></div>
<div style><span style=3D"font-size:13px;color:rgb(0,0,0);font-family:sans-=
serif;line-height:19.1875px">i want it to set to zero</span><br></div></div=
><div class=3D"gmail_extra"><br><br><div class=3D"gmail_quote">On 10 June 2=
013 01:01, Gerard Butler <span dir=3D"ltr">&lt;<a href=3D"mailto:legendary_=
bibo@hotmail.com" target=3D"_blank">legendary_bibo@hotmail.com</a>&gt;</spa=
n> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">


<div><div dir=3D"ltr">The dimension is the value of the item height<br><br>=
<div><hr>Date: Sun, 9 Jun 2013 13:50:21 +0530<br>Subject: selected item hig=
hlight styled box<br>From: <a href=3D"mailto:pskirann@gmail.com" target=3D"=
_blank">pskirann@gmail.com</a><br>
To: <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.=
org</a><br><br><div dir=3D"ltr">what is dimension of=A0<span style=3D"font-=
size:medium;font-family:&#39;Times New Roman&#39;">selected item highlight =
styled box when it is appears in boot menu</span></div>

<br>_______________________________________________
Grub-devel mailing list
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a></div> 		 	   		 =
 </div></div>
<br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br></div>

--001a1132e184fbdf8d04dec8025f--

