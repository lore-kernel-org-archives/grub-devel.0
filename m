Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lKoJN-0004fR-Gi
	for mharc-grub-devel@gnu.org; Fri, 12 Mar 2021 15:23:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:51890)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1lKoJJ-0004eZ-2Z
 for grub-devel@gnu.org; Fri, 12 Mar 2021 15:23:01 -0500
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635]:34756)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1lKoJF-0004dY-Ch
 for grub-devel@gnu.org; Fri, 12 Mar 2021 15:23:00 -0500
Received: by mail-ej1-x635.google.com with SMTP id si25so35904ejb.1
 for <grub-devel@gnu.org>; Fri, 12 Mar 2021 12:22:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=KTkOlaeCSdnAsXiW2g8aWcR3eV1Lq87n+35hsVxfDtY=;
 b=QH3EpiorzT04gSrZPMZLgObsATyl8qPDro7NgXUmje+oerjfEt9hoFpYsHvyz0EmRa
 g0QNzvhpZ5sjYkgUrnci8ALb4XAe/PT2sP6LG3mNXmiLRQdukKWUKeYdPDdseEi4LrCi
 olwCZ8UBfI1lNUT3/iMA5rg0B+tCEr2Zj+PYdgGpWjCKWk1mRnNFiPu9dCN+q5cR7sTV
 wOjnoakzf8DTindGMi6yxhPL/mgjDPHvuR6YjXuffBIP8uGyVVQHCvxWpUA4ejoA3VKI
 tL6K4fgiTvp7LoRAGv0wXyUlToqVbGpOD3OOjI07xQO57HDDRsbIiF13F9mdqdAeB6XF
 yy3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=KTkOlaeCSdnAsXiW2g8aWcR3eV1Lq87n+35hsVxfDtY=;
 b=IhWv51gJyUFE3przlpm5Gl+dlmOxikus5bXyA0XjlGc9TkaJNluA7PMqobaOFIzuaW
 sSFwfg1NEQsLoUQINwKmBG7ZMRquIpE0r1NCP/uRGeeqqy8JrjX03/16MiIfRrfkMkIq
 iIa3rjTQUIl7phZEMhYTDBUe/Bb399HvH87KE3nMIQXu9qcguwn1oln/Lbrg2WD6evbJ
 2OaFf+sffZix7mEOCcqRcDQrVWopOikmhwN51vRocvH7ZimXt97cqvlLhLHO5scAj8UY
 i071Qu1CPSknlsQ7Xa3ghznt1jzhZgOZDrRzbWFDIc+r+ROm7pKhuW4LSCV556RwR96P
 I3Uw==
X-Gm-Message-State: AOAM532An6LCW6WgjyXiSeL5Z1ZsfilhqsnyvMmHN+lciZF1XWkgraDg
 mUK8HrR0zp1YCddsnnUXj1gO4r/AbIfQB3RyJ+scPG/PpwM=
X-Google-Smtp-Source: ABdhPJz2wfge97eqQXMTOLkpMxefkclvS4dnmwiOQjxQeSiKrsLsFhwuwD/+wrUdd2abL5Y+7vb4Rs5ag6tYC3UwDGE=
X-Received: by 2002:a17:906:12db:: with SMTP id
 l27mr10384325ejb.500.1615580575817; 
 Fri, 12 Mar 2021 12:22:55 -0800 (PST)
MIME-Version: 1.0
References: <20210312195745.42xh57cmbk5lxspd@tomti.i.net-space.pl>
In-Reply-To: <20210312195745.42xh57cmbk5lxspd@tomti.i.net-space.pl>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 12 Mar 2021 21:22:42 +0100
Message-ID: <CAEaD8JP_--7emiB9V3u7+mNikYm8cAxZ=UAiST3FJtFLwfYOPw@mail.gmail.com>
Subject: Re: GRUB 2.06~rc1 released
To: The development of GNU GRUB <grub-devel@gnu.org>,
 coordinator@translationproject.org
Content-Type: multipart/alternative; boundary="00000000000053e4be05bd5caaa8"
Received-SPF: pass client-ip=2a00:1450:4864:20::635;
 envelope-from=phcoder@gmail.com; helo=mail-ej1-x635.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 12 Mar 2021 20:23:01 -0000

--00000000000053e4be05bd5caaa8
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Erwin, can you upload new pot file please?

Le ven. 12 mars 2021 =C3=A0 21:02, Daniel Kiper <daniel.kiper@oracle.com> a
=C3=A9crit :

> Hi all,
>
> The GRUB maintainers are proud to announce the GRUB 2.06~rc1 that has
> been just released.
>
> We would like to thank all the people who have contributed to the project=
.
>
> The tarball is available at
> https://alpha.gnu.org/gnu/grub/grub-2.06~rc1.tar.xz
> and its signature at
> https://alpha.gnu.org/gnu/grub/grub-2.06~rc1.tar.xz.sig
>
> Release is signed with the following fingerprint:
>   BE5C 2320 9ACD DACE B20D  B0A2 8C81 89F1 988C 2166
>
> It's also available as a signed grub-2.06-rc1 tag in official git
> repository.
>
> If you do not have xz support alternatively you may consider file
> https://alpha.gnu.org/gnu/grub/grub-2.06~rc1.tar.gz and its signature at
> https://alpha.gnu.org/gnu/grub/grub-2.06~rc1.tar.gz.sig
>
> If you want a binary version for Windows (i386-pc, i386-efi and x86_64-ef=
i
> flavors) it is available under
> https://alpha.gnu.org/gnu/grub/grub-2.06~rc1-for-windows.zip
> and its signature at
> https://alpha.gnu.org/gnu/grub/grub-2.06~rc1-for-windows.zip.sig
>
> Translators can use http://alpha.gnu.org/pub/gnu/grub/grub-2.06~rc1.pot
> for translation.
> The pot signature is available at
> http://alpha.gnu.org/pub/gnu/grub/grub-2.06~rc1.pot.sig
>
> Please test this release candidate. If we do not spot major issues we are
> going
> to release 2.06 in a month or so.
>
> In the meantime we will be looking mostly at the patches fixing tests and
> documentation posted on grub-devel up until now. If time allows we will
> also be
> looking at the patches which introduces new interesting features which
> should be
> merged after 2.06 official release.
>
> Have a nice weekend,
>
> Daniel
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000053e4be05bd5caaa8
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Erwin, can you upload new pot file please?</div><br><div =
class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">Le ven. 12 mars=
 2021 =C3=A0 21:02, Daniel Kiper &lt;<a href=3D"mailto:daniel.kiper@oracle.=
com">daniel.kiper@oracle.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquo=
te class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc so=
lid;padding-left:1ex">Hi all,<br>
<br>
The GRUB maintainers are proud to announce the GRUB 2.06~rc1 that has<br>
been just released.<br>
<br>
We would like to thank all the people who have contributed to the project.<=
br>
<br>
The tarball is available at <a href=3D"https://alpha.gnu.org/gnu/grub/grub-=
2.06~rc1.tar.xz" rel=3D"noreferrer noreferrer" target=3D"_blank">https://al=
pha.gnu.org/gnu/grub/grub-2.06~rc1.tar.xz</a><br>
and its signature at <a href=3D"https://alpha.gnu.org/gnu/grub/grub-2.06~rc=
1.tar.xz.sig" rel=3D"noreferrer noreferrer" target=3D"_blank">https://alpha=
.gnu.org/gnu/grub/grub-2.06~rc1.tar.xz.sig</a><br>
<br>
Release is signed with the following fingerprint:<br>
=C2=A0 BE5C 2320 9ACD DACE B20D=C2=A0 B0A2 8C81 89F1 988C 2166<br>
<br>
It&#39;s also available as a signed grub-2.06-rc1 tag in official git repos=
itory.<br>
<br>
If you do not have xz support alternatively you may consider file<br>
<a href=3D"https://alpha.gnu.org/gnu/grub/grub-2.06~rc1.tar.gz" rel=3D"nore=
ferrer noreferrer" target=3D"_blank">https://alpha.gnu.org/gnu/grub/grub-2.=
06~rc1.tar.gz</a> and its signature at<br>
<a href=3D"https://alpha.gnu.org/gnu/grub/grub-2.06~rc1.tar.gz.sig" rel=3D"=
noreferrer noreferrer" target=3D"_blank">https://alpha.gnu.org/gnu/grub/gru=
b-2.06~rc1.tar.gz.sig</a><br>
<br>
If you want a binary version for Windows (i386-pc, i386-efi and x86_64-efi<=
br>
flavors) it is available under <a href=3D"https://alpha.gnu.org/gnu/grub/gr=
ub-2.06~rc1-for-windows.zip" rel=3D"noreferrer noreferrer" target=3D"_blank=
">https://alpha.gnu.org/gnu/grub/grub-2.06~rc1-for-windows.zip</a><br>
and its signature at <a href=3D"https://alpha.gnu.org/gnu/grub/grub-2.06~rc=
1-for-windows.zip.sig" rel=3D"noreferrer noreferrer" target=3D"_blank">http=
s://alpha.gnu.org/gnu/grub/grub-2.06~rc1-for-windows.zip.sig</a><br>
<br>
Translators can use <a href=3D"http://alpha.gnu.org/pub/gnu/grub/grub-2.06~=
rc1.pot" rel=3D"noreferrer noreferrer" target=3D"_blank">http://alpha.gnu.o=
rg/pub/gnu/grub/grub-2.06~rc1.pot</a> for translation.<br>
The pot signature is available at <a href=3D"http://alpha.gnu.org/pub/gnu/g=
rub/grub-2.06~rc1.pot.sig" rel=3D"noreferrer noreferrer" target=3D"_blank">=
http://alpha.gnu.org/pub/gnu/grub/grub-2.06~rc1.pot.sig</a><br>
<br>
Please test this release candidate. If we do not spot major issues we are g=
oing<br>
to release 2.06 in a month or so.<br>
<br>
In the meantime we will be looking mostly at the patches fixing tests and<b=
r>
documentation posted on grub-devel up until now. If time allows we will als=
o be<br>
looking at the patches which introduces new interesting features which shou=
ld be<br>
merged after 2.06 official release.<br>
<br>
Have a nice weekend,<br>
<br>
Daniel<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--00000000000053e4be05bd5caaa8--

