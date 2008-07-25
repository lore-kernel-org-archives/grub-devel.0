Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KMFg0-0008Rd-Ej
	for mharc-grub-devel@gnu.org; Fri, 25 Jul 2008 01:17:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KMFfx-0008Oa-Gq
	for grub-devel@gnu.org; Fri, 25 Jul 2008 01:17:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KMFfw-0008MX-1d
	for grub-devel@gnu.org; Fri, 25 Jul 2008 01:17:08 -0400
Received: from [199.232.76.173] (port=52594 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KMFfv-0008MH-SG
	for grub-devel@gnu.org; Fri, 25 Jul 2008 01:17:07 -0400
Received: from web31604.mail.mud.yahoo.com ([68.142.198.150]:40662)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <viswesh_vichu@yahoo.com>) id 1KMFfv-0006OS-Dg
	for grub-devel@gnu.org; Fri, 25 Jul 2008 01:17:07 -0400
Received: (qmail 45910 invoked by uid 60001); 25 Jul 2008 05:17:06 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Received:X-Mailer:Date:From:Subject:To:MIME-Version:Content-Type:Message-ID;
	b=qGk0PiGXqpwQFMRp3Oh8PNqlwf+bkx4b1XmrKwYpmWM/KE4MTJ0MCOFWM0sWfGERKo+fCBIwkxTnzQrRwnGFW6KaOJK733qGRXOZ+o0GVI9/COiK6DBTe9xz/yp5kJ5ZgGxirw81PQ6l5Lo+Mo7//C3eweNM3QMOrxW+8Ki0dbM=;
Received: from [202.62.94.130] by web31604.mail.mud.yahoo.com via HTTP;
	Thu, 24 Jul 2008 22:17:06 PDT
X-Mailer: YahooMailRC/1042.48 YahooMailWebService/0.7.218
Date: Thu, 24 Jul 2008 22:17:06 -0700 (PDT)
From: Viswesh S <viswesh_vichu@yahoo.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-1763333016-1216963026=:45608"
Message-ID: <414717.45608.qm@web31604.mail.mud.yahoo.com>
X-detected-kernel: by monty-python.gnu.org: FreeBSD 6.x (1)
Subject: Linking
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
X-List-Received-Date: Fri, 25 Jul 2008 05:17:10 -0000

--0-1763333016-1216963026=:45608
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi,=0AI am quite new to grub2 anf I find some issue in make of grub2=0AI mo=
dify the hello module by adding a new file a.c, with a function test() in i=
t.=0AI call the function test from hello entry point - grub_cmd_hello()=0AW=
hen I do a make, I get the error that =0Atest in hello is not defined=0Amak=
e: *** [moddep.lst] Error 1=0A=0AI have modified the conf/common.mk accordi=
ngly as shown below.=0A# For hello.mod.=0Ahello_mod_SOURCES =3D hello/hello=
.c=C2=A0hello/a.c=0ACLEANFILES +=3D hello.mod mod-hello.o mod-hello.c pre-h=
ello.o hello_mod-hello_hello.o=C2=A0hello_mod-hello_a.o und-hello.lst=0Aifn=
eq ($(hello_mod_EXPORTS),no)=0ACLEANFILES +=3D def-hello.lst=0ADEFSYMFILES =
+=3D def-hello.lst=0Aendif=0AMOSTLYCLEANFILES +=3D hello_mod-hello_hello.d=
=C2=A0 hello_mod-hello_a.d=0AUNDSYMFILES +=3D und-hello.lst=0Ahello.mod: pr=
e-hello.o mod-hello.o=0A=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 -rm -f $=
@=0A=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 $(TARGET_CC) $(hello_mod_LDF=
LAGS) $(TARGET_LDFLAGS) -Wl,-r,-d -o $@ $^=0A=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 $(STRIP) --strip-unneeded -K grub_mod_init -K grub_mod_fini -R=
 .note -R .comment $@=0Apre-hello.o: $(hello_mod_DEPENDENCIES) hello_mod-he=
llo_hello.o=C2=A0hello_mod-hello_a.o=0A=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 -rm -f $@=0A=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 $(TARGET_CC) =
$(hello_mod_LDFLAGS) $(TARGET_LDFLAGS) -Wl,-r,-d -o $@ hello_mod-hello_hell=
o.o=0Amod-hello.o: mod-hello.c=0A=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
 $(TARGET_CC) $(TARGET_CPPFLAGS) $(TARGET_CFLAGS) $(hello_mod_CFLAGS) -c -o=
 $@ $<=0Amod-hello.c: moddep.lst genmodsrc.sh=0A=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 sh $(srcdir)/genmodsrc.sh 'hello' $< > $@ || (rm -f $@; exi=
t 1)=0Aifneq ($(hello_mod_EXPORTS),no)=0Adef-hello.lst: pre-hello.o=0A=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 $(NM) -g --defined-only -P -p $< | =
sed 's/^\([^ ]*\).*/\1 hello/' > $@=0Aendif=0Aund-hello.lst: pre-hello.o=0A=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 echo 'hello' > $@=0A=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 $(NM) -u -P -p $< | cut -f1 -d' ' >> $@=0Ahe=
llo_mod-hello_hello.o: hello/hello.c $(hello/hello.c_DEPENDENCIES)=0A=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 $(TARGET_CC) -Ihello -I$(srcdir)/hello=
 $(TARGET_CPPFLAGS)=C2=A0 $(TARGET_CFLAGS) $(hello_mod_CFLAGS) -MD -c -o $@=
 $<=0A-include hello_mod-hello_hello.d=0Ahello_mod-hello_a.o: hello/a.c $(h=
ello/a.c_DEPENDENCIES)=0A=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 $(TARGE=
T_CC) -Ihello -I$(srcdir)/hello $(TARGET_CPPFLAGS)=C2=A0 $(TARGET_CFLAGS) $=
(hello_mod_CFLAGS) -MD -c -o $@ $<=0A-include hello_mod-hello_a.d=0A=0ACLEA=
NFILES +=3D cmd-hello_mod-hello_hello.lst fs-hello_mod-hello_hello.lst=0ACO=
MMANDFILES +=3D cmd-hello_mod-hello_hello.lst=0AFSFILES +=3D fs-hello_mod-h=
ello_hello.lst=0Acmd-hello_mod-hello_hello.lst: hello/hello.c $(hello/hello=
.c_DEPENDENCIES) gencmdlist.sh=0A=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
 set -e;=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 $(TARG=
ET_CC) -Ihello -I$(srcdir)/hello $(TARGET_CPPFLAGS) $(TARGET_CFLAGS) $(hell=
o_mod_CFLAGS) -E $<=C2=A0=C2=A0=C2=A0 | sh $(srcdir)/gencmdlist.sh hello > =
$@ || (rm -f $@; exit 1)=0Acmd-hello_mod-hello_a.lst: hello/a.c $(hello/a.c=
_DEPENDENCIES) gencmdlist.sh=0A=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 s=
et -e;=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 $(TARGET=
_CC) -Ihello -I$(srcdir)/hello $(TARGET_CPPFLAGS) $(TARGET_CFLAGS) $(hello_=
mod_CFLAGS) -E $<=C2=A0=C2=A0=C2=A0 | sh $(srcdir)/gencmdlist.sh hello > $@=
 || (rm -f $@; exit 1)=0A=0Afs-hello_mod-hello_hello.lst: hello/hello.c $(h=
ello/hello.c_DEPENDENCIES) genfslist.sh=0A=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 set -e;=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0 $(TARGET_CC) -Ihello -I$(srcdir)/hello $(TARGET_CPPFLAGS) $(TARGET_CFLA=
GS) $(hello_mod_CFLAGS) -E $<=C2=A0=C2=A0=C2=A0 | sh $(srcdir)/genfslist.sh=
 hello > $@ || (rm -f $@; exit 1)=0Afs-hello_mod-hello_a.lst: hello/a.c $(h=
ello/a.c_DEPENDENCIES) genfslist.sh=0A=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 set -e;=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
$(TARGET_CC) -Ihello -I$(srcdir)/hello $(TARGET_CPPFLAGS) $(TARGET_CFLAGS) =
$(hello_mod_CFLAGS) -E $<=C2=A0=C2=A0=C2=A0 | sh $(srcdir)/genfslist.sh hel=
lo > $@ || (rm -f $@; exit 1)=0A=0ACould anyone let me know whether I need =
to do anything more.=0AViswesh=0A=0A=0A      Explore your hobbies and inter=
ests. Go to http://in.promos.yahoo.com/groups/
--0-1763333016-1216963026=:45608
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html><head><style type=3D"text/css"><!-- DIV {margin:0px;} --></style></he=
ad><body><div style=3D"font-family:arial, helvetica, sans-serif;font-size:1=
0pt"><DIV>Hi,</DIV>=0A<DIV>&nbsp;</DIV>=0A<DIV>I am quite new to grub2 anf =
I find some issue in make of grub2</DIV>=0A<DIV>&nbsp;</DIV>=0A<DIV>I modif=
y the hello module by adding a new file a.c, with a function test() in it.<=
/DIV>=0A<DIV>&nbsp;</DIV>=0A<DIV>I call the function test from hello entry =
point - grub_cmd_hello()</DIV>=0A<DIV>&nbsp;</DIV>=0A<DIV>When I do a make,=
 I get the error that </DIV>=0A<DIV>&nbsp;</DIV>=0A<DIV>test in hello is no=
t defined<BR>make: *** [moddep.lst] Error 1<BR></DIV>=0A<DIV>&nbsp;</DIV>=
=0A<DIV>I have modified the conf/common.mk accordingly as shown below.</DIV=
>=0A<DIV>&nbsp;</DIV>=0A<DIV><FONT color=3D#0080ff># For hello.mod.<BR><STR=
ONG><EM><FONT color=3D#000000>hello_mod_SOURCES =3D hello/hello.c&nbsp;hell=
o/a.c<BR></FONT></EM></STRONG>CLEANFILES +=3D hello.mod mod-hello.o mod-hel=
lo.c pre-hello.o hello_mod-hello_hello.o&nbsp;<FONT color=3D#000000><STRONG=
><EM>hello_mod-hello_a.o</EM></STRONG></FONT> und-hello.lst<BR>ifneq ($(hel=
lo_mod_EXPORTS),no)<BR>CLEANFILES +=3D def-hello.lst<BR>DEFSYMFILES +=3D de=
f-hello.lst<BR>endif<BR>MOSTLYCLEANFILES +=3D hello_mod-hello_hello.d&nbsp;=
 <STRONG><EM><FONT color=3D#000000>hello_mod-hello_a.d<BR></FONT></EM></STR=
ONG>UNDSYMFILES +=3D und-hello.lst</FONT></DIV>=0A<DIV><FONT color=3D#0080f=
f>hello.mod: pre-hello.o mod-hello.o<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp; -rm -f $@<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; $(TARGET_CC=
) $(hello_mod_LDFLAGS) $(TARGET_LDFLAGS) -Wl,-r,-d -o $@ $^<BR>&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; $(STRIP) --strip-unneeded -K grub_mod_init -=
K grub_mod_fini -R .note -R .comment $@</FONT></DIV>=0A<DIV><FONT color=3D#=
0080ff>pre-hello.o: $(hello_mod_DEPENDENCIES) hello_mod-hello_hello.o&nbsp;=
<STRONG><EM><FONT color=3D#000000>hello_mod-hello_a.o</FONT></EM></STRONG><=
BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; -rm -f $@<BR>&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp; $(TARGET_CC) $(hello_mod_LDFLAGS) $(TARGET_LDFLA=
GS) -Wl,-r,-d -o $@ hello_mod-hello_hello.o</FONT></DIV>=0A<DIV><FONT color=
=3D#0080ff>mod-hello.o: mod-hello.c<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp; $(TARGET_CC) $(TARGET_CPPFLAGS) $(TARGET_CFLAGS) $(hello_mod_CFLAGS)=
 -c -o $@ $&lt;</FONT></DIV>=0A<DIV><FONT color=3D#0080ff>mod-hello.c: modd=
ep.lst genmodsrc.sh<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; sh $(srcd=
ir)/genmodsrc.sh 'hello' $&lt; &gt; $@ || (rm -f $@; exit 1)</FONT></DIV>=
=0A<DIV><FONT color=3D#0080ff>ifneq ($(hello_mod_EXPORTS),no)<BR>def-hello.=
lst: pre-hello.o<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; $(NM) -g --d=
efined-only -P -p $&lt; | sed 's/^\([^ ]*\).*/\1 hello/' &gt; $@<BR>endif</=
FONT></DIV>=0A<DIV><FONT color=3D#0080ff>und-hello.lst: pre-hello.o<BR>&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; echo 'hello' &gt; $@<BR>&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; $(NM) -u -P -p $&lt; | cut -f1 -d' ' &gt;&gt=
; $@</FONT></DIV>=0A<DIV><FONT color=3D#0080ff>hello_mod-hello_hello.o: hel=
lo/hello.c $(hello/hello.c_DEPENDENCIES)<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp; $(TARGET_CC) -Ihello -I$(srcdir)/hello $(TARGET_CPPFLAGS)&nbsp;=
 $(TARGET_CFLAGS) $(hello_mod_CFLAGS) -MD -c -o $@ $&lt;<BR>-include hello_=
mod-hello_hello.d</FONT></DIV>=0A<DIV><STRONG><EM><FONT color=3D#000000>hel=
lo_mod-hello_a.o: hello/a.c $(hello/a.c_DEPENDENCIES)<BR>&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp; $(TARGET_CC) -Ihello -I$(srcdir)/hello $(TARGET_CP=
PFLAGS)&nbsp; $(TARGET_CFLAGS) $(hello_mod_CFLAGS) -MD -c -o $@ $&lt;<BR>-i=
nclude hello_mod-hello_a.d</FONT></EM></STRONG></DIV>=0A<DIV><BR><FONT colo=
r=3D#0080ff>CLEANFILES +=3D cmd-hello_mod-hello_hello.lst fs-hello_mod-hell=
o_hello.lst<BR>COMMANDFILES +=3D cmd-hello_mod-hello_hello.lst<BR>FSFILES +=
=3D fs-hello_mod-hello_hello.lst</FONT></DIV>=0A<DIV><FONT color=3D#0080ff>=
cmd-hello_mod-hello_hello.lst: hello/hello.c $(hello/hello.c_DEPENDENCIES) =
gencmdlist.sh<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; set -e;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; $(TARGET_CC) -Ihello -=
I$(srcdir)/hello $(TARGET_CPPFLAGS) $(TARGET_CFLAGS) $(hello_mod_CFLAGS) -E=
 $&lt;&nbsp;&nbsp;&nbsp; | sh $(srcdir)/gencmdlist.sh hello &gt; $@ || (rm =
-f $@; exit 1)</FONT></DIV>=0A<DIV><STRONG><EM><FONT color=3D#000000>cmd-he=
llo_mod-hello_a.lst: hello/a.c $(hello/a.c_DEPENDENCIES) gencmdlist.sh<BR>&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; set -e;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; $(TARGET_CC) -Ihello -I$(srcdir)/hello $=
(TARGET_CPPFLAGS) $(TARGET_CFLAGS) $(hello_mod_CFLAGS) -E $&lt;&nbsp;&nbsp;=
&nbsp; | sh $(srcdir)/gencmdlist.sh hello &gt; $@ || (rm -f $@; exit 1)</FO=
NT></EM></STRONG></DIV>=0A<DIV><BR><FONT color=3D#0080ff>fs-hello_mod-hello=
_hello.lst: hello/hello.c $(hello/hello.c_DEPENDENCIES) genfslist.sh<BR>&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; set -e;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; $(TARGET_CC) -Ihello -I$(srcdir)/hello $(T=
ARGET_CPPFLAGS) $(TARGET_CFLAGS) $(hello_mod_CFLAGS) -E $&lt;&nbsp;&nbsp;&n=
bsp; | sh $(srcdir)/genfslist.sh hello &gt; $@ || (rm -f $@; exit 1)</FONT>=
</DIV>=0A<DIV><STRONG><EM><FONT color=3D#000000>fs-hello_mod-hello_a.lst: h=
ello/a.c $(hello/a.c_DEPENDENCIES) genfslist.sh<BR>&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp; set -e;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp; $(TARGET_CC) -Ihello -I$(srcdir)/hello $(TARGET_CPPFLAGS) $(TAR=
GET_CFLAGS) $(hello_mod_CFLAGS) -E $&lt;&nbsp;&nbsp;&nbsp; | sh $(srcdir)/g=
enfslist.sh hello &gt; $@ || (rm -f $@; exit 1)<BR></FONT></EM></STRONG></D=
IV>=0A<DIV><FONT color=3D#0080ff><FONT color=3D#000000>Could anyone let me =
know whether I need to do anything more.</FONT></FONT></DIV>=0A<DIV><FONT c=
olor=3D#0080ff><FONT color=3D#000000></FONT></FONT>&nbsp;</DIV>=0A<DIV><FON=
T color=3D#0080ff><FONT color=3D#000000>Viswesh</FONT></DIV></FONT></div><b=
r>=0A=0A=0A=0A      <!--2--><hr size=3D1></hr> Unlimited freedom, unlimited=
 storage. <a href=3D"http://in.rd.yahoo.com/tagline_mail_2/*http://help.yah=
oo.com/l/in/yahoo/mail/yahoomail/tools/tools-08.html/">Get it now</a></body=
></html>
--0-1763333016-1216963026=:45608--


