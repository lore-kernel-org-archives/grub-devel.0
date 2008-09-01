Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ka9bc-0007Br-0r
	for mharc-grub-devel@gnu.org; Mon, 01 Sep 2008 09:38:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ka9bY-00074e-On
	for grub-devel@gnu.org; Mon, 01 Sep 2008 09:38:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ka9bT-0006sv-IN
	for grub-devel@gnu.org; Mon, 01 Sep 2008 09:38:03 -0400
Received: from [199.232.76.173] (port=42692 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ka9bT-0006sl-Fy
	for grub-devel@gnu.org; Mon, 01 Sep 2008 09:37:59 -0400
Received: from web31607.mail.mud.yahoo.com ([68.142.198.153]:46589)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <viswesh_vichu@yahoo.com>) id 1Ka9bS-0004HT-CD
	for grub-devel@gnu.org; Mon, 01 Sep 2008 09:37:59 -0400
Received: (qmail 62402 invoked by uid 60001); 1 Sep 2008 13:37:55 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=X-YMail-OSG:Received:X-Mailer:Date:From:Subject:To:MIME-Version:Content-Type:Message-ID;
	b=3TFW6P3tAIfawCnYaycg+WiZGnE6nrnYDh83zJ6XG9dC05HTHoCBo2yzOmbUwpAEqKzMhmDjRXxXqOGztjsZ/kO2ZC9JsXBVaEwbfxlnVlDaY/XDE53nYi7pq92qUSPlPqNHhV98fx5KDcDbM0HLfHP5BZE+WPgcq27iJE4EEP0=;
X-YMail-OSG: tAKc7DEVM1kUdSYyzFKpKVjNovZz5VTT6NiyUnRZnzdhVBY3DCwgxmkqLGlWi84VrVdawPQXyOiIBNkem7OVODV8v3EuzKBYFagX8GdJyVhTRpxi9tONWZOaOm15ifIJ8YhXqamGa_JbuuvOU8f6ltA-
Received: from [202.62.94.130] by web31607.mail.mud.yahoo.com via HTTP;
	Mon, 01 Sep 2008 06:37:54 PDT
X-Mailer: YahooMailRC/1096.28 YahooMailWebService/0.7.218.2
Date: Mon, 1 Sep 2008 06:37:54 -0700 (PDT)
From: Viswesh S <viswesh_vichu@yahoo.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-1419139517-1220276274=:61651"
Message-ID: <35394.61651.qm@web31607.mail.mud.yahoo.com>
X-detected-kernel: by monty-python.gnu.org: FreeBSD 6.x (1)
Subject: Re: Windows,grub and grub2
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
X-List-Received-Date: Mon, 01 Sep 2008 13:38:06 -0000

--0-1419139517-1220276274=:61651
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

=C2=A0=0A----- Original Message ----=0AFrom: Bean <bean123ch@gmail.com>=0AT=
o: The development of GRUB 2 <grub-devel@gnu.org>=0ASent: Monday, 1 Septemb=
er, 2008 6:32:28 PM=0ASubject: Re: Windows,grub and grub2=0A=0AOn Mon, Sep =
1, 2008 at 6:48 PM, Viswesh S <viswesh_vichu@yahoo.com> wrote:=0A>=0A>=0A=
=0AHi,=0A=0AI doubt that this is caused by int 13, as grub2 doesn't change =
it.=0ABesides, the boot sector is read properly in grub2, so int 13 should=
=0Abe working.=0A=0AI have thought of another possible reason for this. In =
grub2, %dh is=0A0, perhaps it should be set to the partition number. Please=
 test if=0Athe new patch works.=0A=0A-- =0ABean=0A=0AHi,=0A=C2=A0=0AThe ind=
ex in this case is 0,Hence will it really affect it ?=0A=C2=A0=0AThanks,=0A=
Viswesh=0A=0A=0A      Add more friends to your messenger and enjoy! Go to h=
ttp://in.messenger.yahoo.com/invite/
--0-1419139517-1220276274=:61651
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html><head><style type=3D"text/css"><!-- DIV {margin:0px;} --></style></he=
ad><body><div style=3D"font-family:arial, helvetica, sans-serif;font-size:1=
0pt"><P>&nbsp;</P>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, hel=
vetica, sans-serif">=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, h=
elvetica, sans-serif">----- Original Message ----<BR>From: Bean &lt;bean123=
ch@gmail.com&gt;<BR>To: The development of GRUB 2 &lt;grub-devel@gnu.org&gt=
;<BR>Sent: Monday, 1 September, 2008 6:32:28 PM<BR>Subject: Re: Windows,gru=
b and grub2<BR><BR>On Mon, Sep 1, 2008 at 6:48 PM, Viswesh S &lt;<A href=3D=
"mailto:viswesh_vichu@yahoo.com" ymailto=3D"mailto:viswesh_vichu@yahoo.com"=
>viswesh_vichu@yahoo.com</A>&gt; wrote:<BR>&gt;<BR>&gt;<BR><BR>Hi,<BR><BR>I=
 doubt that this is caused by int 13, as grub2 doesn't change it.<BR>Beside=
s, the boot sector is read properly in grub2, so int 13 should<BR>be workin=
g.<BR><BR>I have thought of another possible reason for this. In grub2, %dh=
 is<BR>0, perhaps it should be set to the partition number. Please test if<=
BR>the new patch works.<BR><BR>-- <BR>Bean<BR></DIV>=0A<DIV style=3D"FONT-S=
IZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">=0A<P>Hi,</P>=0A<P>&n=
bsp;</P>=0A<P>The index in this case is 0,Hence will it really affect it ?<=
/P>=0A<P>&nbsp;</P>=0A<P>Thanks,</P>=0A<P>Viswesh</P>=0A<DIV><BR></DIV></DI=
V>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-ser=
if">&nbsp;</DIV></DIV></div><br>=0A=0A=0A      <!--10--><hr size=3D1></hr> =
From Chandigarh to Chennai - find friends all over India. <a href=3D"http:/=
/in.rd.yahoo.com/tagline_groups_10/*http://in.promos.yahoo.com/groups/cityg=
roups/"> Click here.</a></body></html>
--0-1419139517-1220276274=:61651--


