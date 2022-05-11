Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nojM7-0008Jb-Ud
	for mharc-grub-devel@gnu.org; Wed, 11 May 2022 06:14:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51870)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <piontec@gmail.com>) id 1nojM5-0008F1-OB
 for grub-devel@gnu.org; Wed, 11 May 2022 06:14:05 -0400
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635]:42623)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <piontec@gmail.com>) id 1nojM3-0007Lh-5q
 for grub-devel@gnu.org; Wed, 11 May 2022 06:14:05 -0400
Received: by mail-ej1-x635.google.com with SMTP id i27so3004475ejd.9
 for <grub-devel@gnu.org>; Wed, 11 May 2022 03:14:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=wC7w6EqO9cVUxmAYOoTie/Ml9RWxRRiXZbEDzpZY7rE=;
 b=HmCX/LK/tCEGiIco6a99UQrYDHMG4VFPZ6fy6oQ/IeXmrlpPR4Z9Vw8jJkAfbddvYj
 K9X4v9/HtJpIOJG5WoHfew3JWNsbsLcWMZkAlGazdM9Pne/DDwET1wEdTqR6UYVhPt7T
 zXYav5Ij87Gy76dNpxuHiWI059FV4Q2zYSDlsrsqtDDSFjzE0godpUx7q6L6VcP/Jg+t
 fM5cbm8q+o7ROUpoRZQQfe4bHrPxp3+CZQU2nTQxeNViINj8ZaaZcFZCjo5o65DBw6Ex
 oM8A9p0sfz4/Y5V8qIi1IgM1vYyR2FDaacPCm1KeDaKWVgQBu9TIjRuDe71eNUy3lrlx
 5U/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=wC7w6EqO9cVUxmAYOoTie/Ml9RWxRRiXZbEDzpZY7rE=;
 b=8ILHr7hyvNTsMoktLRb3aQyzlKNCBgBXBpvotcTPYaS5U+Om40FkHmZOwDcSup7vf+
 ibZp+TbUfUrslsFZ/vIglZMZFBBeUsGOueg0ZavL8MYeg1XOdKFu2xTXSvuQ/HNeYIKY
 mBLP3858mkU/+ERMJYTiJsqlSS/Sf0262O6p4Z+XAg6na2wdoWyFnQPqp4j7i4wkchwr
 FENyjEggWKNYk3atM8Wwj+jyJut+VBfu7LSZRgdiLbrMHmZDAyUVzNjkTRDOi3F31H9T
 4W3DiKJ7MLjS3HLnE14uNLFZUMAO6Rx9nkxrqyo9n+R3hosoq61oKZCDwR5EdahlDmAj
 /dfA==
X-Gm-Message-State: AOAM531OVQKuCfqcW3EveKd5KmRhLU4JSzFM25ymrOZEttyhLgAH3QqD
 nLfuKXx5/qDNwTPRZiDjbLDY2xBQaOCdxWLGfvDt+1MOAYE=
X-Google-Smtp-Source: ABdhPJwVYeRXs5pN7zNh+vaLrM+2HNA24iMaR6kF8FHz0RRatiVWq93FLHDXGSFlbFoNSc7mEhn0yG2GJSCNAoiS42w=
X-Received: by 2002:a17:907:6094:b0:6f4:aa0b:9af0 with SMTP id
 ht20-20020a170907609400b006f4aa0b9af0mr22700166ejc.432.1652264040221; Wed, 11
 May 2022 03:14:00 -0700 (PDT)
MIME-Version: 1.0
References: <CAC9BVySvh2OaR4EFMLRBJaJWWaaPCpPXTkefX2xeT8_X5P0uYA@mail.gmail.com>
 <CADWks+ZaM8bh1eSC-D=8Fj59mY35E8=MN+tztE6yTrotdWXDBg@mail.gmail.com>
 <CAC9BVyRUyC30TEnm9aaemxZ+tvXdgitxa+shhOVOFCbK5S36OA@mail.gmail.com>
 <CADWks+ZTPp3XV_t1+2ghegHyd09NJx3jFG43848oF+x0OO03iQ@mail.gmail.com>
 <CAC9BVySfM0LyP1u3Fy53eqX=XRr03Nbk_vnZ9R7V27T4HTtqyA@mail.gmail.com>
In-Reply-To: <CAC9BVySfM0LyP1u3Fy53eqX=XRr03Nbk_vnZ9R7V27T4HTtqyA@mail.gmail.com>
From: =?UTF-8?Q?=C5=81ukasz_Pi=C4=85tkowski?= <piontec@gmail.com>
Date: Wed, 11 May 2022 12:13:48 +0200
Message-ID: <CAC9BVyQLLsqSgdh4Npmvb_+3vwWZSy8EVyw28_S5wqcdXkZUjQ@mail.gmail.com>
Subject: Re: Can't find a solution to a failed secure boot kernel loading
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000316a9305deb9b386"
Received-SPF: pass client-ip=2a00:1450:4864:20::635;
 envelope-from=piontec@gmail.com; helo=mail-ej1-x635.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 11 May 2022 10:14:06 -0000

--000000000000316a9305deb9b386
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

That was it, I created a new without that EKU and everything works! Thank
you very much, this was not easy to find, unfortunately :( Esp. when some
official pages like here
https://ubuntu.com/blog/how-to-sign-things-for-secure-boot still list it as
a needed EKU.

On Tue, May 10, 2022 at 4:59 PM =C5=81ukasz Pi=C4=85tkowski <piontec@gmail.=
com> wrote:

> Huh, I've never seen that before... thanks, I'm gonna give it a try and
> report back!
>
> On Tue, May 10, 2022 at 4:44 PM Dimitri John Ledkov <
> dimitri.ledkov@canonical.com> wrote:
>
>> On Tue, 10 May 2022 at 15:07, =C5=81ukasz Pi=C4=85tkowski <piontec@gmail=
.com>
>> wrote:
>> >
>> > What I'm trying to do is to sign a mainline kernel built by ubuntu (
>> https://kernel.ubuntu.com/~kernel-ppa/mainline/) with my private key,
>> that is already enrolled to MOK, and boot it with Secure Boot.
>> >
>> > > the MOK key as generated by Ubuntu/Debian tooling, creates a signing
>> certificate that self-limits itself to only support Kernel Module signin=
g.
>> >
>> > OK, that explains why the key in `/var/lib/shim-signed/mok` doesn't
>> work. Still, I have created my own key as well (listed below for
>> inspection, it has code signing extension), enrolled that key in MOK and
>> signed the ubuntu mainline kernel (the kernel I'm trying to boot) with i=
t.
>> The result is exactly the same. I was using exactly the same procedure a
>> few ubuntu editions back and it was definitely working. From what I lear=
ned
>> so far, this might be related to the BootHole bug (
>> https://cve.mitre.org/cgi-bin/cvename.cgi?name=3DCVE-2020-10713) that wa=
s
>> fixed some time ago.
>> >
>> > My generated key is:
>> >
>> > root@T495:~/mok# openssl x509 -in MOK.pem -text -noout
>> > Certificate:
>> >     Data:
>> >         Version: 3 (0x2)
>> >         Serial Number:
>> >             42:61:86:b2:29:3d:ca:eb:98:87:ae:3d:74:95:c7:f2:63:8f:8a:3=
b
>> >         Signature Algorithm: sha256WithRSAEncryption
>> >         Issuer: C =3D PL, ST =3D Poznan, L =3D Poznan, O =3D none, CN =
=3D Secure
>> Boot Signing, emailAddress =3D example@example.com
>> >         Validity
>> >             Not Before: Feb 18 19:28:16 2020 GMT
>> >             Not After : Jan 25 19:28:16 2120 GMT
>> >         Subject: C =3D PL, ST =3D Poznan, L =3D Poznan, O =3D none, CN=
 =3D Secure
>> Boot Signing, emailAddress =3D example@example.com
>> >         Subject Public Key Info:
>> >             Public Key Algorithm: rsaEncryption
>> >                 Public-Key: (2048 bit)
>> >                 Modulus: [cut]
>> >                 Exponent: 65537 (0x10001)
>> >         X509v3 extensions:
>> >             X509v3 Subject Key Identifier:
>> >
>>  EC:57:4E:BD:DC:1A:CF:B4:55:16:4A:CE:CB:E4:9E:44:5C:C4:63:F6
>> >             X509v3 Authority Key Identifier:
>> >
>>  EC:57:4E:BD:DC:1A:CF:B4:55:16:4A:CE:CB:E4:9E:44:5C:C4:63:F6
>> >             X509v3 Basic Constraints: critical
>> >                 CA:FALSE
>> >             X509v3 Extended Key Usage:
>> >                 Code Signing, 1.3.6.1.4.1.311.10.3.6,
>> 1.3.6.1.4.1.2312.16.1.2
>>
>> This is bad... certs that have 1.3.6.1.4.1.2312.16.1.2 cannot be used
>> to sign kernels.
>>
>> Your cert must _not_ have 1.3.6.1.4.1.2312.16.1.2 EKU set on it.
>>
>> You cannot use the same certificate to sign both kernel and modules.
>>
>> >             Netscape Comment:
>> >                 OpenSSL Generated Certificate
>> >     Signature Algorithm: sha256WithRSAEncryption
>> >     Signature Value: [cut]
>> >
>> > On Tue, May 10, 2022 at 3:26 PM Dimitri John Ledkov <
>> dimitri.ledkov@canonical.com> wrote:
>> >>
>> >> the MOK key as generated by Ubuntu/Debian tooling, creates a signing
>> >> certificate that self-limits itself to only support Kernel Module
>> >> signing.
>> >> Signatures made by such certificate, are not trusted by shim for the
>> >> purpose of code signing of bootloaders (i.e. grub) or kernels (i.e.
>> >> linux).
>> >> I also responded this on stackoverflow.
>> >>
>> >> The automatically generated MOK key is only usable to sign kernel
>> >> modules, i.e. self-built DKMS modules.
>> >>
>> >> --
>> >> okurrr,
>> >>
>> >> Dimitri
>> >>
>> >> On Tue, 10 May 2022 at 11:33, =C5=81ukasz Pi=C4=85tkowski <piontec@gm=
ail.com>
>> wrote:
>> >> >
>> >> > Hi everyone - I'm new here!
>> >> >
>> >> > Sorry for going with my problem directly to the grub-devel maling
>> list, but I'm pretty sure my problem is GRUB related. Still, I've spent
>> some hours trying to find a solution on the Internet and I failed :( So,
>> here it comes - if anyone has time to explain my problem to a layman, it
>> would be awesome. Even better, if you can maybe answer here on
>> stackoverflow, where it can be easier to find, I believe (
>> https://unix.stackexchange.com/questions/701612/cant-load-self-signed-ke=
rnel-with-secure-boot-on-bad-shim-signature
>> ).
>> >> >
>> >> > I'm running ubuntu with Secure Boot on. Everything works fine when =
I
>> use a kernel that comes packaged from cannonical. Still, I have issues
>> running a self-signed kernel (this is actually an externally built kerne=
l,
>> that I have verified and want to use for my own machine). I'm pretty sur=
e
>> my signature with MOK key is OK (verification below), but still when I t=
ry
>> to boot the kernel from grub, after selecting the correct entry, I get a=
n
>> error that reads "Loading ... error: bad shim signature." I'm wrapping m=
y
>> head around it and can't find a solution. Why, even though both kernels =
are
>> signed with MOK keys, one of them works and the other doesn't?
>> >> >
>> >> > Here's info about kernel signatures:
>> >> >
>> >> > root@T495:~# sbsign --key /var/lib/shim-signed/mok/MOK.priv --cert
>> /var/lib/shim-signed/mok/MOK.pem /boot/vmlinuz
>> >> > Image was already signed; adding additional signature
>> >> >
>> >> > root@T495:~# sbverify --list /boot/vmlinuz
>> >> > signature 1
>> >> > image signature issuers:
>> >> >  - /C=3DPL/ST=3DPoznan/L=3DPoznan/O=3Dnone/CN=3DSecure Boot
>> Signing/emailAddress=3Dexample@example.com
>> >> > image signature certificates:
>> >> >  - subject: /C=3DPL/ST=3Dyes/L=3Dyes/O=3Dnone/CN=3DSecure Boot
>> Signing/emailAddress=3Dexample@example.com
>> >> >    issuer:  /C=3DPL/ST=3Dyes/L=3Dyes/O=3Dnone/CN=3DSecure Boot
>> Signing/emailAddress=3Dexample@example.com
>> >> > signature 2
>> >> > image signature issuers:
>> >> >  - /CN=3Dubuntu Secure Boot Module Signature key
>> >> > image signature certificates:
>> >> >  - subject: /CN=3Dubuntu Secure Boot Module Signature key
>> >> >    issuer:  /CN=3Dubuntu Secure Boot Module Signature key
>> >> >
>> >> >
>> >> > And here about MOK keys:
>> >> >
>> >> > root@T495:~# openssl x509 -in /var/lib/shim-signed/mok/MOK.pem
>> -fingerprint -noout
>> >> > SHA1
>> Fingerprint=3D81:A2:93:CB:06:6F:52:BA:D9:E2:39:68:9D:FA:E2:2B:0C:95:3C:F=
7
>> >> > root@T495:~# mokutil --list-enrolled | grep "81:a2:93"
>> >> > SHA1 Fingerprint:
>> 81:a2:93:cb:06:6f:52:ba:d9:e2:39:68:9d:fa:e2:2b:0c:95:3c:f7
>> >> >
>> >> > If there are any docs that help understand that, I'm happy to be
>> redirected there :)
>> >> >
>> >> > piontec
>> >> > _______________________________________________
>> >> > Grub-devel mailing list
>> >> > Grub-devel@gnu.org
>> >> > https://lists.gnu.org/mailman/listinfo/grub-devel
>> >>
>> >> _______________________________________________
>> >> Grub-devel mailing list
>> >> Grub-devel@gnu.org
>> >> https://lists.gnu.org/mailman/listinfo/grub-devel
>> >
>> > _______________________________________________
>> > Grub-devel mailing list
>> > Grub-devel@gnu.org
>> > https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>

--000000000000316a9305deb9b386
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">That was it, I created a new without that EKU and everythi=
ng works! Thank you very much, this was not easy to find, unfortunately=C2=
=A0:( Esp. when some official pages like here=C2=A0<a href=3D"https://ubunt=
u.com/blog/how-to-sign-things-for-secure-boot">https://ubuntu.com/blog/how-=
to-sign-things-for-secure-boot</a> still list it as a needed EKU.</div><br>=
<div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">On Tue, Ma=
y 10, 2022 at 4:59 PM =C5=81ukasz Pi=C4=85tkowski &lt;<a href=3D"mailto:pio=
ntec@gmail.com">piontec@gmail.com</a>&gt; wrote:<br></div><blockquote class=
=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rg=
b(204,204,204);padding-left:1ex"><div dir=3D"ltr">Huh, I&#39;ve never seen =
that before... thanks, I&#39;m gonna give it a try and report back!</div><b=
r><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">On Tue, =
May 10, 2022 at 4:44 PM Dimitri John Ledkov &lt;<a href=3D"mailto:dimitri.l=
edkov@canonical.com" target=3D"_blank">dimitri.ledkov@canonical.com</a>&gt;=
 wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px =
0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">On Tue, =
10 May 2022 at 15:07, =C5=81ukasz Pi=C4=85tkowski &lt;<a href=3D"mailto:pio=
ntec@gmail.com" target=3D"_blank">piontec@gmail.com</a>&gt; wrote:<br>
&gt;<br>
&gt; What I&#39;m trying to do is to sign a mainline kernel built by ubuntu=
 (<a href=3D"https://kernel.ubuntu.com/~kernel-ppa/mainline/" rel=3D"norefe=
rrer" target=3D"_blank">https://kernel.ubuntu.com/~kernel-ppa/mainline/</a>=
) with my private key, that is already enrolled to MOK, and boot it with Se=
cure Boot.<br>
&gt;<br>
&gt; &gt; the MOK key as generated by Ubuntu/Debian tooling, creates a sign=
ing certificate that self-limits itself to only support Kernel Module signi=
ng.<br>
&gt;<br>
&gt; OK, that explains why the key in `/var/lib/shim-signed/mok` doesn&#39;=
t work. Still, I have created my own key as well (listed below for inspecti=
on, it has code signing extension), enrolled that key in MOK and signed the=
 ubuntu mainline kernel (the kernel I&#39;m trying to boot) with it. The re=
sult is exactly the same. I was using exactly the same procedure a few ubun=
tu editions back and it was definitely working. From what I learned so far,=
 this might be related to the BootHole bug (<a href=3D"https://cve.mitre.or=
g/cgi-bin/cvename.cgi?name=3DCVE-2020-10713" rel=3D"noreferrer" target=3D"_=
blank">https://cve.mitre.org/cgi-bin/cvename.cgi?name=3DCVE-2020-10713</a>)=
 that was fixed some time ago.<br>
&gt;<br>
&gt; My generated key is:<br>
&gt;<br>
&gt; root@T495:~/mok# openssl x509 -in MOK.pem -text -noout<br>
&gt; Certificate:<br>
&gt;=C2=A0 =C2=A0 =C2=A0Data:<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Version: 3 (0x2)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Serial Number:<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A042:61:86:b2:29:3d:ca:eb=
:98:87:ae:3d:74:95:c7:f2:63:8f:8a:3b<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Signature Algorithm: sha256WithRSAEnc=
ryption<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Issuer: C =3D PL, ST =3D Poznan, L =
=3D Poznan, O =3D none, CN =3D Secure Boot Signing, emailAddress =3D <a hre=
f=3D"mailto:example@example.com" target=3D"_blank">example@example.com</a><=
br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Validity<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Not Before: Feb 18 19:2=
8:16 2020 GMT<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Not After : Jan 25 19:2=
8:16 2120 GMT<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Subject: C =3D PL, ST =3D Poznan, L =
=3D Poznan, O =3D none, CN =3D Secure Boot Signing, emailAddress =3D <a hre=
f=3D"mailto:example@example.com" target=3D"_blank">example@example.com</a><=
br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Subject Public Key Info:<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Public Key Algorithm: r=
saEncryption<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Public-Ke=
y: (2048 bit)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Modulus: =
[cut]<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Exponent:=
 65537 (0x10001)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0X509v3 extensions:<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0X509v3 Subject Key Iden=
tifier:<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0EC:57:4E:=
BD:DC:1A:CF:B4:55:16:4A:CE:CB:E4:9E:44:5C:C4:63:F6<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0X509v3 Authority Key Id=
entifier:<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0EC:57:4E:=
BD:DC:1A:CF:B4:55:16:4A:CE:CB:E4:9E:44:5C:C4:63:F6<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0X509v3 Basic Constraint=
s: critical<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0CA:FALSE<=
br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0X509v3 Extended Key Usa=
ge:<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Code Sign=
ing, 1.3.6.1.4.1.311.10.3.6, 1.3.6.1.4.1.2312.16.1.2<br>
<br>
This is bad... certs that have 1.3.6.1.4.1.2312.16.1.2 cannot be used<br>
to sign kernels.<br>
<br>
Your cert must _not_ have 1.3.6.1.4.1.2312.16.1.2 EKU set on it.<br>
<br>
You cannot use the same certificate to sign both kernel and modules.<br>
<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Netscape Comment:<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0OpenSSL G=
enerated Certificate<br>
&gt;=C2=A0 =C2=A0 =C2=A0Signature Algorithm: sha256WithRSAEncryption<br>
&gt;=C2=A0 =C2=A0 =C2=A0Signature Value: [cut]<br>
&gt;<br>
&gt; On Tue, May 10, 2022 at 3:26 PM Dimitri John Ledkov &lt;<a href=3D"mai=
lto:dimitri.ledkov@canonical.com" target=3D"_blank">dimitri.ledkov@canonica=
l.com</a>&gt; wrote:<br>
&gt;&gt;<br>
&gt;&gt; the MOK key as generated by Ubuntu/Debian tooling, creates a signi=
ng<br>
&gt;&gt; certificate that self-limits itself to only support Kernel Module<=
br>
&gt;&gt; signing.<br>
&gt;&gt; Signatures made by such certificate, are not trusted by shim for t=
he<br>
&gt;&gt; purpose of code signing of bootloaders (i.e. grub) or kernels (i.e=
.<br>
&gt;&gt; linux).<br>
&gt;&gt; I also responded this on stackoverflow.<br>
&gt;&gt;<br>
&gt;&gt; The automatically generated MOK key is only usable to sign kernel<=
br>
&gt;&gt; modules, i.e. self-built DKMS modules.<br>
&gt;&gt;<br>
&gt;&gt; --<br>
&gt;&gt; okurrr,<br>
&gt;&gt;<br>
&gt;&gt; Dimitri<br>
&gt;&gt;<br>
&gt;&gt; On Tue, 10 May 2022 at 11:33, =C5=81ukasz Pi=C4=85tkowski &lt;<a h=
ref=3D"mailto:piontec@gmail.com" target=3D"_blank">piontec@gmail.com</a>&gt=
; wrote:<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; Hi everyone - I&#39;m new here!<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; Sorry for going with my problem directly to the grub-devel ma=
ling list, but I&#39;m pretty sure my problem is GRUB related. Still, I&#39=
;ve spent some hours trying to find a solution on the Internet and I failed=
 :( So, here it comes - if anyone has time to explain my problem to a layma=
n, it would be awesome. Even better, if you can maybe answer here on stacko=
verflow, where it can be easier to find, I believe (<a href=3D"https://unix=
.stackexchange.com/questions/701612/cant-load-self-signed-kernel-with-secur=
e-boot-on-bad-shim-signature" rel=3D"noreferrer" target=3D"_blank">https://=
unix.stackexchange.com/questions/701612/cant-load-self-signed-kernel-with-s=
ecure-boot-on-bad-shim-signature</a>).<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; I&#39;m running ubuntu with Secure Boot on. Everything works =
fine when I use a kernel that comes packaged from cannonical. Still, I have=
 issues running a self-signed kernel (this is actually an externally built =
kernel, that I have verified and want to use for my own machine). I&#39;m p=
retty sure my signature with MOK key is OK (verification below), but still =
when I try to boot the kernel from grub, after selecting the correct entry,=
 I get an error that reads &quot;Loading ... error: bad shim signature.&quo=
t; I&#39;m wrapping my head around it and can&#39;t find a solution. Why, e=
ven though both kernels are signed with MOK keys, one of them works and the=
 other doesn&#39;t?<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; Here&#39;s info about kernel signatures:<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; root@T495:~# sbsign --key /var/lib/shim-signed/mok/MOK.priv -=
-cert /var/lib/shim-signed/mok/MOK.pem /boot/vmlinuz<br>
&gt;&gt; &gt; Image was already signed; adding additional signature<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; root@T495:~# sbverify --list /boot/vmlinuz<br>
&gt;&gt; &gt; signature 1<br>
&gt;&gt; &gt; image signature issuers:<br>
&gt;&gt; &gt;=C2=A0 - /C=3DPL/ST=3DPoznan/L=3DPoznan/O=3Dnone/CN=3DSecure B=
oot Signing/emailAddress=3D<a href=3D"mailto:example@example.com" target=3D=
"_blank">example@example.com</a><br>
&gt;&gt; &gt; image signature certificates:<br>
&gt;&gt; &gt;=C2=A0 - subject: /C=3DPL/ST=3Dyes/L=3Dyes/O=3Dnone/CN=3DSecur=
e Boot Signing/emailAddress=3D<a href=3D"mailto:example@example.com" target=
=3D"_blank">example@example.com</a><br>
&gt;&gt; &gt;=C2=A0 =C2=A0 issuer:=C2=A0 /C=3DPL/ST=3Dyes/L=3Dyes/O=3Dnone/=
CN=3DSecure Boot Signing/emailAddress=3D<a href=3D"mailto:example@example.c=
om" target=3D"_blank">example@example.com</a><br>
&gt;&gt; &gt; signature 2<br>
&gt;&gt; &gt; image signature issuers:<br>
&gt;&gt; &gt;=C2=A0 - /CN=3Dubuntu Secure Boot Module Signature key<br>
&gt;&gt; &gt; image signature certificates:<br>
&gt;&gt; &gt;=C2=A0 - subject: /CN=3Dubuntu Secure Boot Module Signature ke=
y<br>
&gt;&gt; &gt;=C2=A0 =C2=A0 issuer:=C2=A0 /CN=3Dubuntu Secure Boot Module Si=
gnature key<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; And here about MOK keys:<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; root@T495:~# openssl x509 -in /var/lib/shim-signed/mok/MOK.pe=
m -fingerprint -noout<br>
&gt;&gt; &gt; SHA1 Fingerprint=3D81:A2:93:CB:06:6F:52:BA:D9:E2:39:68:9D:FA:=
E2:2B:0C:95:3C:F7<br>
&gt;&gt; &gt; root@T495:~# mokutil --list-enrolled | grep &quot;81:a2:93&qu=
ot;<br>
&gt;&gt; &gt; SHA1 Fingerprint: 81:a2:93:cb:06:6f:52:ba:d9:e2:39:68:9d:fa:e=
2:2b:0c:95:3c:f7<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; If there are any docs that help understand that, I&#39;m happ=
y to be redirected there :)<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; piontec<br>
&gt;&gt; &gt; _______________________________________________<br>
&gt;&gt; &gt; Grub-devel mailing list<br>
&gt;&gt; &gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-=
devel@gnu.org</a><br>
&gt;&gt; &gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel"=
 rel=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinf=
o/grub-devel</a><br>
&gt;&gt;<br>
&gt;&gt; _______________________________________________<br>
&gt;&gt; Grub-devel mailing list<br>
&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel=
@gnu.org</a><br>
&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=
=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/gr=
ub-devel</a><br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu=
.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-de=
vel</a><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>
</blockquote></div>

--000000000000316a9305deb9b386--

