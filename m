Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N8TPy-0004S4-Ba
	for mharc-grub-devel@gnu.org; Thu, 12 Nov 2009 01:44:30 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N8TPw-0004Qe-AQ
	for grub-devel@gnu.org; Thu, 12 Nov 2009 01:44:28 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N8TPq-0004LY-TO
	for grub-devel@gnu.org; Thu, 12 Nov 2009 01:44:27 -0500
Received: from [199.232.76.173] (port=58735 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N8TPq-0004L4-J7
	for grub-devel@gnu.org; Thu, 12 Nov 2009 01:44:22 -0500
Received: from col0-omc3-s11.col0.hotmail.com ([65.55.34.149]:18632)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <paaguti@hotmail.com>) id 1N8TPq-0006Kc-5B
	for grub-devel@gnu.org; Thu, 12 Nov 2009 01:44:22 -0500
Received: from COL111-W56 ([65.55.34.136]) by col0-omc3-s11.col0.hotmail.com
	with Microsoft SMTPSVC(6.0.3790.3959); 
	Wed, 11 Nov 2009 22:43:39 -0800
Message-ID: <COL111-W564582D781B2EC4698A45AB0A90@phx.gbl>
Content-Type: multipart/alternative;
	boundary="_c5c7f8ed-7a6e-4c75-a455-5097f251e0b4_"
X-Originating-IP: [195.235.92.26]
From: Pedro A ARANDA <paaguti@hotmail.com>
To: <grub-devel@gnu.org>
Date: Thu, 12 Nov 2009 06:43:40 +0000
Importance: Normal
In-Reply-To: <COL0-MC1-F14MZ9CxvH0084d84c@col0-mc1-f14.Col0.hotmail.com>
References: <COL0-MC1-F14MZ9CxvH0084d84c@col0-mc1-f14.Col0.hotmail.com>
MIME-Version: 1.0
X-OriginalArrivalTime: 12 Nov 2009 06:43:39.0958 (UTC)
	FILETIME=[77FECD60:01CA6363]
X-detected-operating-system: by monty-python.gnu.org: Windows 2000 SP4, XP SP1+
Cc: rmh@aybabtu.com
Subject: RE: [PATCH] prefix redefinition fix (Re: hdparm documentation)
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 12 Nov 2009 06:44:28 -0000

--_c5c7f8ed-7a6e-4c75-a455-5097f251e0b4_
Content-Type: text/plain; charset="Windows-1252"
Content-Transfer-Encoding: quoted-printable


Hi Robert

> Message: 1
> Date: Mon=2C 9 Nov 2009 16:00:17 +0100
> From: Robert Millan <rmh@aybabtu.com>
> Subject: [PATCH] prefix redefinition fix (Re: hdparm documentation)
> To: The development of GNU GRUB <grub-devel@gnu.org>
> Message-ID: <20091109150017.GA13079@thorin>
> Content-Type: text/plain=3B charset=3D"us-ascii"
>=20
> On Mon=2C Nov 09=2C 2009 at 03:13:38PM +0100=2C Robert Millan wrote:
> > On Sun=2C Nov 08=2C 2009 at 06:09:33PM +0100=2C Christian Franke wrote:
> > >
> > > After 'insmod ata'=2C loading of further modules typically fails beca=
use =20
> > > the drive in the 'prefix' variable is no longer valid.
> >=20
> > Actually=2C there's a bit more to it:  even if you reset prefix=2C it w=
on't
> > use the new path.
> >=20
> > I'm working on a fix for that right now.
>=20
> Here.  The problem is that command.lst (and friends) are only processed
> once.  I fixed this by inserting a write hook in ${prefix}.
>=20
> Would you please test and/or review?
>=20
> --=20
> Robert Millan
>=20

Sorry for the silence... to many things going on at once...
I've been able to step-up the full grub 1.97 infrastructure=2C
including the debian/ directory from the Ubuntu 09.10
sources in order to have clean install/uninstall cycles.
I'm running on a VirtualBox for all tests =3B-) but since it
takes time to setup everything=2C its quite convenient to
have snapshots you can revert to.=20

Can I apply your patch on the stock 1.97 source or do
I need the experimental sources? I had a lot of problems
with them. In fact=2C I  haven't able to produce the deb=20
packages from them.

Cheers=2C/PA


Cheers=2C/PA
 		 	   		 =20
_________________________________________________________________
Keep your friends updated=97even when you=92re not signed in.
http://www.microsoft.com/middleeast/windows/windowslive/see-it-in-action/so=
cial-network-basics.aspx?ocid=3DPID23461::T:WLMTAGL:ON:WL:en-xm:SI_SB_5:092=
010=

--_c5c7f8ed-7a6e-4c75-a455-5097f251e0b4_
Content-Type: text/html; charset="Windows-1252"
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
font-size: 10pt=3B
font-family:Verdana
}
--></style>
</head>
<body class=3D'hmmessage'>
Hi Robert<br><br>&gt=3B Message: 1<br>&gt=3B Date: Mon=2C 9 Nov 2009 16:00:=
17 +0100<br>&gt=3B From: Robert Millan &lt=3Brmh@aybabtu.com&gt=3B<br>&gt=
=3B Subject: [PATCH] prefix redefinition fix (Re: hdparm documentation)<br>=
&gt=3B To: The development of GNU GRUB &lt=3Bgrub-devel@gnu.org&gt=3B<br>&g=
t=3B Message-ID: &lt=3B20091109150017.GA13079@thorin&gt=3B<br>&gt=3B Conten=
t-Type: text/plain=3B charset=3D"us-ascii"<br>&gt=3B <br>&gt=3B On Mon=2C N=
ov 09=2C 2009 at 03:13:38PM +0100=2C Robert Millan wrote:<br>&gt=3B &gt=3B =
On Sun=2C Nov 08=2C 2009 at 06:09:33PM +0100=2C Christian Franke wrote:<br>=
&gt=3B &gt=3B &gt=3B<br>&gt=3B &gt=3B &gt=3B After 'insmod ata'=2C loading =
of further modules typically fails because  <br>&gt=3B &gt=3B &gt=3B the dr=
ive in the 'prefix' variable is no longer valid.<br>&gt=3B &gt=3B <br>&gt=
=3B &gt=3B Actually=2C there's a bit more to it:  even if you reset prefix=
=2C it won't<br>&gt=3B &gt=3B use the new path.<br>&gt=3B &gt=3B <br>&gt=3B=
 &gt=3B I'm working on a fix for that right now.<br>&gt=3B <br>&gt=3B Here.=
  The problem is that command.lst (and friends) are only processed<br>&gt=
=3B once.  I fixed this by inserting a write hook in ${prefix}.<br>&gt=3B <=
br>&gt=3B Would you please test and/or review?<br>&gt=3B <br>&gt=3B -- <br>=
&gt=3B Robert Millan<br>&gt=3B <br><br>Sorry for the silence... to many thi=
ngs going on at once...<br>I've been able to step-up the full grub 1.97 inf=
rastructure=2C<br>including the debian/ directory from the Ubuntu 09.10<br>=
sources in order to have clean install/uninstall cycles.<br>I'm running on =
a VirtualBox for all tests =3B-) but since it<br>takes time to setup everyt=
hing=2C its quite convenient to<br>have snapshots you can revert to. <br><b=
r>Can I apply your patch on the stock 1.97 source or do<br>I need the exper=
imental sources? I had a lot of problems<br>with them. In fact=2C I&nbsp=3B=
 haven't able to produce the deb <br>packages from them.<br><br>Cheers=2C/P=
A<br><br><br>Cheers=2C/PA<br> 		 	   		  <br /><hr />Keep your friends upda=
ted=97 <a href=3D'http://www.microsoft.com/middleeast/windows/windowslive/s=
ee-it-in-action/social-network-basics.aspx?ocid=3DPID23461::T:WLMTAGL:ON:WL=
:en-xm:SI_SB_5:092010' target=3D'_new'>even when you=92re not signed in.</a=
></body>
</html>=

--_c5c7f8ed-7a6e-4c75-a455-5097f251e0b4_--


