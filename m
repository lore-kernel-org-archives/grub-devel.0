Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bcA7F-0005c5-1Z
	for mharc-grub-devel@gnu.org; Tue, 23 Aug 2016 07:43:37 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56682)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bcA7C-0005a6-6T
	for grub-devel@gnu.org; Tue, 23 Aug 2016 07:43:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bcA79-0004Kw-Vv
	for grub-devel@gnu.org; Tue, 23 Aug 2016 07:43:33 -0400
Received: from mail-qk0-x22d.google.com ([2607:f8b0:400d:c09::22d]:35212)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bcA79-0004Kr-QP
	for grub-devel@gnu.org; Tue, 23 Aug 2016 07:43:31 -0400
Received: by mail-qk0-x22d.google.com with SMTP id v123so103344714qkh.2
	for <grub-devel@gnu.org>; Tue, 23 Aug 2016 04:43:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-transfer-encoding;
	bh=yS4/h3No3Q1d2S9UJYYPikRj85e5ggFuWhbWFg9XGpA=;
	b=wJJU5o3ZSYNB38ZJ+SDGU6FckhrcMrEB/Xyy84PEPh4dYFYp+TqcUhj4ghdbli6HCV
	c3ul8N3XBmtGIHMUgRlBUsaNSJiIlPZybYtOUqM1oDRNmyFHha+er/xX68NiRE1qlXEW
	bf5AiNg6tm8flH6FYLeeclVREDISpXkY68440fWBNa2APdUj4z6SaP5pWAMTsw1VTE18
	bUj17IOxHJ8k7I9rnqP7gIXm34TlM9sHAziRDKMwh4e46WyP+BDSYXhgu+Xn3k77bsIK
	jVSikxZLGjGSy3sw4KRXo7Q9pGCstA1Y4kwM6g9Ibmsp8r4VhokGmDwxdDBm5u40Gnc2
	jY7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:content-transfer-encoding;
	bh=yS4/h3No3Q1d2S9UJYYPikRj85e5ggFuWhbWFg9XGpA=;
	b=TpQ4XRObj/s/9xl0g2C6u6IZ7pMx6OA+kXm/TwWWXNPbr3Mw7CjG9fg8ogB1QsMpY7
	Cw9mODNeI5auNN5NTfJTxgGGoT5e57sh+gpDWvTFjXq5ImY0rbtMBka68/pjm5WR2tsc
	KwCaRV/tC+bUYbHhsL7IlcGsRg/4WExNbHRHd0DldmEAyqUjiOWMolpSFnPVy7Gf2/8v
	EiMbBulaSR8wlvHVTEh+Y5hvQ4LdT7Znn6kIquVA7Ejyr16MWOGStqlixiTxBc/6/u2s
	MX1D1qU1qk3WLMOyfWpgLJ9XJjqR8GRNCSsjkgflUD6B7BgT3ubalohiix4XbGy3dhq7
	OKvQ==
X-Gm-Message-State: AE9vXwOlTgDo7VVTf3dcvBgSi3dxl9210waRuTy6zO127VUAFeYqDbX2EpM2UiI1y6k8byj7ljw5rXySgXj0Pw==
X-Received: by 10.55.161.215 with SMTP id k206mr28512194qke.11.1471952611120; 
	Tue, 23 Aug 2016 04:43:31 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.200.49.65 with HTTP; Tue, 23 Aug 2016 04:43:30 -0700 (PDT)
In-Reply-To: <005e01d1fd30$85338a20$8f9a9e60$@gmx.fr>
References: <001101d1fd21$547050d0$fd50f270$@gmx.fr>
	<004301d1fd22$4e42a180$eac7e480$@gmx.fr>
	<CAA91j0XiAh-zYKoD07q_XA_0cHP40sZY-VqT2VcFgXEq9iFnEw@mail.gmail.com>
	<006d01d1fd28$88754140$995fc3c0$@gmx.fr>
	<CAA91j0Xp7pnGH+b2YGjv6uUEBo5oUFd-vvt=-GU4Ym7ZFF9RbQ@mail.gmail.com>
	<005c01d1fd30$1f6252d0$5e26f870$@gmx.fr>
	<CAA91j0VU7SF8PF6-yTzYbZA_dFsn=f7FgRLcDr6GZ3SPqa13fQ@mail.gmail.com>
	<005e01d1fd30$85338a20$8f9a9e60$@gmx.fr>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Date: Tue, 23 Aug 2016 14:43:30 +0300
Message-ID: <CAA91j0VQraGtoaWZ4wBBYv+6o--w4jifghhDUa2aJo5NEKaPnA@mail.gmail.com>
Subject: Re: Windows on ARM machines : UEFI bugs
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400d:c09::22d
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
X-List-Received-Date: Tue, 23 Aug 2016 11:43:35 -0000

On Tue, Aug 23, 2016 at 2:21 PM, Longhorn <mmediouni@gmx.fr> wrote:
> Load a Linux kernel on Grub for UEFI on ARM.
>

In this case grub should retry ExitBootServices again. If
ExitBootServices always returns EFI_INVALID_PARAMETER, grub will retry
it indefinitely. Is it what you see? If not, *WHAT* do you see?


> -----Message d'origine-----
> De : Grub-devel [mailto:grub-devel-bounces+mmediouni=3Dgmx.fr@gnu.org] De=
 la part de Andrei Borzenkov
> Envoy=C3=A9 : mardi 23 ao=C3=BBt 2016 13:20
> =C3=80 : The development of GNU GRUB <grub-devel@gnu.org>
> Objet : Re: Windows on ARM machines : UEFI bugs
>
> On Tue, Aug 23, 2016 at 2:18 PM, Longhorn <mmediouni@gmx.fr> wrote:
>> The call to ExitBootServices as done by Grub returns EFI_INVALID_PARAMET=
ER from the firmware.
>>
>
> grub has many different loaders. What exactly are you doing?
>
>> -----Message d'origine-----
>> De : Grub-devel [mailto:grub-devel-bounces+mmediouni=3Dgmx.fr@gnu.org]
>> De la part de Andrei Borzenkov Envoy=C3=A9 : mardi 23 ao=C3=BBt 2016 13:=
11 =C3=80 :
>> The development of GNU GRUB <grub-devel@gnu.org> Objet : Re: Windows
>> on ARM machines : UEFI bugs
>>
>> On Tue, Aug 23, 2016 at 1:24 PM, my123 (@never_released) <mmediouni@gmx.=
fr> wrote:
>>>
>>> It returns EFI_INVALID_PARAMETER and refuses to work here.
>>
>> What is "it"? What exactly are you doing?
>>
>>> (I didn't try to reverse engineer how Windows does it, yet)
>>> -----Mesej
>>> Asli-----
>>> Daripada: Grub-devel
>>> [mailto:grub-devel-bounces+mmediouni=3Dgmx.fr@gnu.org] Bagi Pihak
>>> Andrei Borzenkov
>>> Hantar: mardi 23 ao=C3=BBt 2016 12:09
>>> Kepada: The development of GNU GRUB <grub-devel@gnu.org>
>>> Subjek: Re: Windows on ARM machines : UEFI bugs
>>>
>>> On Tue, Aug 23, 2016 at 12:39 PM, my123 (@never_released) <mmediouni@gm=
x.fr> wrote:
>>>> Note that on the Surface RT, the first GOP handle is unusable, th
>>>> search for handles has to start at handle 1. This bug doesn=E2=80=99t =
affect
>>>> other WoA devices.
>>>>
>>>
>>> Well, someone who has access to such devices needs to find out how to d=
etect this condition.
>>>
>>>>
>>>>
>>>> On WoA(Windows on ARM) machines, ExitBootServices doesn=E2=80=99t work=
,
>>>> especially on nVidia devices. What action should be taken?
>>>>
>>>
>>> Not sure I understand what you say. Could you elaborate on what you are=
 trying to do and what does not work? For booting Windows loader is launche=
d as EFI executable so no ExitBootServices happens.
>>>
>>>>
>>>>
>>>> (this is a part of the port of Linux to these machines, after
>>>> neutralizing Secure Boot)
>>>>
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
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
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

