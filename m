Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TPIZG-0003Lo-PN
	for mharc-grub-devel@gnu.org; Fri, 19 Oct 2012 15:49:14 -0400
Received: from eggs.gnu.org ([208.118.235.92]:46604)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <adam.hunston@gmail.com>) id 1TPIZD-0003Jx-Ny
	for grub-devel@gnu.org; Fri, 19 Oct 2012 15:49:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <adam.hunston@gmail.com>) id 1TPIZC-0000or-E5
	for grub-devel@gnu.org; Fri, 19 Oct 2012 15:49:11 -0400
Received: from mail-la0-f41.google.com ([209.85.215.41]:65412)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <adam.hunston@gmail.com>) id 1TPIZC-0000oH-1p
	for grub-devel@gnu.org; Fri, 19 Oct 2012 15:49:10 -0400
Received: by mail-la0-f41.google.com with SMTP id p5so610006lag.0
	for <grub-devel@gnu.org>; Fri, 19 Oct 2012 12:49:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=tZltibNocNSHMxDBigyD3ExY2R6h/KW9g+nhEWN9CkQ=;
	b=f9fDYdm55tS9xtFhp6/P2zLGMxzKV4aH9JNyDfjk+5FYBg1VuwqEUgiSdDdFsNMbCk
	3Rjj+rWEKseI+BySioWJfO8HVvJk3oxrXWG5xIzSlj9mpNe/4081XLPy2ubL5c3DEnh5
	GKJcaJIZ7pl2JhW+TyHYa9s6qVeI5LIjFLl21b74N4HTmapjMmMPpvU1f4SgP69drNLo
	5v8yGNr/ge9cuw81psUPSwIS+m6PdiExXKhRnXO4eln/SQIct3nzoy9mVYG7a6oXqa7n
	DEadrV6po0IJAkndp0A48ail6TMJhX2uMpYdnGiXShRd5xsVHecTUUl6nKERcloPUM1G
	pykA==
MIME-Version: 1.0
Received: by 10.152.104.115 with SMTP id gd19mr2045939lab.13.1350676148597;
	Fri, 19 Oct 2012 12:49:08 -0700 (PDT)
Received: by 10.114.37.170 with HTTP; Fri, 19 Oct 2012 12:49:08 -0700 (PDT)
In-Reply-To: <5081A6BD.3090700@gmail.com>
References: <5081a0af.21b4340a.1059.ffffb383SMTPIN_ADDED@mx.google.com>
	<CAH+uV=y5JtnopfyW4rPRPyNEK1Pu+Q4ohHtnmC5Kefr9tV7EKw@mail.gmail.com>
	<5081A6BD.3090700@gmail.com>
Date: Fri, 19 Oct 2012 20:49:08 +0100
Message-ID: <CAH+uV=ww4=xvGnVREJE153yz0sZYzt_55c8aGthnmGORyg5+nQ@mail.gmail.com>
Subject: Re: GRUB port for ARMv7-A U-Boot
From: Adam Hunston <adam.hunston@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=f46d04088d230b32ac04cc6ecce3
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.215.41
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
X-List-Received-Date: Fri, 19 Oct 2012 19:49:13 -0000

--f46d04088d230b32ac04cc6ecce3
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable

I did state I was lost when it came to various licenses, and ARM was
generic in my question as grub is a unified bootloader, so the different
ARM versions on devices was implied intrinsically.

As you are interested in specificity, the device I am working on as a
testbed has the following specifications:

BogoMIPS        : 269.51
Features        : swp half thumb fastmult edsp java
CPU implementer : 0x41
CPU architecture: 5TEJ
CPU variant     : 0x0
CPU part        : 0x926
CPU revision    : 5
Cache type      : write-back
Cache clean     : cp15 c7 ops
Cache lockdown  : format C
Cache format    : Harvard
I size          : 16384
I assoc         : 4
I line length   : 32
I sets          : 128
D size          : 16384
D assoc         : 4
D line length   : 32
D sets          : 128

Regards, Adam

On Fri, Oct 19, 2012 at 8:15 PM, Vladimir '=F6-coder/phcoder' Serbinenko <
phcoder@gmail.com> wrote:

> On 19.10.2012 21:08, Adam Hunston wrote:
>
> > Sounds like you have accomplished what I set out to do, well done. In
> > regards to Third Party software, I believe you can publish what you hav=
e
> > used, as long as you give credit to the original software, although
> > sometimes I am lost in the bureaucracy...
>
> This is wrong. Copyright isn't academic research. You have to respect
> various licenses. In this case it seems that it can be easily done but
> sometimes it's not so.
> Also your original question made no sense since there are a lot of
> different incompatible ARM platforms.
> --
> Regards
> Vladimir '=F6-coder/phcoder' Serbinenko
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--f46d04088d230b32ac04cc6ecce3
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

I did state I was lost when it came to various licenses, and ARM was generi=
c in my question as grub is a unified bootloader, so the different ARM vers=
ions on devices was implied intrinsically. <br><br>As you are interested in=
 specificity, the device I am working on as a testbed has the following spe=
cifications:<br>
<br>BogoMIPS=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 : 269.51<br>Features=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 : swp half thumb fastmult edsp j=
ava <br>CPU implementer : 0x41<br>CPU architecture: 5TEJ<br>CPU variant=C2=
=A0=C2=A0=C2=A0=C2=A0 : 0x0<br>CPU part=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 : 0x926<br>CPU revision=C2=A0=C2=A0=C2=A0 : 5<br>Cache type=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 : write-back<br>
Cache clean=C2=A0=C2=A0=C2=A0=C2=A0 : cp15 c7 ops<br>Cache lockdown=C2=A0 :=
 format C<br>Cache format=C2=A0=C2=A0=C2=A0 : Harvard<br>I size=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 : 16384<br>I assoc=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 : 4<br>I line length=C2=A0=C2=A0 : 32<=
br>I sets=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 : 128<br>D =
size=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 : 16384<br>D ass=
oc=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 : 4<br>
D line length=C2=A0=C2=A0 : 32<br>D sets=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 : 128<br><br>Regards, Adam<br><br><div class=3D"gmail=
_quote">On Fri, Oct 19, 2012 at 8:15 PM, Vladimir &#39;=CF=86-coder/phcoder=
&#39; Serbinenko <span dir=3D"ltr">&lt;<a href=3D"mailto:phcoder@gmail.com"=
 target=3D"_blank">phcoder@gmail.com</a>&gt;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">On 19.10.2012 21:08, Adam Hunston wrote:<br>
<br>
&gt; Sounds like you have accomplished what I set out to do, well done. In<=
br>
&gt; regards to Third Party software, I believe you can publish what you ha=
ve<br>
&gt; used, as long as you give credit to the original software, although<br=
>
&gt; sometimes I am lost in the bureaucracy...<br>
<br>
This is wrong. Copyright isn&#39;t academic research. You have to respect<b=
r>
various licenses. In this case it seems that it can be easily done but<br>
sometimes it&#39;s not so.<br>
Also your original question made no sense since there are a lot of<br>
different incompatible ARM platforms.<br>
<span class=3D"HOEnZb"><font color=3D"#888888">--<br>
Regards<br>
Vladimir &#39;=CF=86-coder/phcoder&#39; Serbinenko<br>
<br>
</font></span><br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br>

--f46d04088d230b32ac04cc6ecce3--

