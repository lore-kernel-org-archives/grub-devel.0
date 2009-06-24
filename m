Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MJYl9-00057i-VC
	for mharc-grub-devel@gnu.org; Wed, 24 Jun 2009 16:07:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MJYl7-000564-6N
	for grub-devel@gnu.org; Wed, 24 Jun 2009 16:07:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MJYl2-00051s-Hs
	for grub-devel@gnu.org; Wed, 24 Jun 2009 16:07:52 -0400
Received: from [199.232.76.173] (port=49001 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MJYl2-00051f-EL
	for grub-devel@gnu.org; Wed, 24 Jun 2009 16:07:48 -0400
Received: from mail-bw0-f217.google.com ([209.85.218.217]:53771)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MJYl1-0000QZ-Lb
	for grub-devel@gnu.org; Wed, 24 Jun 2009 16:07:47 -0400
Received: by mail-bw0-f217.google.com with SMTP id 17so1187892bwz.42
	for <grub-devel@gnu.org>; Wed, 24 Jun 2009 13:07:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=O8Ma8s86zevh4Vl/FC8+yiSHuBCPRSIrSbeUaSX00UE=;
	b=OeplPS52HFX5P894bb+UZJly7rzhuNVNPJeOanXpBxfMa3x2KQG8eV/w1zRCx3mK73
	o4iJ+3SX75UKghqIF2cXZNxx/zfx6SaDjGr91KKGpWAZgvFWzhdF5Vjf2DAvzpiasE1X
	pERcTaZ0JtNZqbG6vBY8vdG1BtznRZoxlh99w=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=BY0tIY8x1FeZAN2pI5yHMpdWpaGjAe05MktY6a0p7jCKMw2pt3ZOUmFBy46bxK/BD8
	ijdlUfr5IMWQmgxfCb2UmgWD/HROGvhACMtbMS2POj6z/dfYaKUWZ4TGQ6EBtWWbNO2s
	P5+sbVZ7lTUvrd+mD9K8GgNusXVkXUH+Zd9LI=
MIME-Version: 1.0
Received: by 10.204.63.209 with SMTP id c17mr1644663bki.47.1245874066599; Wed, 
	24 Jun 2009 13:07:46 -0700 (PDT)
In-Reply-To: <ca0f59980906240513p129ec56ckf5e5e0cc3649a787@mail.gmail.com>
References: <ca0f59980906240152h161ee8e7y49f0745715e6ff7b@mail.gmail.com>
	<20090624120651.GB1429@thorin>
	<ca0f59980906240513p129ec56ckf5e5e0cc3649a787@mail.gmail.com>
Date: Wed, 24 Jun 2009 22:07:46 +0200
Message-ID: <d7ead6de0906241307w2f258d41ndf705e6f68630c5e@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=00504502e11e2caf0f046d1da94b
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Support splitting SOURCE in multiple rmk files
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
X-List-Received-Date: Wed, 24 Jun 2009 20:07:53 -0000

--00504502e11e2caf0f046d1da94b
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Sory for not being present last few days - I split my time between non-grub
things and making zfs work welll in grub2 (I'm already able to boot FreeBSD
off ZFS with branch I have in my personal repo)

>
> Hi,
>
> You can use = or +=, actually the macro is used by genmk.rb to
> generate the rules, it's not used by Makefile itself, so no problem
> overriding it.
>
+= is clearer and using it may avoid problems in future. Also I suggest
having a look at my patch about the same subject.

>
> >
> > --
> > Robert Millan
> >
> >  The DRM opt-in fallacy: "Your data belongs to us. We will decide when
> (and
> >  how) you may access your data; but nobody's threatening your freedom: we
> >  still allow you to remove your data and not access it at all."
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > http://lists.gnu.org/mailman/listinfo/grub-devel
> >
>
>
>
> --
> Bean
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git

--00504502e11e2caf0f046d1da94b
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div class=3D"gmail_quote"><div>Sory for not being present last few days - =
I split my time between non-grub things and making zfs work welll in grub2 =
(I&#39;m already able to boot FreeBSD off ZFS with branch I have in my pers=
onal repo) <br>
</div><blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb=
(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><div><div c=
lass=3D"h5"><br>
</div></div>Hi,<br>
<br>
You can use =3D or +=3D, actually the macro is used by genmk.rb to<br>
generate the rules, it&#39;s not used by Makefile itself, so no problem<br>
overriding it.<br>
</blockquote><div>+=3D is clearer and using it may avoid problems in future=
. Also I suggest having a look at my patch about the same subject. <br></di=
v><blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204=
, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<br>
&gt;<br>
&gt; --<br>
<div class=3D"im">&gt; Robert Millan<br>
&gt;<br>
&gt; =A0The DRM opt-in fallacy: &quot;Your data belongs to us. We will deci=
de when (and<br>
&gt; =A0how) you may access your data; but nobody&#39;s threatening your fr=
eedom: we<br>
&gt; =A0still allow you to remove your data and not access it at all.&quot;=
<br>
&gt;<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D=
"_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;<br>
<br>
<br>
<br>
</div>--<br>
<font color=3D"#888888">Bean<br>
</font><div><div></div><div class=3D"h5"><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>=
Vladimir &#39;phcoder&#39; Serbinenko<br><br>Personal git repository: <a hr=
ef=3D"http://repo.or.cz/w/grub2/phcoder.git">http://repo.or.cz/w/grub2/phco=
der.git</a><br>


--00504502e11e2caf0f046d1da94b--


