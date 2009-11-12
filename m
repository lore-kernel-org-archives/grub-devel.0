Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N8igD-0002xY-Ex
	for mharc-grub-devel@gnu.org; Thu, 12 Nov 2009 18:02:17 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N8igA-0002uQ-Tl
	for grub-devel@gnu.org; Thu, 12 Nov 2009 18:02:14 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N8ig4-0002mQ-TM
	for grub-devel@gnu.org; Thu, 12 Nov 2009 18:02:13 -0500
Received: from [199.232.76.173] (port=34516 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N8ig4-0002m4-MJ
	for grub-devel@gnu.org; Thu, 12 Nov 2009 18:02:08 -0500
Received: from mail-bw0-f215.google.com ([209.85.218.215]:55799)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mardok45@gmail.com>) id 1N8ig3-000449-Uf
	for grub-devel@gnu.org; Thu, 12 Nov 2009 18:02:08 -0500
Received: by bwz7 with SMTP id 7so2856029bwz.26
	for <grub-devel@gnu.org>; Thu, 12 Nov 2009 15:02:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=wQUW+2CrHJBVjaT0JLXtsSlLpwedI+6DQx1OorhTeUA=;
	b=j579BkW6kBVx6PmgAcOQN2n6jyglS0j965siITaSEFzeecOA/NqyMXossZdJj07kI/
	LbU0MB4LeOz5fQ+l6gzUA3S7WDvfR8EbyHiA2cVquVSSqFz+xfTE1ap46CpAI1GAfC+b
	uDUmO9076Vzv0DiKLKf9wgzRuYqyEC9QbyUtw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=feWWIBhTG93l2Z3T60SEzAD8a3NG3CK7Lw7aGQ4tcgBNzuTMMUXfAqu0CCrHHyXdQX
	biqIu23/f6Eh5jW6hIzcVzPd1vsKOMvhwQ1R1thEoKg+TbTUpWDmas28ZKnJpU39VYA1
	Wr8PUHdquUQOvs/qv+I/HSzVnvFTSagz845hw=
MIME-Version: 1.0
Received: by 10.216.86.65 with SMTP id v43mr1017106wee.118.1258066926358; Thu, 
	12 Nov 2009 15:02:06 -0800 (PST)
In-Reply-To: <4AFB3CF3.8090304@gmail.com>
References: <8bb81f540911050959u4a240e62wc005f99ea2ee28de@mail.gmail.com>
	<4AF3D2D7.10204@parallels.com>
	<8bb81f540911101628o3d0613eer1d9cf4423a99112a@mail.gmail.com>
	<alpine.GSO.2.00.0911102031250.22969@oretfbsg.Jrfg.Fha.PBZ>
	<8bb81f540911111433o52407d63u87563c1d8d454c3c@mail.gmail.com>
	<4AFB3CF3.8090304@gmail.com>
Date: Thu, 12 Nov 2009 18:02:06 -0500
Message-ID: <8bb81f540911121502j283b5018pcbaa9805ade4e6ca@mail.gmail.com>
From: mardok45 <mardok45@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0016e6d784ee3fd6630478348884
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Feature request: network devices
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
X-List-Received-Date: Thu, 12 Nov 2009 23:02:15 -0000

--0016e6d784ee3fd6630478348884
Content-Type: text/plain; charset=ISO-8859-1

Before I give you an answer, let me explain what I plan on doing.  If you
like it, and if I succeed, then I'll give back the changes I made.  If not,
then I won't waste everybody's time anymore.

I plan on using Macintosh's "Netboot" (which is just like PXE except for a
few minor details) to boot Grub2 off a DHCP/TFTP server.  Once loaded on the
client, Grub2 will fetch the grub.cfg from the TFTP server.

The grub.cfg will contain entries that are the same as booting off the local
disk; except in this case, it fetches the kernel and initrd via TFTP.

Adding TFTP support is all I'm going to do, nothing else.  Also, I have no
problem using Etherboot's code-base.

On Wed, Nov 11, 2009 at 5:38 PM, Vladimir 'phcoder' Serbinenko <
phcoder@gmail.com> wrote:

> mardok45 wrote:
> > I am interested in it as a learning project for me.  I only have
> > access to New World Macintosh's, so I can only get TFTP working for
> > Open Firmware Mac's.  I imagine that won't be of much use to you.
> >
> > Remember, I can't make any promises, but I am very interested in
> > getting TFTP to work (with Open Firmware) since that will make my job
> > much, much more centralized and convenient.
> The best long-term and cross-platform approach is to import gpxe into
> grub-extras. Are you willing to do it?
>
> --
> Regards
> Vladimir 'phcoder' Serbinenko
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--0016e6d784ee3fd6630478348884
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Before I give you an answer, let me explain what I plan on doing.=A0 If you=
 like it, and if I succeed, then I&#39;ll give back the changes I made.=A0 =
If not, then I won&#39;t waste everybody&#39;s time anymore.<br><br>I plan =
on using Macintosh&#39;s &quot;Netboot&quot; (which is just like PXE except=
 for a few minor details) to boot Grub2 off a DHCP/TFTP server.=A0 Once loa=
ded on the client, Grub2 will fetch the grub.cfg from the TFTP server.<br>
<br>The grub.cfg will contain entries that are the same as booting off the =
local disk; except in this case, it fetches the kernel and initrd via TFTP.=
<br><br>Adding TFTP support is all I&#39;m going to do, nothing else.=A0 Al=
so, I have no problem using Etherboot&#39;s code-base.<br>
<br><div class=3D"gmail_quote">On Wed, Nov 11, 2009 at 5:38 PM, Vladimir &#=
39;phcoder&#39; Serbinenko <span dir=3D"ltr">&lt;<a href=3D"mailto:phcoder@=
gmail.com">phcoder@gmail.com</a>&gt;</span> wrote:<br><blockquote class=3D"=
gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0p=
t 0pt 0pt 0.8ex; padding-left: 1ex;">
<div class=3D"im">mardok45 wrote:<br>
&gt; I am interested in it as a learning project for me. =A0I only have<br>
&gt; access to New World Macintosh&#39;s, so I can only get TFTP working fo=
r<br>
&gt; Open Firmware Mac&#39;s. =A0I imagine that won&#39;t be of much use to=
 you.<br>
&gt;<br>
&gt; Remember, I can&#39;t make any promises, but I am very interested in<b=
r>
&gt; getting TFTP to work (with Open Firmware) since that will make my job<=
br>
&gt; much, much more centralized and convenient.<br>
</div>The best long-term and cross-platform approach is to import gpxe into=
<br>
grub-extras. Are you willing to do it?<br>
<br>
--<br>
Regards<br>
<font color=3D"#888888">Vladimir &#39;phcoder&#39; Serbinenko<br>
<br>
<br>
</font><br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br>

--0016e6d784ee3fd6630478348884--


