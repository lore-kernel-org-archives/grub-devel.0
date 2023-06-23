Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qCh7F-00080x-0s
	for mharc-grub-devel@gnu.org; Fri, 23 Jun 2023 09:46:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1qCh7C-00080d-EO
 for grub-devel@gnu.org; Fri, 23 Jun 2023 09:46:18 -0400
Received: from mail-il1-x12f.google.com ([2607:f8b0:4864:20::12f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1qCh7A-0005fB-Be
 for grub-devel@gnu.org; Fri, 23 Jun 2023 09:46:18 -0400
Received: by mail-il1-x12f.google.com with SMTP id
 e9e14a558f8ab-3411ea25025so710135ab.1
 for <grub-devel@gnu.org>; Fri, 23 Jun 2023 06:46:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20221208; t=1687527973; x=1690119973;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=TW7JQbJBycHRXXaOZL6lYzsipwBuX/zGFIBKy51A2J0=;
 b=T0oahw0b7OLck/g/btDcfenoYqpXA8iHsmQAUZK6vJF+cNSsS7tNideS6pqVdFrqWN
 j6+tpzbMo+BnUGz3X02jUftN4HfOlWCq8wMNLAZdBEn1SBRZBDFuW8hCvr/YbHxVrRTj
 xBDFXf99aKghY8n6wQvoMG+8teWTivFKdvu91YUdw8sew2j828bK0L667y8yxECznwaB
 7ZJ70/SXCIVmDDap9/Fhd6yrfchQNgr7FoG9mPTLOJVTrBfQQU3WkcVQ8fltLfkQ1IQw
 Pkz8UWsUzXYmuIYTW7TF0EfbbAvk5Bin4kyEOyInn25fsyP5O40s1GwOeRuR/J7Q8fWf
 DTGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1687527973; x=1690119973;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=TW7JQbJBycHRXXaOZL6lYzsipwBuX/zGFIBKy51A2J0=;
 b=CENxC5TomCezeqmf6LwITpADks2l6BRNH4a7diHu8XHlwdapkK3gm1aZRz427qadhf
 vLxjQEjMYTrwL80wdq9o0rUfwqvGME8nD0NCdv2kRstClI7Cl2bQa5XrC/zd5QEVEAYv
 JlkxX1Q2KCEhAT9NSHMwnhcoBAiFGzT1mHQ4xdYwdwenflk5+usCXAU80T1Gu89Lhf+M
 tj+1x0/LueyFO42WAsl6/8PEs4mvaKPb6yrsMqWJGl24AEB/zzeQM5Yub/EAaV8oJKPI
 PloarJIlQaBwpbY98anJe6fFf1ZciPVPdKsVVv0nB2bLQXHGAtxiPolSsand6BsVDtyv
 2oSw==
X-Gm-Message-State: AC+VfDzSIiDUZWM7WPO8q66fT4jipxKx2mJXqza68Xp4Xyb/nOcFI2Yb
 A/WLlddZnYkP5LTIdl4OjLgmTCaaYsTsTnPJCWM=
X-Google-Smtp-Source: ACHHUZ7DxYfp3EZLnWp8QgythpLVFXk6BOK2+trlV9gyXUASpIy1i+H4OSXfXd9p8Mlq0Ygohn7N08rHsEGex7u5zZc=
X-Received: by 2002:a05:6602:2acb:b0:77e:23a7:c9eb with SMTP id
 m11-20020a0566022acb00b0077e23a7c9ebmr7524747iov.0.1687527973258; Fri, 23 Jun
 2023 06:46:13 -0700 (PDT)
MIME-Version: 1.0
References: <CAHfPjO9XLrVO-rDtdxN2MwwuruZ7dg3OsSFSeo8p6JRiAxJwxg@mail.gmail.com>
 <CAHfPjO8Lenvw9OmHQWVfT9BQei2GqJn8z0WH+nN28rWC+kgduA@mail.gmail.com>
 <CAHfPjO_DDmgyA33+3ie97+Bw+dCSL_k7AwSsgW=etSV7AS2kNQ@mail.gmail.com>
 <CAMj1kXGy70WSX3ZMbNAq2gsKGmPEOESOVYONQ=EyU1nwoQNK2w@mail.gmail.com>
In-Reply-To: <CAMj1kXGy70WSX3ZMbNAq2gsKGmPEOESOVYONQ=EyU1nwoQNK2w@mail.gmail.com>
From: Tobias Powalowski <tobias.powalowski@googlemail.com>
Date: Fri, 23 Jun 2023 15:46:01 +0200
Message-ID: <CAHfPjO8VARZrHfsizmWk_jJnRE8hZENhaxSxL26P4Y=T=rgzjA@mail.gmail.com>
Subject: Re: Bad shim signature on kernel loading with patchset from
 25.05.2023 and up
To: Ard Biesheuvel <ardb@kernel.org>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: multipart/alternative; boundary="000000000000650bbb05fecc39d2"
Received-SPF: pass client-ip=2607:f8b0:4864:20::12f;
 envelope-from=tobias.powalowski@googlemail.com; helo=mail-il1-x12f.google.com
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
X-List-Received-Date: Fri, 23 Jun 2023 13:46:18 -0000

--000000000000650bbb05fecc39d2
Content-Type: text/plain; charset="UTF-8"

Am Fr., 23. Juni 2023 um 15:41 Uhr schrieb Ard Biesheuvel <ardb@kernel.org>:

> On Thu, 22 Jun 2023 at 11:41, Tobias Powalowski
> <tobias.powalowski@googlemail.com> wrote:
> >
> > Hi tackled it down to this commit:
> >
> https://git.savannah.gnu.org/cgit/grub.git/commit/?id=6a080b9cde0be5d08b71daf17a806067e32fc13f
> > starting with this commit shim verification fails for kernel hash with
> bad shim verification and makes Secure Boot impossible.
>
> Could you elaborate on your setup? How are you signing and
> authenticating the kernel image?
>
> GRUB calls LoadImage/StartImage, and these calls will be intercepted
> by shim to implement its own authentication. The expectation here is
> that the kernel's PE image is signed with a MOK key.
>
Hi,
here is  how it worked before:
Add the kernel and grub hashes through MOK manager. After adding those grub
was able to boot the hashed kernel.
On the installation medium I cannot expect someone already has a MOK
certificate, though hashes needs to be used in first place.
greetings
tpowa

-- 
Tobias Powalowski
Arch Linux Developer & Package Maintainer (tpowa)
https://www.archlinux.org <http://www.archlinux.org>
tpowa@archlinux.org
Archboot Developer
https://archboot.com

--000000000000650bbb05fecc39d2
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote">=
<div dir=3D"ltr" class=3D"gmail_attr">Am Fr., 23. Juni 2023 um 15:41=C2=A0U=
hr schrieb Ard Biesheuvel &lt;<a href=3D"mailto:ardb@kernel.org">ardb@kerne=
l.org</a>&gt;:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0=
px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">O=
n Thu, 22 Jun 2023 at 11:41, Tobias Powalowski<br>
&lt;<a href=3D"mailto:tobias.powalowski@googlemail.com" target=3D"_blank">t=
obias.powalowski@googlemail.com</a>&gt; wrote:<br>
&gt;<br>
&gt; Hi tackled it down to this commit:<br>
&gt; <a href=3D"https://git.savannah.gnu.org/cgit/grub.git/commit/?id=3D6a0=
80b9cde0be5d08b71daf17a806067e32fc13f" rel=3D"noreferrer" target=3D"_blank"=
>https://git.savannah.gnu.org/cgit/grub.git/commit/?id=3D6a080b9cde0be5d08b=
71daf17a806067e32fc13f</a><br>
&gt; starting with this commit shim verification fails for kernel hash with=
 bad shim verification and makes Secure Boot impossible.<br>
<br>
Could you elaborate on your setup? How are you signing and<br>
authenticating the kernel image?<br>
<br>
GRUB calls LoadImage/StartImage, and these calls will be intercepted<br>
by shim to implement its own authentication. The expectation here is<br>
that the kernel&#39;s PE image is signed with a MOK key.<br>
</blockquote></div>Hi,<div>here is=C2=A0 how it worked before:</div><div>Ad=
d the kernel and grub hashes through MOK manager. After adding those grub w=
as able to boot the hashed kernel.</div><div>On the installation medium I c=
annot expect someone already has a MOK certificate, though hashes needs to =
be used in first place.</div><div>greetings</div><div>tpowa<br clear=3D"all=
"><div><br></div><span class=3D"gmail_signature_prefix">-- </span><br><div =
dir=3D"ltr" class=3D"gmail_signature"><div dir=3D"ltr">Tobias Powalowski<di=
v>Arch Linux Developer &amp; Package Maintainer (tpowa)</div><div><a href=
=3D"http://www.archlinux.org" target=3D"_blank">https://www.archlinux.org</=
a></div><div><a href=3D"mailto:tpowa@archlinux.org" target=3D"_blank">tpowa=
@archlinux.org</a></div><div>Archboot Developer</div><div><a href=3D"https:=
//archboot.com" target=3D"_blank">https://archboot.com</a></div><div><br></=
div></div></div></div></div>

--000000000000650bbb05fecc39d2--

