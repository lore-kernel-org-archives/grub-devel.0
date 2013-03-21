Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UIjyL-0004nv-39
	for mharc-grub-devel@gnu.org; Thu, 21 Mar 2013 14:12:17 -0400
Received: from eggs.gnu.org ([208.118.235.92]:58059)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <legendary_bibo@hotmail.com>) id 1UIjyD-0004mB-LP
	for grub-devel@gnu.org; Thu, 21 Mar 2013 14:12:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <legendary_bibo@hotmail.com>) id 1UIjyA-000446-BD
	for grub-devel@gnu.org; Thu, 21 Mar 2013 14:12:09 -0400
Received: from blu0-omc3-s12.blu0.hotmail.com ([65.55.116.87]:5710)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <legendary_bibo@hotmail.com>) id 1UIjyA-00043i-6w
	for grub-devel@gnu.org; Thu, 21 Mar 2013 14:12:06 -0400
Received: from BLU173-W15 ([65.55.116.73]) by blu0-omc3-s12.blu0.hotmail.com
	with Microsoft SMTPSVC(6.0.3790.4675); 
	Thu, 21 Mar 2013 11:12:05 -0700
X-EIP: [EYY56xHHdMXCKHcCBE9UImNresUoYHWL]
X-Originating-Email: [legendary_bibo@hotmail.com]
Message-ID: <BLU173-W150568B047754F270CE0E2FDEB0@phx.gbl>
Content-Type: multipart/alternative;
	boundary="_6e0364cd-6bba-4a86-add1-f1c1678ee064_"
From: Gerard Butler <legendary_bibo@hotmail.com>
To: <grub-devel@gnu.org>
Subject: RE: [PATCH] multistring support in gui_label
Date: Thu, 21 Mar 2013 12:12:04 -0600
Importance: Normal
In-Reply-To: <4838766.9HCQWO6nyy@icedphoenix>
References: <4838766.9HCQWO6nyy@icedphoenix>
MIME-Version: 1.0
X-OriginalArrivalTime: 21 Mar 2013 18:12:05.0119 (UTC)
	FILETIME=[97D1F0F0:01CE265F]
X-detected-operating-system: by eggs.gnu.org: Windows XP
X-Received-From: 65.55.116.87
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
X-List-Received-Date: Thu, 21 Mar 2013 18:12:15 -0000

--_6e0364cd-6bba-4a86-add1-f1c1678ee064_
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

Kind of a nitpick=2C but I think it would be better to call it multi line s=
upport instead.

From: vladimir.testov@rosalab.ru
To: grub-devel@gnu.org
Subject: [PATCH] multistring support in gui_label
Date: Thu=2C 21 Mar 2013 21:17:51 +0400

This time I've managed not to break backward compatibility.
=20
New option in label - "multistring"
=20
It is "false" by default.
=20
when it is set to "true" (not "false") text is beeing output on multiple=20
lines.
=20
see screenshots included
=20
let me know if I've made smth wrong.
=20
Thanks. :)
_______________
theme.txt:
=20
+ label {
        left =3D 100
        top =3D 20
        height =3D 100
        width =3D 600
        color =3D "cyan"
        align =3D "right"
        text =3D "@KEYMAP_LONG@"
       multistring =3D "true"
}
+ label {
        left =3D 100
        top =3D 120
        height =3D 300
        width =3D 60
        color =3D "cyan"
        align =3D "right"
        text =3D "@KEYMAP_LONG@"
       multistring =3D "true"
}
+ label {
        left =3D 20
        top =3D 50
        height =3D 600
        width =3D 1
        color =3D "cyan"
        align =3D "right"
        text =3D "@KEYMAP_LONG@"
       multistring =3D "true"
}
=20
=20
--=20
With best regards=2C
_______________________________
Vladimir Testov=2C ROSA Laboratory.
www.rosalab.ru

_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
https://lists.gnu.org/mailman/listinfo/grub-devel 		 	   		  =

--_6e0364cd-6bba-4a86-add1-f1c1678ee064_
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
<body class=3D'hmmessage'><div dir=3D'ltr'>Kind of a nitpick=2C but I think=
 it would be better to call it multi line support instead.<br><br>From&#58=
=3B vladimir.testov&#64=3Brosalab.ru<br>To&#58=3B grub-devel&#64=3Bgnu.org<=
br>Subject&#58=3B &#91=3BPATCH&#93=3B multistring support in gui_label<br>D=
ate&#58=3B Thu=2C 21 Mar 2013 21&#58=3B17&#58=3B51 &#43=3B0400<br><br><pre>=
This time I&#39=3Bve managed not to break backward compatibility.<br> <br>N=
ew option in label - &#34=3Bmultistring&#34=3B<br> <br>It is &#34=3Bfalse&#=
34=3B by default.<br> <br>when it is set to &#34=3Btrue&#34=3B &#40=3Bnot &=
#34=3Bfalse&#34=3B&#41=3B text is beeing output on multiple <br>lines.<br> =
<br>see screenshots included<br> <br>let me know if I&#39=3Bve made smth wr=
ong.<br> <br>Thanks. &#58=3B&#41=3B<br>_______________<br>theme.txt&#58=3B<=
br> <br>&#43=3B label &#123=3B<br>        left &#61=3B 100<br>        top &=
#61=3B 20<br>        height &#61=3B 100<br>        width &#61=3B 600<br>   =
     color &#61=3B &#34=3Bcyan&#34=3B<br>        align &#61=3B &#34=3Bright=
&#34=3B<br>        text &#61=3B &#34=3B&#64=3BKEYMAP_LONG&#64=3B&#34=3B<br>=
       multistring &#61=3B &#34=3Btrue&#34=3B<br>&#125=3B<br>&#43=3B label =
&#123=3B<br>        left &#61=3B 100<br>        top &#61=3B 120<br>        =
height &#61=3B 300<br>        width &#61=3B 60<br>        color &#61=3B &#3=
4=3Bcyan&#34=3B<br>        align &#61=3B &#34=3Bright&#34=3B<br>        tex=
t &#61=3B &#34=3B&#64=3BKEYMAP_LONG&#64=3B&#34=3B<br>       multistring &#6=
1=3B &#34=3Btrue&#34=3B<br>&#125=3B<br>&#43=3B label &#123=3B<br>        le=
ft &#61=3B 20<br>        top &#61=3B 50<br>        height &#61=3B 600<br>  =
      width &#61=3B 1<br>        color &#61=3B &#34=3Bcyan&#34=3B<br>      =
  align &#61=3B &#34=3Bright&#34=3B<br>        text &#61=3B &#34=3B&#64=3BK=
EYMAP_LONG&#64=3B&#34=3B<br>       multistring &#61=3B &#34=3Btrue&#34=3B<b=
r>&#125=3B<br> <br> <br>-- <br>With best regards=2C<br>____________________=
___________<br>Vladimir Testov=2C ROSA Laboratory.<br>www.rosalab.ru<br></p=
re><br>_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
https&#58=3B//lists.gnu.org/mailman/listinfo/grub-devel 		 	   		  </div></=
body>
</html>=

--_6e0364cd-6bba-4a86-add1-f1c1678ee064_--

