Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kAwgF-00047g-Gv
	for mharc-grub-devel@gnu.org; Wed, 26 Aug 2020 10:45:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48740)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <arindamkhan2003@gmail.com>)
 id 1kAwgD-00045y-MK
 for grub-devel@gnu.org; Wed, 26 Aug 2020 10:45:37 -0400
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629]:44162)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <arindamkhan2003@gmail.com>)
 id 1kAwgB-0007O0-TH
 for grub-devel@gnu.org; Wed, 26 Aug 2020 10:45:37 -0400
Received: by mail-ej1-x629.google.com with SMTP id bo3so3200772ejb.11
 for <grub-devel@gnu.org>; Wed, 26 Aug 2020 07:45:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=8NbBZ0/hPYivC/iLzWMYRkLvzqCbd6dEP+FUhe+nOqc=;
 b=JyK65XRBz6EPIfe8+y+5NJ69N9M4vprdqezmxIuCkihNiSMtI465Cn64TRWUWpNSlh
 Vvsnxyc/97SWIGcWWLF/h1YMfqImRg4IbfJlZ7wOek5zrIGjGJLoBJELZh7OecIUgqZu
 nUqoBjHWt219L8XkNIhxaDA6X0VwfxVYoXK/MTTkE0Glg0ZsKLVFYuVOev+6FZOj5EO2
 i90N0BRNo/F4vKmrUI9UojqVH5FxkKP8rPU6uxI+DDczALd0Bt8Bt3Xd8+1h3pgGPVvJ
 wahlWRtXaYlO8IwoTjVu5Mzh1IV9zSA3qjMbdd2DpjW25u1F+GsH+hLq2j37ikEk2GbC
 ix9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=8NbBZ0/hPYivC/iLzWMYRkLvzqCbd6dEP+FUhe+nOqc=;
 b=sgnSON8k73HAzPxvGWhuza24IsehL0R8RlRuATSDc5mqlOop0t43ggew+NXeMMoILo
 wm8JRlw8/9OF4SLy44dzCEQJ+LWtBvu5eL31oFcAeokQiLpeglzsKhMayjnPw6jDA/pY
 RrSfX1cwatwHg2JmENCKT1Yhk4Pf+bB/9yDqwq9lY0mzWC66FSdpfwuCj3SHGiGypouW
 JZ9pAjlsUoDJe/5hwGlTw7APBVbK1x++26j/92REbT/GyrLupIHKOMDH92Xdu3X8wvcP
 i6ibs0S2kwBJALE/JPTDYGfzpTjCW/xkbCvTugXDpvFF4Ou0LN8iNmy23L3BEjNsGyqG
 h1dg==
X-Gm-Message-State: AOAM530Q8X/R+VaUaguGhlfimNMc7ktnyLIy8pobpfl3BXkylamud4PI
 cFNoTwukgR0XSqMfwj4G5Diko5fp9Ub8cUy+1Y5E/gOozMQ=
X-Google-Smtp-Source: ABdhPJzyaRqGTsMGstaLuK9uGvf7kIzA1KiMg6552VhJVP3hoeOBTZBgVjV4NgBOMrJB4SAsk8KOIayPVuaLZCUKoms=
X-Received: by 2002:a17:907:728e:: with SMTP id
 dt14mr3466004ejc.4.1598453133724; 
 Wed, 26 Aug 2020 07:45:33 -0700 (PDT)
MIME-Version: 1.0
References: <CAH+o_DZOE=-Nbu8hE4b6Yv2-FvQ5LbQ4RkkbwkN4ivK8eGkyXA@mail.gmail.com>
 <CAEaD8JNghwZBRM-_kSOOoJWYwgSuqvzNNqMmZ3ANFxmQFub+Cw@mail.gmail.com>
In-Reply-To: <CAEaD8JNghwZBRM-_kSOOoJWYwgSuqvzNNqMmZ3ANFxmQFub+Cw@mail.gmail.com>
From: Arindam Khan <arindamkhan2003@gmail.com>
Date: Wed, 26 Aug 2020 20:15:23 +0530
Message-ID: <CAH+o_Dbt8F4ti1U1Gd-tjka8BwB0ySW=SoDdML8ZVTyrT+vUvg@mail.gmail.com>
Subject: Re: Usb device detection in grub
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="00000000000039d0c305adc8df4c"
Received-SPF: pass client-ip=2a00:1450:4864:20::629;
 envelope-from=arindamkhan2003@gmail.com; helo=mail-ej1-x629.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 26 Aug 2020 14:45:37 -0000

--00000000000039d0c305adc8df4c
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

  Noted. But whenever I am running "insmod ohci" or other host controller
(ehci or uhci) in grub command line and then "usb", I get always "(hd0,
mdos1) not found error" even for serial modem device.

  Please help.
with regards,
Arindam
On Wed, Aug 26, 2020 at 1:27 AM Vladimir 'phcoder' Serbinenko <
phcoder@gmail.com> wrote:

> You need to insmod the usb controller driver
>
> =D0=B2=D1=82, 25 =D0=B0=D0=B2=D0=B3. 2020 =D0=B3., 18:06 Arindam Khan <ar=
indamkhan2003@gmail.com>:
>
>> Hi,
>>
>>    I am working on a custom STM32 board and have configured the board's
>> USB OTG as a serial modem device. In Linux, it is getting detected as a
>> "/dev/ttyACM" and all read and write is working fine. However, when I lo=
ad
>> the "usbtest" module of grub and run it with the "usb" command, it does =
not
>> show any USB devices. Is it possible to iterate over all usb devices
>> attached in a machine in GRUB?
>>
>> kindly help.
>>
>> --
>> with regards,
>> Arindam
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000039d0c305adc8df4c
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"></div>Hi,<div><br></div><div>=C2=A0 Noted=
. But whenever I am running &quot;insmod ohci&quot; or other host controlle=
r (ehci or uhci) in grub command line and then &quot;usb&quot;, I get alway=
s &quot;(hd0, mdos1) not found error&quot; even for serial modem device.</d=
iv><div><br></div><div>=C2=A0 Please help.</div><div>with regards,</div><di=
v>Arindam=C2=A0<br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gma=
il_attr">On Wed, Aug 26, 2020 at 1:27 AM Vladimir &#39;phcoder&#39; Serbine=
nko &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt; wrot=
e:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0=
.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"a=
uto">You need to insmod the usb controller driver</div><br><div class=3D"gm=
ail_quote"><div dir=3D"ltr" class=3D"gmail_attr">=D0=B2=D1=82, 25 =D0=B0=D0=
=B2=D0=B3. 2020 =D0=B3., 18:06 Arindam Khan &lt;<a href=3D"mailto:arindamkh=
an2003@gmail.com" target=3D"_blank">arindamkhan2003@gmail.com</a>&gt;:<br><=
/div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;bo=
rder-left:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"ltr">Hi,=
<div><br></div><div>=C2=A0 =C2=A0I am working on a custom STM32 board and h=
ave configured the board&#39;s USB OTG as a serial modem device. In Linux, =
it is getting detected as a &quot;/dev/ttyACM&quot; and all read and write =
is working fine.  However, when I load the &quot;usbtest&quot; module of gr=
ub and run it with the &quot;usb&quot; command, it does not show any USB de=
vices. Is it possible to iterate over all usb devices attached in a machine=
 in GRUB?=C2=A0</div><div><br></div><div>kindly help.<br clear=3D"all"><div=
><br></div>-- <br><div dir=3D"ltr"><div dir=3D"ltr"><div>with regards,</div=
><div>Arindam<br><br></div></div></div></div></div>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" rel=3D"noreferrer" target=3D"_blank">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div><br clear=3D"all"><div><br></div><div dir=3D"ltr" class=
=3D"gmail_signature"><div dir=3D"ltr"><div><br></div></div></div></div></di=
v>

--00000000000039d0c305adc8df4c--

