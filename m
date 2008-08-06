Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KQb6a-00019O-P3
	for mharc-grub-devel@gnu.org; Wed, 06 Aug 2008 00:58:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KQb6Z-00019J-GV
	for grub-devel@gnu.org; Wed, 06 Aug 2008 00:58:35 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KQb6U-000193-Fw
	for grub-devel@gnu.org; Wed, 06 Aug 2008 00:58:34 -0400
Received: from [199.232.76.173] (port=58251 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KQb6U-000190-B0
	for grub-devel@gnu.org; Wed, 06 Aug 2008 00:58:30 -0400
Received: from web31608.mail.mud.yahoo.com ([68.142.198.154]:32694)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <viswesh_vichu@yahoo.com>) id 1KQb6T-0001ZA-S1
	for grub-devel@gnu.org; Wed, 06 Aug 2008 00:58:30 -0400
Received: (qmail 66696 invoked by uid 60001); 6 Aug 2008 04:58:28 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Received:X-Mailer:Date:From:Subject:To:MIME-Version:Content-Type:Message-ID;
	b=kn0oK+/j3+EjBXzeKl3By3qTVaXRVE/jH+F2heNDqZvfAiMOw56a3HLdiZ9ifoGchpAVIlE98BPgFC6BTwOegPTViyX8rsTm4NqwkD5KwNTEf2/3Dq4Xa2Mu1aF9n0fwGo+TOgVgt7x1fXHv5x3QlOUsmDIiPb42Aj20zD7xD60=;
Received: from [202.62.94.130] by web31608.mail.mud.yahoo.com via HTTP;
	Tue, 05 Aug 2008 21:58:27 PDT
X-Mailer: YahooMailRC/1042.48 YahooMailWebService/0.7.218
Date: Tue, 5 Aug 2008 21:58:27 -0700 (PDT)
From: Viswesh S <viswesh_vichu@yahoo.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-609335172-1217998707=:66617"
Message-ID: <762580.66617.qm@web31608.mail.mud.yahoo.com>
X-detected-kernel: by monty-python.gnu.org: FreeBSD 6.x (1)
Subject: Re: Remove conf/*.mk from svn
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
X-List-Received-Date: Wed, 06 Aug 2008 04:58:35 -0000

--0-609335172-1217998707=:66617
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi,=0AI have a small suggestion.=0AWhy cant we document in a small file, th=
e procedures, or the dont's while adding modules=C2=A0or modifying grub2.A =
FAQ file may be.=0AThat will help us in the long run.=0AViswesh=0A=0A=0A---=
-- Original Message ----=0AFrom: Felix Zielcke <fzielcke@z-51.de>=0ATo: The=
 development of GRUB 2 <grub-devel@gnu.org>=0ASent: Tuesday, 5 August, 2008=
 9:25:43 PM=0ASubject: Re: Remove conf/*.mk from svn=0A=0AAm Dienstag, den =
05.08.2008, 17:48 +0200 schrieb Marco Gerards:=0A=0A> =0A> Actually, since =
ruby is required to generate these files, I guess we=0A> can better keep th=
e .mk files.=0A> =0A=0AJust a little note from me:=0A=0AThe Debian package =
build depends already on ruby so this won't be a=0Aproblem for all Debian g=
uys and especially not for Robert or me.=0A=0AOn Debian/Ubuntu you can just=
 use 'apt-get build-dep grub2' and it=0Ainstalls every package for you whic=
h you need to build grub2 so ruby=0Awill be always needed/installed for the=
 Debian package.=0A=0ABut well Debian isn't the only distribution and I don=
't know how others=0Adeal with grub2 :)=0A=0A=0A=0A________________________=
_______________________=0AGrub-devel mailing list=0AGrub-devel@gnu.org=0Aht=
tp://lists.gnu.org/mailman/listinfo/grub-devel=0A=0A=0A=0A      Download pr=
ohibited? No problem. CHAT from any browser, without download. Go to http:/=
/in.webmessenger.yahoo.com/
--0-609335172-1217998707=:66617
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html><head><style type=3D"text/css"><!-- DIV {margin:0px;} --></style></he=
ad><body><div style=3D"font-family:arial, helvetica, sans-serif;font-size:1=
0pt"><P>Hi,</P>=0A<P>&nbsp;</P>=0A<P>I have a small suggestion.</P>=0A<P>&n=
bsp;</P>=0A<P>Why cant we document in a small file, the procedures, or the =
dont's while adding modules&nbsp;or modifying grub2.A FAQ file may be.</P>=
=0A<P>&nbsp;</P>=0A<P>That will help us in the long run.</P>=0A<P>&nbsp;</P=
>=0A<P>Viswesh</P>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, hel=
vetica, sans-serif"><BR>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: aria=
l, helvetica, sans-serif">----- Original Message ----<BR>From: Felix Zielck=
e &lt;fzielcke@z-51.de&gt;<BR>To: The development of GRUB 2 &lt;grub-devel@=
gnu.org&gt;<BR>Sent: Tuesday, 5 August, 2008 9:25:43 PM<BR>Subject: Re: Rem=
ove conf/*.mk from svn<BR><BR>Am Dienstag, den 05.08.2008, 17:48 +0200 schr=
ieb Marco Gerards:<BR><BR>&gt; <BR>&gt; Actually, since ruby is required to=
 generate these files, I guess we<BR>&gt; can better keep the .mk files.<BR=
>&gt; <BR><BR>Just a little note from me:<BR><BR>The Debian package build d=
epends already on ruby so this won't be a<BR>problem for all Debian guys an=
d especially not for Robert or me.<BR><BR>On Debian/Ubuntu you can just use=
 'apt-get build-dep grub2' and it<BR>installs every package for you which y=
ou need to build grub2 so ruby<BR>will be always needed/installed for the D=
ebian package.<BR><BR>But well Debian isn't the only distribution and I don=
't know how
 others<BR>deal with grub2 :)<BR><BR><BR><BR>______________________________=
_________________<BR>Grub-devel mailing list<BR><A href=3D"mailto:Grub-deve=
l@gnu.org" ymailto=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</A><BR>=
<A href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D_blan=
k>http://lists.gnu.org/mailman/listinfo/grub-devel</A><BR></DIV></DIV></div=
><br>=0A=0A=0A=0A      <!--2--><hr size=3D1></hr> Unlimited freedom, unlimi=
ted storage. <a href=3D"http://in.rd.yahoo.com/tagline_mail_2/*http://help.=
yahoo.com/l/in/yahoo/mail/yahoomail/tools/tools-08.html/">Get it now</a></b=
ody></html>
--0-609335172-1217998707=:66617--


