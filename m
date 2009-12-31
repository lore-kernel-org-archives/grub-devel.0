Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NQIdO-0004yQ-GT
	for mharc-grub-devel@gnu.org; Thu, 31 Dec 2009 05:52:02 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NQIdK-0004x8-Oj
	for grub-devel@gnu.org; Thu, 31 Dec 2009 05:51:58 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NQIdG-0004vO-QA
	for grub-devel@gnu.org; Thu, 31 Dec 2009 05:51:58 -0500
Received: from [199.232.76.173] (port=59559 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NQIdG-0004vB-HI
	for grub-devel@gnu.org; Thu, 31 Dec 2009 05:51:54 -0500
Received: from mail-ew0-f224.google.com ([209.85.219.224]:36443)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <syedusmanajmal@gmail.com>) id 1NQIdF-0005CD-SI
	for grub-devel@gnu.org; Thu, 31 Dec 2009 05:51:54 -0500
Received: by ewy24 with SMTP id 24so14948309ewy.26
	for <grub-devel@gnu.org>; Thu, 31 Dec 2009 02:51:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=dgMOnyLin0/MEy1HJzYk0uNYKGwK/IVJgjSfD8IYhXo=;
	b=XMTMUmsK4xmI2MqPnJ+pLf7fgFgotTByT7z4U0XJaTxgqG7kuA1ilyvGB6gi+YtajN
	S2fklMXoxG35U93GRHpzoojy76Fr0NNjaGYBRxmsNTobVq1VxLGNduAAP+NMeG9kLF3i
	arsu58Tif+0zF+sMRet0/EyIYRchJR3EQuKzg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=EfMazfY5Mb3DZKe2gcDfFyxYwE/OD50JvtiHbX7rwpYIv3UnzueHHXM9dLnFpTrDkZ
	fJI6TQz72r8HjpbZiqWhBPrt+gaoAXnBkQgfF9rdHM5XI+mOvwjDN4cHzyxuxLlf/Pfn
	Eh43s+UGqwrYtUc4IdvsXqAj6UmiH21JjEPf8=
MIME-Version: 1.0
Received: by 10.216.86.201 with SMTP id w51mr1991806wee.8.1262256711185; Thu, 
	31 Dec 2009 02:51:51 -0800 (PST)
Date: Thu, 31 Dec 2009 15:51:51 +0500
Message-ID: <481407490912310251s38177937h9432a4e7b8615d8b@mail.gmail.com>
From: Usman Ajmal <syedusmanajmal@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=0016e6d99d05e2b524047c040a83
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Need help in taking part in the development of GRUB...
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
X-List-Received-Date: Thu, 31 Dec 2009 10:51:59 -0000

--0016e6d99d05e2b524047c040a83
Content-Type: text/plain; charset=ISO-8859-1

Hi all,

I downloaded the Grub's code from
here<http://grub.sourcearchive.com/documentation/0.97-1ubuntu9/files.html>.
Then just for testing I put following lines of code in grub/main.c. What I
wanted is to have "#Here I come..." string appended at the end of
/boot/grub/menu.lst. But I got stuck while compiling the source code. I
don't know what have I missed...

.
> .
> .
> int main (int argc, char **argv)
> {
>   /* My modification... */
>   FILE * grubMenuFile;
>   grubMenuFile = fopen ("/boot/grub/menu.lst","w");
>   if (grubMenuFile!=NULL)
>   {
>     fputs ("#Here I come...",grubMenuFile);
>     fclose (grubMenuFile);
>   }
>
>   /* End-My modification... */
>
>   int c;
>   int hold = 0;
>
>   /* First of all, call sync so that all in-core data is scheduled to be
>      actually written to disks. This is very important because GRUB does
>      not use ordinary stdio interface but raw devices.  */
>   sync ();
> .
> .
> .
>

Then after saving main.c I configured the package and when i ran 'make', I
got:

make  all-recursive
> make[1]: Entering directory `/home/toros/Desktop/grub-0.97'
> Making all in netboot
> make[2]: Entering directory `/home/toros/Desktop/grub-0.97/netboot'
> make[2]: Nothing to be done for `all'.
> make[2]: Leaving directory `/home/toros/Desktop/grub-0.97/netboot'
> Making all in stage2
> make[2]: Entering directory `/home/toros/Desktop/grub-0.97/stage2'
> make  all-am
> make[3]: Entering directory `/home/toros/Desktop/grub-0.97/stage2'
> make[3]: Nothing to be done for `all-am'.
> make[3]: Leaving directory `/home/toros/Desktop/grub-0.97/stage2'
> make[2]: Leaving directory `/home/toros/Desktop/grub-0.97/stage2'
> Making all in stage1
> make[2]: Entering directory `/home/toros/Desktop/grub-0.97/stage1'
> make[2]: Nothing to be done for `all'.
> make[2]: Leaving directory `/home/toros/Desktop/grub-0.97/stage1'
> Making all in lib
> make[2]: Entering directory `/home/toros/Desktop/grub-0.97/lib'
> make[2]: Nothing to be done for `all'.
> make[2]: Leaving directory `/home/toros/Desktop/grub-0.97/lib'
> Making all in grub
> make[2]: Entering directory `/home/toros/Desktop/grub-0.97/grub'
> make[2]: Nothing to be done for `all'.
> make[2]: Leaving directory `/home/toros/Desktop/grub-0.97/grub'
> Making all in util
> make[2]: Entering directory `/home/toros/Desktop/grub-0.97/util'
> make[2]: Nothing to be done for `all'.
> make[2]: Leaving directory `/home/toros/Desktop/grub-0.97/util'
> Making all in docs
> make[2]: Entering directory `/home/toros/Desktop/grub-0.97/docs'
> make[2]: Nothing to be done for `all'.
> make[2]: Leaving directory `/home/toros/Desktop/grub-0.97/docs'
> make[2]: Entering directory `/home/toros/Desktop/grub-0.97'
> make[2]: Leaving directory `/home/toros/Desktop/grub-0.97'
> make[1]: Leaving directory `/home/toros/Desktop/grub-0.97'
>

--0016e6d99d05e2b524047c040a83
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hi all,<br><br>I downloaded the Grub&#39;s code from <a href=3D"http://grub=
.sourcearchive.com/documentation/0.97-1ubuntu9/files.html">here</a>. Then j=
ust for testing I put following lines of code in grub/main.c. What I wanted=
 is to have &quot;#Here I come...&quot; string appended at the end of /boot=
/grub/menu.lst. But I got stuck while compiling the source code. I don&#39;=
t know what have I missed...<br>
<br><blockquote style=3D"border-left: 1px solid rgb(204, 204, 204); margin:=
 0pt 0pt 0pt 0.8ex; padding-left: 1ex;" class=3D"gmail_quote">.<br>.<br>.<b=
r>int main (int argc, char **argv)<br>{<br>=A0<span style=3D"color: rgb(51,=
 102, 255);"> /* My modification... */</span><br style=3D"color: rgb(51, 10=
2, 255);">
<span style=3D"color: rgb(51, 102, 255);">=A0 FILE * grubMenuFile;</span><b=
r style=3D"color: rgb(51, 102, 255);"><span style=3D"color: rgb(51, 102, 25=
5);">=A0 grubMenuFile =3D fopen (&quot;/boot/grub/menu.lst&quot;,&quot;w&qu=
ot;);</span><br style=3D"color: rgb(51, 102, 255);">
<span style=3D"color: rgb(51, 102, 255);">=A0 if (grubMenuFile!=3DNULL)</sp=
an><br style=3D"color: rgb(51, 102, 255);"><span style=3D"color: rgb(51, 10=
2, 255);">=A0 {</span><br style=3D"color: rgb(51, 102, 255);"><span style=
=3D"color: rgb(51, 102, 255);">=A0=A0=A0 fputs (&quot;#Here I come...&quot;=
,grubMenuFile);</span><br style=3D"color: rgb(51, 102, 255);">
<span style=3D"color: rgb(51, 102, 255);">=A0=A0=A0 fclose (grubMenuFile);<=
/span><br style=3D"color: rgb(51, 102, 255);"><span style=3D"color: rgb(51,=
 102, 255);">=A0 }</span><br style=3D"color: rgb(51, 102, 255);"><br style=
=3D"color: rgb(51, 102, 255);">
<span style=3D"color: rgb(51, 102, 255);">=A0 /* End-My modification... */<=
/span><br><br>=A0 int c;<br>=A0 int hold =3D 0;<br><br>=A0 /* First of all,=
 call sync so that all in-core data is scheduled to be<br>=A0=A0=A0=A0 actu=
ally written to disks. This is very important because GRUB does<br>
=A0=A0=A0=A0 not use ordinary stdio interface but raw devices.=A0 */<br>=A0=
 sync ();<br>.<br>.<br>.<br></blockquote><div><br>Then after saving main.c =
I configured the package and when i ran &#39;make&#39;, I got:<br><br><bloc=
kquote style=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt =
0pt 0.8ex; padding-left: 1ex;" class=3D"gmail_quote">
make=A0 all-recursive<br>make[1]: Entering directory `/home/toros/Desktop/g=
rub-0.97&#39;<br>Making all in netboot<br>make[2]: Entering directory `/hom=
e/toros/Desktop/grub-0.97/netboot&#39;<br>make[2]: Nothing to be done for `=
all&#39;.<br>
make[2]: Leaving directory `/home/toros/Desktop/grub-0.97/netboot&#39;<br>M=
aking all in stage2<br>make[2]: Entering directory `/home/toros/Desktop/gru=
b-0.97/stage2&#39;<br>make=A0 all-am<br>make[3]: Entering directory `/home/=
toros/Desktop/grub-0.97/stage2&#39;<br>
make[3]: Nothing to be done for `all-am&#39;.<br>make[3]: Leaving directory=
 `/home/toros/Desktop/grub-0.97/stage2&#39;<br>make[2]: Leaving directory `=
/home/toros/Desktop/grub-0.97/stage2&#39;<br>Making all in stage1<br>make[2=
]: Entering directory `/home/toros/Desktop/grub-0.97/stage1&#39;<br>
make[2]: Nothing to be done for `all&#39;.<br>make[2]: Leaving directory `/=
home/toros/Desktop/grub-0.97/stage1&#39;<br>Making all in lib<br>make[2]: E=
ntering directory `/home/toros/Desktop/grub-0.97/lib&#39;<br>make[2]: Nothi=
ng to be done for `all&#39;.<br>
make[2]: Leaving directory `/home/toros/Desktop/grub-0.97/lib&#39;<br>Makin=
g all in grub<br>make[2]: Entering directory `/home/toros/Desktop/grub-0.97=
/grub&#39;<br>make[2]: Nothing to be done for `all&#39;.<br>make[2]: Leavin=
g directory `/home/toros/Desktop/grub-0.97/grub&#39;<br>
Making all in util<br>make[2]: Entering directory `/home/toros/Desktop/grub=
-0.97/util&#39;<br>make[2]: Nothing to be done for `all&#39;.<br>make[2]: L=
eaving directory `/home/toros/Desktop/grub-0.97/util&#39;<br>Making all in =
docs<br>
make[2]: Entering directory `/home/toros/Desktop/grub-0.97/docs&#39;<br>mak=
e[2]: Nothing to be done for `all&#39;.<br>make[2]: Leaving directory `/hom=
e/toros/Desktop/grub-0.97/docs&#39;<br>make[2]: Entering directory `/home/t=
oros/Desktop/grub-0.97&#39;<br>
make[2]: Leaving directory `/home/toros/Desktop/grub-0.97&#39;<br>make[1]: =
Leaving directory `/home/toros/Desktop/grub-0.97&#39;<br></blockquote>=A0<b=
r></div>

--0016e6d99d05e2b524047c040a83--


