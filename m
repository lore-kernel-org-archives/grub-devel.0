Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NDzfy-0003uz-JJ
	for mharc-grub-devel@gnu.org; Fri, 27 Nov 2009 07:11:50 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NDzfw-0003uI-5F
	for grub-devel@gnu.org; Fri, 27 Nov 2009 07:11:48 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NDzfq-0003rq-AA
	for grub-devel@gnu.org; Fri, 27 Nov 2009 07:11:46 -0500
Received: from [199.232.76.173] (port=45253 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NDzfp-0003rX-Da
	for grub-devel@gnu.org; Fri, 27 Nov 2009 07:11:41 -0500
Received: from mail-ew0-f224.google.com ([209.85.219.224]:37861)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <robpwr@gmail.com>) id 1NDzfo-0005XT-Tr
	for grub-devel@gnu.org; Fri, 27 Nov 2009 07:11:41 -0500
Received: by ewy24 with SMTP id 24so1719142ewy.26
	for <grub-devel@gnu.org>; Fri, 27 Nov 2009 04:11:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:from:date:message-id:subject:to:content-type;
	bh=HFpL/MbSWaLU/tcwTx2irIj3kmYwwHTh21YgSOksKQY=;
	b=pGLpNca9qrbHo4jXvQDpzfVukSKM2ULc/PXhMUbKfTk62ZQUa52+gXmxaGbCa352I8
	U0PvUL+nV5yZFPT/EwGLbCb7kQq4d3L43qdaNHph0Z7TvPsuS2m82OB/MyN/36F5PqMK
	2DjaUKuhFumYRnNEpZp2nSlIEsmeYajIO9MOk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type;
	b=qUpKktUT7AenAxdF6nY593YbzS3H9OZUHOB3NTNeikSupNN+H4euBFNuHJZ4rRULyJ
	Pw6/IoNNPgjoFvQUJ1qvaFVUSv5Mr1/ZF43R0PdM9d4koEgpiR7GUlHgeH13KHAx2YZa
	Lavd50oeBPevhSidDKlvDJdxj4N0Yto8A1J9I=
MIME-Version: 1.0
Received: by 10.213.100.167 with SMTP id y39mr777775ebn.51.1259323900150; Fri, 
	27 Nov 2009 04:11:40 -0800 (PST)
In-Reply-To: <4B0FBD5C.6010109@gmail.com>
References: <d3f40dd70911270342k1f7e1e17r35511c148471d97e@mail.gmail.com> 
	<4B0FBD5C.6010109@gmail.com>
From: Rob Power <robpwr@gmail.com>
Date: Fri, 27 Nov 2009 13:11:20 +0100
Message-ID: <d3f40dd70911270411s7b3629c7t54337e4bf1d5f03e@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001636c5a518b9c3ab0479593142
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Booting TrueCrypt Windows Hard Drive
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
X-List-Received-Date: Fri, 27 Nov 2009 12:11:48 -0000

--001636c5a518b9c3ab0479593142
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable

Sorry for the double post, but I didn't get the mail back, so I thought I
made a mistake in the sending.
Thanks anyway.
Rob

2009/11/27 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>

> Rob Power wrote:
> > Hi to all!
> > I have a similar problem with this configuration:
> > sda1 : Ubuntu boot Partition
> > sda2 : Ubuntu Encrypted root
> > sda3 : Windows XP (other people have same problem with Vista)
> > encrypted with Truecrypt.
> > There's a bug report related to this problem here
> > (https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/484102 ) opened
> > by another user.
> >
> You have posted the same bug report to the same list twice in last two
> days. Most people (including) just didn't have time yet to read through
> list and your double posting isn't making it easier. Your problem is
> that truecrypt booter and grub conflict for the use of mbr gap. Best
> solution to this problem is to make truecrypt multiboot-compliant. I
> shouldn't be difficult (you can have a look at how it was recently done
> in Haiku) but I won't spend any of my time on it
> > With grub-legacy everything works well: It chainloads the XP Truecrypt
> > boot manager from a dump file. Here's the old menu.lst.
> > ------------------- menu.lst ---------------------------
> > title Windows XP
> > rootnoverify (hd0,2)
> > makeactive
> > chainloader (hd0,0)/truecrypt.mbr
> > boot
> > ------------------------------
> > ------------------------------
> >
> > Now, all what I get from Truecrypt boot loader is this message:
> > "TrueCrypt Boot Loader: Load damaged! Use Rescue Disk: Repair >
> > Options > Restore Truecrypt Boot Loader"
> > Here is my actual grub.cfg entry.
> > -------------------- grub.cfg ---------------------------
> > menuentry "Windows XP" {
> >         insmod chain
> >         set root=3D(hd0,3)
> >     parttool (hd0,3) boot+
> >         chainloader (hd0,1)/truecrypt.mbr
> > -------------------------------------------------------------
> >
> > How did you succeed to make it boot?
> > I mean, you find a way using drivemap to swap hd0 and hd1: is there a
> > way to use drivemap for partitions? I suppose it's only for drives.
> > Is there another workaround? I'll be glad to try it on my system to
> > find the solution.
> > Thanks in advance.
> > Rob
> > -----------------------------------------------------------------------=
-
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > http://lists.gnu.org/mailman/listinfo/grub-devel
> >
>
>
> --
> Regards
> Vladimir '=F6-coder/phcoder' Serbinenko
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--001636c5a518b9c3ab0479593142
Content-Type: text/html; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable

Sorry for the double post, but I didn&#39;t get the mail back, so I thought=
 I made a mistake in the sending.<br>Thanks anyway.<br>Rob<br><br><div clas=
s=3D"gmail_quote">2009/11/27 Vladimir &#39;=F6-coder/phcoder&#39; Serbinenk=
o <span dir=3D"ltr">&lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.=
com</a>&gt;</span><br>

<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><div class=3D"im"=
>Rob Power wrote:<br>
&gt; Hi to all!<br>
&gt; I have a similar problem with this configuration:<br>
&gt; sda1 : Ubuntu boot Partition<br>
&gt; sda2 : Ubuntu Encrypted root<br>
&gt; sda3 : Windows XP (other people have same problem with Vista)<br>
&gt; encrypted with Truecrypt.<br>
&gt; There&#39;s a bug report related to this problem here<br>
&gt; (<a href=3D"https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/48410=
2" target=3D"_blank">https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/4=
84102</a> ) opened<br>
&gt; by another user.<br>
&gt;<br>
</div>You have posted the same bug report to the same list twice in last tw=
o<br>
days. Most people (including) just didn&#39;t have time yet to read through=
<br>
list and your double posting isn&#39;t making it easier. Your problem is<br=
>
that truecrypt booter and grub conflict for the use of mbr gap. Best<br>
solution to this problem is to make truecrypt multiboot-compliant. I<br>
shouldn&#39;t be difficult (you can have a look at how it was recently done=
<br>
in Haiku) but I won&#39;t spend any of my time on it<br>
<div><div></div><div class=3D"h5">&gt; With grub-legacy everything works we=
ll: It chainloads the XP Truecrypt<br>
&gt; boot manager from a dump file. Here&#39;s the old menu.lst.<br>
&gt; ------------------- menu.lst ---------------------------<br>
&gt; title Windows XP<br>
&gt; rootnoverify (hd0,2)<br>
&gt; makeactive<br>
&gt; chainloader (hd0,0)/truecrypt.mbr<br>
&gt; boot<br>
&gt; ------------------------------<br>
&gt; ------------------------------<br>
&gt;<br>
&gt; Now, all what I get from Truecrypt boot loader is this message:<br>
&gt; &quot;TrueCrypt Boot Loader: Load damaged! Use Rescue Disk: Repair &gt=
;<br>
&gt; Options &gt; Restore Truecrypt Boot Loader&quot;<br>
&gt; Here is my actual grub.cfg entry.<br>
&gt; -------------------- grub.cfg ---------------------------<br>
&gt; menuentry &quot;Windows XP&quot; {<br>
&gt; =A0 =A0 =A0 =A0 insmod chain<br>
&gt; =A0 =A0 =A0 =A0 set root=3D(hd0,3)<br>
&gt; =A0 =A0 parttool (hd0,3) boot+<br>
&gt; =A0 =A0 =A0 =A0 chainloader (hd0,1)/truecrypt.mbr<br>
&gt; -------------------------------------------------------------<br>
&gt;<br>
&gt; How did you succeed to make it boot?<br>
&gt; I mean, you find a way using drivemap to swap hd0 and hd1: is there a<=
br>
&gt; way to use drivemap for partitions? I suppose it&#39;s only for drives=
.<br>
&gt; Is there another workaround? I&#39;ll be glad to try it on my system t=
o<br>
&gt; find the solution.<br>
&gt; Thanks in advance.<br>
&gt; Rob<br>
</div></div>&gt; ----------------------------------------------------------=
--------------<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<div class=3D"im">&gt; <a href=3D"http://lists.gnu.org/mailman/listinfo/gru=
b-devel" target=3D"_blank">http://lists.gnu.org/mailman/listinfo/grub-devel=
</a><br>
&gt;<br>
<br>
<br>
</div>--<br>
Regards<br>
<font color=3D"#888888">Vladimir &#39;=F6-coder/phcoder&#39; Serbinenko<br>
<br>
<br>
</font><br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br>

--001636c5a518b9c3ab0479593142--


