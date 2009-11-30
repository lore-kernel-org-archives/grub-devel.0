Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NF8pr-0007TJ-GH
	for mharc-grub-devel@gnu.org; Mon, 30 Nov 2009 11:10:48 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NF8pl-0007S6-5p
	for grub-devel@gnu.org; Mon, 30 Nov 2009 11:10:41 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NF8pe-0007QD-D8
	for grub-devel@gnu.org; Mon, 30 Nov 2009 11:10:38 -0500
Received: from [199.232.76.173] (port=42545 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NF8pd-0007Po-NI
	for grub-devel@gnu.org; Mon, 30 Nov 2009 11:10:33 -0500
Received: from mail-bw0-f215.google.com ([209.85.218.215]:48568)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1NF8pc-0003KR-Jo
	for grub-devel@gnu.org; Mon, 30 Nov 2009 11:10:33 -0500
Received: by bwz7 with SMTP id 7so2172754bwz.26
	for <grub-devel@gnu.org>; Mon, 30 Nov 2009 08:10:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:from:date:x-google-sender-auth:message-id:subject:to
	:content-type:content-transfer-encoding;
	bh=fW4ZkrP5ZM99/j5S2xpzwgv9dhYyN1aUDhMn/mxZt4k=;
	b=cdnmsj802/UyBl21cQjZZfs8pXkoA10+rMHdVdJ6aqpgvqvkAEb9EB8BNaaEvoOnnJ
	H/3B9/nHaXiu8giD8cXWJe14Di7zM0ZCodsa8yTskn2FapPHUEI8qe+peSBYkh7CHlNX
	njWFYUX8drhVhkD9PqNck5P54ieO2loiaEnYs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:from:date
	:x-google-sender-auth:message-id:subject:to:content-type
	:content-transfer-encoding;
	b=r2Tcu39N17mPGi/M9M6uhuYiOI5X/DwfxP5/hr5+VboUvz9WgKp3MEOvTCARqI5sLX
	gUBPWiGi0RhSEsM46KmLY3r9FuC1ypAW889I4CFts7SWaX2y++3OY/Q4ldYdq9v6evKp
	ea0zegL89JRHZwTtmhWZBbRuxgFJ3D4NhyTKc=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.239.184.154 with SMTP id y26mr452831hbg.196.1259597431119; 
	Mon, 30 Nov 2009 08:10:31 -0800 (PST)
In-Reply-To: <4B13E394.7060309@gmail.com>
References: <4B0E062F.6000000@gmail.com> <4B0F21C8.3@gmail.com> 
	<a5d587fb0911270142jb327bf6r2c4e9d1fb0b933e3@mail.gmail.com> 
	<4B108113.5010407@gmail.com>
	<a5d587fb0911281353s5f319a24kd873f3aec71cebe3@mail.gmail.com> 
	<4B11A7A8.9010404@gmail.com>
	<a5d587fb0911290319g479a63b1kf9d560185ccff25a@mail.gmail.com> 
	<4B129DE3.6010009@gmail.com>
	<a5d587fb0911300144w3b7a2db6sd25f24611f97514b@mail.gmail.com> 
	<4B13E394.7060309@gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
Date: Mon, 30 Nov 2009 17:10:11 +0100
X-Google-Sender-Auth: 75834c31e2f93de4
Message-ID: <a5d587fb0911300810g2a5d19f4uc7551d7012d801b6@mail.gmail.com>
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
X-List-Received-Date: Mon, 30 Nov 2009 16:10:42 -0000

2009/11/30 Qianqian Fang <fangqq@gmail.com>:
> Michal Suchanek wrote:
>>
>> Aestetics is relative but uniform stroke width is not.
>>
>> Yes, I suspected it would not be a common character, my character
>> table does not list a meaning for it.
>>
>> However, similar issue can be seen with the =E5=88=80 character in the
>> microhei_24px and microhei_32px rasterization. In fact, the stroke
>> width is almost inverted in these two rasterizations although they are
>> supposedly the same font.
>>
>
> I agree with you that the CJK autohinter is far from perfect.
> It does a much worse job in smaller sizes.

If it does decent job on larger font sizes then perhaps we could
render a large enough font and rely on bitmap fonts for smaller sizes.

I guess I should also install some more fonts and try to convert them
to bitmap in Fontforge.

>
> Actually, you can find the unit that does the cjk autohinting, see
>
> http://opensource.apple.com/source/X11proto/X11proto-15.5/freetype/freety=
pe-2.3.9/src/autofit/afcjk.c
> (this is a older version though, but just give you an idea)
>
> if anyone want to improve the algorithm in this unit, that
> will be really useful.
>

I can tell a uniform line thickness when I see it but if it was easy
to get with the autohinter surely somebody would fix it up.


Thanks

Michal


