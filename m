Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JMb0h-0000jn-Ag
	for mharc-grub-devel@gnu.org; Tue, 05 Feb 2008 22:31:43 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JMb0f-0000i0-U3
	for grub-devel@gnu.org; Tue, 05 Feb 2008 22:31:41 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JMb0d-0000gU-Dp
	for grub-devel@gnu.org; Tue, 05 Feb 2008 22:31:40 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JMb0d-0000gR-9R
	for grub-devel@gnu.org; Tue, 05 Feb 2008 22:31:39 -0500
Received: from wr-out-0506.google.com ([64.233.184.225])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgvbhaskar@gmail.com>) id 1JMb0d-00067G-1g
	for grub-devel@gnu.org; Tue, 05 Feb 2008 22:31:39 -0500
Received: by wr-out-0506.google.com with SMTP id 58so2394042wri.10
	for <grub-devel@gnu.org>; Tue, 05 Feb 2008 19:31:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	bh=5G4+AJL4sqDz+y0aZ3MUnJipOtGgnN3G2eStqWmmSfw=;
	b=JsyAMeZ9BY5CbYaipcGZw3a8Nw+WxHn0Mw0K9ReDiQJaO8Vpmv2nei1ajqbP+CxaDgJJxIYk/wsjRCwsuJJMIUcbofaUO5idNUix+1aOxEXVARW/AgEDA3PHScUuMvKIUv/R5xM6EixNWz0qFeJHhLbokCjtUxFbHaBhy6rZvf8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=aSzoz7qx+M4ozTFLfdqiArPxuC3jxPXLYFDcxsA7+7wKiSc+A51btsNlmYh0SVw1JtzyfWT58HwA1hPSr/+7tvvOEi6HyQ2orVVvT0BMBjQLzd2eXtpwGi3ANmEmkamosqfHUr51hbkxuM4ay+zAiXzH2iTfL/VGOqk6uRKteB4=
Received: by 10.142.212.19 with SMTP id k19mr4897142wfg.224.1202268696059;
	Tue, 05 Feb 2008 19:31:36 -0800 (PST)
Received: by 10.142.113.10 with HTTP; Tue, 5 Feb 2008 19:31:36 -0800 (PST)
Message-ID: <a3e372390802051931l6de045d2i86dceef44a8b8208@mail.gmail.com>
Date: Wed, 6 Feb 2008 09:01:36 +0530
From: "G vijaya Bhaskar Muppana" <mgvbhaskar@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080205141403.GA26667@thorin>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_18043_21228401.1202268696074"
References: <a3e372390802050426l2a98d26bjaaaa04df5b866c2d@mail.gmail.com>
	<20080205141403.GA26667@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: Testing Grub2 on EFI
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
X-List-Received-Date: Wed, 06 Feb 2008 03:31:42 -0000

------=_Part_18043_21228401.1202268696074
Content-Type: text/plain; charset=WINDOWS-1252
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Feb 5, 2008 7:44 PM, Robert Millan <rmh@aybabtu.com> wrote:

> On Tue, Feb 05, 2008 at 05:56:37PM +0530, G vijaya Bhaskar Muppana wrote:
> > Hi,
> >
> > I am new to firmware world. I am trying to load Linux using Grub2 on
> EFI. I
> > am trying this on my desktop with intel dual core processor (It's not a
> Mac
> > machine). I have created a DUET USB for EFI environment.  When I try to
> > boot with grub, it is failing to find the device name and unable to set
> the
> > prefix. Consequently, it is failing to load  "normal.mod".
> >
> > Please share your experiences, if any of you tried to use grub on EFI
> > through USB.
>
> Did you try if USB boot works via bootcamp?
>
> --
> Robert Millan
>
> <GPLv2> I know my rights; I want my phone call!
> <DRM> What use is a phone call=85 if you are unable to speak?
> (as seen on /.)
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


I am not using Mac Machine. I have created EFI environment in USB disk usin=
g
DUET, given in https://www.tianocore.org/

bhaskar

------=_Part_18043_21228401.1202268696074
Content-Type: text/html; charset=WINDOWS-1252
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

<br><div class=3D"gmail_quote">On Feb 5, 2008 7:44 PM, Robert Millan &lt;<a=
 href=3D"mailto:rmh@aybabtu.com">rmh@aybabtu.com</a>&gt; wrote:<br><blockqu=
ote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204=
); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<div><div></div><div class=3D"Wj3C7c">On Tue, Feb 05, 2008 at 05:56:37PM +0=
530, G vijaya Bhaskar Muppana wrote:<br>&gt; Hi,<br>&gt;<br>&gt; I am new t=
o firmware world. I am trying to load Linux using Grub2 on EFI. I<br>&gt; a=
m trying this on my desktop with intel dual core processor (It&#39;s not a =
Mac<br>
&gt; machine). I have created a DUET USB for EFI environment. &nbsp;When I =
try to<br>&gt; boot with grub, it is failing to find the device name and un=
able to set the<br>&gt; prefix. Consequently, it is failing to load &nbsp;&=
quot;normal.mod&quot;.<br>
&gt;<br>&gt; Please share your experiences, if any of you tried to use grub=
 on EFI<br>&gt; through USB.<br><br></div></div>Did you try if USB boot wor=
ks via bootcamp?<br><br>--<br>Robert Millan<br><br>&lt;GPLv2&gt; I know my =
rights; I want my phone call!<br>
&lt;DRM&gt; What use is a phone call=85 if you are unable to speak?<br>(as =
seen on /.)<br><br><br>_______________________________________________<br>G=
rub-devel mailing list<br><a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@=
gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br></blockquote></=
div><br><br>I am not using Mac Machine. I have created EFI environment in U=
SB disk using DUET, given in <a href=3D"https://www.tianocore.org/">https:/=
/www.tianocore.org/</a><br>
<br>bhaskar<br><br>

------=_Part_18043_21228401.1202268696074--


