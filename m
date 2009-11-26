Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NDUZY-00011o-GG
	for mharc-grub-devel@gnu.org; Wed, 25 Nov 2009 21:59:08 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NDUZW-00011c-II
	for grub-devel@gnu.org; Wed, 25 Nov 2009 21:59:06 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NDUZR-00010X-Dr
	for grub-devel@gnu.org; Wed, 25 Nov 2009 21:59:05 -0500
Received: from [199.232.76.173] (port=55588 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NDUZR-00010U-7e
	for grub-devel@gnu.org; Wed, 25 Nov 2009 21:59:01 -0500
Received: from mail-px0-f192.google.com ([209.85.216.192]:62241)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <tumashu@gmail.com>) id 1NDUZQ-0001pZ-BN
	for grub-devel@gnu.org; Wed, 25 Nov 2009 21:59:00 -0500
Received: by pxi30 with SMTP id 30so220428pxi.14
	for <grub-devel@gnu.org>; Wed, 25 Nov 2009 18:58:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=BN+WPkgMv/IAMqDuhlfXB3Fp8+xf72Ql6obVuk3gclk=;
	b=OppRCAOTKSe6+YgttrA+vFvw1fPnE4XOVEMLUsWRuJjuOxcLzNdTa5jHxmLtY46yPV
	JyqH02VYqDnYYvPvW7A1rXF292p0kWfYlx87TwvGzDC7LmL9vjmKMKEJAt+QN259WLL3
	S/rJYNHMtHc2NYsfNkEUY6CuEYt0iStRQnoOs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=L//90j4Kv4prZkZ4AkzyfFdJzC88OIBm+tyoZ0anyQanpgeo28mW2Yh9B9URCgO+R7
	BQqhnGAyT9juPJqjX2eeBSGOJyDP3V4JVTFaHMpHSaWsvsRamWQ3R2RD21C3f0h/C6It
	hqz+7wGbBAr6Wx8t6LwSpu4cppIw8PiZxruH0=
MIME-Version: 1.0
Received: by 10.142.61.25 with SMTP id j25mr882430wfa.320.1259204339502; Wed, 
	25 Nov 2009 18:58:59 -0800 (PST)
In-Reply-To: <4B0D6C79.50506@gmail.com>
References: <20091124121027.GA317@thorin> <4B0C3762.9000700@gmail.com>
	<20091124232059.GA5332@thorin>
	<a5d587fb0911250101s53a34ccbo7d681ab6a74f3248@mail.gmail.com>
	<4B0D07BB.9060400@gmail.com>
	<a5d587fb0911250312v5683a19bjbfe14535c73d345b@mail.gmail.com>
	<4B0D16D1.70300@gmail.com>
	<86dc1cfc0911250557i71443457mafb50aaf54cf389d@mail.gmail.com>
	<a5d587fb0911250804u7e45508y3c0d2725302489a3@mail.gmail.com>
	<4B0D6C79.50506@gmail.com>
Date: Thu, 26 Nov 2009 10:58:59 +0800
Message-ID: <86dc1cfc0911251858n27427ee9t18dc70ac02032e46@mail.gmail.com>
From: feng shu <tumashu@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: fonts for gfxmenu, help needed
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 26 Nov 2009 02:59:06 -0000

2009/11/26 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> Michal Suchanek wrote:
>> 2009/11/25 feng shu <tumashu@gmail.com>:
>>
>>> 2009/11/25 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.co=
m>:
>>>
>>>> Michal Suchanek wrote:
>>>>
>>
>>
>>>>> Also if worse comes to worst Indic, Arabic or Hebrew can be feasibly
>>>>> written in Latin, Chinese cannot.
>>>>>
>>>>>
>>>> pinyin. I know it's disagreable to read for native speakers, but it's
>>>> similar for Arabic.
>>>>
>>> show grub menu with pinyin? =C2=A0it is very very stupid.
>>>
>>>
> I was mainly trying to say that menu with Russian or Arabic
> transliteration wouldn't make much sense either.
>>
>> I guess most people in Europe simply don't understand that pinyin is
>> unreadable.
>>
> You're right I don't understand it. So please enlighten me. According to
> wikipedia pinyin is used for teaching Chinese language in school, and
> pinyin is a major input method used. Pinyin when used with all

pinyin is used to teach childern read Chinese,  but you would find that

1. may Chinese chars (maybe 10 ,maybe 100 maybe 500)  have a  pinyin
=EF=BC=8Cfor example =EF=BC=9A

ai :

=E8=89=BE	=C3=A0i,y=C3=AC,	 	=E9=98=A8	=C3=A0i,
=E4=BC=8C	=C3=A0i,		=E4=BD=81	=C7=8Ei,y=C7=90,
=E6=AF=90	=C7=8Ei,		=E5=93=8E	=C4=81i,
=E5=93=80	=C4=81i,		=E8=AF=B6	=C4=81i,
=E6=98=B9	=C7=8Ei,		=E7=88=B1	=C3=A0i,
=E7=A0=B9	=C3=A0i,		=E5=94=89	=C3=A0i,=C4=81i,
=E5=A8=AD	=C4=81i,x=C4=AB,		=E6=8C=A8	=C3=A1i,=C4=81i,
=E5=9F=83	=C4=81i,		=E6=8D=B1	=C3=A1i,
=E5=A8=BE	=C7=8Ei,		=E5=95=80	=C3=A1i,
=E7=A1=8B	=C3=A0i,		=E9=96=8A	c=C4=AB k=C4=81 =C9=91=C4=AB l=C5=AB,
=E7=9A=91	=C3=A1i,		=E6=AC=B8	=C7=8Ei,=C4=93i,
=E9=9A=98	=C3=A0i,		=E5=87=92	=C3=A1i,
=E6=BA=BE	=C4=81i,		=E5=A1=A7	=C3=A0i,
=E6=BA=B0	=C3=A1i,		=E5=AB=92	=C3=A0i,
=E5=97=B3	=C3=A0i,=C7=8Ei,=C4=81i,	13	=E5=97=8C	=C3=A0i,y=C3=AC,
=E6=84=9B	=C3=A0i,		=E7=9F=AE	=C7=8Ei,
=E7=A2=8D	=C3=A0i, 	        =E9=AD=9E     =C9=91=C3=AC l=C3=AC,
=E9=94=BF	=C4=81i,		=E7=91=B7	=C3=A0i,
=E6=95=B3	=C3=A1i,		=E6=9A=A7	=C3=A0i,
=E6=95=B1	=C3=A1i,		=E5=98=8A	=C3=A1i,
=E5=8F=86	=C3=A0i,		=E8=94=BC	=C7=8Ei,
=E5=83=BE	=C3=A0i,	        =E7=9A=9A     =C3=A1i,
=E8=BA=B7	=C7=8Ei,		=E5=A3=92	=C3=A0i,
=E6=87=93	=C3=A0i,		=E8=96=86	=C3=A0i,
=E5=99=AB	=C3=A0i,y=C3=AC,y=C4=AB,	=E5=99=AF	=C7=8Ei,
=E6=BF=AD	=C7=8Ei,		=E5=AC=A1	=C3=A0i,
=E9=B4=B1	=C3=A0i,		=E9=A8=83	=C3=A1i,
=E6=87=9D	=C3=A0i,		=E6=9B=96	=C3=A0i,
=E7=92=A6	=C3=A0i,		=E9=A4=B2	=C3=A0i,h=C3=A9,
=E9=8E=84	=C4=81i,		=E7=99=8C	=C3=A1i,
=E7=9E=B9	=C3=A0i,		=E7=9A=A7	=C3=A0i,
=E9=A6=A4	=C3=A0i,		=E9=9C=AD	=C7=8Ei,
=EF=A8=9F	ai		=E7=A4=99	=C3=A0i,
=E8=AD=AA	=C7=8Ei,		=E8=97=B9	=C7=8Ei,
=E8=AD=BA	=C3=A0i,		=E9=91=80	=C3=A0i,
=E9=B1=9B	=C9=91=C4=AB su=C7=92,	=E9=9D=84	=C7=8Ei,
=E9=B1=AB	=C9=91i,		=E9=9D=89	=C3=A0i,


2. a Chinese char may have many pinyin, see above



> diacritics represents the words as they would be spoken aloud and yet
> you say that it's completely unreadable even by Mandarin speakers. I
> understand that a speaker of Cantonese or w=C7=94 wouldn't be able to
> understand it because pronunciation is different but why is it the case
> for Mandarin speaker too?
> Another question: do you think vertical (top-to-bottom instead of
> left-to-right) menu themes would be useful for Chinese and Japanese
> computers?
>> Fortunately, displaying Chinese characters should be well within the
>> capabilities of current gfxterm although the font is likely poor
>> quality.
>>
>>
> Better fonts can be included but I would prefer not loading them by
> default instead if user needs it. Perhaps our grub.cfg generation system
> could scan configfiles and add fonts appropriately?
>> Any testers who can tell the difference between commonly used Chinese
>> fonts and GNU Unifont are welcome.
>>
>> Thanks
>>
>> Michal
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>
>
>
> --
> Regards
> Vladimir '=CF=86-coder/phcoder' Serbinenko
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>


