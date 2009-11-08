Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N79gH-0000lV-EK
	for mharc-grub-devel@gnu.org; Sun, 08 Nov 2009 10:27:53 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N79gF-0000kv-Sz
	for grub-devel@gnu.org; Sun, 08 Nov 2009 10:27:51 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N79gB-0000hq-2H
	for grub-devel@gnu.org; Sun, 08 Nov 2009 10:27:51 -0500
Received: from [199.232.76.173] (port=47413 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N79gA-0000hm-Si
	for grub-devel@gnu.org; Sun, 08 Nov 2009 10:27:46 -0500
Received: from col0-omc3-s11.col0.hotmail.com ([65.55.34.149]:20883)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <paaguti@hotmail.com>) id 1N79gA-0000Km-Eo
	for grub-devel@gnu.org; Sun, 08 Nov 2009 10:27:46 -0500
Received: from COL111-W58 ([65.55.34.137]) by col0-omc3-s11.col0.hotmail.com
	with Microsoft SMTPSVC(6.0.3790.3959); 
	Sun, 8 Nov 2009 07:27:44 -0800
Message-ID: <COL111-W580589E568B8168F01DD22B0AD0@phx.gbl>
Content-Type: multipart/alternative;
	boundary="_8c9dabe0-3ae6-4200-af2f-d1ef223f1531_"
X-Originating-IP: [83.61.165.17]
From: Pedro A ARANDA <paaguti@hotmail.com>
To: <grub-devel@gnu.org>
Date: Sun, 8 Nov 2009 15:27:44 +0000
Importance: Normal
MIME-Version: 1.0
X-OriginalArrivalTime: 08 Nov 2009 15:27:44.0241 (UTC)
	FILETIME=[04989E10:01CA6088]
X-detected-operating-system: by monty-python.gnu.org: Windows 2000 SP4, XP SP1+
Subject: hdparm documentation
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
X-List-Received-Date: Sun, 08 Nov 2009 15:27:52 -0000

--_8c9dabe0-3ae6-4200-af2f-d1ef223f1531_
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable


Hi=2C
I'm trying to make the hdparm module run on my HP Mini 110. I have had no l=
uck=2Cneither in doing so or finding documentation which could help me doin=
g so. If I getthe right pointer and I make it run on my box=2C I'd be willi=
ng to post a HOWTO=2C tomake things easier to other people.
I'm currently running Ubuntu 2009.10 with grub2.
When I=20
set debug=3Datainsmod ata
I actually get my drive listed as (ata0=2C0) but when I thentry
insmod hdparmhdparm -B 255 (ata0=2C0)
grub keeps telling me that the drive (hd0) is not known...=20
The objective of the exercise is to make sure that grub2 disables APM and r=
id meof the clunking which is going to kill my HD. I know Seagate (my HD's =
manufacturer)should be caring a bit more... but since they have this peculi=
ar customer care conceptand I don't want my HD unusable in a couple of mont=
hs=2C I'll have to care about it.
Cheers=2C/PA 		 	   		 =20
_________________________________________________________________
Windows Live: Keep your friends up to date with what you do online.
http://www.microsoft.com/middleeast/windows/windowslive/see-it-in-action/so=
cial-network-basics.aspx?ocid=3DPID23461::T:WLMTAGL:ON:WL:en-xm:SI_SB_1:092=
010=

--_8c9dabe0-3ae6-4200-af2f-d1ef223f1531_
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
Hi=2C<div><br></div><div>I'm trying to make the hdparm module run on my HP =
Mini 110. I have had no luck=2C</div><div>neither in doing so or finding do=
cumentation which could help me doing so. If I get</div><div>the right poin=
ter and I make it run on my box=2C I'd be willing to post a HOWTO=2C to</di=
v><div>make things easier to other people.</div><div><br></div><div>I'm cur=
rently running Ubuntu 2009.10 with grub2.</div><div><br></div><div>When I&n=
bsp=3B</div><div><br></div><div>set debug=3Data</div><div>insmod ata</div><=
div><br></div><div>I actually get my drive listed as (ata0=2C0) but when I =
then</div><div>try</div><div><br></div><div>insmod hdparm</div><div>hdparm =
-B 255 (ata0=2C0)</div><div><br></div><div>grub keeps telling me that the d=
rive (hd0) is not known...&nbsp=3B</div><div><br></div><div>The objective o=
f the exercise is to make sure that grub2 disables APM and rid me</div><div=
>of the clunking which is going to kill my HD. I know Seagate (my HD's manu=
facturer)</div><div>should be caring a bit more... but since they have this=
 peculiar customer care concept</div><div>and I don't want my HD unusable i=
n a couple of months=2C I'll have to care about it.</div><div><br></div><di=
v>Cheers=2C/PA</div> 		 	   		  <br /><hr />Windows Live: Keep your friends=
 up to date <a href=3D'http://www.microsoft.com/middleeast/windows/windowsl=
ive/see-it-in-action/social-network-basics.aspx?ocid=3DPID23461::T:WLMTAGL:=
ON:WL:en-xm:SI_SB_1:092010' target=3D'_new'>with what you do online.</a></b=
ody>
</html>=

--_8c9dabe0-3ae6-4200-af2f-d1ef223f1531_--


