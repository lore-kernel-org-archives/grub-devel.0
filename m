Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N7ndp-0002qu-JF
	for mharc-grub-devel@gnu.org; Tue, 10 Nov 2009 05:08:01 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N7ndn-0002q6-Tj
	for grub-devel@gnu.org; Tue, 10 Nov 2009 05:07:59 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N7ndj-0002oc-St
	for grub-devel@gnu.org; Tue, 10 Nov 2009 05:07:59 -0500
Received: from [199.232.76.173] (port=58740 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N7ndj-0002oV-LU
	for grub-devel@gnu.org; Tue, 10 Nov 2009 05:07:55 -0500
Received: from col0-omc3-s11.col0.hotmail.com ([65.55.34.149]:3656)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <paaguti@hotmail.com>) id 1N7ndj-00042V-7C
	for grub-devel@gnu.org; Tue, 10 Nov 2009 05:07:55 -0500
Received: from COL111-W62 ([65.55.34.136]) by col0-omc3-s11.col0.hotmail.com
	with Microsoft SMTPSVC(6.0.3790.3959); 
	Tue, 10 Nov 2009 02:06:30 -0800
Message-ID: <COL111-W62DB10570A822A9879ABDEB0AB0@phx.gbl>
Content-Type: multipart/alternative;
	boundary="_a0dcc0b1-2f53-4605-a93b-ef135c508705_"
X-Originating-IP: [195.235.92.26]
From: Pedro A ARANDA <paaguti@hotmail.com>
To: <grub-devel@gnu.org>
Date: Tue, 10 Nov 2009 10:06:30 +0000
Importance: Normal
In-Reply-To: <COL0-MC2-F16V1vqkG000669011@col0-mc2-f16.Col0.hotmail.com>
References: <COL0-MC2-F16V1vqkG000669011@col0-mc2-f16.Col0.hotmail.com>
MIME-Version: 1.0
X-OriginalArrivalTime: 10 Nov 2009 10:06:30.0921 (UTC)
	FILETIME=[79A0DF90:01CA61ED]
X-detected-operating-system: by monty-python.gnu.org: Windows 2000 SP4, XP SP1+
Subject: RE: Grub-devel Digest, Vol 69, Issue 19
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
X-List-Received-Date: Tue, 10 Nov 2009 10:08:00 -0000

--_a0dcc0b1-2f53-4605-a93b-ef135c508705_
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable


Hi all=2C

just my .00002 euto-cents:=20

With this function=2C you always assume that strlen(s1) <=3D strlen(s2)=2C
right?

> int
> grub_auth_strcmp (const char *s1=2C const char *s2)
> {
>   int n=3B
>   volatile int ret =3D 0=3B
>=20
>   for (n =3D grub_strlen (s1)=3B n >=3D 0=3B n--)
>   {
>     if (*s1 !=3D *s2)
>       ret |=3D 1=3B
>     else
>       ret |=3D 0=3B
>=20
>     s1++=3B s2++=3B
>   }
>=20
>   return ret=3B
> }

because if not=2C you'd have to=20

if (*s1 =3D=3D 0 || *s2 =3D=3D 0)=20
break=3B

in the loop and the return would be something like

return *s1 =3D=3D 0 && *s2 =3D=3D 0 && ret =3D=3D 1=3B

And then you can continue simplifying to

while (1) {
  if (*s1 !=3D *s2) break=3B
  if (*s1 =3D=3D 0) break=3B
  if (*s2 =3D=3D 0) break=3B
  s1++=3B s2++=3B
}
return *s1 =3D=3D 0 && *s2 =3D=3D 0=3B

Again=2C just my .00002 euro-cents or less

Cheers=2C/PA
 		 	   		 =20
_________________________________________________________________
Windows Live: Keep your friends up to date with what you do online.
http://www.microsoft.com/middleeast/windows/windowslive/see-it-in-action/so=
cial-network-basics.aspx?ocid=3DPID23461::T:WLMTAGL:ON:WL:en-xm:SI_SB_1:092=
010=

--_a0dcc0b1-2f53-4605-a93b-ef135c508705_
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
font-size: 10pt=3B
font-family:Verdana
}
--></style>
</head>
<body class=3D'hmmessage'>
Hi all=2C<br><br>just my .00002 euto-cents: <br><br>With this function=2C y=
ou always assume that strlen(s1) &lt=3B=3D strlen(s2)=2C<br>right?<br><br>&=
gt=3B int<br>&gt=3B grub_auth_strcmp (const char *s1=2C const char *s2)<br>=
&gt=3B {<br>&gt=3B   int n=3B<br>&gt=3B   volatile int ret =3D 0=3B<br>&gt=
=3B <br>&gt=3B   for (n =3D grub_strlen (s1)=3B n &gt=3B=3D 0=3B n--)<br>&g=
t=3B   {<br>&gt=3B     if (*s1 !=3D *s2)<br>&gt=3B       ret |=3D 1=3B<br>&=
gt=3B     else<br>&gt=3B       ret |=3D 0=3B<br>&gt=3B <br>&gt=3B     s1++=
=3B s2++=3B<br>&gt=3B   }<br>&gt=3B <br>&gt=3B   return ret=3B<br>&gt=3B }<=
br><br>because if not=2C you'd have to <br><br>if (*s1 =3D=3D 0 || *s2 =3D=
=3D 0) <br>break=3B<br><br>in the loop and the return would be something li=
ke<br><br>return *s1 =3D=3D 0 &amp=3B&amp=3B *s2 =3D=3D 0 &amp=3B&amp=3B re=
t =3D=3D 1=3B<br><br>And then you can continue simplifying to<br><br>while =
(1) {<br>&nbsp=3B if (*s1 !=3D *s2) break=3B<br>&nbsp=3B if (*s1 =3D=3D 0) =
break=3B<br>&nbsp=3B if (*s2 =3D=3D 0) break=3B<br>&nbsp=3B s1++=3B s2++=3B=
<br>}<br>return *s1 =3D=3D 0 &amp=3B&amp=3B *s2 =3D=3D 0=3B<br><br>Again=2C=
 just my .00002 euro-cents or less<br><br>Cheers=2C/PA<br> 		 	   		  <br /=
><hr />Windows Live: Keep your friends up to date <a href=3D'http://www.mic=
rosoft.com/middleeast/windows/windowslive/see-it-in-action/social-network-b=
asics.aspx?ocid=3DPID23461::T:WLMTAGL:ON:WL:en-xm:SI_SB_1:092010' target=3D=
'_new'>with what you do online.</a></body>
</html>=

--_a0dcc0b1-2f53-4605-a93b-ef135c508705_--


