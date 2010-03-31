Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NwxCF-0005U0-Ib
	for mharc-grub-devel@gnu.org; Wed, 31 Mar 2010 08:38:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NwxCE-0005Tn-I8
	for grub-devel@gnu.org; Wed, 31 Mar 2010 08:38:58 -0400
Received: from [140.186.70.92] (port=58847 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NwxCC-0005Sl-0l
	for grub-devel@gnu.org; Wed, 31 Mar 2010 08:38:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <casey.mcginty@gmail.com>) id 1NwxCA-0006p6-G9
	for grub-devel@gnu.org; Wed, 31 Mar 2010 08:38:55 -0400
Received: from mail-qy0-f194.google.com ([209.85.221.194]:53855)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <casey.mcginty@gmail.com>) id 1NwxC9-0006oz-Po
	for grub-devel@gnu.org; Wed, 31 Mar 2010 08:38:54 -0400
Received: by qyk32 with SMTP id 32so37201qyk.12
	for <grub-devel@gnu.org>; Wed, 31 Mar 2010 05:38:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:from:date:received:message-id:subject:to:content-type;
	bh=GyvqN5XPWVBcnzwkMBdBTonA2hM9Gpx/AW7wR8rf5tY=;
	b=ShLF165XrU7Zk5AFkpzXAFUnt4SJBkcP4pw871Pnrtf8c3x5f2arnkEL+QN2/+LAyC
	nnntGhGj6PmWTG9LUfMMMR2wgjhgYBw8q06xCqZoqeu7ioZ6++QS/NGmTgwSaVmh7C6w
	5fgcunUZyHfR33UCGRXQn0FCNPNMQ0AIEDiJY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type;
	b=kCyQKG83WC6bkgO019QgTroIQJmfHrMzgdf8Bsf665tcogLHSxGgTUyyaifH1q1R26
	ONlxGqCOTbsITD1lyVTU9E105ts4RKEktpMwlXgBdVXz0QVIedM3QfBfdb2bdEGLisvu
	YtMUH3/C1bhyI9fZ4z8D9CPX3uusAN3Y722ik=
MIME-Version: 1.0
Received: by 10.229.233.202 with HTTP; Wed, 31 Mar 2010 05:38:33 -0700 (PDT)
In-Reply-To: <4BB34181.6000808@gmail.com>
References: <g2wae3f58471003310527uca19e85bpe6ecd68239121789@mail.gmail.com> 
	<4BB34181.6000808@gmail.com>
From: Casey McGinty <casey.mcginty@gmail.com>
Date: Wed, 31 Mar 2010 02:38:33 -1000
Received: by 10.229.232.149 with SMTP id ju21mr3170597qcb.87.1270039133122; 
	Wed, 31 Mar 2010 05:38:53 -0700 (PDT)
Message-ID: <s2wae3f58471003310538u3cbabf7aw5750b6979cf45a0c@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0016364ecba86171680483180751
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Disable grub2 from writing to HDD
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
X-List-Received-Date: Wed, 31 Mar 2010 12:38:58 -0000

--0016364ecba86171680483180751
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable

Allas, the data being written is "recordfail", which causes problems on a
headless system.

2010/3/31 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>

> Casey McGinty wrote:
> > Hi,
> >
> > I'm running a flash-based system w/ grub2. I do not want grub2 writing
> > to my boot partition? How can I prevent the grubenv file from being
> > written in any (and all) cases?
> Just remove grubenv file. But I doubt a single (at most) write per boot
> would wear your flash in its lifetime even if you reboot every 10 minutes
> > Thank you.
> > Casey McGinty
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

--0016364ecba86171680483180751
Content-Type: text/html; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable

Allas, the data being written is &quot;recordfail&quot;, which causes probl=
ems on a headless system.<br><br><div class=3D"gmail_quote">2010/3/31 Vladi=
mir &#39;=F6-coder/phcoder&#39; Serbinenko <span dir=3D"ltr">&lt;<a href=3D=
"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt;</span><br>

<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><div class=3D"im"=
>Casey McGinty wrote:<br>
&gt; Hi,<br>
&gt;<br>
&gt; I&#39;m running a flash-based system w/ grub2. I do not want grub2 wri=
ting<br>
&gt; to my boot partition? How can I prevent the grubenv file from being<br=
>
&gt; written in any (and all) cases?<br>
</div>Just remove grubenv file. But I doubt a single (at most) write per bo=
ot<br>
would wear your flash in its lifetime even if you reboot every 10 minutes<b=
r>
&gt; Thank you.<br>
&gt; Casey McGinty<br>
&gt; ----------------------------------------------------------------------=
--<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D=
"_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;<br>
<br>
<br>
--<br>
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

--0016364ecba86171680483180751--


