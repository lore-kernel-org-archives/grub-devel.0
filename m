Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QjtcR-0007JT-P8
	for mharc-grub-devel@gnu.org; Thu, 21 Jul 2011 09:48:51 -0400
Received: from eggs.gnu.org ([140.186.70.92]:45621)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <roger_r_cruz@yahoo.com>) id 1QjtcM-0007JF-LA
	for grub-devel@gnu.org; Thu, 21 Jul 2011 09:48:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <roger_r_cruz@yahoo.com>) id 1QjtcF-00020y-T2
	for grub-devel@gnu.org; Thu, 21 Jul 2011 09:48:46 -0400
Received: from nm10-vm0.bullet.mail.sp2.yahoo.com ([98.139.91.198]:41395)
	by eggs.gnu.org with smtp (Exim 4.71)
	(envelope-from <roger_r_cruz@yahoo.com>) id 1QjtcF-00020j-LX
	for grub-devel@gnu.org; Thu, 21 Jul 2011 09:48:39 -0400
Received: from [98.139.91.67] by nm10.bullet.mail.sp2.yahoo.com with NNFMP;
	21 Jul 2011 13:48:38 -0000
Received: from [98.139.91.20] by tm7.bullet.mail.sp2.yahoo.com with NNFMP;
	21 Jul 2011 13:48:38 -0000
Received: from [127.0.0.1] by omp1020.mail.sp2.yahoo.com with NNFMP;
	21 Jul 2011 13:48:38 -0000
X-Yahoo-Newman-Property: ymail-3
X-Yahoo-Newman-Id: 351203.98411.bm@omp1020.mail.sp2.yahoo.com
Received: (qmail 84210 invoked by uid 60001); 21 Jul 2011 13:48:37 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s1024;
	t=1311256117; bh=3GDCxz23DZZZxJC8Pvrry233YlMQXjNaSizwPqIAc+Q=;
	h=X-YMail-OSG:Received:X-Mailer:References:Message-ID:Date:From:Reply-To:Subject:To:In-Reply-To:MIME-Version:Content-Type;
	b=eQWKjxKdv85C975bPJ/7JQjoVXhisY3o8Iq3ifN5HnKVynz+1bG0YdzcayHlehZKxnNC8P6WZugTLftVp0TwQ0tf9GWomAcrjHS3eP5I8jZNjDwXO+zbzmBraBmpNe7d9OszGSbJLhT+XdkexFRH50yO5vsd/KJzEq/z9mUeUVQ=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=X-YMail-OSG:Received:X-Mailer:References:Message-ID:Date:From:Reply-To:Subject:To:In-Reply-To:MIME-Version:Content-Type;
	b=qXSw6gVZJdJtytY9xECvjQPxIiY5o4etSmm9hR/kxaKXstEl1Q3Wmfu+BlsTKqVJ4KRFoqEBUZIs+9QFfBlxY35rE025zOkRlSB5ZXgGTEEtLRue2mncWKrwSjkF7X7P4g3X8vK8+og/KX+lUQtXu0A3osSRZz+HKhTUkbqeBXc=;
X-YMail-OSG: Vh2KN1kVM1kX1f66qJ_3pupTGSxon5fg69hlfqZHh7NUUBO
	MSu93hBkPnq8DnqQUhB6_iQBo1cvsWUe1Brnb7VnXBB74f4tmFh8x6uMFiz4
	UjB0b6.igwiaRK3QJHiK9vwQfQUCCIaVWDmDFTGDjzbynoN2XF9twx88rU3X
	8mrMhIiWCzwsMSKbb_neibWAI2cw3tRLkl4MJz6feSpV89rZr5HeJhLJRFZi
	fwZk.VfJeeZYHoFsgZ23JEYEJJMT9H9PJX5s4i.ZS44ASTbLnWAHec_fY06S
	cUz82Xvxkp_qFHe9gNahKDkgwiH3hNMJ7QM0Eb_831t3zIyVwDZgpzNIOAgy
	wmQo2NRdHChGW5vcLU.ZVgDlC7X_SxhMdkdqXdyyuifxxjnzokZm7VtKuWpj
	wnwmcdZcpqgRIkZvmq9Mjxx8y3054avpek7e3dbJFOS0ZktYmZzv3tKpUnqz
	lzmE22unaFK7mJbo-
Received: from [75.150.106.249] by web110306.mail.gq1.yahoo.com via HTTP;
	Thu, 21 Jul 2011 06:48:37 PDT
X-Mailer: YahooMailWebService/0.8.112.310352
References: <1311186463.79814.YahooMailNeo@web110309.mail.gq1.yahoo.com>
	<CAHh2SOSsOmisj4Zvx-GPEM7ZC7NJ3NiS7Co1-zSc4xyTF3CqZQ@mail.gmail.com>
Message-ID: <1311256117.83258.YahooMailNeo@web110306.mail.gq1.yahoo.com>
Date: Thu, 21 Jul 2011 06:48:37 -0700 (PDT)
From: Roger Cruz <roger_r_cruz@yahoo.com>
Subject: Re: Variable "chosen" not being set to the last entry booted
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <CAHh2SOSsOmisj4Zvx-GPEM7ZC7NJ3NiS7Co1-zSc4xyTF3CqZQ@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-1234423370-1311256117=:83258"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 98.139.91.198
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
X-List-Received-Date: Thu, 21 Jul 2011 13:48:50 -0000

--0-1234423370-1311256117=:83258
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable

Hi Jordan,=0A=0AI added the quotes around the variable and it had no effect=
.=A0 saved_entry is still empty.=A0 As an FYI, I am using a gfxterm.=0A=0A=
=0A=0A# Set all the possible modes we want to try from highest to lowest re=
solutions.=0A=A0 set gfxmode=3D"1024x768x32;800x600x32;640x480x32;1024x768;=
800x600;640x480"=0A=A0 insmod gfxterm=0A=0A=A0=A0 if terminal_output gfxter=
m; then true ; else=0A=A0=A0=A0=A0 terminal gfxterm=0A=A0 fi=0A=0A=0A=0A___=
_____________________________=0AFrom: Jordan Uggla <jordan.uggla@gmail.com>=
=0ATo: The development of GNU GRUB <grub-devel@gnu.org>=0ASent: Thursday, J=
uly 21, 2011 2:24 AM=0ASubject: Re: Variable "chosen" not being set to the =
last entry booted=0A=0AOn Wed, Jul 20, 2011 at 11:27 AM, Roger Cruz <roger_=
r_cruz@yahoo.com> wrote:=0A> I was using grub2-1.97~beta4 and had a grub.cf=
g file which contains=0A> menuentry "=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0 Windows " {=0A> =A0=A0=A0 saved_entry=3D${chosen}=0A> =A0=A0=A0 save_en=
v saved_entry=0A> =A0=A0=A0 set root=3DNvDisk1=0A> =A0=A0=A0 chainloader +1=
=0A> }=0A=0AGrub now behaves more like bash, you need to quote your variabl=
es if=0Athey might contain spaces. So you want something like:=0Asaved_entr=
y=3D"$chosen"=0A=0A-- =0AJordan Uggla (Jordan_U on irc.freenode.net)=0A=0A_=
______________________________________________=0AGrub-devel mailing list=0A=
Grub-devel@gnu.org=0Ahttps://lists.gnu.org/mailman/listinfo/grub-devel
--0-1234423370-1311256117=:83258
Content-Type: text/html; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable

<html><body><div style=3D"color:#000; background-color:#fff; font-family:ar=
ial, helvetica, sans-serif;font-size:12pt"><div><span>Hi Jordan,</span></di=
v><div><br><span></span></div><div><span>I added the quotes around the vari=
able and it had no effect.&nbsp; saved_entry is still empty.&nbsp; As an FY=
I, I am using a gfxterm.</span></div><div><br></div><div><br></div><div># S=
et all the possible modes we want to try from highest to lowest resolutions=
.<br>&nbsp; set gfxmode=3D"1024x768x32;800x600x32;640x480x32;1024x768;800x6=
00;640x480"<br>&nbsp; insmod gfxterm<br><br>&nbsp;&nbsp; if terminal_output=
 gfxterm; then true ; else<br>&nbsp;&nbsp;&nbsp;&nbsp; terminal gfxterm<br>=
&nbsp; fi<br><br></div><div style=3D"font-family: arial,helvetica,sans-seri=
f; font-size: 12pt;"><div style=3D"font-family: times new roman,new york,ti=
mes,serif; font-size: 12pt;"><font size=3D"2" face=3D"Arial"><hr size=3D"1"=
><b><span style=3D"font-weight: bold;">From:</span></b> Jordan Uggla
 &lt;jordan.uggla@gmail.com&gt;<br><b><span style=3D"font-weight: bold;">To=
:</span></b> The development of GNU GRUB &lt;grub-devel@gnu.org&gt;<br><b><=
span style=3D"font-weight: bold;">Sent:</span></b> Thursday, July 21, 2011 =
2:24 AM<br><b><span style=3D"font-weight: bold;">Subject:</span></b> Re: Va=
riable "chosen" not being set to the last entry booted<br></font><br>On Wed=
, Jul 20, 2011 at 11:27 AM, Roger Cruz &lt;<a ymailto=3D"mailto:roger_r_cru=
z@yahoo.com" href=3D"mailto:roger_r_cruz@yahoo.com">roger_r_cruz@yahoo.com<=
/a>&gt; wrote:<br>&gt; I was using grub2-1.97~beta4 and had a grub.cfg file=
 which contains<br>&gt; menuentry "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Windows " {<br>&gt; &nbsp;&nbsp;&nbs=
p; saved_entry=3D${chosen}<br>&gt; &nbsp;&nbsp;&nbsp; save_env saved_entry<=
br>&gt; &nbsp;&nbsp;&nbsp; set root=3DNvDisk1<br>&gt; &nbsp;&nbsp;&nbsp; ch=
ainloader +1<br>&gt; }<br><br>Grub now behaves more like bash, you need to =
quote
 your variables if<br>they might contain spaces. So you want something like=
:<br>saved_entry=3D"$chosen"<br><br>-- <br>Jordan Uggla (Jordan_U on irc.fr=
eenode.net)<br><br>_______________________________________________<br>Grub-=
devel mailing list<br><a ymailto=3D"mailto:Grub-devel@gnu.org" href=3D"mail=
to:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br><a href=3D"https://lists.g=
nu.org/mailman/listinfo/grub-devel" target=3D"_blank">https://lists.gnu.org=
/mailman/listinfo/grub-devel</a><br><br><br></div></div></div></body></html=
>
--0-1234423370-1311256117=:83258--

