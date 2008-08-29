Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KZAbH-00059b-9f
	for mharc-grub-devel@gnu.org; Fri, 29 Aug 2008 16:29:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KZAbE-00058h-OC
	for grub-devel@gnu.org; Fri, 29 Aug 2008 16:29:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KZAbE-00057u-9K
	for grub-devel@gnu.org; Fri, 29 Aug 2008 16:29:40 -0400
Received: from [199.232.76.173] (port=55101 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KZAbD-00057j-UD
	for grub-devel@gnu.org; Fri, 29 Aug 2008 16:29:39 -0400
Received: from web31601.mail.mud.yahoo.com ([68.142.198.147]:26491)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <viswesh_vichu@yahoo.com>) id 1KZAbD-0002Er-E7
	for grub-devel@gnu.org; Fri, 29 Aug 2008 16:29:39 -0400
Received: (qmail 34730 invoked by uid 60001); 29 Aug 2008 20:29:38 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=X-YMail-OSG:Received:X-Mailer:Date:From:Subject:To:MIME-Version:Content-Type:Message-ID;
	b=danTVQQWw4wiaRDJPdGpMsGgXm2XCLLAlkmXfUehqzNcQO1pAWxW6PbgZWxGQZS6tZhLGlamAOS10jHeroEcGtvx0c/+GI4XUqRyvayQqz3poiaz5tlHvo1Fw5WluHwN6pYwX8WO+MAB2A6tnezq4vMHFdj1DbKRqcRKOL68PhM=;
X-YMail-OSG: uvvCIMkVM1nquUkv84gXEgIk3GBnzogmSG8tSE.KLyicTOl.vZdLAubcOJOmpOVkraPi99kXeYrzazJBg0xa9gB_JEua7lE8CqVWUnoTumOYZJ_9rYVzhdFKPIVYv9GuoPxZcPmdIe7mlybdskr46es-
Received: from [122.167.200.77] by web31601.mail.mud.yahoo.com via HTTP;
	Fri, 29 Aug 2008 13:29:38 PDT
X-Mailer: YahooMailRC/1096.28 YahooMailWebService/0.7.218.2
Date: Fri, 29 Aug 2008 13:29:38 -0700 (PDT)
From: Viswesh S <viswesh_vichu@yahoo.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-330130351-1220041778=:34688"
Message-ID: <577426.34688.qm@web31601.mail.mud.yahoo.com>
X-detected-kernel: by monty-python.gnu.org: FreeBSD 6.x (1)
Subject: Windows,grub and grub2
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
X-List-Received-Date: Fri, 29 Aug 2008 20:29:40 -0000

--0-330130351-1220041778=:34688
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi,=0A=0AI am back with my Windows boot up question using grub and grub2.So=
rry for making the question a bit long.=0A=0ASome experiments and results w=
hich I did.=0A=0AScenario: One hard disk,different partitions.=0A=0ACase 1:=
 =0A=0APartition 1 -> Windows Server 2003=0APartition 2 -> Swap=0APartition=
 3 -> Linux=0A=0ABoot loader : Grub2.=0A=0AWindows boots up successfully fr=
om grub2 using chainloading (hd0,1) +1=0A=0ACase 2:=0A=0AInstalled server 2=
008 in the=C2=A0free space in between Server 2003 and swap.=0A=0APartition =
1 : Windows server 2003=0APartition 2: Windows server 2008=0APartition 3 :S=
wap=0APartition 4:Linux=0A=0AGrub2 doesnt boot up windows with the command =
chainloader (hd0,1) +1, with error =0A=0AA disk read error occurred =0ACtrl=
+Alt +del to restart.=0A=0ABut Grub legacy boots up with no issues , with t=
he same command, prefixed with rootnoverify hd0=0A=0ACase 3:=0A=0APartition=
 1 :Boot=0APartition 2:Windows=0APartition 3: Linux=0A=0ASame behaviour : G=
rub2 doesnt boot Windows with chainloader command (hd0,2) +1=0A=0ASame erro=
r as before.=0A=0ANot surprisingly grub boots with the same command.=0A=0AI=
 had a look at the boot sector code of Windows, which gets copied, by dumpi=
ng the partition using dd.=0A=0AFor me, it looked the same.=0A=0AAlso anoth=
er hunch is that,as the error ( A disk read error occurred ),, happened in =
Windows boot sector, find the areas in boot sector code of Windows where it=
 calls this error and goes into an infinite loop.=0A=0ASo in the different =
cases, I could see that it is something to do with the INT 13 call, with fu=
nctions 41 and 42.=0A=0ACan anyone let me know the differences here, with r=
espect to grub2 and grub.=0A=0AAlso,on more thing is the way chainloader co=
mmand is written in grub and grub2.I was finding it difficult to decode the=
 assembly parts in both and find out the differences.=0A=0ACan anyone pour =
some advice and directions on these.=0A=0AThanks in advance,=0A=0AViswesh=
=0A=0A=0A      Unlimited freedom, unlimited storage. Get it now, on http://=
help.yahoo.com/l/in/yahoo/mail/yahoomail/tools/tools-08.html/
--0-330130351-1220041778=:34688
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html><head><style type=3D"text/css"><!-- DIV {margin:0px;} --></style></he=
ad><body><div style=3D"font-family:arial, helvetica, sans-serif;font-size:1=
0pt;color:#000000;"><DIV>Hi,</DIV>=0A<DIV>&nbsp;</DIV>=0A<DIV>I am back wit=
h my Windows boot up question using grub and grub2.Sorry for making the que=
stion a bit long.</DIV>=0A<DIV>&nbsp;</DIV>=0A<DIV>Some experiments and res=
ults which I did.</DIV>=0A<DIV>&nbsp;</DIV>=0A<DIV>Scenario: One hard disk,=
different partitions.</DIV>=0A<DIV>&nbsp;</DIV>=0A<DIV>Case 1: </DIV>=0A<DI=
V>&nbsp;</DIV>=0A<DIV>Partition 1 -&gt; Windows Server 2003</DIV>=0A<DIV>Pa=
rtition 2 -&gt; Swap</DIV>=0A<DIV>Partition 3 -&gt; Linux</DIV>=0A<DIV>&nbs=
p;</DIV>=0A<DIV>Boot loader : Grub2.</DIV>=0A<DIV>&nbsp;</DIV>=0A<DIV>Windo=
ws boots up successfully from grub2 using chainloading (hd0,1) +1</DIV>=0A<=
DIV>&nbsp;</DIV>=0A<DIV>Case 2:</DIV>=0A<DIV>&nbsp;</DIV>=0A<DIV>Installed =
server 2008 in the&nbsp;free space in between Server 2003 and swap.</DIV>=
=0A<DIV>&nbsp;</DIV>=0A<DIV>Partition 1 : Windows server 2003</DIV>=0A<DIV>=
Partition 2: Windows server 2008</DIV>=0A<DIV>Partition 3 :Swap</DIV>=0A<DI=
V>Partition 4:Linux</DIV>=0A<DIV>&nbsp;</DIV>=0A<DIV>Grub2 doesnt boot up w=
indows with the command chainloader (hd0,1) +1, with error </DIV>=0A<DIV>&n=
bsp;</DIV>=0A<DIV>A disk read error occurred </DIV>=0A<DIV>Ctrl+Alt +del to=
 restart.</DIV>=0A<DIV>&nbsp;</DIV>=0A<DIV>But Grub legacy boots up with no=
 issues , with the same command, prefixed with rootnoverify hd0</DIV>=0A<DI=
V>&nbsp;</DIV>=0A<DIV>Case 3:</DIV>=0A<DIV>&nbsp;</DIV>=0A<DIV>Partition 1 =
:Boot</DIV>=0A<DIV>Partition 2:Windows</DIV>=0A<DIV>Partition 3: Linux</DIV=
>=0A<DIV>&nbsp;</DIV>=0A<DIV>Same behaviour : Grub2 doesnt boot Windows wit=
h chainloader command (hd0,2) +1</DIV>=0A<DIV>&nbsp;</DIV>=0A<DIV>Same erro=
r as before.</DIV>=0A<DIV>&nbsp;</DIV>=0A<DIV>Not surprisingly grub boots w=
ith the same command.</DIV>=0A<DIV>&nbsp;</DIV>=0A<DIV>I had a look at the =
boot sector code of Windows, which gets copied, by dumping the partition us=
ing dd.</DIV>=0A<DIV>&nbsp;</DIV>=0A<DIV>For me, it looked the same.</DIV>=
=0A<DIV>&nbsp;</DIV>=0A<DIV>Also another hunch is that,as the error ( A dis=
k read error occurred ),, happened in Windows boot sector, find the areas i=
n boot sector code of Windows where it calls this error and goes into an in=
finite loop.</DIV>=0A<DIV>&nbsp;</DIV>=0A<DIV>So in the different cases, I =
could see that it is something to do with the INT 13 call, with functions 4=
1 and 42.</DIV>=0A<DIV>&nbsp;</DIV>=0A<DIV>Can anyone let me know the diffe=
rences here, with respect to grub2 and grub.</DIV>=0A<DIV>&nbsp;</DIV>=0A<D=
IV>Also,on more thing is the way chainloader command is written in grub and=
 grub2.I was finding it difficult to decode the assembly parts in both and =
find out the differences.</DIV>=0A<DIV>&nbsp;</DIV>=0A<DIV>Can anyone pour =
some advice and directions on these.</DIV>=0A<DIV>&nbsp;</DIV>=0A<DIV>Thank=
s in advance,</DIV>=0A<DIV>&nbsp;</DIV>=0A<DIV>Viswesh</DIV></div><br>=0A=
=0A=0A=0A      <!--2--><hr size=3D1></hr> Unlimited freedom, unlimited stor=
age. <a href=3D"http://in.rd.yahoo.com/tagline_mail_2/*http://help.yahoo.co=
m/l/in/yahoo/mail/yahoomail/tools/tools-08.html/">Get it now</a></body></ht=
ml>
--0-330130351-1220041778=:34688--


