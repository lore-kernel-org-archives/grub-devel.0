Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Szt4Q-0007PF-JR
	for mharc-grub-devel@gnu.org; Fri, 10 Aug 2012 13:32:22 -0400
Received: from eggs.gnu.org ([208.118.235.92]:40372)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <legendary_bibo@hotmail.com>) id 1Szt4M-0007O3-RQ
	for grub-devel@gnu.org; Fri, 10 Aug 2012 13:32:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <legendary_bibo@hotmail.com>) id 1Szt4L-00068n-KT
	for grub-devel@gnu.org; Fri, 10 Aug 2012 13:32:18 -0400
Received: from col0-omc3-s7.col0.hotmail.com ([65.55.34.145]:12560)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <legendary_bibo@hotmail.com>) id 1Szt4L-00068B-ES
	for grub-devel@gnu.org; Fri, 10 Aug 2012 13:32:17 -0400
Received: from COL002-W3 ([65.55.34.135]) by col0-omc3-s7.col0.hotmail.com
	with Microsoft SMTPSVC(6.0.3790.4675); 
	Fri, 10 Aug 2012 10:32:16 -0700
Message-ID: <COL002-W3836D8D31DA35AC368DA8FDB30@phx.gbl>
Content-Type: multipart/alternative;
	boundary="_815351e7-2411-4de4-9830-2dcb6bbeb9f7_"
X-Originating-IP: [184.98.247.48]
From: Gerard Butler <legendary_bibo@hotmail.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: RE: Does Grub 2.00 fix the gfxmenu delay when using a theme?
Date: Fri, 10 Aug 2012 11:32:15 -0600
Importance: Normal
In-Reply-To: <F32B6274-83F3-43B9-9F64-F23548710EF9@oracle.com>
References: <COL002-W72F4E48F754FA7B4D8E5EEFDB30@phx.gbl>,
	<F32B6274-83F3-43B9-9F64-F23548710EF9@oracle.com>
MIME-Version: 1.0
X-OriginalArrivalTime: 10 Aug 2012 17:32:16.0671 (UTC)
	FILETIME=[161372F0:01CD771E]
X-detected-operating-system: by eggs.gnu.org: Windows 2000 SP4, XP SP1+
X-Received-From: 65.55.34.145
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
X-List-Received-Date: Fri, 10 Aug 2012 17:32:21 -0000

--_815351e7-2411-4de4-9830-2dcb6bbeb9f7_
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

Ah thanks. I'll try it myself and include instructions on upgrading Grub in=
 my themes in the future.

Subject: Re: Does Grub 2.00 fix the gfxmenu delay when using a theme?
From: seth.goldberg@oracle.com
Date: Fri=2C 10 Aug 2012 10:01:54 -0700
To: grub-devel@gnu.org

Hi=2C

On Aug 10=2C 2012=2C at 9:40 AM=2C Gerard Butler <legendary_bibo@hotmail.co=
m> wrote:

=0A=
=0A=
=0A=
I searched all around to see if the gfxmenu was patched in 2.00 to fix the =
delay some users were experiencing when using a theme for Grub=2C so I was =
just wondering if this was fixed or not (I experience this on one of my lap=
tops=2C and recently started experiencing it on another laptop recently onc=
e I set up a triple boot). Every time I make a new theme I get asked by 5-8=
 users as to why there's a delay=2C and I don't really know what to tell th=
em or how to fix it. If upgrading to 2.00 fixes the issue then I'd be glad =
to point them in the right direction on how to do so. 		 	   		  =0A=

There were a few optimizations that Vladimir and others committed=2C so ple=
ase try the latest trunk.  In my experience=2C the changes resulted in a 2x=
 speedup.  There is still a small delay but it's reasonable now.
  --S

_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
https://lists.gnu.org/mailman/listinfo/grub-devel

_______________________________________________=0A=
Grub-devel mailing list=0A=
Grub-devel@gnu.org=0A=
https://lists.gnu.org/mailman/listinfo/grub-devel 		 	   		  =

--_815351e7-2411-4de4-9830-2dcb6bbeb9f7_
Content-Type: text/html; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<style><!--
.hmmessage P
{
margin:0px=3B
padding:0px
}
body.hmmessage
{
font-size: 12pt=3B
font-family:Calibri
}
--></style></head>
<body class=3D'hmmessage'><div dir=3D'ltr'>Ah thanks. I'll try it myself an=
d include instructions on upgrading Grub in my themes in the future.<br><br=
><div><div id=3D"SkyDrivePlaceholder"></div><hr id=3D"stopSpelling">Subject=
: Re: Does Grub 2.00 fix the gfxmenu delay when using a theme?<br>From: set=
h.goldberg@oracle.com<br>Date: Fri=2C 10 Aug 2012 10:01:54 -0700<br>To: gru=
b-devel@gnu.org<br><br><div>Hi=2C<br><br>On Aug 10=2C 2012=2C at 9:40 AM=2C=
 Gerard Butler &lt=3B<a href=3D"mailto:legendary_bibo@hotmail.com">legendar=
y_bibo@hotmail.com</a>&gt=3B wrote:<br><br></div><div></div><blockquote><di=
v>=0A=
=0A=
<style><!--=0A=
.ExternalClass .ecxhmmessage P=0A=
{padding:0px=3B}=0A=
.ExternalClass body.ecxhmmessage=0A=
{font-size:12pt=3Bfont-family:Calibri=3B}=0A=
=0A=
--></style>=0A=
<div dir=3D"ltr">I searched all around to see if the gfxmenu was patched in=
 2.00 to fix the delay some users were experiencing when using a theme for =
Grub=2C so I was just wondering if this was fixed or not (I experience this=
 on one of my laptops=2C and recently started experiencing it on another la=
ptop recently once I set up a triple boot). Every time I make a new theme I=
 get asked by 5-8 users as to why there's a delay=2C and I don't really kno=
w what to tell them or how to fix it. If upgrading to 2.00 fixes the issue =
then I'd be glad to point them in the right direction on how to do so. 		 	=
   		  </div>=0A=
</div></blockquote><div><br></div><div>There were a few optimizations that =
Vladimir and others committed=2C so please try the latest trunk. &nbsp=3BIn=
 my experience=2C the changes resulted in a 2x speedup. &nbsp=3BThere is st=
ill a small delay but it's reasonable now.</div><div><br></div><div>&nbsp=
=3B --S</div><div><br></div><br><blockquote><div><span>____________________=
___________________________</span><br><span>Grub-devel mailing list</span><=
br><span><a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a></span=
><br><span><a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" ta=
rget=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</a></span=
><br></div></blockquote><br>_______________________________________________=
=0A=
Grub-devel mailing list=0A=
Grub-devel@gnu.org=0A=
https://lists.gnu.org/mailman/listinfo/grub-devel</div> 		 	   		  </div></=
body>
</html>=

--_815351e7-2411-4de4-9830-2dcb6bbeb9f7_--

