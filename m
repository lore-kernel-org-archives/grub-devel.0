Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1X22sO-0002bl-82
	for mharc-grub-devel@gnu.org; Tue, 01 Jul 2014 14:33:56 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45869)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1X22sL-0002ba-5E
	for grub-devel@gnu.org; Tue, 01 Jul 2014 14:33:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1X22sJ-0004BT-TM
	for grub-devel@gnu.org; Tue, 01 Jul 2014 14:33:53 -0400
Received: from mail-qc0-x22d.google.com ([2607:f8b0:400d:c01::22d]:40245)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1X22sJ-0004BP-NQ
	for grub-devel@gnu.org; Tue, 01 Jul 2014 14:33:51 -0400
Received: by mail-qc0-f173.google.com with SMTP id l6so8817567qcy.32
	for <grub-devel@gnu.org>; Tue, 01 Jul 2014 11:33:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=qwm3KRao/CnJUcuGUZN7ZX47dH8WKefZB79XxN5318E=;
	b=w0jIRAq0D4xW10WMHZtf08iiIT+5EEGqzJIho0DFfCDG5hWWVZKvRfHsNN3XXeR65e
	KxUu7IQpMOl71vGQZAoONNkfFAMg0nRWpkCNpyUHCPkpwEcfgs9p1IWNiHT121QWghrD
	GxwM2yQfKHTSDHNz8Wvir1/ZrX7aMxCEVrEljsYvoVYYEQF7dCLnJBatSWa4T1NAcOhB
	SU2iaHjTE+RrCzrW5Gzgk8yPE0V249sv1rGlQFmfDPq+M3o7MnuZnyBf1uu7mG9Z8VLo
	bD2vsi22jTimy0EVi1WOjRZy03PnmBhFi6CDX/J+6xKJzL7ySBteFx09kP7m4Afmg/3U
	t+rw==
MIME-Version: 1.0
X-Received: by 10.224.51.18 with SMTP id b18mr273429qag.81.1404239631220; Tue,
	01 Jul 2014 11:33:51 -0700 (PDT)
Received: by 10.224.117.147 with HTTP; Tue, 1 Jul 2014 11:33:51 -0700 (PDT)
Received: by 10.224.117.147 with HTTP; Tue, 1 Jul 2014 11:33:51 -0700 (PDT)
In-Reply-To: <53B2FDAE.7030506@ubuntu.com>
References: <53B2DC70.1040109@ubuntu.com>
	<20140701201814.6234200d@opensuse.site>
	<53B2FDAE.7030506@ubuntu.com>
Date: Wed, 2 Jul 2014 00:33:51 +0600
Message-ID: <CAEaD8JPGA6EP+8=QLYW+regQg-4nHJ6qq-mCTjqtnTZgw0PSnQ@mail.gmail.com>
Subject: Re: Loading a 32 bit kernel from 64 bit grub-xen
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7bdc8cf66603fd04fd260470
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c01::22d
Cc: Andrey Borzenkov <arvidjaar@gmail.com>, xen-devel@lists.xen.org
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
X-List-Received-Date: Tue, 01 Jul 2014 18:33:54 -0000

--047d7bdc8cf66603fd04fd260470
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 1 Jul 2014 20:28, "Phillip Susi" <psusi@ubuntu.com> wrote:
>
> -----BEGIN PGP SIGNED MESSAGE-----
> Hash: SHA1
>
> On 7/1/2014 12:18 PM, Andrey Borzenkov wrote:
> > =D0=92 Tue, 01 Jul 2014 12:06:08 -0400 Phillip Susi <psusi@ubuntu.com>
> > =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> >
> >> -----BEGIN PGP SIGNED MESSAGE----- Hash: SHA1
> >
> >> I have been trying to fix grub to load a 32 bit kernel from the
> >> 64 bit xen build.  After fixing up one or two minor issues with
> >> the elf loader, I believe I now have it to the point where it
> >> jumps correctly to the 32 bit kernel and it crashes there, since
> >> it is 32 bit code still executing on a cpu in 64 bit mode.  The
> >> question is how to return the cpu to 32 bit mode *under xen*?
> >
> >
> > IIRC it was already discussed not long ago and it seems to be Xen
> > limitation. You probably need to ask on xen-devel to be sure.
> >
> > Is it not more simple to use 32 bit grub with 32 bit kernel to
> > start with?
>
> The problem with that is that you have to know in advance which kernel
> you are going to boot.  That makes configuring virtual hosts harder;
> they just want one grub image they can use to chainload whatever the
> guest wants to install in their domain.
>
> Also there must be a way to do this otherwise a 64 bit kernel running
> under xen wouldn't be able to execute a 32 bit binary.
Binaries don't have to use e.g. paging table or hypercall mechanism. You
need to either make xen switch all those structures or port kernels to
fake-32-xen mode. When either is done GRUB part will be trivial but either
of those tasks is outside of grub scope.
> I suppose I'll
> Cc xen-devel.
>
> -----BEGIN PGP SIGNATURE-----
> Version: GnuPG v2.0.17 (MingW32)
> Comment: Using GnuPG with Thunderbird - http://www.enigmail.net/
>
> iQEcBAEBAgAGBQJTsv2uAAoJEI5FoCIzSKrwvQQIAIZ/ipl4MRQcf2nhOBUFzEzM
> WTNx4ul/ZAtEDATMpokIpnhZuU1VDqzeOHbHZDXQfXZbYyhHM5LTKqiCLEGW0qnE
> Q+qW5Q9cKeXolx/hjZ4FrUU1fMHZ9tZ7dhb68iB1aGELZVtR7yXJFsl+4ZF6LPvN
> 5/w3g6WAd4fWpfEswL34EzaUW0RAfa0O4xmgHbQkkXftO1TLOoiswwGcW3xc9nai
> jr03H9NyOUTgZX89xhR/LAKuCMivs/FWARQ1UDMwy9KfY0IIoka94BfL36T4te01
> HrYmiXtKoiaOZ0IyEhm5HY+X7bHBZU/eycQ3KdRG8aW694Y0zrCEEKhw0pJpbw0=3D
> =3DVadi
> -----END PGP SIGNATURE-----
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--047d7bdc8cf66603fd04fd260470
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
On 1 Jul 2014 20:28, &quot;Phillip Susi&quot; &lt;<a href=3D"mailto:psusi@u=
buntu.com">psusi@ubuntu.com</a>&gt; wrote:<br>
&gt;<br>
&gt; -----BEGIN PGP SIGNED MESSAGE-----<br>
&gt; Hash: SHA1<br>
&gt;<br>
&gt; On 7/1/2014 12:18 PM, Andrey Borzenkov wrote:<br>
&gt; &gt; =D0=92 Tue, 01 Jul 2014 12:06:08 -0400 Phillip Susi &lt;<a href=
=3D"mailto:psusi@ubuntu.com">psusi@ubuntu.com</a>&gt;<br>
&gt; &gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
&gt; &gt;<br>
&gt; &gt;&gt; -----BEGIN PGP SIGNED MESSAGE----- Hash: SHA1<br>
&gt; &gt;<br>
&gt; &gt;&gt; I have been trying to fix grub to load a 32 bit kernel from t=
he<br>
&gt; &gt;&gt; 64 bit xen build. =C2=A0After fixing up one or two minor issu=
es with<br>
&gt; &gt;&gt; the elf loader, I believe I now have it to the point where it=
<br>
&gt; &gt;&gt; jumps correctly to the 32 bit kernel and it crashes there, si=
nce<br>
&gt; &gt;&gt; it is 32 bit code still executing on a cpu in 64 bit mode. =
=C2=A0The<br>
&gt; &gt;&gt; question is how to return the cpu to 32 bit mode *under xen*?=
<br>
&gt; &gt;<br>
&gt; &gt;<br>
&gt; &gt; IIRC it was already discussed not long ago and it seems to be Xen=
<br>
&gt; &gt; limitation. You probably need to ask on xen-devel to be sure.<br>
&gt; &gt;<br>
&gt; &gt; Is it not more simple to use 32 bit grub with 32 bit kernel to<br=
>
&gt; &gt; start with?<br>
&gt;<br>
&gt; The problem with that is that you have to know in advance which kernel=
<br>
&gt; you are going to boot. =C2=A0That makes configuring virtual hosts hard=
er;<br>
&gt; they just want one grub image they can use to chainload whatever the<b=
r>
&gt; guest wants to install in their domain.<br>
&gt;<br>
&gt; Also there must be a way to do this otherwise a 64 bit kernel running<=
br>
&gt; under xen wouldn&#39;t be able to execute a 32 bit binary. <br>
Binaries don&#39;t have to use e.g. paging table or hypercall mechanism. Yo=
u need to either make xen switch all those structures or port kernels to fa=
ke-32-xen mode. When either is done GRUB part will be trivial but either of=
 those tasks is outside of grub scope.<br>

&gt;=C2=A0I suppose I&#39;ll<br>
&gt; Cc xen-devel.<br>
&gt;<br>
&gt; -----BEGIN PGP SIGNATURE-----<br>
&gt; Version: GnuPG v2.0.17 (MingW32)<br>
&gt; Comment: Using GnuPG with Thunderbird - <a href=3D"http://www.enigmail=
.net/">http://www.enigmail.net/</a><br>
&gt;<br>
&gt; iQEcBAEBAgAGBQJTsv2uAAoJEI5FoCIzSKrwvQQIAIZ/ipl4MRQcf2nhOBUFzEzM<br>
&gt; WTNx4ul/ZAtEDATMpokIpnhZuU1VDqzeOHbHZDXQfXZbYyhHM5LTKqiCLEGW0qnE<br>
&gt; Q+qW5Q9cKeXolx/hjZ4FrUU1fMHZ9tZ7dhb68iB1aGELZVtR7yXJFsl+4ZF6LPvN<br>
&gt; 5/w3g6WAd4fWpfEswL34EzaUW0RAfa0O4xmgHbQkkXftO1TLOoiswwGcW3xc9nai<br>
&gt; jr03H9NyOUTgZX89xhR/LAKuCMivs/FWARQ1UDMwy9KfY0IIoka94BfL36T4te01<br>
&gt; HrYmiXtKoiaOZ0IyEhm5HY+X7bHBZU/eycQ3KdRG8aW694Y0zrCEEKhw0pJpbw0=3D<br>
&gt; =3DVadi<br>
&gt; -----END PGP SIGNATURE-----<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https://=
lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</p>

--047d7bdc8cf66603fd04fd260470--

