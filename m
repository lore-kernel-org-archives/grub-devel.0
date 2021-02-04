Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1l7hfK-0007sl-JU
	for mharc-grub-devel@gnu.org; Thu, 04 Feb 2021 11:39:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:40196)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1l7hfI-0007pG-TM
 for grub-devel@gnu.org; Thu, 04 Feb 2021 11:39:33 -0500
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630]:45671)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1l7hfD-0004GN-TU
 for grub-devel@gnu.org; Thu, 04 Feb 2021 11:39:32 -0500
Received: by mail-ej1-x630.google.com with SMTP id b9so6382936ejy.12
 for <grub-devel@gnu.org>; Thu, 04 Feb 2021 08:39:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=sMnXLQfB8a5SUYki0wBHRdEfpfjh4zulVak4zXOy2Wc=;
 b=Z+vqu7ho17LaeGgJWU9FXtupS3j4tSCMKgtupyz3Ov99YhMSvnhPEFUowZeYyqB5yM
 hXribKyfTy0NroH9Asj8PMS+mPkw0QSpUV5LdOo6oY44mX3D4uYck2n1E8sJM7tEKppC
 u9pZoT4BxpjL/7Bj2znIhjvM9iJ0r7IxxMYlBTnuAseQ4Z2nEctZI9W2fNXfKuaupYEU
 KaeXT2etP/vvdVuj5Yz/4NAcAPX5yfJPkUzwfjBLbhOKSrjytBBuHAqyupEIYpWF/qie
 mfPH4X/joEHTyjvN54DtDFLgS/B4q9tKAHR4Si0tHwn3NanYROyvXbzfv0nb/xMTrBWN
 wlkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=sMnXLQfB8a5SUYki0wBHRdEfpfjh4zulVak4zXOy2Wc=;
 b=Kbga7fE2HG6TIEZgypbz/6sDZQaPHac2cs+F4/BqUtktL7wk/sBcajSS/anuzb+XiQ
 k9THWyvpSUu8vkz03AxR7kpAMMOAifiCfusuvw5KqsKO3CpSfOQ2L72xDKvBXlAPVlu3
 kWaBrRy3P5tfh88YdPVd/Uw7YkGRwpbbPrGG7atKAT9AwUZQXxVMnFn3aGU0gy+XWQW0
 i+4yFZUm/5CBmPE6x5CB9qba9T01LODcMpYpvfJs60Gav6yOmLaz65TbzW/m2OROZbR7
 jct5k6zuD40IEkGjJDgj9/GvVtA2vjJPmDHGmeTu4fqLvU4W0vGsBgDoJT6HCjVm1+hl
 8v9Q==
X-Gm-Message-State: AOAM532ESPuQlkaiE5eebcr2uUctkbg43njrykhjrMkeUfNrUfHZUKMb
 w/c0jpcRIUlQQYdo8F6FOZZdUwl7qnUpSdK4f9kf5fJ6
X-Google-Smtp-Source: ABdhPJxZdMO5PRYY8/Gn/p98edHWOiiqmkzVnPieFeMjBa+At/KDO0LjbGREOIeiKoFQ7m+6qX74QMiirbfH7zVO2E4=
X-Received: by 2002:a17:906:d189:: with SMTP id
 c9mr8945437ejz.36.1612456764790; 
 Thu, 04 Feb 2021 08:39:24 -0800 (PST)
MIME-Version: 1.0
References: <5870ccc7-16b7-8fa3-902c-abc5814a8a1a@slint.fr>
 <CABWgujadkzvwTs=LuSDi=TpgE=KTQC=4WJHu+iU18WvMY_K-6A@mail.gmail.com>
 <20210204152339.hrltn4f6jtvddbtf@csclub.uwaterloo.ca>
In-Reply-To: <20210204152339.hrltn4f6jtvddbtf@csclub.uwaterloo.ca>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 4 Feb 2021 17:39:11 +0100
Message-ID: <CAEaD8JNAUy0t9meZNA7GTov=t99CH1Rm9UdXTtPGg5Kpno5Bgg@mail.gmail.com>
Subject: Re: How-to make grub play a sound when it asks a passphrase and/or in
 case of an issue.
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000ae59f705ba85585d"
Received-SPF: pass client-ip=2a00:1450:4864:20::630;
 envelope-from=phcoder@gmail.com; helo=mail-ej1-x630.google.com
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
X-List-Received-Date: Thu, 04 Feb 2021 16:39:33 -0000

--000000000000ae59f705ba85585d
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=87=D1=82, 4 =D1=84=D0=B5=D0=B2=D1=80. 2021 =D0=B3., 16:25 Lennart Soren=
sen <lsorense@csclub.uwaterloo.ca>:

> On Wed, Feb 03, 2021 at 10:54:28PM -0800, Hanson Char wrote:
> > I don't know if Grub currently has any sound or accessibility support.
> How
> > about having a config option to send some ASCII bell characters "\x07" =
to
> > the terminal upon the events that you described?  That would make a
> sound,
> > but far from being a "tune".  Would such a simple solution be good
> enough?
>
> What terminal?  Might work for serial consoles but I suspect most people
> are using VGA and grub has to implement that terminal itself and how to
> play sound becomes very architecture specific.
>
GRUB has following ways to play a sound:
* Sending \x7 to terminal. If you use serial or BIOS terminal it will work.
With GFX terminal it will result in a character instead. Other terminals
the answer varies
* Using play command you can play any sound but it works only on i386-pc
and uses speaker/PIT. Many systems don't have speakers or they are not
connected to motherboards
* Using morse terminal. Same limitations as play command
* Spkmodem. It's not intended for end-user sounds

There's no proper way to hook up sound to described events but there're 2
workarounds:
* Add \x7 to the messages, e.g. through using of .po/.mo translation
* Use morse terminal.
Proper implementation is a feature request

>
> --
> Len Sorensen
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000ae59f705ba85585d
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">=D1=87=D1=82, 4 =D1=84=D0=B5=D0=B2=D1=80. 2021 =D0=B3.=
, 16:25 Lennart Sorensen &lt;<a href=3D"mailto:lsorense@csclub.uwaterloo.ca=
">lsorense@csclub.uwaterloo.ca</a>&gt;:<br></div><blockquote class=3D"gmail=
_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:=
1ex">On Wed, Feb 03, 2021 at 10:54:28PM -0800, Hanson Char wrote:<br>
&gt; I don&#39;t know if Grub currently has any sound or accessibility supp=
ort.=C2=A0 How<br>
&gt; about having a config option to send some ASCII bell characters &quot;=
\x07&quot; to<br>
&gt; the terminal upon the events that you described?=C2=A0 That would make=
 a sound,<br>
&gt; but far from being a &quot;tune&quot;.=C2=A0 Would such a simple solut=
ion be good enough?<br>
<br>
What terminal?=C2=A0 Might work for serial consoles but I suspect most peop=
le<br>
are using VGA and grub has to implement that terminal itself and how to<br>
play sound becomes very architecture specific.<br></blockquote></div></div>=
<div dir=3D"auto">GRUB has following ways to play a sound:</div><div dir=3D=
"auto">* Sending \x7 to terminal. If you use serial or BIOS terminal it wil=
l work. With GFX terminal it will result in a character instead. Other term=
inals the answer varies</div><div dir=3D"auto">* Using play command you can=
 play any sound but it works only on i386-pc and uses speaker/PIT. Many sys=
tems don&#39;t have speakers or they are not connected to motherboards</div=
><div dir=3D"auto">* Using morse terminal. Same limitations as play command=
</div><div dir=3D"auto">* Spkmodem. It&#39;s not intended for end-user soun=
ds</div><div dir=3D"auto"><br></div><div dir=3D"auto">There&#39;s no proper=
 way to hook up sound to described events but there&#39;re 2 workarounds:</=
div><div dir=3D"auto">* Add \x7 to the messages, e.g. through using of .po/=
.mo translation</div><div dir=3D"auto">* Use morse terminal.</div><div dir=
=3D"auto">Proper implementation is a feature request</div><div dir=3D"auto"=
><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"marg=
in:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
-- <br>
Len Sorensen<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--000000000000ae59f705ba85585d--

