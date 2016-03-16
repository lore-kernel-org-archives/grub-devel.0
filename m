Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ag8ze-00048a-TP
	for mharc-grub-devel@gnu.org; Wed, 16 Mar 2016 06:47:58 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37350)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ag8zY-0003sk-A0
	for grub-devel@gnu.org; Wed, 16 Mar 2016 06:47:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ag8zX-0002NH-8V
	for grub-devel@gnu.org; Wed, 16 Mar 2016 06:47:52 -0400
Received: from mail-wm0-x22b.google.com ([2a00:1450:400c:c09::22b]:38052)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ag8zX-0002N7-1i
	for grub-devel@gnu.org; Wed, 16 Mar 2016 06:47:51 -0400
Received: by mail-wm0-x22b.google.com with SMTP id l68so66074748wml.1
	for <grub-devel@gnu.org>; Wed, 16 Mar 2016 03:47:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to; 
	bh=qYtTQIFsGzzPKyqJm2fs2YJEWlBsTIBwiUi4Ln4JU5M=;
	b=V5peHctaCv/XKhJd1dx9M5Vql57Ls3LD+EzdagLDAmF0DLjKPBJlURTTdzswLTNE28
	e1hc9W4QZzl2toTQuHnKidzsgC56KwnKiUSf+2on5OcAGOoOplEBVSQ1y4VNNRrKrCC0
	deJ1VhAoEA33yao4dVsqcnSbts/1kL/79qTuy8p6qM0v7i0+3XiDS1Y0N2GnJeLpTQzC
	ziLU1MPYsEcpND5lWYOs1czWKXf9+o10hpeby/fyjFn9GY1kFqZEf+HwvwZZBFFvtBu5
	J/0A+62Txb8D6fksGeCQuJyLAivHO8fCM7rZOJBoWF9pfuF2SQxzgXlD5kKagBAz1O+t
	/gYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to;
	bh=qYtTQIFsGzzPKyqJm2fs2YJEWlBsTIBwiUi4Ln4JU5M=;
	b=Aby5eOrEPkhEQD4WGGkwxttpHzqygAt3gJ8UmTO7+D5O9nT8RK69uPzsS2y/xvY2gX
	teAKlOPUE5tNqSoguOgDd5cDYCEQ7bibSWvfbZOk6uF+7gkLawSU4L+XqO9U53fgIAm+
	cpTvznHiZMI76f0wxKLrbOhxaNbbAlFnytlMIzQamAvXyHrSdUCJjIAPi1tkQuzQyT9t
	AyxPN1YdAg/XhVWbUNzL/2ApEukNHouwSuXfFr0MF9D/BcVrg+66APUCbpYtjlXxNF54
	r4hhofkqyYteXgR2hu2Msg89BRajSNk2Rh3mJOmfBIu5GwqfHW+VjOyiiepSzJZ6KL4T
	3AFg==
X-Gm-Message-State: AD7BkJLGCNNjID4tiR9uAVLY+gR1kTV86zFfx4FCq4Op+3iCcFjCVrjFiI2cMs8AduW/SawSyOEHZytiMwIawg==
MIME-Version: 1.0
X-Received: by 10.194.249.42 with SMTP id yr10mr3036211wjc.12.1458125270416;
	Wed, 16 Mar 2016 03:47:50 -0700 (PDT)
Received: by 10.28.22.211 with HTTP; Wed, 16 Mar 2016 03:47:50 -0700 (PDT)
In-Reply-To: <CAA91j0XKJLbGvJ1TDSXwjGo4bRkmk9hc88M5XsqEcB+5bJ0C7Q@mail.gmail.com>
References: <CAA91j0XKJLbGvJ1TDSXwjGo4bRkmk9hc88M5XsqEcB+5bJ0C7Q@mail.gmail.com>
Date: Wed, 16 Mar 2016 11:47:50 +0100
Message-ID: <CAEaD8JMkJUh0-wm-X6-AQ3kQn+6cWeHKdJ3YR3pD-S_5pKuo6g@mail.gmail.com>
Subject: Re: binutils 2.26: PIC vs. PIE
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11c28706c8035e052e283e40
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22b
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
X-List-Received-Date: Wed, 16 Mar 2016 10:47:53 -0000

--001a11c28706c8035e052e283e40
Content-Type: text/plain; charset=UTF-8

On Wednesday, March 16, 2016, Andrei Borzenkov <arvidjaar@gmail.com> wrote:

> At least x86 32 bit kernel built with binutils 2.26 does not boot.
>
> https://bugzilla.kernel.org/show_bug.cgi?id=114671
>
> I have a feeling that we may be affected as well (we do build with PIC
> and we do use self relocating image and we do not use PIE).
>
AFAICT we explicitly use -fno-PIC and don't use self-relocatable images on
x86. Do I miss sth?

TARGET_CFLAGS="$TARGET_CFLAGS -fno-PIC"

   TARGET_CFLAGS="$TARGET_CFLAGS -fno-PIC"

   TARGET_CFLAGS="$TARGET_CFLAGS -fno-PIC"
TARGET_CFLAGS="$TARGET_CFLAGS -fno-PIC"
TARGET_CFLAGS="$TARGET_CFLAGS -fno-PIC"
TARGET_CFLAGS="$TARGET_CFLAGS -fno-PIC"
TARGET_CFLAGS="$TARGET_CFLAGS -fno-PIC"
TARGET_CFLAGS="$TARGET_CFLAGS -fno-PIC"



-- 
Regards
Vladimir 'phcoder' Serbinenko

--001a11c28706c8035e052e283e40
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br>On Wednesday, March 16, 2016, Andrei Borzenkov &lt;<a href=3D"mailt=
o:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt; wrote:<br><blockquote cl=
ass=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;p=
adding-left:1ex">At least x86 32 bit kernel built with binutils 2.26 does n=
ot boot.<br>
<br>
<a href=3D"https://bugzilla.kernel.org/show_bug.cgi?id=3D114671" target=3D"=
_blank">https://bugzilla.kernel.org/show_bug.cgi?id=3D114671</a><br>
<br>
I have a feeling that we may be affected as well (we do build with PIC<br>
and we do use self relocating image and we do not use PIE).<br></blockquote=
><div>AFAICT we explicitly use -fno-PIC and don&#39;t use self-relocatable =
images on x86. Do I miss sth?</div><div><br></div><div>TARGET_CFLAGS=3D&quo=
t;$TARGET_CFLAGS -fno-PIC&quot;</div><div><pre style=3D"-webkit-user-select=
: text; position: absolute; top: -99px;">   TARGET_CFLAGS=3D&quot;$TARGET_C=
FLAGS -fno-PIC&quot;</pre></div><div><pre style=3D"-webkit-user-select: tex=
t; position: absolute; top: -99px;">   TARGET_CFLAGS=3D&quot;$TARGET_CFLAGS=
 -fno-PIC&quot;<span style=3D"font-family:&#39;Helvetica Neue&#39;,Helvetic=
a,Arial,sans-serif">   TARGET_CFLAGS=3D&quot;$TARGET_CFLAGS -fno-PIC&quot;<=
/span><span style=3D"font-family:&#39;Helvetica Neue&#39;,Helvetica,Arial,s=
ans-serif">   TARGET_CFLAGS=3D&quot;$TARGET_CFLAGS -fno-PIC&quot;</span><sp=
an style=3D"font-family:&#39;Helvetica Neue&#39;,Helvetica,Arial,sans-serif=
">   TARGET_CFLAGS=3D&quot;$TARGET_CFLAGS -fno-PIC&quot;</span><span style=
=3D"font-family:&#39;Helvetica Neue&#39;,Helvetica,Arial,sans-serif">   TAR=
GET_CFLAGS=3D&quot;$TARGET_CFLAGS -fno-PIC&quot;</span><span style=3D"font-=
family:&#39;Helvetica Neue&#39;,Helvetica,Arial,sans-serif">   TARGET_CFLAG=
S=3D&quot;$TARGET_CFLAGS -fno-PIC&quot;</span></pre></div><br><br>-- <br>Re=
gards<br>Vladimir &#39;phcoder&#39; Serbinenko<br><br>

--001a11c28706c8035e052e283e40--

