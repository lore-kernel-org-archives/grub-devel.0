Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OsOgA-0007mH-5U
	for mharc-grub-devel@gnu.org; Sun, 05 Sep 2010 19:31:18 -0400
Received: from [140.186.70.92] (port=57515 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OsOg6-0007lq-0Q
	for grub-devel@gnu.org; Sun, 05 Sep 2010 19:31:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <richardvoigt@gmail.com>) id 1OsOg4-0005tD-L4
	for grub-devel@gnu.org; Sun, 05 Sep 2010 19:31:13 -0400
Received: from mail-ey0-f169.google.com ([209.85.215.169]:64609)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <richardvoigt@gmail.com>) id 1OsOg4-0005t3-FM
	for grub-devel@gnu.org; Sun, 05 Sep 2010 19:31:12 -0400
Received: by eyh5 with SMTP id 5so2180627eyh.0
	for <grub-devel@gnu.org>; Sun, 05 Sep 2010 16:31:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=zY0Z1XemaGQ5tXbxKmciMULKHjfiL4aph7dHoShR6jE=;
	b=JvTg7y+70J0hFKy8vdFDSPXz0fMAJxv2zKsl2C0XSiBgPvk56Sy3gzvBhdOWIfAjeF
	xUhp6c1yhjaKJU5F6pv5i0dIGU8HyhnaGpw9XuIkdHVkNReqNg5GKNtsUq4jQ2PCqP8Y
	BXparWF7ljR67m2VTcaUpKRG5/OY7Zj4man/0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=XkLn+6VMQ2Qo64AAtn7tTy/2OUlylVlPRmToTx0oL6HmnQbgYg5QNNuQMrR7n/Jcw6
	ya5gtbJEPzZvnoKxKpOE6q62g456sE84GvRqtEqFXSuBDvtekoUngXLuxIXxvYBtDy/h
	kKw6b08W0cE1V+v/zkDZDgGRLa4Ae9/ZSpzcE=
MIME-Version: 1.0
Received: by 10.213.9.138 with SMTP id l10mr1741071ebl.46.1283729470932; Sun,
	05 Sep 2010 16:31:10 -0700 (PDT)
Received: by 10.213.27.69 with HTTP; Sun, 5 Sep 2010 16:31:10 -0700 (PDT)
In-Reply-To: <AANLkTin=7vtLJYpD8-SgCdZU29QV1hzfND0CV5ZU2T3g@mail.gmail.com>
References: <20100831105840.GW21862@riva.ucam.org>
	<95379881410026@192.168.2.69>
	<AANLkTin=7vtLJYpD8-SgCdZU29QV1hzfND0CV5ZU2T3g@mail.gmail.com>
Date: Sun, 5 Sep 2010 18:31:10 -0500
Message-ID: <AANLkTikz-9+BzZ6p=eQcaeMTmSx7vVbA04P9RLcQi+k_@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001517478c0e1a486f048f8b8fcf
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [RFC] Detect other software using embedding area
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 05 Sep 2010 23:31:15 -0000

--001517478c0e1a486f048f8b8fcf
Content-Type: text/plain; charset=UTF-8

On Sun, Sep 5, 2010 at 10:14 AM, C. P. Ghost <cpghost@cordula.ws> wrote:

> On Tue, Aug 31, 2010 at 2:54 PM, Thomas Schmitt <scdbackup@gmx.net> wrote:
> > Maybe one should use external boot media of
> > which GRUB can claim complete ownership.
> > I.e. an USB stick or a CD which hosts GRUB and
> > a custom configuration.
> > This way, GRUB would have no shares in the
> > embattled area at all.
>
> This way, GRUB would be unusable on rack-mounted
> servers in data centers. You can't add a USB stick or CD
> there, if all you have is remote serial console access...
>

On servers hopefully you are setting up a special partition for grub to use.

The embedding area sounds like it is trying to solve a problem with
dual-boot systems where the first OS is already installed and cannot be
moved.


>
> -cpghost.
>
> --
> Cordula's Web. http://www.cordula.ws/
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

--001517478c0e1a486f048f8b8fcf
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Sun, Sep 5, 2010 at 10:14 AM, C. P. G=
host <span dir=3D"ltr">&lt;<a href=3D"mailto:cpghost@cordula.ws">cpghost@co=
rdula.ws</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex;">
<div class=3D"im">On Tue, Aug 31, 2010 at 2:54 PM, Thomas Schmitt &lt;<a hr=
ef=3D"mailto:scdbackup@gmx.net">scdbackup@gmx.net</a>&gt; wrote:<br>
&gt; Maybe one should use external boot media of<br>
&gt; which GRUB can claim complete ownership.<br>
&gt; I.e. an USB stick or a CD which hosts GRUB and<br>
&gt; a custom configuration.<br>
&gt; This way, GRUB would have no shares in the<br>
&gt; embattled area at all.<br>
<br>
</div>This way, GRUB would be unusable on rack-mounted<br>
servers in data centers. You can&#39;t add a USB stick or CD<br>
there, if all you have is remote serial console access...<br></blockquote><=
div><br></div><div>On servers hopefully you are setting up a special partit=
ion for grub to use.</div><div><br></div><div>The embedding area sounds lik=
e it is trying to solve a problem with dual-boot systems where the first OS=
 is already installed and cannot be moved.</div>
<div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8=
ex;border-left:1px #ccc solid;padding-left:1ex;">
<br>
-cpghost.<br>
<font color=3D"#888888"><br>
--<br>
Cordula&#39;s Web. <a href=3D"http://www.cordula.ws/" target=3D"_blank">htt=
p://www.cordula.ws/</a><br>
</font><div><div></div><div class=3D"h5"><br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br>

--001517478c0e1a486f048f8b8fcf--

