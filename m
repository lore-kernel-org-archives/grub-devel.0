Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MIQ4G-0005N5-PK
	for mharc-grub-devel@gnu.org; Sun, 21 Jun 2009 12:38:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MIQ4F-0005Mo-OG
	for grub-devel@gnu.org; Sun, 21 Jun 2009 12:38:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MIQ4A-0005Ly-PV
	for grub-devel@gnu.org; Sun, 21 Jun 2009 12:38:55 -0400
Received: from [199.232.76.173] (port=48835 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MIQ4A-0005Lv-Mm
	for grub-devel@gnu.org; Sun, 21 Jun 2009 12:38:50 -0400
Received: from mail-bw0-f209.google.com ([209.85.218.209]:59364)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MIQ4A-00067i-5M
	for grub-devel@gnu.org; Sun, 21 Jun 2009 12:38:50 -0400
Received: by bwz5 with SMTP id 5so164908bwz.42
	for <grub-devel@gnu.org>; Sun, 21 Jun 2009 09:38:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=xb+nv1o/YRaOmgQ2qPBjclJC9ZQ5sDVFKaicShO+YoQ=;
	b=bEcttkSLnyyzRTLQshHzIVvDkfYXGXQoCUtVUOLZseb0DJSxuJCmOpOpGkvoJaeyzZ
	poKtypCs09hAeArkP+pm1DPMKNUra3EscTVpAhAYJpIHSRqWP2WZ4c8PS8DD2O7HIYav
	Ha/OIKbocuump4doPCyuunwkLuetrFbG8iam8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=eDba7WxCYwMMhbjU/EHoDcsgUnYQ/FB4+oJiWXHTfbyxsemjhtAwNu/FO6821U2PSI
	w0O/1oiexmcieQSc/M3uKsNlch6X1BLGLFToWfdlNCCmAmmZDQd8LSE6n3TXu7Hv6qLP
	dxPFmrBdf312TP90NdwfXqksLKp5Slg++N1eA=
MIME-Version: 1.0
Received: by 10.204.116.9 with SMTP id k9mr5122273bkq.164.1245602329165; Sun, 
	21 Jun 2009 09:38:49 -0700 (PDT)
In-Reply-To: <d7ead6de0906130323i2917c3bp71a43c18776cadf@mail.gmail.com>
References: <d7ead6de0906121114q30c18f87t3bf57a7bafe62cbc@mail.gmail.com>
	<d7ead6de0906130323i2917c3bp71a43c18776cadf@mail.gmail.com>
Date: Sun, 21 Jun 2009 18:38:49 +0200
Message-ID: <d7ead6de0906210938n19776150r8d0429391bc3e2f8@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0016368e2b1d5c807e046cde64e3
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] load FreeBSD ELF modules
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
X-List-Received-Date: Sun, 21 Jun 2009 16:38:55 -0000

--0016368e2b1d5c807e046cde64e3
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Committed

On Sat, Jun 13, 2009 at 12:23 PM, Vladimir 'phcoder' Serbinenko <
phcoder@gmail.com> wrote:

> Hello
>
> On Fri, Jun 12, 2009 at 8:14 PM, Vladimir 'phcoder'
> Serbinenko<phcoder@gmail.com> wrote:
> > Hello. Unlike some other types of modules (mfsroot, splash, ..)
> > FreeBSD relies on ELF modules being partially parsed by booter. So I
> > added new function freebsd_module_elf specifically for loading elf
> > modules. I also factorised freebsd_module_add_meta to do only parts
> > common to all types of modules and moved module-specific parts to
> > corresponding functions. I tested it only with 64-bit kernel. It works
> > for 64-bit kernels but doesn't work for 32-bit ones. Dumps show that
> > 32-bit loader uses quite different format. I'll investigate the issue
> >
> I figured 32-bit modules out. It required loading additional elements
> like _DYNAMIC for both kernel and modules.
> > --
> > Regards
> > Vladimir 'phcoder' Serbinenko
> >
>
>
>
> --
> Regards
> Vladimir 'phcoder' Serbinenko
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git

--0016368e2b1d5c807e046cde64e3
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Committed<br><br><div class=3D"gmail_quote">On Sat, Jun 13, 2009 at 12:23 P=
M, Vladimir &#39;phcoder&#39; Serbinenko <span dir=3D"ltr">&lt;<a href=3D"m=
ailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt;</span> wrote:<br><blockq=
uote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 20=
4); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
Hello<br>
<div><div></div><div class=3D"h5"><br>
On Fri, Jun 12, 2009 at 8:14 PM, Vladimir &#39;phcoder&#39;<br>
Serbinenko&lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt=
; wrote:<br>
&gt; Hello. Unlike some other types of modules (mfsroot, splash, ..)<br>
&gt; FreeBSD relies on ELF modules being partially parsed by booter. So I<b=
r>
&gt; added new function freebsd_module_elf specifically for loading elf<br>
&gt; modules. I also factorised freebsd_module_add_meta to do only parts<br=
>
&gt; common to all types of modules and moved module-specific parts to<br>
&gt; corresponding functions. I tested it only with 64-bit kernel. It works=
<br>
&gt; for 64-bit kernels but doesn&#39;t work for 32-bit ones. Dumps show th=
at<br>
&gt; 32-bit loader uses quite different format. I&#39;ll investigate the is=
sue<br>
&gt;<br>
</div></div>I figured 32-bit modules out. It required loading additional el=
ements<br>
like _DYNAMIC for both kernel and modules.<br>
&gt; --<br>
&gt; Regards<br>
&gt; Vladimir &#39;phcoder&#39; Serbinenko<br>
&gt;<br>
<br>
<br>
<br>
--<br>
Regards<br>
<font color=3D"#888888">Vladimir &#39;phcoder&#39; Serbinenko<br>
</font></blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>Vladi=
mir &#39;phcoder&#39; Serbinenko<br><br>Personal git repository: <a href=3D=
"http://repo.or.cz/w/grub2/phcoder.git">http://repo.or.cz/w/grub2/phcoder.g=
it</a><br>


--0016368e2b1d5c807e046cde64e3--


