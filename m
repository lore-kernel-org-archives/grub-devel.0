Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MvSIJ-0003fq-FV
	for mharc-grub-devel@gnu.org; Wed, 07 Oct 2009 04:54:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MvSIG-0003eD-Vm
	for grub-devel@gnu.org; Wed, 07 Oct 2009 04:54:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MvSIB-0003Ze-VI
	for grub-devel@gnu.org; Wed, 07 Oct 2009 04:54:44 -0400
Received: from [199.232.76.173] (port=55288 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MvSIB-0003ZZ-MK
	for grub-devel@gnu.org; Wed, 07 Oct 2009 04:54:39 -0400
Received: from mail-bw0-f220.google.com ([209.85.218.220]:33194)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1MvSIB-0008Rh-3Y
	for grub-devel@gnu.org; Wed, 07 Oct 2009 04:54:39 -0400
Received: by bwz20 with SMTP id 20so4354536bwz.42
	for <grub-devel@gnu.org>; Wed, 07 Oct 2009 01:54:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=S1p7vznfdo2ySlOx8nnz7VQoIBjrRKu8S0acL0gbAFQ=;
	b=YkPELZYxHJ/7i4GTjtRRdvPEw+bRiuSDmr6W8yEM1Wq57mZDHSGgPyaTCiPAZxczvF
	a8NpOSF07UWzLExx05xRO6IsjRmuR56pR2y6LSWJiuabMP0GV2z2wurHslyoGmdFZZFe
	wz3gP2XS9iWVX25XgGh1MBIzYF1gGzGPZNny0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=SZmq21EoeqUCszV5Kq6GxV+CydshToETgk1vMnpONwgnqYsMuLFuHGu9lGT8D+TwzI
	bSTKqhP7L2LL6tSRHVQhbDpL6QQkW5ouCOfmZTLoWmsK/9zQ+SsGvkV10lRWXHTIqgek
	XJPNroG+XBtTr97IufUASvX8tXpITgoq15+r0=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.204.20.143 with SMTP id f15mr6150508bkb.49.1254905677986; Wed, 
	07 Oct 2009 01:54:37 -0700 (PDT)
In-Reply-To: <ca0f59980910062305o172369f6y62850882d28d2d85@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<ca0f59980910052233l5db8f7e6ic0565761d057edd@mail.gmail.com>
	<a5d587fb0910060250n3de1b641u92dbafc987fc876e@mail.gmail.com>
	<ca0f59980910060408j5546d7eay4c1472b60b80cb85@mail.gmail.com>
	<a5d587fb0910060446p3f0feac3raf84da6ce1957b33@mail.gmail.com>
	<ca0f59980910060614p51e4b9a8x6b58e22c4284cbb9@mail.gmail.com>
	<a5d587fb0910060818i42757528w73f47d3f8bacce20@mail.gmail.com>
	<ca0f59980910060935y29d585bexbb8658c3dede66f5@mail.gmail.com>
	<a5d587fb0910061516p26f52c36s422622430b23080f@mail.gmail.com>
	<ca0f59980910062305o172369f6y62850882d28d2d85@mail.gmail.com>
Date: Wed, 7 Oct 2009 10:54:37 +0200
X-Google-Sender-Auth: 2a546a79f8bb26bb
Message-ID: <a5d587fb0910070154o4f91a7efl23b036bb53e561e2@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [GITGRUB] New menu interface (implementation)
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 07 Oct 2009 08:54:45 -0000

2009/10/7 Bean <bean123ch@gmail.com>:
> On Wed, Oct 7, 2009 at 6:16 AM, Michal Suchanek <hramrach@centrum.cz> wro=
te:
>> 2009/10/6 Bean <bean123ch@gmail.com>:
>>> On Tue, Oct 6, 2009 at 11:18 PM, Michal Suchanek <hramrach@centrum.cz> =
wrote:
>>
>>>>
>>>> I think there are these common uses for borders:
>>>>
>>>> - line border in graphics, box drawing char border in text
>>>> =C2=A0This is the simplest case which does not require any support med=
ia.
>>>> =C2=A0This should be well supported so that creating layout that just
>>>> works is easy (think fixing grub configuration, posting on pastebin,
>>>> etc)
>>>
>>> Yes, you can archive it with this:
>>>
>>> top_left =3D ",,cyan/blue,#0x250F:,,green/blue,#0x2554"
>>
>> This gives box drawing characters in both graphics and text. Perhaps
>> this is an acceptable solution for single border but I would like this
>> to be the default grub configuration when no theme is applied and
>> having a distinct more precise border in graphics mode would be a
>> bonus.
>>
>> The extend alignment does not seem to work quite well, nor does
>> setting absolute size and margins (which is slightly more ugly).
>
> Hi,
>
> The extend attribute extends =C2=A0in the orthogonal direction, for examp=
le
>
> screen
> {
> =C2=A0direction =3D "left_to_right"
> =C2=A0panel { width=3D50% id=3D"aa" =C2=A0valign=3Dtop }
> =C2=A0panel { width=3D50% id=3D"bb" valign=3Dextend}
> }
>

This might make switching the direction of a panel more difficult but
there may be other issues. Either way the method with margin does not
work either.

Thanks

Mchal


