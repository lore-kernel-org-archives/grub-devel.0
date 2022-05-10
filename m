Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1noR5m-000749-Qf
	for mharc-grub-devel@gnu.org; Tue, 10 May 2022 10:44:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:47072)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dimitri.ledkov@canonical.com>)
 id 1noR5l-00073X-Ew
 for grub-devel@gnu.org; Tue, 10 May 2022 10:44:01 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123]:60026)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dimitri.ledkov@canonical.com>)
 id 1noR5i-0005Di-Q3
 for grub-devel@gnu.org; Tue, 10 May 2022 10:44:01 -0400
Received: from mail-io1-f72.google.com (mail-io1-f72.google.com
 [209.85.166.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 2669D3F1B4
 for <grub-devel@gnu.org>; Tue, 10 May 2022 14:43:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1652193836;
 bh=JIRVDR5ctqN9Zc4WrdfUw+AAILfVimpos8F+PbdMbs4=;
 h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
 To:Content-Type;
 b=qFXb/ImzfvFtkDwj3/AONgU3XycFfRy2CBYmKeAg+n11c9BhvsjvNn8hgXb1IBWIp
 ASdDA99ShSSMtnCHY/ZqquO3fZ8N++w657xD6i+BxU9TiQvHPAwvgfc31y5EY4SuCv
 HDDvdISQLtieWiRxVZEh9Gfep86EcDJgmlsSlrz3QniMmRWIhuP03zskB1LzmkyDkw
 Lhu8QUOZGm6gq8FuiwCAotVpdrmqnvFlRs/S/o3+IO3zo2VGT+/op2zEaSZOpsOU6d
 18+6MaDgRoxqdwTepR4E3xahTlfxdtCEgQcOrd2J3sxRNXQ5OK7e1goHMBJGRnvJGp
 xCecWunuJlESQ==
Received: by mail-io1-f72.google.com with SMTP id
 u18-20020a5d8712000000b0064c7a7c497aso11970567iom.18
 for <grub-devel@gnu.org>; Tue, 10 May 2022 07:43:56 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:content-transfer-encoding;
 bh=JIRVDR5ctqN9Zc4WrdfUw+AAILfVimpos8F+PbdMbs4=;
 b=OKZfRvJlmsjf3lcfj4m/nIBW2n+rXAVlWWKCcG7C4GcxZLU3benz2we6a4jj7PSzqh
 yN9Pe6oUfx46ixt9SmHWTLHD+dAH2zjXrzuqtyHnzOxsqMFvyTLtAwIc9pkae841h8fQ
 9ayFPqiBjaHSLP4DIFy1cOJVHxd1ntT33Qf+AoBr4uT9t45S/u/6bXNVsWU1DUAU6JH0
 C2OfLL6OpMqRFVMghUB7Kh7hgYDkP6Otb5siqwNz87GnxQ9rro841vjdwWittcFkhEK7
 vAhVjFBazDtoYi52Qvot86qe6Eo8Bjor1RoGs96fI+aGhCb9OURL5Jp4gvcZgdH8Zj4T
 Adlw==
X-Gm-Message-State: AOAM531ZcPnHDhtlx+kAZSCiEjmprW6W17UhHwbjzitrZXc7KG1gZl+j
 ECKhKo2t9PK3IQ3Way8/EFuf5YH5hpZ8VBfk79BtV/Kcro7qtJPSWw3XSoy87giZfLHQrtqIS6w
 5XqlBZqBKxSfy4ZhwnaW1GkPeq8QJSoc0sIA6CyEhsXtl
X-Received: by 2002:a05:6e02:1c4a:b0:2cd:feea:d696 with SMTP id
 d10-20020a056e021c4a00b002cdfeead696mr9021986ilg.277.1652193834611; 
 Tue, 10 May 2022 07:43:54 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJzDmxXzKUu17wqjwG1pskHal1DNMLbkwkXmONIfpHZjNgdzrNmgMgXCf5ddD3ihqEgnJqQlx3cjcK3Ejwtn4nA=
X-Received: by 2002:a05:6e02:1c4a:b0:2cd:feea:d696 with SMTP id
 d10-20020a056e021c4a00b002cdfeead696mr9021976ilg.277.1652193834239; Tue, 10
 May 2022 07:43:54 -0700 (PDT)
MIME-Version: 1.0
References: <CAC9BVySvh2OaR4EFMLRBJaJWWaaPCpPXTkefX2xeT8_X5P0uYA@mail.gmail.com>
 <CADWks+ZaM8bh1eSC-D=8Fj59mY35E8=MN+tztE6yTrotdWXDBg@mail.gmail.com>
 <CAC9BVyRUyC30TEnm9aaemxZ+tvXdgitxa+shhOVOFCbK5S36OA@mail.gmail.com>
In-Reply-To: <CAC9BVyRUyC30TEnm9aaemxZ+tvXdgitxa+shhOVOFCbK5S36OA@mail.gmail.com>
From: Dimitri John Ledkov <dimitri.ledkov@canonical.com>
Date: Tue, 10 May 2022 15:43:18 +0100
Message-ID: <CADWks+ZTPp3XV_t1+2ghegHyd09NJx3jFG43848oF+x0OO03iQ@mail.gmail.com>
Subject: Re: Can't find a solution to a failed secure boot kernel loading
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=dimitri.ledkov@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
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
X-List-Received-Date: Tue, 10 May 2022 14:44:01 -0000

On Tue, 10 May 2022 at 15:07, =C5=81ukasz Pi=C4=85tkowski <piontec@gmail.co=
m> wrote:
>
> What I'm trying to do is to sign a mainline kernel built by ubuntu (https=
://kernel.ubuntu.com/~kernel-ppa/mainline/) with my private key, that is al=
ready enrolled to MOK, and boot it with Secure Boot.
>
> > the MOK key as generated by Ubuntu/Debian tooling, creates a signing ce=
rtificate that self-limits itself to only support Kernel Module signing.
>
> OK, that explains why the key in `/var/lib/shim-signed/mok` doesn't work.=
 Still, I have created my own key as well (listed below for inspection, it =
has code signing extension), enrolled that key in MOK and signed the ubuntu=
 mainline kernel (the kernel I'm trying to boot) with it. The result is exa=
ctly the same. I was using exactly the same procedure a few ubuntu editions=
 back and it was definitely working. From what I learned so far, this might=
 be related to the BootHole bug (https://cve.mitre.org/cgi-bin/cvename.cgi?=
name=3DCVE-2020-10713) that was fixed some time ago.
>
> My generated key is:
>
> root@T495:~/mok# openssl x509 -in MOK.pem -text -noout
> Certificate:
>     Data:
>         Version: 3 (0x2)
>         Serial Number:
>             42:61:86:b2:29:3d:ca:eb:98:87:ae:3d:74:95:c7:f2:63:8f:8a:3b
>         Signature Algorithm: sha256WithRSAEncryption
>         Issuer: C =3D PL, ST =3D Poznan, L =3D Poznan, O =3D none, CN =3D=
 Secure Boot Signing, emailAddress =3D example@example.com
>         Validity
>             Not Before: Feb 18 19:28:16 2020 GMT
>             Not After : Jan 25 19:28:16 2120 GMT
>         Subject: C =3D PL, ST =3D Poznan, L =3D Poznan, O =3D none, CN =
=3D Secure Boot Signing, emailAddress =3D example@example.com
>         Subject Public Key Info:
>             Public Key Algorithm: rsaEncryption
>                 Public-Key: (2048 bit)
>                 Modulus: [cut]
>                 Exponent: 65537 (0x10001)
>         X509v3 extensions:
>             X509v3 Subject Key Identifier:
>                 EC:57:4E:BD:DC:1A:CF:B4:55:16:4A:CE:CB:E4:9E:44:5C:C4:63:=
F6
>             X509v3 Authority Key Identifier:
>                 EC:57:4E:BD:DC:1A:CF:B4:55:16:4A:CE:CB:E4:9E:44:5C:C4:63:=
F6
>             X509v3 Basic Constraints: critical
>                 CA:FALSE
>             X509v3 Extended Key Usage:
>                 Code Signing, 1.3.6.1.4.1.311.10.3.6, 1.3.6.1.4.1.2312.16=
.1.2

This is bad... certs that have 1.3.6.1.4.1.2312.16.1.2 cannot be used
to sign kernels.

Your cert must _not_ have 1.3.6.1.4.1.2312.16.1.2 EKU set on it.

You cannot use the same certificate to sign both kernel and modules.

>             Netscape Comment:
>                 OpenSSL Generated Certificate
>     Signature Algorithm: sha256WithRSAEncryption
>     Signature Value: [cut]
>
> On Tue, May 10, 2022 at 3:26 PM Dimitri John Ledkov <dimitri.ledkov@canon=
ical.com> wrote:
>>
>> the MOK key as generated by Ubuntu/Debian tooling, creates a signing
>> certificate that self-limits itself to only support Kernel Module
>> signing.
>> Signatures made by such certificate, are not trusted by shim for the
>> purpose of code signing of bootloaders (i.e. grub) or kernels (i.e.
>> linux).
>> I also responded this on stackoverflow.
>>
>> The automatically generated MOK key is only usable to sign kernel
>> modules, i.e. self-built DKMS modules.
>>
>> --
>> okurrr,
>>
>> Dimitri
>>
>> On Tue, 10 May 2022 at 11:33, =C5=81ukasz Pi=C4=85tkowski <piontec@gmail=
.com> wrote:
>> >
>> > Hi everyone - I'm new here!
>> >
>> > Sorry for going with my problem directly to the grub-devel maling list=
, but I'm pretty sure my problem is GRUB related. Still, I've spent some ho=
urs trying to find a solution on the Internet and I failed :( So, here it c=
omes - if anyone has time to explain my problem to a layman, it would be aw=
esome. Even better, if you can maybe answer here on stackoverflow, where it=
 can be easier to find, I believe (https://unix.stackexchange.com/questions=
/701612/cant-load-self-signed-kernel-with-secure-boot-on-bad-shim-signature=
).
>> >
>> > I'm running ubuntu with Secure Boot on. Everything works fine when I u=
se a kernel that comes packaged from cannonical. Still, I have issues runni=
ng a self-signed kernel (this is actually an externally built kernel, that =
I have verified and want to use for my own machine). I'm pretty sure my sig=
nature with MOK key is OK (verification below), but still when I try to boo=
t the kernel from grub, after selecting the correct entry, I get an error t=
hat reads "Loading ... error: bad shim signature." I'm wrapping my head aro=
und it and can't find a solution. Why, even though both kernels are signed =
with MOK keys, one of them works and the other doesn't?
>> >
>> > Here's info about kernel signatures:
>> >
>> > root@T495:~# sbsign --key /var/lib/shim-signed/mok/MOK.priv --cert /va=
r/lib/shim-signed/mok/MOK.pem /boot/vmlinuz
>> > Image was already signed; adding additional signature
>> >
>> > root@T495:~# sbverify --list /boot/vmlinuz
>> > signature 1
>> > image signature issuers:
>> >  - /C=3DPL/ST=3DPoznan/L=3DPoznan/O=3Dnone/CN=3DSecure Boot Signing/em=
ailAddress=3Dexample@example.com
>> > image signature certificates:
>> >  - subject: /C=3DPL/ST=3Dyes/L=3Dyes/O=3Dnone/CN=3DSecure Boot Signing=
/emailAddress=3Dexample@example.com
>> >    issuer:  /C=3DPL/ST=3Dyes/L=3Dyes/O=3Dnone/CN=3DSecure Boot Signing=
/emailAddress=3Dexample@example.com
>> > signature 2
>> > image signature issuers:
>> >  - /CN=3Dubuntu Secure Boot Module Signature key
>> > image signature certificates:
>> >  - subject: /CN=3Dubuntu Secure Boot Module Signature key
>> >    issuer:  /CN=3Dubuntu Secure Boot Module Signature key
>> >
>> >
>> > And here about MOK keys:
>> >
>> > root@T495:~# openssl x509 -in /var/lib/shim-signed/mok/MOK.pem -finger=
print -noout
>> > SHA1 Fingerprint=3D81:A2:93:CB:06:6F:52:BA:D9:E2:39:68:9D:FA:E2:2B:0C:=
95:3C:F7
>> > root@T495:~# mokutil --list-enrolled | grep "81:a2:93"
>> > SHA1 Fingerprint: 81:a2:93:cb:06:6f:52:ba:d9:e2:39:68:9d:fa:e2:2b:0c:9=
5:3c:f7
>> >
>> > If there are any docs that help understand that, I'm happy to be redir=
ected there :)
>> >
>> > piontec
>> > _______________________________________________
>> > Grub-devel mailing list
>> > Grub-devel@gnu.org
>> > https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

