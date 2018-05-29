Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fNf67-0001u0-3V
	for mharc-grub-devel@gnu.org; Tue, 29 May 2018 09:55:35 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57862)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mcpain@basealt.ru>) id 1fNf5z-0001rp-2K
	for grub-devel@gnu.org; Tue, 29 May 2018 09:55:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mcpain@basealt.ru>) id 1fNf5v-0000Mk-UU
	for grub-devel@gnu.org; Tue, 29 May 2018 09:55:27 -0400
Received: from air.basealt.ru ([194.107.17.39]:33478)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mcpain@basealt.ru>) id 1fNf5v-0000Kf-HU
	for grub-devel@gnu.org; Tue, 29 May 2018 09:55:23 -0400
Received: by air.basealt.ru (Postfix, from userid 490)
	id 3717D589ED9; Tue, 29 May 2018 13:55:22 +0000 (UTC)
Received: from Work-PC.localdomain (obninsk.basealt.ru [217.15.195.17])
	by air.basealt.ru (Postfix) with ESMTPSA id 353A0589595
	for <grub-devel@gnu.org>; Tue, 29 May 2018 13:55:19 +0000 (UTC)
Subject: Re: [PATCH] Enable /dev/mapper/dm-[0-9]-* scanning
To: grub-devel@gnu.org
References: <6ef0e108-9b3c-0bb8-bf28-7fa013f01963@basealt.ru>
	<20180510193551.GL25320@router-fw-old.local.net-space.pl>
	<37013391-18cb-f1f7-6b7a-c6960f77c84b@basealt.ru>
	<20180514171303.GA8760@router-fw-old.local.net-space.pl>
	<348aa32f-a9bc-fe4d-0df5-d4c9982de3ef@basealt.ru>
	<CAEaD8JN+8JyRwTP+Qgcqbx_8quqTB-Fn4P__CNsq8voFg5h7xw@mail.gmail.com>
From: Oleg Solovyov <mcpain@basealt.ru>
Openpgp: preference=signencrypt
Message-ID: <dd20caa7-313b-0a3e-ba96-4ec9461bf66d@basealt.ru>
Date: Tue, 29 May 2018 16:55:10 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.8.0
MIME-Version: 1.0
In-Reply-To: <CAEaD8JN+8JyRwTP+Qgcqbx_8quqTB-Fn4P__CNsq8voFg5h7xw@mail.gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature";
	boundary="i0ivulGGuQyTvRmfq8tqqDjIYT8uxC8dy"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x (no
	timestamps) [generic] [fuzzy]
X-Received-From: 194.107.17.39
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
X-List-Received-Date: Tue, 29 May 2018 13:55:34 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--i0ivulGGuQyTvRmfq8tqqDjIYT8uxC8dy
Content-Type: multipart/mixed; boundary="KvXu8HOOPTPGZ23SAjsPd3MJCTe8r0bA9";
 protected-headers="v1"
From: Oleg Solovyov <mcpain@basealt.ru>
To: grub-devel@gnu.org
Message-ID: <dd20caa7-313b-0a3e-ba96-4ec9461bf66d@basealt.ru>
Subject: Re: [PATCH] Enable /dev/mapper/dm-[0-9]-* scanning
References: <6ef0e108-9b3c-0bb8-bf28-7fa013f01963@basealt.ru>
 <20180510193551.GL25320@router-fw-old.local.net-space.pl>
 <37013391-18cb-f1f7-6b7a-c6960f77c84b@basealt.ru>
 <20180514171303.GA8760@router-fw-old.local.net-space.pl>
 <348aa32f-a9bc-fe4d-0df5-d4c9982de3ef@basealt.ru>
 <CAEaD8JN+8JyRwTP+Qgcqbx_8quqTB-Fn4P__CNsq8voFg5h7xw@mail.gmail.com>
In-Reply-To: <CAEaD8JN+8JyRwTP+Qgcqbx_8quqTB-Fn4P__CNsq8voFg5h7xw@mail.gmail.com>

--KvXu8HOOPTPGZ23SAjsPd3MJCTe8r0bA9
Content-Type: multipart/alternative;
 boundary="------------DE4E96DF81C090B5B6014F78"
Content-Language: en-US

This is a multi-part message in MIME format.
--------------DE4E96DF81C090B5B6014F78
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

29.05.2018 16:50, Vladimir 'phcoder' Serbinenko =D0=BF=D0=B8=D1=88=D0=B5=D1=
=82:
>
>
> On Tue, 29 May 2018, 13:58 Oleg Solovyov, <mcpain@basealt.ru
> <mailto:mcpain@basealt.ru>> wrote:
>
>     Anybody?
>
> Why do you need this? Normally the same devices should be under
> /dev/mapper. Using dm-X will mess up some other code most likely
What happens if you have /dev/mapper/dm-0-luks symlinked to /dev/dm-0?
This device will be skipped because basename starts with dm-0
There's no checking whether device is under /dev/mapper or not yet.
>
>
>
>     14.05.2018 20:13, Daniel Kiper =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>     > On Fri, May 11, 2018 at 02:32:48PM +0300, Oleg Solovyov wrote:
>     >> Thanks for review
>     >> New version is attached
>     >>
>     >> From 19e3f13632a20a0b1be12b6d6ff4c52ba4f3b4d6 Mon Sep 17
>     00:00:00 2001
>     >> From: Oleg Solovyov <mcpain@altlinux.org
>     <mailto:mcpain@altlinux.org>>
>     >> Date: Fri, 11 May 2018 13:55:46 +0300
>     >> Subject: [PATCH] Don't skip /dev/mapper/dm-* devices
>     >>
>     >> This patch ensures that grub-probe will find the root device
>     placed in
>     >> /dev/mapper/dm-[0-9]+-.*
>     >> e.g. device named /dev/mapper/dm-0-luks will be found and
>     grub.cfg will
>     >> be updated properly, enabling the system to boot.
>     >>
>     >> Signed-off-by: Oleg Solovyov <mcpain@altlinux.org
>     <mailto:mcpain@altlinux.org>>
>     > Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com
>     <mailto:daniel.kiper@oracle.com>>
>     >
>     > If there are no objections I will apply this patch in a week or s=
o.
>     >
>     > Next time please use "git send-email" to send the patches.
>     >
>     > Daniel
>     >
>     > _______________________________________________
>     > Grub-devel mailing list
>     > Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>
>     > https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
>     _______________________________________________
>     Grub-devel mailing list
>     Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>
>     https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--------------DE4E96DF81C090B5B6014F78
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html>
  <head>
    <meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dutf=
-8">
  </head>
  <body text=3D"#000000" bgcolor=3D"#FFFFFF">
    29.05.2018 16:50, Vladimir 'phcoder' Serbinenko =D0=BF=D0=B8=D1=88=D0=
=B5=D1=82:<br>
    <blockquote type=3D"cite"
cite=3D"mid:CAEaD8JN+8JyRwTP+Qgcqbx_8quqTB-Fn4P__CNsq8voFg5h7xw@mail.gmai=
l.com"><br>
      <br>
      <div class=3D"gmail_quote">
        <div dir=3D"ltr">On Tue, 29 May 2018, 13:58 Oleg Solovyov, &lt;<a=

            href=3D"mailto:mcpain@basealt.ru" moz-do-not-send=3D"true">mc=
pain@basealt.ru</a>&gt;
          wrote:<br>
        </div>
        <blockquote class=3D"gmail_quote" style=3D"margin:0 0 0
          .8ex;border-left:1px #ccc solid;padding-left:1ex">Anybody?<br>
        </blockquote>
      </div>
      <div>Why do you need this? Normally the same devices should be
        under /dev/mapper. Using dm-X will mess up some other code most
        likely</div>
    </blockquote>
    What happens if you have /dev/mapper/dm-0-luks symlinked to
    /dev/dm-0?<br>
    This device will be skipped because basename starts with dm-0<br>
    There's no checking whether device is under /dev/mapper or not yet.<b=
r>
    <blockquote type=3D"cite"
cite=3D"mid:CAEaD8JN+8JyRwTP+Qgcqbx_8quqTB-Fn4P__CNsq8voFg5h7xw@mail.gmai=
l.com">
      <div class=3D"gmail_quote">
        <blockquote class=3D"gmail_quote" style=3D"margin:0 0 0
          .8ex;border-left:1px #ccc solid;padding-left:1ex">
          <br>
          <br>
          14.05.2018 20:13, Daniel Kiper =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<=
br>
          &gt; On Fri, May 11, 2018 at 02:32:48PM +0300, Oleg Solovyov
          wrote:<br>
          &gt;&gt; Thanks for review<br>
          &gt;&gt; New version is attached<br>
          &gt;&gt;<br>
          &gt;&gt; From 19e3f13632a20a0b1be12b6d6ff4c52ba4f3b4d6 Mon Sep
          17 00:00:00 2001<br>
          &gt;&gt; From: Oleg Solovyov &lt;<a
            href=3D"mailto:mcpain@altlinux.org" target=3D"_blank"
            moz-do-not-send=3D"true">mcpain@altlinux.org</a>&gt;<br>
          &gt;&gt; Date: Fri, 11 May 2018 13:55:46 +0300<br>
          &gt;&gt; Subject: [PATCH] Don't skip /dev/mapper/dm-* devices<b=
r>
          &gt;&gt;<br>
          &gt;&gt; This patch ensures that grub-probe will find the root
          device placed in<br>
          &gt;&gt; /dev/mapper/dm-[0-9]+-.*<br>
          &gt;&gt; e.g. device named /dev/mapper/dm-0-luks will be found
          and grub.cfg will<br>
          &gt;&gt; be updated properly, enabling the system to boot.<br>
          &gt;&gt;<br>
          &gt;&gt; Signed-off-by: Oleg Solovyov &lt;<a
            href=3D"mailto:mcpain@altlinux.org" target=3D"_blank"
            moz-do-not-send=3D"true">mcpain@altlinux.org</a>&gt;<br>
          &gt; Reviewed-by: Daniel Kiper &lt;<a
            href=3D"mailto:daniel.kiper@oracle.com" target=3D"_blank"
            moz-do-not-send=3D"true">daniel.kiper@oracle.com</a>&gt;<br>
          &gt;<br>
          &gt; If there are no objections I will apply this patch in a
          week or so.<br>
          &gt;<br>
          &gt; Next time please use "git send-email" to send the
          patches.<br>
          &gt;<br>
          &gt; Daniel<br>
          &gt;<br>
          &gt; _______________________________________________<br>
          &gt; Grub-devel mailing list<br>
          &gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank"
            moz-do-not-send=3D"true">Grub-devel@gnu.org</a><br>
          &gt; <a
            href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel"
            rel=3D"noreferrer" target=3D"_blank" moz-do-not-send=3D"true"=
>https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
          <br>
          <br>
          _______________________________________________<br>
          Grub-devel mailing list<br>
          <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank"
            moz-do-not-send=3D"true">Grub-devel@gnu.org</a><br>
          <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel"
            rel=3D"noreferrer" target=3D"_blank" moz-do-not-send=3D"true"=
>https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
        </blockquote>
      </div>
      <!--'"--><br>
      <fieldset class=3D"mimeAttachmentHeader"></fieldset>
      <br>
      <pre wrap=3D"">_______________________________________________
Grub-devel mailing list
<a class=3D"moz-txt-link-abbreviated" href=3D"mailto:Grub-devel@gnu.org">=
Grub-devel@gnu.org</a>
<a class=3D"moz-txt-link-freetext" href=3D"https://lists.gnu.org/mailman/=
listinfo/grub-devel">https://lists.gnu.org/mailman/listinfo/grub-devel</a=
>
</pre>
    </blockquote>
    <br>
  </body>
</html>

--------------DE4E96DF81C090B5B6014F78--

--KvXu8HOOPTPGZ23SAjsPd3MJCTe8r0bA9--

--i0ivulGGuQyTvRmfq8tqqDjIYT8uxC8dy
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEEohvh0wuxXF+pZkbSK/jbzM/lrU8FAlsNW8cACgkQK/jbzM/l
rU+svxAAliI0uCjWQ7suc/VTFTiimivZkz+sp+bnfIauO0tWCK56Z6G9EuiqjJ9k
shvKq6vzGz1fwN/g+KUpGPINIawDMrfoQXE9Sru7lUKk4KnhbcriYrr/O1q0DEA1
bfMgkZhiysrCuC6o3/Deykm/wmrS5BZ7dZK7kmDfikJApYxR9zh98EXENBKomZGi
FyiraoerhamcYqA3AAEw+HIxxKa5LwmfoLBhx9VIjDiR0ci9JG/oSNm6E8ReVziS
VcvfQ867UCUvlEVZ4YPmu2xaglbckzUO9DGbRyhlsKM8UFozYlihcHZNeEvYqOL2
Y238tymT+CrVtqcJSq/lF6+cyMXbHmSbRQhZfX81Bw1lH/yOoM8pj/mdVhqh4yF9
K+ZMSmyHKNBrnD4u9GaegwDlNrbCOcrtdPkvO8W2YybAfts6CMjkCOv3MjYCTbRR
KgT9rgd90QIayhqWdArLdkocNa83glYUEwtN3kgx+W4jC5eYIPQX7CHpiADTPmQ9
FpCj3jZISXPaQ9wAeLGV02RUeME73gGTfs3GFTQXGWH2J1FSt9me2xgQYBVJ/Ggz
zO62monMHvWVlJrf3yFF+YnIY4zaOutC6dolptM+q6f3+AI1JeItQWSiGqD1tToq
I9/1flmdyq2HKkQOw4pC6YOBMwm5cDD5r4hV/ros5vy42Ra/SkU=
=n84Q
-----END PGP SIGNATURE-----

--i0ivulGGuQyTvRmfq8tqqDjIYT8uxC8dy--

