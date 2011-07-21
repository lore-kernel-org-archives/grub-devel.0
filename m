Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QjvFP-0008P2-H4
	for mharc-grub-devel@gnu.org; Thu, 21 Jul 2011 11:33:11 -0400
Received: from eggs.gnu.org ([140.186.70.92]:38756)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <roger_r_cruz@yahoo.com>) id 1QjvFJ-0008Md-H6
	for grub-devel@gnu.org; Thu, 21 Jul 2011 11:33:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <roger_r_cruz@yahoo.com>) id 1QjvFD-0006Ho-6k
	for grub-devel@gnu.org; Thu, 21 Jul 2011 11:33:05 -0400
Received: from nm10.bullet.mail.sp2.yahoo.com ([98.139.91.80]:29338)
	by eggs.gnu.org with smtp (Exim 4.71)
	(envelope-from <roger_r_cruz@yahoo.com>) id 1QjvFC-0006HP-V0
	for grub-devel@gnu.org; Thu, 21 Jul 2011 11:32:59 -0400
Received: from [98.139.91.67] by nm10.bullet.mail.sp2.yahoo.com with NNFMP;
	21 Jul 2011 15:32:58 -0000
Received: from [98.139.91.25] by tm7.bullet.mail.sp2.yahoo.com with NNFMP;
	21 Jul 2011 15:32:58 -0000
Received: from [127.0.0.1] by omp1025.mail.sp2.yahoo.com with NNFMP;
	21 Jul 2011 15:32:57 -0000
X-Yahoo-Newman-Property: ymail-3
X-Yahoo-Newman-Id: 995166.13761.bm@omp1025.mail.sp2.yahoo.com
Received: (qmail 2019 invoked by uid 60001); 21 Jul 2011 15:32:57 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s1024;
	t=1311262376; bh=hPM5QVLJM4gJKFqyyw7/8u8tDF6B3/6lYZFVl+NpH/I=;
	h=X-YMail-OSG:Received:X-Mailer:References:Message-ID:Date:From:Reply-To:Subject:To:In-Reply-To:MIME-Version:Content-Type;
	b=x6D5nieaiCBsoYsND/iC9ocHOVVHf2NPI1j/CArb+TCQzpdlYW0U28RsyJEAOtDQjLZOd7Tr/xotnIAatahvXV3Hjinr97C2JI0UKakFVXeODrjOD0rpGkQsWE6UdMMkt7zHPWpMqcufMaX6TZBcoJ8930FxLCpLFPkbMfcGVX4=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=X-YMail-OSG:Received:X-Mailer:References:Message-ID:Date:From:Reply-To:Subject:To:In-Reply-To:MIME-Version:Content-Type;
	b=kGQGOAi8+t/icPgH92RoaLWOikhFI+9Z+ikbENgBlH7jUGZrhiYOxTH0tx7iLnIzNl9Y0pTrlCIDCYMGpNDVWCKn7QIiNHGFZ/MqPS7ZwR8h3hHA42/9kwfsBbREqR8xxOuA9I+CrNLxWa0k87tYPWr2ykWiEwHgXVGhCBUQXT8=;
X-YMail-OSG: xGVJDAUVM1lPfjNua7_lWRx7LQr3Dl3rmxhNPJNsexz63LY
	_yPQay0.1kra.yhedZbGsq4_SnmfNnYU8yrHqjHxMHlgN5Y_qsATMTuqFlF4
	jTeeE7bIN.P1RAJlAET04.oAZ6nGu5xs4BI5SjWG6iP.PYrPtWziKZaxqG2r
	ktslXWxC6e_RMWwDFCn7s7ZzVcdcJUONyDEWd_2uY2XXcpAFwpsFa4W3hfQj
	Qf7XfBOCMxsPIDlae9a_KKwr1_gOLT1SMWrTUDBRLu5nVdQu3WECr9yS9i8l
	nkLH8RuUb4AX9u7ST.Tvyriu0WWs.qj0Me_B4O6Uk5r30nej0i2RqVMtO4wI
	LaB3yTfhq2posPr9O9FYQVb_LpbDH_Tc5W0HVAx42yew390Dfv9m_9xQJOii
	e8Fd95Ac_wLbUY9iByJlJSXMvmuk6H__3IOWslVzQj9eWCwyTgfoPGydBuOx
	xeLAT5s3DtrgLBUw-
Received: from [75.150.106.249] by web110303.mail.gq1.yahoo.com via HTTP;
	Thu, 21 Jul 2011 08:32:56 PDT
X-Mailer: YahooMailWebService/0.8.112.310352
References: <1311186463.79814.YahooMailNeo@web110309.mail.gq1.yahoo.com>
	<CAHh2SOSsOmisj4Zvx-GPEM7ZC7NJ3NiS7Co1-zSc4xyTF3CqZQ@mail.gmail.com>
Message-ID: <1311262376.97914.YahooMailNeo@web110303.mail.gq1.yahoo.com>
Date: Thu, 21 Jul 2011 08:32:56 -0700 (PDT)
From: Roger Cruz <roger_r_cruz@yahoo.com>
Subject: Re: Variable "chosen" not being set to the last entry booted
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <CAHh2SOSsOmisj4Zvx-GPEM7ZC7NJ3NiS7Co1-zSc4xyTF3CqZQ@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-1257896908-1311262376=:97914"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 98.139.91.80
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
X-List-Received-Date: Thu, 21 Jul 2011 15:33:09 -0000

--0-1257896908-1311262376=:97914
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable

My bad.=A0 I also needed to put the quotes around this one for it to work p=
roperly=0A=0Aset default=3D"${saved_entry}"=0A=0A=0AThanks for your help Jo=
rdan=0A=0A=0A=0A________________________________=0AFrom: Jordan Uggla <jord=
an.uggla@gmail.com>=0ATo: The development of GNU GRUB <grub-devel@gnu.org>=
=0ASent: Thursday, July 21, 2011 2:24 AM=0ASubject: Re: Variable "chosen" n=
ot being set to the last entry booted=0A=0AOn Wed, Jul 20, 2011 at 11:27 AM=
, Roger Cruz <roger_r_cruz@yahoo.com> wrote:=0A> I was using grub2-1.97~bet=
a4 and had a grub.cfg file which contains=0A> menuentry "=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0 Windows " {=0A> =A0=A0=A0 saved_entry=3D${chosen}=0A>=
 =A0=A0=A0 save_env saved_entry=0A> =A0=A0=A0 set root=3DNvDisk1=0A> =A0=A0=
=A0 chainloader +1=0A> }=0A=0AGrub now behaves more like bash, you need to =
quote your variables if=0Athey might contain spaces. So you want something =
like:=0Asaved_entry=3D"$chosen"=0A=0A-- =0AJordan Uggla (Jordan_U on irc.fr=
eenode.net)=0A=0A_______________________________________________=0AGrub-dev=
el mailing list=0AGrub-devel@gnu.org=0Ahttps://lists.gnu.org/mailman/listin=
fo/grub-devel
--0-1257896908-1311262376=:97914
Content-Type: text/html; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable

<html><body><div style=3D"color:#000; background-color:#fff; font-family:ar=
ial, helvetica, sans-serif;font-size:12pt"><div><span>My bad.&nbsp; I also =
needed to put the quotes around this one for it to work properly</span></di=
v><div><br><span></span></div><div><span>set default=3D"${saved_entry}"<br>=
<br></span></div><div>Thanks for your help Jordan<br></div><div><br></div><=
div style=3D"font-family: arial,helvetica,sans-serif; font-size: 12pt;"><di=
v style=3D"font-family: times new roman,new york,times,serif; font-size: 12=
pt;"><font size=3D"2" face=3D"Arial"><hr size=3D"1"><b><span style=3D"font-=
weight: bold;">From:</span></b> Jordan Uggla &lt;jordan.uggla@gmail.com&gt;=
<br><b><span style=3D"font-weight: bold;">To:</span></b> The development of=
 GNU GRUB &lt;grub-devel@gnu.org&gt;<br><b><span style=3D"font-weight: bold=
;">Sent:</span></b> Thursday, July 21, 2011 2:24 AM<br><b><span style=3D"fo=
nt-weight: bold;">Subject:</span></b> Re: Variable "chosen" not being set t=
o the last
 entry booted<br></font><br>On Wed, Jul 20, 2011 at 11:27 AM, Roger Cruz &l=
t;<a ymailto=3D"mailto:roger_r_cruz@yahoo.com" href=3D"mailto:roger_r_cruz@=
yahoo.com">roger_r_cruz@yahoo.com</a>&gt; wrote:<br>&gt; I was using grub2-=
1.97~beta4 and had a grub.cfg file which contains<br>&gt; menuentry "&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Wi=
ndows " {<br>&gt; &nbsp;&nbsp;&nbsp; saved_entry=3D${chosen}<br>&gt; &nbsp;=
&nbsp;&nbsp; save_env saved_entry<br>&gt; &nbsp;&nbsp;&nbsp; set root=3DNvD=
isk1<br>&gt; &nbsp;&nbsp;&nbsp; chainloader +1<br>&gt; }<br><br>Grub now be=
haves more like bash, you need to quote your variables if<br>they might con=
tain spaces. So you want something like:<br>saved_entry=3D"$chosen"<br><br>=
-- <br>Jordan Uggla (Jordan_U on irc.freenode.net)<br><br>_________________=
______________________________<br>Grub-devel mailing list<br><a ymailto=3D"=
mailto:Grub-devel@gnu.org"
 href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br><a href=3D"ht=
tps://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_blank">https://=
lists.gnu.org/mailman/listinfo/grub-devel</a><br><br><br></div></div></div>=
</body></html>
--0-1257896908-1311262376=:97914--

