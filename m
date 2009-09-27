Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MryeV-0006eu-CI
	for mharc-grub-devel@gnu.org; Sun, 27 Sep 2009 14:39:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MryeT-0006eZ-VZ
	for grub-devel@gnu.org; Sun, 27 Sep 2009 14:39:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MryeN-0006eN-OO
	for grub-devel@gnu.org; Sun, 27 Sep 2009 14:39:16 -0400
Received: from [199.232.76.173] (port=60597 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MryeN-0006eJ-KM
	for grub-devel@gnu.org; Sun, 27 Sep 2009 14:39:11 -0400
Received: from mail-pz0-f192.google.com ([209.85.222.192]:62258)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MryeN-00075G-74
	for grub-devel@gnu.org; Sun, 27 Sep 2009 14:39:11 -0400
Received: by pzk30 with SMTP id 30so1793434pzk.24
	for <grub-devel@gnu.org>; Sun, 27 Sep 2009 11:39:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=J53Qbf2eugVkZLmQTOPW8PWd8uUKaJrMgIE+cuxZU6s=;
	b=EiE8RFL6/j/5Pq2dsBZhGV5Yu4J9PABAPYy1SQXYmPdoyGMhaR3Z6/8oxYc8MW+KP1
	uwv1haM/BT+R89mVfDhurNvWmNEVLkOcJKN4yGikNK+xlCETko6luPNbUX1s448wKMkq
	3fyXIk92hIVV/Oo8Bb5+dctGPVw+YlCDjEFlU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Sqbj7eCKxb6sFx8fBAImAEiKZPnyRaJcWu3rKNrnet0wgPVKoXXKyhDS5ARMh1J1ub
	0pfF5Hxm5SJIvsK0T7Vr4V9zc2BmuFkIokPStPliepXRepipevyWY8DI4SZD1dxr7Yi6
	f1mPGauZsvEcDIRfmrlDU4vpmGsVP06lZrIAQ=
MIME-Version: 1.0
Received: by 10.140.247.10 with SMTP id u10mr88431rvh.2.1254076750066; Sun, 27 
	Sep 2009 11:39:10 -0700 (PDT)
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
Date: Mon, 28 Sep 2009 02:39:10 +0800
Message-ID: <ca0f59980909271139l166097d9vaa50ea2ceabc6971@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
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
X-List-Received-Date: Sun, 27 Sep 2009 18:39:18 -0000

On Sun, Sep 27, 2009 at 11:44 PM, Stefan Bienert
<bienert@zbh.uni-hamburg.de> wrote:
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
> =A0[Linux-bzimage, setup=3D0x2c00, size=3D0x2784a0]
> =A0Video mode: 1280x800-32
> =A0Frame buffer base: 0x80010000
> =A0Video line length: 8192
> OUTPUT-End
>
> I hope this is the requested info. Do provide other stuff, I probably
> need a detailed instruction.
>

Hi,

This looks legit for me, I don't know why it does work, perhaps it
write to the other video card ?

> BTW, I cannot switch to terminal from X after starting with Grub2.

Yep, this is normal. EFI uses non zero gart address, but linux assume
0. X would reset gart, but after it exits, the original gart address
is restored and which would cause problem.

--=20
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


