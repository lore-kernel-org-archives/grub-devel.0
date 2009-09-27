Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MrwPB-00088D-HP
	for mharc-grub-devel@gnu.org; Sun, 27 Sep 2009 12:15:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MrwP9-00087B-CF
	for grub-devel@gnu.org; Sun, 27 Sep 2009 12:15:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MrwP5-00086z-UK
	for grub-devel@gnu.org; Sun, 27 Sep 2009 12:15:19 -0400
Received: from [199.232.76.173] (port=58746 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MrwP5-00086w-OR
	for grub-devel@gnu.org; Sun, 27 Sep 2009 12:15:15 -0400
Received: from mail-bw0-f220.google.com ([209.85.218.220]:44111)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1MrwP5-0004Dk-Bi
	for grub-devel@gnu.org; Sun, 27 Sep 2009 12:15:15 -0400
Received: by bwz20 with SMTP id 20so3183601bwz.42
	for <grub-devel@gnu.org>; Sun, 27 Sep 2009 09:15:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=RgQvg82MEft1f8hI36EE6FsQNzKH5eXhnjUtqRAXcnI=;
	b=Oq5BDTANHwGx0v9uUy8vYHV+96oGBjXsNyywDUIi+Nft15jW/hb4ZHvNS1xd1IYLOL
	hHVRoGmo/3OScMEhxeNxq2BxdycY0IttVAevHhhy7x2itu46P+oxjOPwEMxL1gaG2UwH
	C9n1gwPDaOQMKhLfePAsE6OIe6N5EiaKECKU4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=jHehdBLAdpSEiMoGkGBDful10rTtQYYC22ifAKhw3XXPNzW+VPT1vbec+1ybLWAttm
	c3lcmvsPyRtZ8GwFosQRbti/fWmF4E4roECbpDJf48J2WdT4YPcetaVPK+Pnth31do7D
	0oXSRRkMzuvdzvCNomnkLXx+jcmGvid3AbY0o=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.204.3.219 with SMTP id 27mr2129247bko.127.1254068114493; Sun, 
	27 Sep 2009 09:15:14 -0700 (PDT)
In-Reply-To: <4ABF884F.2080502@zbh.uni-hamburg.de>
References: <4AB65A8C.9020809@zbh.uni-hamburg.de>
	<ca0f59980909222003v3a48c967n6ec8a8f7fb8e4248@mail.gmail.com>
	<4ABBBC1B.7020102@zbh.uni-hamburg.de>
	<4ABE0A5A.7020709@zbh.uni-hamburg.de>
	<ca0f59980909260613q789d8064v1d664f911088d8f1@mail.gmail.com>
	<4ABF4F23.1010506@zbh.uni-hamburg.de>
	<a5d587fb0909270448q69762f3eu1a3c86273f3c9a37@mail.gmail.com>
	<4ABF6203.1040009@zbh.uni-hamburg.de>
	<ca0f59980909270811s65329138p582754540f5c5903@mail.gmail.com>
	<4ABF884F.2080502@zbh.uni-hamburg.de>
Date: Sun, 27 Sep 2009 18:15:14 +0200
X-Google-Sender-Auth: b1d0128454be55be
Message-ID: <a5d587fb0909270915t66c77aa1r5072fbdea58ad4c9@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Macbook, Efi, Display mode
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
X-List-Received-Date: Sun, 27 Sep 2009 16:15:20 -0000

2009/9/27 Stefan Bienert <bienert@zbh.uni-hamburg.de>:
> Bean wrote:
>> On Sun, Sep 27, 2009 at 9:00 PM, Stefan Bienert
>> <bienert@zbh.uni-hamburg.de> wrote:
>>> For me, the screen freezes, so graphics seem not to be cleared.
>>>
>>>> I could perhaps try the efi graphics driver on some iMacs later
>>>> this/next week (depending on the location where you are reading this).
>>> That would be nice. I use Bean's repository.
>>
>> Hi,
>>
>> Most likely it doesn't get the frame buffer address right, so screen
>> is written to somewhere else, this also consist with the fact you
>> don't see any console output until x starts.
>>
>> BTW, when you use the linux command, it should show some line about
>> detected video card info, can you paste it here.
>>
>
> Ok, here is what I get after choosing the linux menu entry. Everything
> before the menu shows up, is to quick to read.
>
> OUTPUT-Start
> Rom image present.
> =C2=A0[Linux-bzimage, setup=3D0x2c00, size=3D0x2784a0]
> =C2=A0Video mode: 1280x800-32
> =C2=A0Frame buffer base: 0x80010000
> =C2=A0Video line length: 8192
> OUTPUT-End
>
> I hope this is the requested info. Do provide other stuff, I probably
> need a detailed instruction.
>
> BTW, I cannot switch to terminal from X after starting with Grub2.

Meaning that the keyboard combo does nothing or that switching to the
console does nothing?

It should not do anything visible if the console is drawn in a wrong
place as  suggested.

Thanks

Michal


