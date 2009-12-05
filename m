Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NH2X9-0003Qd-4J
	for mharc-grub-devel@gnu.org; Sat, 05 Dec 2009 16:51:19 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NH2X7-0003PS-6S
	for grub-devel@gnu.org; Sat, 05 Dec 2009 16:51:17 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NH2X6-0003Os-PS
	for grub-devel@gnu.org; Sat, 05 Dec 2009 16:51:16 -0500
Received: from [199.232.76.173] (port=34662 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NH2X6-0003On-IO
	for grub-devel@gnu.org; Sat, 05 Dec 2009 16:51:16 -0500
Received: from fg-out-1718.google.com ([72.14.220.154]:53052)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1NH2X6-0004wu-32
	for grub-devel@gnu.org; Sat, 05 Dec 2009 16:51:16 -0500
Received: by fg-out-1718.google.com with SMTP id 19so264917fgg.12
	for <grub-devel@gnu.org>; Sat, 05 Dec 2009 13:51:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:from:date:x-google-sender-auth:message-id:subject:to
	:content-type:content-transfer-encoding;
	bh=Z+fXjONf6QObVwQkAKC6le1ZtflYtalwnf2DX/VotxU=;
	b=bai2H83ycLeRS1singIK1qfDt6WQabospi+opvaeWzCpACdkGU8f+UrM2CwapNS3WS
	afqk/yIpeHnUS4BYNqsLQmhyvSJkyRa9jJj82dBWRZE4Qp+u8dorxquAT90CDuk8T476
	+U0T8IUDIR599up3jEhFIcvUNZgpw9UbF/Sgw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:from:date
	:x-google-sender-auth:message-id:subject:to:content-type
	:content-transfer-encoding;
	b=vheX+2OmvA7501YUVN71noiauT1xbxWegzMQ7HWCW8r2g0eGGZzXDCLj4XOghYZ2OH
	y/b6pTcO2X176BG2RFNciFWrhSo4hOngkrFiaPh5m/ZXwGwtqwyhI20CLjxhDSBd4i4G
	8ZLZ17gKUSDlMjt/av1z3t3PeHtwR1/aZ6+EI=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.239.138.6 with SMTP id n6mr482533hbn.77.1260049874125; Sat, 05 
	Dec 2009 13:51:14 -0800 (PST)
In-Reply-To: <a5d587fb0911300810g2a5d19f4uc7551d7012d801b6@mail.gmail.com>
References: <4B0E062F.6000000@gmail.com>
	<a5d587fb0911270142jb327bf6r2c4e9d1fb0b933e3@mail.gmail.com> 
	<4B108113.5010407@gmail.com>
	<a5d587fb0911281353s5f319a24kd873f3aec71cebe3@mail.gmail.com> 
	<4B11A7A8.9010404@gmail.com>
	<a5d587fb0911290319g479a63b1kf9d560185ccff25a@mail.gmail.com> 
	<4B129DE3.6010009@gmail.com>
	<a5d587fb0911300144w3b7a2db6sd25f24611f97514b@mail.gmail.com> 
	<4B13E394.7060309@gmail.com>
	<a5d587fb0911300810g2a5d19f4uc7551d7012d801b6@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
Date: Sat, 5 Dec 2009 22:50:54 +0100
X-Google-Sender-Auth: dce15220615e5d18
Message-ID: <a5d587fb0912051350l3a223f29o8829813b0422b218@mail.gmail.com>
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
X-List-Received-Date: Sat, 05 Dec 2009 21:51:17 -0000

2009/11/30 Michal Suchanek <hramrach@centrum.cz>:
> 2009/11/30 Qianqian Fang <fangqq@gmail.com>:
>> Michal Suchanek wrote:
>>>
>>> Aestetics is relative but uniform stroke width is not.
>>>
>>> Yes, I suspected it would not be a common character, my character
>>> table does not list a meaning for it.
>>>
>>> However, similar issue can be seen with the =E5=88=80 character in the
>>> microhei_24px and microhei_32px rasterization. In fact, the stroke
>>> width is almost inverted in these two rasterizations although they are
>>> supposedly the same font.
>>>
>>
>> I agree with you that the CJK autohinter is far from perfect.
>> It does a much worse job in smaller sizes.
>
> If it does decent job on larger font sizes then perhaps we could
> render a large enough font and rely on bitmap fonts for smaller sizes.
>
> I guess I should also install some more fonts and try to convert them
> to bitmap in Fontforge.
>

I tried rasterizing Arphic fonts in Fontforge and I am disappointed.

First, fontforge sucks at this kind of task. There is no reasonable
way to select multiple glyphs, save a Unicode range. You can choose
them one by one or drag by mouse. The semantic of drag operation is
different on selected and non-selected glyphs. Pressing Esc to get out
of menu or clicking somewhere deselects the glyphs again with no way
of re-selecting the glyphs I was working with. Terrible user
interface.

The results of rasterization are also disappointing. The UMingTW font
seems somewhat reasonable at 48 and 64 px (but not 52 px so it's
probably just a matter of skimming through more glyphs to find some
examples of terrible rasterization).

In UKaiTW there is no problem with the =E5=88=80 character because its stro=
kes
are slanted enough to not get turned into a line with width-stepping
but there is a problem with =E5=8F=A3 and similar glyphs. The problem are
near-vertical or near-horizontal lines that get rasterized quite
poorly. Glyphs with multiple vertical or horizontal strokes often get
strokes of different widths because some of the strokes get rasterized
on the pixel boundary while others do not.

The same issues can be seen in the outline view without antialiasing,
and antialiasing greatly improves the glyph shapes, and at least for
me it improves readability as well.

So to me rasterizing to bitmaps looks like a dead end. We either need
grayscale support or vector support or take only the limited set of
fonts which are manually drawn as bitmaps.

Thanks

Michal


