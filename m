Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bc9bV-0005ds-2b
	for mharc-grub-devel@gnu.org; Tue, 23 Aug 2016 07:10:49 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50509)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bc9bS-0005b6-Ep
	for grub-devel@gnu.org; Tue, 23 Aug 2016 07:10:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bc9bR-0003WV-4h
	for grub-devel@gnu.org; Tue, 23 Aug 2016 07:10:46 -0400
Received: from mail-qk0-x232.google.com ([2607:f8b0:400d:c09::232]:35882)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bc9bQ-0003WA-O5
	for grub-devel@gnu.org; Tue, 23 Aug 2016 07:10:44 -0400
Received: by mail-qk0-x232.google.com with SMTP id l2so102829731qkf.3
	for <grub-devel@gnu.org>; Tue, 23 Aug 2016 04:10:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-transfer-encoding;
	bh=Ekyx3CRhEAQBMVDsYViqUGz1Vl0dC5NBbPs0dgcThbM=;
	b=Ceixk+wAxux0pWY+fIa7BWsI+PQV3wusX4DVQE3SOKuSn/WoK7at8isvxZHsbgzG93
	Q39F1dNt8Y1F3wWTWXZeeroHPNEmD1ulx6PDlRDICvntdMoQie+QXTLYhybNOOhl/h0j
	Uc+1nxBF6yr2N20lrU4sh3EbpPGnToDWSIIg4mM8kyo8hB1XNo01WTUhK2efe0jxESBu
	0y9QrIcYqGvVPnsfjrWEx7SdIHhVlXOcNmm2jQC+Bw8t/eVzDoCcnDCQ2ms+OHv1pTgB
	DMctsw7mCwd9b1TqWxsKMBiv+Tb7kD+OqVrawyZv+PAztkT9+TBFU47sGztkkniVd7IL
	M1Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:content-transfer-encoding;
	bh=Ekyx3CRhEAQBMVDsYViqUGz1Vl0dC5NBbPs0dgcThbM=;
	b=lEVtr+0irXzeE5Iu5RQENFDfVxzM5qQ6Aj2UCsDbrAvEyA3fTVEW2KhGc6FLal2LNa
	kWqQgouxxzZaERzQVqYMIsO1xXGoPk9nvEIgnY+HrQeuEvvD1DBNtu7pnnPnud+ng971
	LuWGD1/Tnqf78lpXE7FkV54wAcSH9WXa+LZXc8i//GqzQUTDFLkN7WK1xX/tQb5h45Ay
	fV9YqbkRC0KCXHDJQ/YI5mpqWAE6wfa2AwilKgQ90eGLc9J4eNEiAiSrBvRmiWfmjcL0
	Pvtm5IYSeTA6onc33v51b7lK8JuBg1QnB8BL0+km3NN0Hw01Anjxz/QosvzJ1SiHDKy4
	inIg==
X-Gm-Message-State: AE9vXwO1rsdCtd5sdyWQLb67kJ6JoE2KjU8OclFIzwJfU34/QwKLEvpnCfWiJDUoEiJbVnJOlSqSV9OR+zI/0A==
X-Received: by 10.55.87.135 with SMTP id l129mr5194093qkb.0.1471950643990;
	Tue, 23 Aug 2016 04:10:43 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.200.49.65 with HTTP; Tue, 23 Aug 2016 04:10:43 -0700 (PDT)
In-Reply-To: <006d01d1fd28$88754140$995fc3c0$@gmx.fr>
References: <001101d1fd21$547050d0$fd50f270$@gmx.fr>
	<004301d1fd22$4e42a180$eac7e480$@gmx.fr>
	<CAA91j0XiAh-zYKoD07q_XA_0cHP40sZY-VqT2VcFgXEq9iFnEw@mail.gmail.com>
	<006d01d1fd28$88754140$995fc3c0$@gmx.fr>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Date: Tue, 23 Aug 2016 14:10:43 +0300
Message-ID: <CAA91j0Xp7pnGH+b2YGjv6uUEBo5oUFd-vvt=-GU4Ym7ZFF9RbQ@mail.gmail.com>
Subject: Re: Windows on ARM machines : UEFI bugs
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400d:c09::232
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
X-List-Received-Date: Tue, 23 Aug 2016 11:10:47 -0000

On Tue, Aug 23, 2016 at 1:24 PM, my123 (@never_released)
<mmediouni@gmx.fr> wrote:
>
> It returns EFI_INVALID_PARAMETER and refuses to work here.

What is "it"? What exactly are you doing?

> (I didn't try to reverse engineer how Windows does it, yet)
> -----Mesej Asli-----
> Daripada: Grub-devel [mailto:grub-devel-bounces+mmediouni=3Dgmx.fr@gnu.or=
g] Bagi Pihak Andrei Borzenkov
> Hantar: mardi 23 ao=C3=BBt 2016 12:09
> Kepada: The development of GNU GRUB <grub-devel@gnu.org>
> Subjek: Re: Windows on ARM machines : UEFI bugs
>
> On Tue, Aug 23, 2016 at 12:39 PM, my123 (@never_released) <mmediouni@gmx.=
fr> wrote:
>> Note that on the Surface RT, the first GOP handle is unusable, th
>> search for handles has to start at handle 1. This bug doesn=E2=80=99t af=
fect
>> other WoA devices.
>>
>
> Well, someone who has access to such devices needs to find out how to det=
ect this condition.
>
>>
>>
>> On WoA(Windows on ARM) machines, ExitBootServices doesn=E2=80=99t work,
>> especially on nVidia devices. What action should be taken?
>>
>
> Not sure I understand what you say. Could you elaborate on what you are t=
rying to do and what does not work? For booting Windows loader is launched =
as EFI executable so no ExitBootServices happens.
>
>>
>>
>> (this is a part of the port of Linux to these machines, after
>> neutralizing Secure Boot)
>>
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

