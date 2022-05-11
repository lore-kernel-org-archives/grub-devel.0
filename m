Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nojTi-0005JZ-J7
	for mharc-grub-devel@gnu.org; Wed, 11 May 2022 06:21:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53468)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dimitri.ledkov@canonical.com>)
 id 1nojTa-0005HB-Qa
 for grub-devel@gnu.org; Wed, 11 May 2022 06:21:51 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122]:40172)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dimitri.ledkov@canonical.com>)
 id 1nojTX-0000CP-VS
 for grub-devel@gnu.org; Wed, 11 May 2022 06:21:50 -0400
Received: from mail-io1-f71.google.com (mail-io1-f71.google.com
 [209.85.166.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 1C6E53F1A1
 for <grub-devel@gnu.org>; Wed, 11 May 2022 10:21:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1652264506;
 bh=eOi7Od4ULkCZ/f6oIEpOHaqhiT8XZuBlTAZGNQ1gtG4=;
 h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
 To:Content-Type;
 b=R9CzLZUeQMmMbMPWqxFItvkbPxldIGLmUeS8uzUcemC+sS1RJNfmhxFKoWk4PRCrB
 111FsdD3i6nYwV5sMFZ/UbVrlAQUSfzf+Yuq+BoywvrewInQ0sBHhM6M/v6/9Y8hxH
 9y1FYCohJXsmT/dqSd9guGJF8Y9XQinJOXJ5UJoM66Z8x60ciO2jYkF0EbhB1vS0S7
 1reL17YoOT6iDe6/z5Y66OatsOKgCyRw8fyU+a7oE6vw+3oDT7qasLRIfaxorerF0N
 qKNMsPIgXHERZz8h/CzyEIC8Uxa9RhTPEwMFqbMvryPTtiNgLSophAtfkn7F5LriQC
 HjO62uNWDtKhw==
Received: by mail-io1-f71.google.com with SMTP id
 r17-20020a0566022b9100b00654b99e71dbso932520iov.3
 for <grub-devel@gnu.org>; Wed, 11 May 2022 03:21:46 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:content-transfer-encoding;
 bh=eOi7Od4ULkCZ/f6oIEpOHaqhiT8XZuBlTAZGNQ1gtG4=;
 b=3zeDijpROCNR1872KeInAbK95oZCGPzX+XBsZnZIQyhSXtTCJhrMCiwKvimSeWiKwc
 NRTq5MGBfrhcCW4bvJkj68pjIB0EjIhlvWW+uvDKhiUMQdgmzo5jiyC0H1dVBZ3n4XzI
 kPBFnwSgKZQ2kcBcfjrnvlOnYAuR8ENYmnAaPRQIRMGtDb0DRMUSrIcWyPUvLRcPUYIi
 Htif+8sencOhXpJOsuCmz6YzI6UX9rXiqLX30t0z9G0pyUWeaIOlzoxPJ7Gdrmh6mNEu
 9Cmib1FXrMYj6inli4ZYbav6F+TOI4sJVUJ8d0bYjOyPLLznsOl8tlz3vsjQf5s42bJj
 6igg==
X-Gm-Message-State: AOAM532bRExoS7Qc82NiJI3UQ1qBBzfXcs3Ln5HoVgYZ6R2UiA2g348D
 pVvVK934U+KfzEuLbGHw9de7/7Wbeo5WW8W+jrqJlXdhdvQdxXtSy7yZgW9Ijh1/Noy9zo/CbYp
 nFZfomwL7PaDuGdSTb+cdPc/ql8XaYTyDA9KRr2Cvj5Mb
X-Received: by 2002:a05:6602:2c84:b0:65a:ba18:87b2 with SMTP id
 i4-20020a0566022c8400b0065aba1887b2mr10303744iow.159.1652264504800; 
 Wed, 11 May 2022 03:21:44 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJx+MJdT+wJiyvEuib1MhHRJlFmoBaGWc8rsYpXszd/bRfWjTPRUUUESPMynidt5jLPKavNhtb0lHKNTT9Y7GQQ=
X-Received: by 2002:a05:6602:2c84:b0:65a:ba18:87b2 with SMTP id
 i4-20020a0566022c8400b0065aba1887b2mr10303732iow.159.1652264504377; Wed, 11
 May 2022 03:21:44 -0700 (PDT)
MIME-Version: 1.0
References: <CAC9BVySvh2OaR4EFMLRBJaJWWaaPCpPXTkefX2xeT8_X5P0uYA@mail.gmail.com>
 <CADWks+ZaM8bh1eSC-D=8Fj59mY35E8=MN+tztE6yTrotdWXDBg@mail.gmail.com>
 <CAC9BVyRUyC30TEnm9aaemxZ+tvXdgitxa+shhOVOFCbK5S36OA@mail.gmail.com>
 <CADWks+ZTPp3XV_t1+2ghegHyd09NJx3jFG43848oF+x0OO03iQ@mail.gmail.com>
 <CAC9BVySfM0LyP1u3Fy53eqX=XRr03Nbk_vnZ9R7V27T4HTtqyA@mail.gmail.com>
 <CAC9BVyQLLsqSgdh4Npmvb_+3vwWZSy8EVyw28_S5wqcdXkZUjQ@mail.gmail.com>
In-Reply-To: <CAC9BVyQLLsqSgdh4Npmvb_+3vwWZSy8EVyw28_S5wqcdXkZUjQ@mail.gmail.com>
From: Dimitri John Ledkov <dimitri.ledkov@canonical.com>
Date: Wed, 11 May 2022 11:21:08 +0100
Message-ID: <CADWks+bCFRa05ghyf4Eo-mbfun3LXWxCwWoC=F_=N9u2No==dg@mail.gmail.com>
Subject: Re: Can't find a solution to a failed secure boot kernel loading
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=dimitri.ledkov@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -44
X-Spam_score: -4.5
X-Spam_bar: ----
X-Spam_report: (-4.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.082,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 11 May 2022 10:21:55 -0000

On Wed, 11 May 2022 at 11:14, =C5=81ukasz Pi=C4=85tkowski <piontec@gmail.co=
m> wrote:
>
> That was it, I created a new without that EKU and everything works! Thank=
 you very much, this was not easy to find, unfortunately :( Esp. when some =
official pages like here https://ubuntu.com/blog/how-to-sign-things-for-sec=
ure-boot still list it as a needed EKU.
>

Indeed in that blog post's section "What about kernels and
bootloaders?" is out of date, not only one needs DER cert, one needs a
cert without modules EKU set =3D/ I opened
https://github.com/canonical-web-and-design/ubuntu.com/issues/11595 to
see if it can be corrected.

https://wiki.ubuntu.com/UEFI/SecureBoot/KeyManagement/ImageSigning

Is the authoritative documentation (and sibling pages) that we do
maintain and keep accurate. They look correct to me.

> On Tue, May 10, 2022 at 4:59 PM =C5=81ukasz Pi=C4=85tkowski <piontec@gmai=
l.com> wrote:
>>
>> Huh, I've never seen that before... thanks, I'm gonna give it a try and =
report back!
>>
>> On Tue, May 10, 2022 at 4:44 PM Dimitri John Ledkov <dimitri.ledkov@cano=
nical.com> wrote:
>>>
>>> On Tue, 10 May 2022 at 15:07, =C5=81ukasz Pi=C4=85tkowski <piontec@gmai=
l.com> wrote:
>>> >
>>> > What I'm trying to do is to sign a mainline kernel built by ubuntu (h=
ttps://kernel.ubuntu.com/~kernel-ppa/mainline/) with my private key, that i=
s already enrolled to MOK, and boot it with Secure Boot.
>>> >
>>> > > the MOK key as generated by Ubuntu/Debian tooling, creates a signin=
g certificate that self-limits itself to only support Kernel Module signing=
.
>>> >
>>> > OK, that explains why the key in `/var/lib/shim-signed/mok` doesn't w=
ork. Still, I have created my own key as well (listed below for inspection,=
 it has code signing extension), enrolled that key in MOK and signed the ub=
untu mainline kernel (the kernel I'm trying to boot) with it. The result is=
 exactly the same. I was using exactly the same procedure a few ubuntu edit=
ions back and it was definitely working. From what I learned so far, this m=
ight be related to the BootHole bug (https://cve.mitre.org/cgi-bin/cvename.=
cgi?name=3DCVE-2020-10713) that was fixed some time ago.
>>> >
>>> > My generated key is:
>>> >
>>> > root@T495:~/mok# openssl x509 -in MOK.pem -text -noout
>>> > Certificate:
>>> >     Data:
>>> >         Version: 3 (0x2)
>>> >         Serial Number:
>>> >             42:61:86:b2:29:3d:ca:eb:98:87:ae:3d:74:95:c7:f2:63:8f:8a:=
3b
>>> >         Signature Algorithm: sha256WithRSAEncryption
>>> >         Issuer: C =3D PL, ST =3D Poznan, L =3D Poznan, O =3D none, CN=
 =3D Secure Boot Signing, emailAddress =3D example@example.com
>>> >         Validity
>>> >             Not Before: Feb 18 19:28:16 2020 GMT
>>> >             Not After : Jan 25 19:28:16 2120 GMT
>>> >         Subject: C =3D PL, ST =3D Poznan, L =3D Poznan, O =3D none, C=
N =3D Secure Boot Signing, emailAddress =3D example@example.com
>>> >         Subject Public Key Info:
>>> >             Public Key Algorithm: rsaEncryption
>>> >                 Public-Key: (2048 bit)
>>> >                 Modulus: [cut]
>>> >                 Exponent: 65537 (0x10001)
>>> >         X509v3 extensions:
>>> >             X509v3 Subject Key Identifier:
>>> >                 EC:57:4E:BD:DC:1A:CF:B4:55:16:4A:CE:CB:E4:9E:44:5C:C4=
:63:F6
>>> >             X509v3 Authority Key Identifier:
>>> >                 EC:57:4E:BD:DC:1A:CF:B4:55:16:4A:CE:CB:E4:9E:44:5C:C4=
:63:F6
>>> >             X509v3 Basic Constraints: critical
>>> >                 CA:FALSE
>>> >             X509v3 Extended Key Usage:
>>> >                 Code Signing, 1.3.6.1.4.1.311.10.3.6, 1.3.6.1.4.1.231=
2.16.1.2
>>>
>>> This is bad... certs that have 1.3.6.1.4.1.2312.16.1.2 cannot be used
>>> to sign kernels.
>>>
>>> Your cert must _not_ have 1.3.6.1.4.1.2312.16.1.2 EKU set on it.
>>>
>>> You cannot use the same certificate to sign both kernel and modules.
>>>
>>> >             Netscape Comment:
>>> >                 OpenSSL Generated Certificate
>>> >     Signature Algorithm: sha256WithRSAEncryption
>>> >     Signature Value: [cut]
>>> >
>>> > On Tue, May 10, 2022 at 3:26 PM Dimitri John Ledkov <dimitri.ledkov@c=
anonical.com> wrote:
>>> >>
>>> >> the MOK key as generated by Ubuntu/Debian tooling, creates a signing
>>> >> certificate that self-limits itself to only support Kernel Module
>>> >> signing.
>>> >> Signatures made by such certificate, are not trusted by shim for the
>>> >> purpose of code signing of bootloaders (i.e. grub) or kernels (i.e.
>>> >> linux).
>>> >> I also responded this on stackoverflow.
>>> >>
>>> >> The automatically generated MOK key is only usable to sign kernel
>>> >> modules, i.e. self-built DKMS modules.
>>> >>
>>> >> --
>>> >> okurrr,
>>> >>
>>> >> Dimitri
>>> >>
>>> >> On Tue, 10 May 2022 at 11:33, =C5=81ukasz Pi=C4=85tkowski <piontec@g=
mail.com> wrote:
>>> >> >
>>> >> > Hi everyone - I'm new here!
>>> >> >
>>> >> > Sorry for going with my problem directly to the grub-devel maling =
list, but I'm pretty sure my problem is GRUB related. Still, I've spent som=
e hours trying to find a solution on the Internet and I failed :( So, here =
it comes - if anyone has time to explain my problem to a layman, it would b=
e awesome. Even better, if you can maybe answer here on stackoverflow, wher=
e it can be easier to find, I believe (https://unix.stackexchange.com/quest=
ions/701612/cant-load-self-signed-kernel-with-secure-boot-on-bad-shim-signa=
ture).
>>> >> >
>>> >> > I'm running ubuntu with Secure Boot on. Everything works fine when=
 I use a kernel that comes packaged from cannonical. Still, I have issues r=
unning a self-signed kernel (this is actually an externally built kernel, t=
hat I have verified and want to use for my own machine). I'm pretty sure my=
 signature with MOK key is OK (verification below), but still when I try to=
 boot the kernel from grub, after selecting the correct entry, I get an err=
or that reads "Loading ... error: bad shim signature." I'm wrapping my head=
 around it and can't find a solution. Why, even though both kernels are sig=
ned with MOK keys, one of them works and the other doesn't?
>>> >> >
>>> >> > Here's info about kernel signatures:
>>> >> >
>>> >> > root@T495:~# sbsign --key /var/lib/shim-signed/mok/MOK.priv --cert=
 /var/lib/shim-signed/mok/MOK.pem /boot/vmlinuz
>>> >> > Image was already signed; adding additional signature
>>> >> >
>>> >> > root@T495:~# sbverify --list /boot/vmlinuz
>>> >> > signature 1
>>> >> > image signature issuers:
>>> >> >  - /C=3DPL/ST=3DPoznan/L=3DPoznan/O=3Dnone/CN=3DSecure Boot Signin=
g/emailAddress=3Dexample@example.com
>>> >> > image signature certificates:
>>> >> >  - subject: /C=3DPL/ST=3Dyes/L=3Dyes/O=3Dnone/CN=3DSecure Boot Sig=
ning/emailAddress=3Dexample@example.com
>>> >> >    issuer:  /C=3DPL/ST=3Dyes/L=3Dyes/O=3Dnone/CN=3DSecure Boot Sig=
ning/emailAddress=3Dexample@example.com
>>> >> > signature 2
>>> >> > image signature issuers:
>>> >> >  - /CN=3Dubuntu Secure Boot Module Signature key
>>> >> > image signature certificates:
>>> >> >  - subject: /CN=3Dubuntu Secure Boot Module Signature key
>>> >> >    issuer:  /CN=3Dubuntu Secure Boot Module Signature key
>>> >> >
>>> >> >
>>> >> > And here about MOK keys:
>>> >> >
>>> >> > root@T495:~# openssl x509 -in /var/lib/shim-signed/mok/MOK.pem -fi=
ngerprint -noout
>>> >> > SHA1 Fingerprint=3D81:A2:93:CB:06:6F:52:BA:D9:E2:39:68:9D:FA:E2:2B=
:0C:95:3C:F7
>>> >> > root@T495:~# mokutil --list-enrolled | grep "81:a2:93"
>>> >> > SHA1 Fingerprint: 81:a2:93:cb:06:6f:52:ba:d9:e2:39:68:9d:fa:e2:2b:=
0c:95:3c:f7
>>> >> >
>>> >> > If there are any docs that help understand that, I'm happy to be r=
edirected there :)
>>> >> >
>>> >> > piontec
>>> >> > _______________________________________________
>>> >> > Grub-devel mailing list
>>> >> > Grub-devel@gnu.org
>>> >> > https://lists.gnu.org/mailman/listinfo/grub-devel
>>> >>
>>> >> _______________________________________________
>>> >> Grub-devel mailing list
>>> >> Grub-devel@gnu.org
>>> >> https://lists.gnu.org/mailman/listinfo/grub-devel
>>> >
>>> > _______________________________________________
>>> > Grub-devel mailing list
>>> > Grub-devel@gnu.org
>>> > https://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

