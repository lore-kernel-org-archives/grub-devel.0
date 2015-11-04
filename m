Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Ztw8I-0000xq-Ef
	for mharc-grub-devel@gnu.org; Wed, 04 Nov 2015 06:21:38 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60642)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Ztw8G-0000xZ-NJ
	for grub-devel@gnu.org; Wed, 04 Nov 2015 06:21:37 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Ztw8F-00023g-Se
	for grub-devel@gnu.org; Wed, 04 Nov 2015 06:21:36 -0500
Received: from mail-wm0-x234.google.com ([2a00:1450:400c:c09::234]:33386)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Ztw8F-00023a-MT
	for grub-devel@gnu.org; Wed, 04 Nov 2015 06:21:35 -0500
Received: by wmeg8 with SMTP id g8so107863849wme.0
	for <grub-devel@gnu.org>; Wed, 04 Nov 2015 03:21:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=eImTma6Dv5szGhKQosD4Z0+WGRt6WTauQY0MxIxu2Xw=;
	b=YxcJBaq0/1Bi0ujb3OhmgdAMxjFWYyYVq2k2jglih6P3TpkNlsPAn2j4agHqwyUpWV
	jLW2uwq/32ZcTMxx1nDh7KcYIKlrASgF6D4S77Qhhu9qK937rDgSw1NWx5EGjwkUlUcO
	MM+uBSGH0Ebv2bfNo4yRxuHjK2Hbri+311OgxIoIQvfGpB3RfgaB64tODkXmnaYWx5ox
	xZgFw+DMZQ9/ZteRwLs1uTrkGWpzi7DWch/0ptBZkX3fHdZjneGFlRcP5sbgKmpfKLtz
	D6PMjwsISaRgJWHpHRzmblaIkV+F8tD2PNYUJxYwwjmBIpxT0UNSydNAWP2tH8HX0pRK
	OuGw==
MIME-Version: 1.0
X-Received: by 10.28.9.204 with SMTP id 195mr27076946wmj.88.1446636095115;
	Wed, 04 Nov 2015 03:21:35 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Wed, 4 Nov 2015 03:21:35 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Wed, 4 Nov 2015 03:21:35 -0800 (PST)
In-Reply-To: <56346783.20504@gmail.com>
References: <56346783.20504@gmail.com>
Date: Wed, 4 Nov 2015 12:21:35 +0100
Message-ID: <CAEaD8JOhE+zs4sgmfGnVxC3DBG5GmxW2mCn5C2=Wg+NFxtc+yQ@mail.gmail.com>
Subject: Re: modules size in mkimage
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a114428b09198190523b536d6
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c09::234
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
X-List-Received-Date: Wed, 04 Nov 2015 11:21:37 -0000

--001a114428b09198190523b536d6
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le 31 oct. 2015 8:02 AM, "Andrei Borzenkov" <arvidjaar@gmail.com> a =C3=A9c=
rit :
>
> mkimage sets module size to aligned value; later it is used to actually
process it which /may/ lead to inconsistency (as any comparison is against
stored aligned size, not actual module size).
>
Which inconsistency do you have in mind?
> Same applies to all other embedded types actually. The only one that does
it right is pubkey.
>
> Just to make sure I do not miss something obvious; otherwise I'll make a
patch.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--001a114428b09198190523b536d6
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
Le=C2=A031 oct. 2015 8:02 AM, &quot;Andrei Borzenkov&quot; &lt;<a href=3D"m=
ailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<=
br>
&gt;<br>
&gt; mkimage sets module size to aligned value; later it is used to actuall=
y process it which /may/ lead to inconsistency (as any comparison is agains=
t stored aligned size, not actual module size).<br>
&gt;<br>
Which inconsistency do you have in mind?<br>
&gt; Same applies to all other embedded types actually. The only one that d=
oes it right is pubkey.<br>
&gt;<br>
&gt; Just to make sure I do not miss something obvious; otherwise I&#39;ll =
make a patch.<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https://=
lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</p>

--001a114428b09198190523b536d6--

