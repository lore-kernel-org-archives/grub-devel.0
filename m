Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k5fjM-0003Li-8x
	for mharc-grub-devel@gnu.org; Tue, 11 Aug 2020 21:39:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37834)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hanson.char@gmail.com>)
 id 1k5fjK-0003Kn-ES
 for grub-devel@gnu.org; Tue, 11 Aug 2020 21:39:02 -0400
Received: from mail-vk1-xa35.google.com ([2607:f8b0:4864:20::a35]:39656)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <hanson.char@gmail.com>)
 id 1k5fjF-0004nV-4A
 for grub-devel@gnu.org; Tue, 11 Aug 2020 21:39:02 -0400
Received: by mail-vk1-xa35.google.com with SMTP id q200so171030vke.6
 for <grub-devel@gnu.org>; Tue, 11 Aug 2020 18:38:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=rPcWrvOhudgym20BjAqmdROhbw4eQZYp9hgsLC1cnWA=;
 b=gfFf18HYZIe4S0Ubsl6kbJN7NnJ1L85hx5GYX2K/ZlKoKMjXdq+tRX/MskWmBSLes4
 Y/cskdKrVv5ET1eCI5vUNEIz7mI0gymFNK0Y/qZto8r1LOi0Yv6W0r1Zovz2oCm8X78z
 WC2LlzCxbdwI0JX5csK4qZ1TalsitNHhBmiC3rFq9sts+8IFat3N1ZaePVGl+WG8m0JP
 nkkkGkCBD9fEQZf2vQAwImoDdpvPF9C0i2/l4RwmV5iS/r+sOaA6hTlLPZItkR17piVB
 9C9nPY5xOqTQReLnTqloB+38PYvmLUw96ZyTDmdrTwo57Nxl4v5CoSqRfHsn4qWZ816Y
 z0Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=rPcWrvOhudgym20BjAqmdROhbw4eQZYp9hgsLC1cnWA=;
 b=ksEYGBMZk5sFcf2ryvNd89HFsDypIb/5KXRD2NUcAHN5mDj50Tgpi/gfvK4aQ3vbik
 W4divxicoD/Bjirs2L6D10BKVq3LsfkNWDZ0R+KSXVjcMhddt1IH+7lnCI6KXy8CnYEI
 YapkizgrkCahGGr0NkolmxULQ6vUQNtA/AuUs1/oSFyu7tUpOaAP62mhoqxzSuopsb5C
 2p7+1cCZouVNILSR6tVAe+mX/qEkagvBx1Ql5/8DMr8a8VLr7xxLmLyezPXmb68Hpl3O
 xbdEKtex9z0kbI2/ciL7ApyuV13rEqKbXTVluqQBAcvDpz9rUuZUQBbc36bC6JOokutG
 z/qg==
X-Gm-Message-State: AOAM5326P8bp6dh3TUumSdb6kUh6swaNLZJ1snPccK0C/uOSPqepPa7I
 Y5CEMCqwS+hMreM1n4wLIhbv7kRAQsVjBPFqvVokZqHc
X-Google-Smtp-Source: ABdhPJyqyFejnxW3kzn78hRYbFASg68JlabKsniX9n2WZn84IQoJaQtSt6iOa/hkOvuDvIm0Ajkw1eZURjAAFf8l9gA=
X-Received: by 2002:a1f:2cd0:: with SMTP id s199mr26612987vks.25.1597196335265; 
 Tue, 11 Aug 2020 18:38:55 -0700 (PDT)
MIME-Version: 1.0
References: <CABWguja8VpQneW2Y7FN6Wks-sKEa1kkOamTra7_WEn9ZqfunMQ@mail.gmail.com>
In-Reply-To: <CABWguja8VpQneW2Y7FN6Wks-sKEa1kkOamTra7_WEn9ZqfunMQ@mail.gmail.com>
From: Hanson Char <hanson.char@gmail.com>
Date: Tue, 11 Aug 2020 18:38:44 -0700
Message-ID: <CABWgujYjEKxwKtADM6_xSjBwJTDUxst_UTCEasgZ2xjLozQ-Gw@mail.gmail.com>
Subject: Re: How to enable building tpm.mod into core.img ?
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="000000000000333d0505aca440dd"
Received-SPF: pass client-ip=2607:f8b0:4864:20::a35;
 envelope-from=hanson.char@gmail.com; helo=mail-vk1-xa35.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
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
X-List-Received-Date: Wed, 12 Aug 2020 01:39:02 -0000

--000000000000333d0505aca440dd
Content-Type: text/plain; charset="UTF-8"

Figured it out:

$ ./configure --with-platform=efi --target=x86_64 --prefix=/usr
$ make
$ sudo make install
$ sudo grub-install --modules=tpm

Reboot, then

$ tpm2_pcrread sha256

sha256:
> 0 : 0x900FD2C82E3E2B314AE76C88747BF60B9BC1E6598C2F555E9345F310CCD04449
> 1 : 0xE2ACC183A24C4A4BB4215FFCCEA87BC196956CA0B5FCD216EBD8051988DD8BC7
> 2 : 0x3D458CFE55CC03EA1F443F1562BEEC8DF51C75E14A9FCF9A7234A13F198E7969
> 3 : 0x3D458CFE55CC03EA1F443F1562BEEC8DF51C75E14A9FCF9A7234A13F198E7969
> 4 : 0x4E17504B6469280DBC0182ED50ADE241870AC2DB84061B698B2916F46D09CD47
> 5 : 0x747D7B26332C936176DA03CA20FE39F7C771A8531AF7237967D366FACDF60198
> 6 : 0x3D458CFE55CC03EA1F443F1562BEEC8DF51C75E14A9FCF9A7234A13F198E7969
> 7 : 0x65CAF8DD1E0EA7A6347B635D2B379C93B9A1351EDC2AFC3ECDA700E534EB3068
> 8 : 0xC52158AD666784746FCA3DA5F82DB9102EEBA555870218BEDD12911587A1D618
> 9 : 0x807D6E0F5E48441CD163AE8AB963E96295A99869BA99BCA91A650A0AE2DABF0F
> 10: 0x6F8DC9F3CDA1247B4CC05466F6C8396CEA0A66FC9D104D3E83CF78A7BCC3ADA8

...





On Tue, Aug 11, 2020 at 5:37 PM Hanson Char <hanson.char@gmail.com> wrote:

> Hi,
>
> The tpm module included in grub 2.04 doesn't seem to be installed/loaded
> by default.  How can I configure it such that it can be built and included
> into the core.img?
>
> Or is the tpm module ready for general use yet?
>
> Regards,
> Hanson
>

--000000000000333d0505aca440dd
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Figured it out:<div><br></div><div>$ ./configure --with-pl=
atform=3Defi --target=3Dx86_64 --prefix=3D/usr<br>$ make<br>$ sudo make ins=
tall<br>$ sudo grub-install --modules=3Dtpm<br><br></div><div>Reboot, then<=
/div><div><br></div><div>$ tpm2_pcrread sha256</div><div><br></div><div><bl=
ockquote style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,20=
4,204);padding-left:1ex" class=3D"gmail_quote">sha256:<br>  0 : 0x900FD2C82=
E3E2B314AE76C88747BF60B9BC1E6598C2F555E9345F310CCD04449<br>  1 : 0xE2ACC183=
A24C4A4BB4215FFCCEA87BC196956CA0B5FCD216EBD8051988DD8BC7<br>  2 : 0x3D458CF=
E55CC03EA1F443F1562BEEC8DF51C75E14A9FCF9A7234A13F198E7969<br>  3 : 0x3D458C=
FE55CC03EA1F443F1562BEEC8DF51C75E14A9FCF9A7234A13F198E7969<br>  4 : 0x4E175=
04B6469280DBC0182ED50ADE241870AC2DB84061B698B2916F46D09CD47<br>  5 : 0x747D=
7B26332C936176DA03CA20FE39F7C771A8531AF7237967D366FACDF60198<br>  6 : 0x3D4=
58CFE55CC03EA1F443F1562BEEC8DF51C75E14A9FCF9A7234A13F198E7969<br>  7 : 0x65=
CAF8DD1E0EA7A6347B635D2B379C93B9A1351EDC2AFC3ECDA700E534EB3068<br>  8 : 0xC=
52158AD666784746FCA3DA5F82DB9102EEBA555870218BEDD12911587A1D618<br>  9 : 0x=
807D6E0F5E48441CD163AE8AB963E96295A99869BA99BCA91A650A0AE2DABF0F<br>  10: 0=
x6F8DC9F3CDA1247B4CC05466F6C8396CEA0A66FC9D104D3E83CF78A7BCC3ADA8</blockquo=
te><div>...=C2=A0</div><pre class=3D"gmail-c-mrkdwn__pre" style=3D"box-sizi=
ng:inherit;margin-top:4px;margin-bottom:4px;padding:8px;font-size:12px;line=
-height:1.50001;font-variant-ligatures:none;white-space:pre-wrap;word-break=
:normal;border-radius:4px;color:rgb(29,28,29);font-family:Monaco,Menlo,Cons=
olas,&quot;Courier New&quot;,monospace"><br></pre></div><div><br></div><div=
><br></div></div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"g=
mail_attr">On Tue, Aug 11, 2020 at 5:37 PM Hanson Char &lt;<a href=3D"mailt=
o:hanson.char@gmail.com">hanson.char@gmail.com</a>&gt; wrote:<br></div><blo=
ckquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left=
:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"ltr">Hi,<div><br>=
</div><div>The tpm module included in grub 2.04 doesn&#39;t seem to be inst=
alled/loaded by default.=C2=A0 How can I configure it such that it can be b=
uilt and included into the core.img?</div><div><br></div><div>Or is the tpm=
 module ready for general use yet?</div><div><br></div><div>Regards,</div><=
div>Hanson</div></div>
</blockquote></div>

--000000000000333d0505aca440dd--

