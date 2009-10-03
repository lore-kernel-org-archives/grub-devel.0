Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MuB2p-0000ds-KG
	for mharc-grub-devel@gnu.org; Sat, 03 Oct 2009 16:17:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MuB2n-0000dQ-7A
	for grub-devel@gnu.org; Sat, 03 Oct 2009 16:17:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MuB2h-0000bT-8P
	for grub-devel@gnu.org; Sat, 03 Oct 2009 16:17:27 -0400
Received: from [199.232.76.173] (port=54875 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MuB2h-0000bP-5c
	for grub-devel@gnu.org; Sat, 03 Oct 2009 16:17:23 -0400
Received: from mail-pz0-f181.google.com ([209.85.222.181]:64647)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MuB2g-0000oG-PD
	for grub-devel@gnu.org; Sat, 03 Oct 2009 16:17:22 -0400
Received: by pzk11 with SMTP id 11so524569pzk.14
	for <grub-devel@gnu.org>; Sat, 03 Oct 2009 13:17:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=F52AJlBGU5G5YnLKzrKUmsuElhTFIMq8ArDNgGd0B7g=;
	b=ICbnXa1SnHMvILvX6bAdiRRdZKA+/fsZfs9tTgSPiPWoNeG2j0YhoPOrXFbaK2B/dP
	WIxJYylN+F+Gh7EHKH00oBj6rbYvYCvL18JsC6dEy1aLLnvHoORauUhe0gefOKv7Q2J9
	0+pN9wfnTGD8ilmEjtv8rQmP1ea9O9+NKPIn8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=ouWnDffwRcy7KUosz3EDaqRiJYfPwItxU8Jd22viCktl4ZKjROsyrMgWQiyNF7ui31
	kzTzHNvhj0bW1Wkz9waY91ka2La9Y2C9u/OjHy5BUSmpIAUncNW4lrvpZzEyuXnMnZhF
	Ok4Le+am7nw9rTpMeHBLfWMRKrWaw8wk1VPYQ=
MIME-Version: 1.0
Received: by 10.140.142.11 with SMTP id p11mr826720rvd.21.1254601039653; Sat, 
	03 Oct 2009 13:17:19 -0700 (PDT)
In-Reply-To: <4AC7A1A8.6080901@zbh.uni-hamburg.de>
References: <4AB65A8C.9020809@zbh.uni-hamburg.de>
	<ca0f59980909260613q789d8064v1d664f911088d8f1@mail.gmail.com>
	<4ABF4F23.1010506@zbh.uni-hamburg.de>
	<a5d587fb0909270448q69762f3eu1a3c86273f3c9a37@mail.gmail.com>
	<4ABF6203.1040009@zbh.uni-hamburg.de>
	<ca0f59980909270811s65329138p582754540f5c5903@mail.gmail.com>
	<4ABF884F.2080502@zbh.uni-hamburg.de>
	<ca0f59980909271139l166097d9vaa50ea2ceabc6971@mail.gmail.com>
	<4ABFB39E.8020105@zbh.uni-hamburg.de>
	<4AC7A1A8.6080901@zbh.uni-hamburg.de>
Date: Sun, 4 Oct 2009 04:17:19 +0800
Message-ID: <ca0f59980910031317u58bced91y1331165aaaf7cc93@mail.gmail.com>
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
X-List-Received-Date: Sat, 03 Oct 2009 20:17:29 -0000

On Sun, Oct 4, 2009 at 3:10 AM, Stefan Bienert
<bienert@zbh.uni-hamburg.de> wrote:
> Hi again!
>
> Do we have any news on the gfxterm problem in Grub2-EFI?
>
> greetings,
>
> Stefan
>
>>>> OUTPUT-Start
>>>> Rom image present.
>>>> =A0[Linux-bzimage, setup=3D0x2c00, size=3D0x2784a0]
>>>> =A0Video mode: 1280x800-32
>>>> =A0Frame buffer base: 0x80010000
>>>> =A0Video line length: 8192
>>>> OUTPUT-End
>>>>
>>>> I hope this is the requested info. Do provide other stuff, I probably
>>>> need a detailed instruction.
>>>>
>>> Hi,
>>>
>>> This looks legit for me, I don't know why it does work, perhaps it
>>> write to the other video card ?
>>
>> Ohter video card? I have a Macbook, NOT a Macbook Pro. I have only one c=
ard!
>>
>>>> BTW, I cannot switch to terminal from X after starting with Grub2.
>>
>>> Yep, this is normal. EFI uses non zero gart address, but linux assume
>>> 0. X would reset gart, but after it exits, the original gart address
>>> is restored and which would cause problem.
>>
>> OK, so we know that there is something broken but everything is behaving
>> =A0like one would expect in this situation? That sounds relatively optim=
istic.

Hi,

Oh, that could be the double buffer problem, perhaps you can try my
latest graphic menu test demo in the menu branch.


--=20
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


