Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1as0fl-000831-Hv
	for mharc-grub-devel@gnu.org; Mon, 18 Apr 2016 00:20:29 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41212)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1as0fj-0007us-7e
	for grub-devel@gnu.org; Mon, 18 Apr 2016 00:20:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1as0fi-0002yJ-2W
	for grub-devel@gnu.org; Mon, 18 Apr 2016 00:20:27 -0400
Received: from mail-wm0-x233.google.com ([2a00:1450:400c:c09::233]:35276)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1as0fh-0002yD-O9
	for grub-devel@gnu.org; Mon, 18 Apr 2016 00:20:25 -0400
Received: by mail-wm0-x233.google.com with SMTP id a140so101752360wma.0
	for <grub-devel@gnu.org>; Sun, 17 Apr 2016 21:20:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc; bh=oBX7YvPD6ZiD1diF+gHrHgGd5hsr6G6xOfzbvmMEZXE=;
	b=nCG5iMfvTNh+we5+xlABWA3f9teYMUVysjpLYwPSX2GoRTN+Fc10yqrClIZra0QfHK
	Y7bGe8fJntbhHN10gqqTHVh0oawH+/ggJAntW051BR7jmXUJjkyTV3f2U7EjPWRZXOMq
	eHto4U6CsS2wIMyTOlueUC9VGN1uHiBTq+PECiNX3EEVzlHXwKM15FGCNeraxLWXxPgF
	uoOhnxsErADaF4e9atGr7k178aACx1k7LkU6kK9FovTjwjx6dPikknrKU8PWGwUkk6Ze
	x5aobdFNvdzEdEkMPji+W/mMozXTyBIsI79nLb1/amBBL8lywHHprcaRF3kGcQA30D2U
	zyWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc;
	bh=oBX7YvPD6ZiD1diF+gHrHgGd5hsr6G6xOfzbvmMEZXE=;
	b=ZOmBz3uG2m/b8Lax+bI+hBaoiKeZdOjq+OADyrfWeScb76LIJ7MZwidQuESO15i3pC
	aIGEWA+Bigq05IymJmPKFLrkCtM1TTbEw6YEw3TTZ1S2858OvEEYDw6RcHjjb5vuNxed
	bKkZzv6wmTgjlDluYCqGlj/KFK8rHZsTH9KdUzlmYNpqhHdWSPBLzkZHFk4497BHF9CR
	NtLr0aN1hiBBC/uWbfVGvTMWftMnNazMu8UY4Z5m40fksmLVQuylY6Bu+kefIPclBS2u
	kegNGM/kcrUi6iGidx77fKEix4QmwBHGCLHWhMSoXENto5wuzLCVbhI+fLJOr0AY0lop
	iBlQ==
X-Gm-Message-State: AOPr4FXmnupUVZRqxViq/7ZExDSqLvL+j9OYB31MEnFWUfdmosA0pnmWDGLEhyS0HRf98P0OFUXSpFajk9T7cw==
MIME-Version: 1.0
X-Received: by 10.28.173.15 with SMTP id w15mr16843451wme.32.1460953224789;
	Sun, 17 Apr 2016 21:20:24 -0700 (PDT)
Received: by 10.28.139.194 with HTTP; Sun, 17 Apr 2016 21:20:24 -0700 (PDT)
In-Reply-To: <20160328145903.GF17944@char.us.oracle.com>
References: <CAEaD8JPQdPkLWQjNpp2YX3KZJiFuA0bGKkNz7dzhVFHSYg068A@mail.gmail.com>
	<CAEaD8JPfxD4ToeYjkapUK-CkyFrQ-3XL8yK3aEoBC2QbeXvLtQ@mail.gmail.com>
	<56F1A243.2010800@gmail.com>
	<20160328145903.GF17944@char.us.oracle.com>
Date: Mon, 18 Apr 2016 06:20:24 +0200
Message-ID: <CAEaD8JNG2v9V3ZOZzBqMQD6aZAf8Y_W2J=POufdAdJR_4dCutw@mail.gmail.com>
Subject: Re: Bugs and tasks for 2.02[~rc1]
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Colin Watson <cjwatson@debian.org>, Peter Jones <pjones@redhat.com>
Content-Type: multipart/alternative; boundary=001a114447f4ff49850530baadeb
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::233
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 18 Apr 2016 04:20:28 -0000

--001a114447f4ff49850530baadeb
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Tuesday, March 29, 2016, Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
wrote:

> .snip..
> > What about
> >
> > - disk IO buffer alignment for small read (I personally prefer the firs=
t
> > version of Leif's patch that exposes alignment in core, it also allows
> > us to print it in ls output)
> >
> > - F2FS support
> >
> > - SMBIOS patches
> >
> > - getroot: Correctly handle missing btrfs device identifiers.=E2=80=8B
> >
> > - arm64,xen: add xen_boot support into grup-mkconfig
>
> So .. what is involved in this? Xen is in its feature freeze window so I
> am not
> exactly sure if the corresponding Xen patches have been posted?
>
> Who is the author of these? (Not seeing it on the CC-list).
> >
> > - [RFC] Add exitcode support=E2=80=8B (or, better, suggestion in this t=
hread to
> > change default exit code on EFI)
> >
> > - something also needs to be done about
> > [PATCH] broken ESC navigation if authentication is used=E2=80=8B
>
> I would also add the multiboot2 from Daniel. I recall even seeing an emai=
l
> from Vladimir saying 'One more day and I will commit them' but I don't se=
e
> them in the git tree?
>

This is the multiboot2+EFI entry. I have broken linux install right now.
I'll commit it when I fix the install unless someone else with commit
privileges does it first.



--=20
Regards
Vladimir 'phcoder' Serbinenko

--001a114447f4ff49850530baadeb
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br>On Tuesday, March 29, 2016, Konrad Rzeszutek Wilk &lt;<a href=3D"ma=
ilto:konrad.wilk@oracle.com">konrad.wilk@oracle.com</a>&gt; wrote:<br><bloc=
kquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #cc=
c solid;padding-left:1ex">.snip..<br>
&gt; What about<br>
&gt;<br>
&gt; - disk IO buffer alignment for small read (I personally prefer the fir=
st<br>
&gt; version of Leif&#39;s patch that exposes alignment in core, it also al=
lows<br>
&gt; us to print it in ls output)<br>
&gt;<br>
&gt; - F2FS support<br>
&gt;<br>
&gt; - SMBIOS patches<br>
&gt;<br>
&gt; - getroot: Correctly handle missing btrfs device identifiers.=E2=80=8B=
<br>
&gt;<br>
&gt; - arm64,xen: add xen_boot support into grup-mkconfig<br>
<br>
So .. what is involved in this? Xen is in its feature freeze window so I am=
 not<br>
exactly sure if the corresponding Xen patches have been posted?<br>
<br>
Who is the author of these? (Not seeing it on the CC-list).<br>
&gt;<br>
&gt; - [RFC] Add exitcode support=E2=80=8B (or, better, suggestion in this =
thread to<br>
&gt; change default exit code on EFI)<br>
&gt;<br>
&gt; - something also needs to be done about<br>
&gt; [PATCH] broken ESC navigation if authentication is used=E2=80=8B<br>
<br>
I would also add the multiboot2 from Daniel. I recall even seeing an email<=
br>
from Vladimir saying &#39;One more day and I will commit them&#39; but I do=
n&#39;t see<br>
them in the git tree?<br></blockquote><div>=C2=A0</div><div>This is the mul=
tiboot2+EFI entry. I have broken linux install right now. I&#39;ll commit i=
t when I fix the install unless someone else with commit privileges does it=
 first.=C2=A0</div><div>=C2=A0</div><br><br>-- <br>Regards<br>Vladimir &#39=
;phcoder&#39; Serbinenko<br><br>

--001a114447f4ff49850530baadeb--

