Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NSC7c-0008Ep-Sc
	for mharc-grub-devel@gnu.org; Tue, 05 Jan 2010 11:19:04 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NSC7a-0008Cw-Cc
	for grub-devel@gnu.org; Tue, 05 Jan 2010 11:19:02 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NSC7U-00089X-VL
	for grub-devel@gnu.org; Tue, 05 Jan 2010 11:19:01 -0500
Received: from [199.232.76.173] (port=57755 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NSC7U-00089H-Nd
	for grub-devel@gnu.org; Tue, 05 Jan 2010 11:18:56 -0500
Received: from n7.bullet.mail.ac4.yahoo.com ([76.13.13.235]:48121)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <tibor.lapohos@rogers.com>) id 1NSC7T-000772-QI
	for grub-devel@gnu.org; Tue, 05 Jan 2010 11:18:56 -0500
Received: from [76.13.13.25] by n7.bullet.mail.ac4.yahoo.com with NNFMP;
	05 Jan 2010 16:18:55 -0000
Received: from [68.142.230.28] by t4.bullet.mail.ac4.yahoo.com with NNFMP;
	05 Jan 2010 16:18:55 -0000
Received: from [66.196.114.74] by t1.bullet.re2.yahoo.com with NNFMP;
	05 Jan 2010 16:18:55 -0000
Received: from [127.0.0.1] by omp303.mail.re3.yahoo.com with NNFMP;
	05 Jan 2010 16:18:55 -0000
X-Yahoo-Newman-Property: ymail-3
X-Yahoo-Newman-Id: 26478.11132.bm@omp303.mail.re3.yahoo.com
Received: (qmail 12878 invoked by uid 60001); 5 Jan 2010 16:18:54 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=rogers.com; s=s1024;
	t=1262708334; bh=YcOdoyooFe7FELAxv1TVt7iSsk8Nni171klY+wSYf/M=;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:Date:From:Subject:To:In-Reply-To:MIME-Version:Content-Type;
	b=3OqF71raO4q9C/0u7s7DATAGc7puhTOJ1oF4J2pF9b+yvpidr71B4WQtdUEhFkTIXi81A4LC+MIOn+8kyJkwbWPTqeJZCtSx85dZaDw7zXgsKDyLGRAQxS+mPwJhgrW1/ffOdFRQUymClaixEKENXCfu0lTLc+dt1oZINai8RiQ=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=rogers.com;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:Date:From:Subject:To:In-Reply-To:MIME-Version:Content-Type;
	b=knYbS+tY0YFzUW8cuHUQEmsarPW+sV2F0/WbOTpRuUscMIrgnRdjZO0MXh/uwoCUdy+axBl8SgtNTYVjeG8wyrC29hyGl8nZbA15Wn+/AYIfDXtV+W2Mbz9Ql2P6myeryDyeogb1JBp6sHUt5P6wamxQF/bFoSmHKDx7weAFPdI=;
Message-ID: <904584.11494.qm@web88204.mail.re2.yahoo.com>
X-YMail-OSG: hJxIYxIVM1kP6CLdOeNcwcSKGUd2vKhG73QUzNIs0Tbzefp7hOWH1FuuLPjj22DCznm26w0ce8smvQZ08Jkq3NWXB8CF4wRYLJjqRlgpeyHhn54SQtYK8aoa5j77VmXyFcTtCuYee1uFAepJlL8PN7.7ggkpuHyPVFNdwJ1xbn.1fxrAbqpJih3FC14l9sdPPUeJ72OQ0lNUc3.Va9NTAISOEK2GDPMiANuvV0T2u1IrE_38yxiWOBr3DMovOuKT0vLrUul1I6Sma4h8a4k2QqsZdr1tGnU7FOXRY_1DiV8xDUK5o.l_raS_WW.pJuit8_Z5cJI2mJmspVfyrijcPyZJXqpcyMIwfNEjek83nRv3XDLMsiqNAKoBnQok1ahU_qD6J4Ed2HoCaXUDMz2ey8wsRmLF5RFAxvVK183lmvptKgoy9dBAtU0_nUU.EOuhKngCsPZBKndZtN4UuZZ2KFWI7TQfa4WidkBt0vOEUkE-
Received: from [209.29.35.122] by web88204.mail.re2.yahoo.com via HTTP;
	Tue, 05 Jan 2010 08:18:54 PST
X-Mailer: YahooMailClassic/9.0.20 YahooMailWebService/0.8.100.260964
Date: Tue, 5 Jan 2010 08:18:54 -0800 (PST)
From: Lapohos Tibor <tibor.lapohos@rogers.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <1262597000.2752.7.camel@fz.local>
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-2005558370-1262708334=:11494"
X-detected-operating-system: by monty-python.gnu.org: FreeBSD 6.x (1)
Subject: Re: grub-setup: error: no mapping exists for ... in GRUB2 v1.97.1
	on fake (IMSM) RAID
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
X-List-Received-Date: Tue, 05 Jan 2010 16:19:02 -0000

--0-2005558370-1262708334=:11494
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable

Thanks for the help. I consider this case closed till GRUB reaches that cer=
tain development state.
=A0
I tried a totally different approach, I guess one would call it "GRUB on pu=
re software RAID", and I bumped into a new problem. I'll describe it under =
a new thread.
=A0
Thanks again,
Tibor


--- On Mon, 1/4/10, Felix Zielcke <fzielcke@z-51.de> wrote:


From: Felix Zielcke <fzielcke@z-51.de>
Subject: Re: grub-setup: error: no mapping exists for ... in GRUB2 v1.97.1 =
on fake (IMSM) RAID
To: "The development of GNU GRUB" <grub-devel@gnu.org>
Date: Monday, January 4, 2010, 4:23 AM


Please use proper quoting. It doestn't make it easier to read if your
answer is directly below my sentences without any special quoting.

Am Sonntag, den 03.01.2010, 20:29 -0800 schrieb Lapohos Tibor:
>=20
> Thanks for your help. Please see my further questions below.

>=A0=20
> Based on your input, I cannot make this work, right?
>=20

No.
Probable we could implement support for the newly added metadata
formats, but that's IMO very very low priority.
The normal ones are more important, especially now that 1.1 became the
default instead of 0.90.

> I made a Baazar branch for metadata 1.x support, but it's still
> broken.
> At least RAID !=3D 1.
>=A0=20
> So it works for RAID 1, and it is "broken" for the other RAID levels?

It seems so. I haven't found out why exactly yet.

> But I tested RAID 1 only with grub-probe, not actual booting from it.
> And it's a bit complicated to get grub-probe working, because the
> devicename must macht the name stored in the superblock.
>=A0=20
> Would I need to be able to achieve all this as I am assembling the
> RAID devices?
>=20

You can also just rename the device files afterwards, but before you run
grub-install or update-grub/grub-mkconfig.

> If you want to try it nevertheless:
>=20
> bzr co http://bzr.savannah.gnu.org/r/grub/people/fzielcke/raid
>=20
>=20
> Thanks, I'll give it a shot once I get a better grasp of what I'm
> doing.
>=20
>=20
> device.map isn't used at all for mdraid devices.
>=20
> But my device is not "mdraid" type device, is it? The kernel does not
> detect it as it loads and starts running. The "mdraid" devices would
> be formed of "fd" type partitions, would they not?
>=20

No. mdraid devices can have any partition type you want. As with any
Linux filesystem etc. pp.
fd has only the special meaning that Linux autoassembles them. But the
prefered method is to let mdadm inside the initrd/initramfs handle it.
And then it doestn't matter at all what partition type you use.

/dev/mdXXX and /dev/md/XXX are all mdraid devices. As long as mdadm -Q
--detail works on it. Doestn't matter what mdraid metadata you use.

>=20
> (hdX,Y) devices are normal disk devices though and not the RAID ones.
> They're (mdX) and (mdX,Y) so it only works with RAID 1, but only by
> using one disk of them.
>=A0=20
> OK, I understand this. But then I must ask, how come the grub shell
> (got into by booting from a usb key) lists (hdX,Y) devices for all
> these "imsm" contained devices and partitions?

Ok I should have written (hdx,y) devices are normal BIOS devices.

> Thanks again for your help,
> Tibor=20
--=20
Felix Zielcke
Proud Debian Maintainer and GNU GRUB developer



_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
http://lists.gnu.org/mailman/listinfo/grub-devel

--0-2005558370-1262708334=:11494
Content-Type: text/html; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable

<table cellspacing=3D"0" cellpadding=3D"0" border=3D"0" ><tr><td valign=3D"=
top" style=3D"font: inherit;"><DIV>Thanks for the help. I consider this cas=
e closed till GRUB reaches that certain development state.</DIV>
<DIV>&nbsp;</DIV>
<DIV>I tried a totally different approach, I guess one would call it "GRUB =
on pure software RAID", and I bumped into a new problem. I'll describe it u=
nder a new thread.</DIV>
<DIV>&nbsp;</DIV>
<DIV>Thanks again,</DIV>
<DIV>Tibor</DIV>
<DIV><BR><BR>--- On <B>Mon, 1/4/10, Felix Zielcke <I>&lt;fzielcke@z-51.de&g=
t;</I></B> wrote:<BR></DIV>
<BLOCKQUOTE style=3D"PADDING-LEFT: 5px; MARGIN-LEFT: 5px; BORDER-LEFT: rgb(=
16,16,255) 2px solid"><BR>From: Felix Zielcke &lt;fzielcke@z-51.de&gt;<BR>S=
ubject: Re: grub-setup: error: no mapping exists for ... in GRUB2 v1.97.1 o=
n fake (IMSM) RAID<BR>To: "The development of GNU GRUB" &lt;grub-devel@gnu.=
org&gt;<BR>Date: Monday, January 4, 2010, 4:23 AM<BR><BR>
<DIV class=3DplainMail>Please use proper quoting. It doestn't make it easie=
r to read if your<BR>answer is directly below my sentences without any spec=
ial quoting.<BR><BR>Am Sonntag, den 03.01.2010, 20:29 -0800 schrieb Lapohos=
 Tibor:<BR>&gt; <BR>&gt; Thanks for your help. Please see my further questi=
ons below.<BR><BR>&gt;&nbsp; <BR>&gt; Based on your input, I cannot make th=
is work, right?<BR>&gt; <BR><BR>No.<BR>Probable we could implement support =
for the newly added metadata<BR>formats, but that's IMO very very low prior=
ity.<BR>The normal ones are more important, especially now that 1.1 became =
the<BR>default instead of 0.90.<BR><BR>&gt; I made a Baazar branch for meta=
data 1.x support, but it's still<BR>&gt; broken.<BR>&gt; At least RAID !=3D=
 1.<BR>&gt;&nbsp; <BR>&gt; So it works for RAID 1, and it is "broken" for t=
he other RAID levels?<BR><BR>It seems so. I haven't found out why exactly y=
et.<BR><BR>&gt; But I tested RAID 1 only with grub-probe, not actual
 booting from it.<BR>&gt; And it's a bit complicated to get grub-probe work=
ing, because the<BR>&gt; devicename must macht the name stored in the super=
block.<BR>&gt;&nbsp; <BR>&gt; Would I need to be able to achieve all this a=
s I am assembling the<BR>&gt; RAID devices?<BR>&gt; <BR><BR>You can also ju=
st rename the device files afterwards, but before you run<BR>grub-install o=
r update-grub/grub-mkconfig.<BR><BR>&gt; If you want to try it nevertheless=
:<BR>&gt; <BR>&gt; bzr co <A href=3D"http://bzr.savannah.gnu.org/r/grub/peo=
ple/fzielcke/raid" target=3D_blank>http://bzr.savannah.gnu.org/r/grub/peopl=
e/fzielcke/raid</A><BR>&gt; <BR>&gt; <BR>&gt; Thanks, I'll give it a shot o=
nce I get a better grasp of what I'm<BR>&gt; doing.<BR>&gt; <BR>&gt; <BR>&g=
t; device.map isn't used at all for mdraid devices.<BR>&gt; <BR>&gt; But my=
 device is not "mdraid" type device, is it? The kernel does not<BR>&gt; det=
ect it as it loads and starts running. The "mdraid" devices
 would<BR>&gt; be formed of "fd" type partitions, would they not?<BR>&gt; <=
BR><BR>No. mdraid devices can have any partition type you want. As with any=
<BR>Linux filesystem etc. pp.<BR>fd has only the special meaning that Linux=
 autoassembles them. But the<BR>prefered method is to let mdadm inside the =
initrd/initramfs handle it.<BR>And then it doestn't matter at all what part=
ition type you use.<BR><BR>/dev/mdXXX and /dev/md/XXX are all mdraid device=
s. As long as mdadm -Q<BR>--detail works on it. Doestn't matter what mdraid=
 metadata you use.<BR><BR>&gt; <BR>&gt; (hdX,Y) devices are normal disk dev=
ices though and not the RAID ones.<BR>&gt; They're (mdX) and (mdX,Y) so it =
only works with RAID 1, but only by<BR>&gt; using one disk of them.<BR>&gt;=
&nbsp; <BR>&gt; OK, I understand this. But then I must ask, how come the gr=
ub shell<BR>&gt; (got into by booting from a usb key) lists (hdX,Y) devices=
 for all<BR>&gt; these "imsm" contained devices and
 partitions?<BR><BR>Ok I should have written (hdx,y) devices are normal BIO=
S devices.<BR><BR>&gt; Thanks again for your help,<BR>&gt; Tibor <BR>-- <BR=
>Felix Zielcke<BR>Proud Debian Maintainer and GNU GRUB developer<BR><BR><BR=
><BR>_______________________________________________<BR>Grub-devel mailing =
list<BR><A href=3D"http://ca.mc882.mail.yahoo.com/mc/compose?to=3DGrub-deve=
l@gnu.org" ymailto=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</A><BR>=
<A href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D_blan=
k>http://lists.gnu.org/mailman/listinfo/grub-devel</A><BR></DIV></BLOCKQUOT=
E></td></tr></table>
--0-2005558370-1262708334=:11494--



