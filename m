Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MrtNI-0005R2-C7
	for mharc-grub-devel@gnu.org; Sun, 27 Sep 2009 09:01:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MrtND-0005QB-GN
	for grub-devel@gnu.org; Sun, 27 Sep 2009 09:01:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MrtN7-0005PV-Em
	for grub-devel@gnu.org; Sun, 27 Sep 2009 09:01:06 -0400
Received: from [199.232.76.173] (port=37816 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MrtN7-0005PR-AA
	for grub-devel@gnu.org; Sun, 27 Sep 2009 09:01:01 -0400
Received: from rzaixsrv2.rrz.uni-hamburg.de ([134.100.32.71]:53471)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <bienert@zbh.uni-hamburg.de>) id 1MrtN6-0007Yb-KC
	for grub-devel@gnu.org; Sun, 27 Sep 2009 09:01:00 -0400
Received: from wendelstein.zbh.uni-hamburg.de (wendelstein.zbh.uni-hamburg.de
	[134.100.209.3])
	by rzaixsrv2.rrz.uni-hamburg.de (8.13.6/8.12.9) with ESMTP id
	n8RD0uFD063712
	for <grub-devel@gnu.org>; Sun, 27 Sep 2009 15:00:56 +0200
Received: from localhost (localhost [127.0.0.1])
	by wendelstein.zbh.uni-hamburg.de (Postfix) with ESMTP id ADAB1164D70
	for <grub-devel@gnu.org>; Sun, 27 Sep 2009 15:00:56 +0200 (CEST)
Received: from wendelstein.zbh.uni-hamburg.de ([127.0.0.1])
	by localhost (wendelstein [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id 23056-07 for <grub-devel@gnu.org>;
	Sun, 27 Sep 2009 15:00:52 +0200 (CEST)
Received: from lausanne.zbh.uni-hamburg.de (lausanne.zbh.uni-hamburg.de
	[134.100.209.143])
	by wendelstein.zbh.uni-hamburg.de (Postfix) with ESMTP id 17026164D08
	for <grub-devel@gnu.org>; Sun, 27 Sep 2009 15:00:52 +0200 (CEST)
Received: from [127.0.0.1] (localhost [127.0.0.1])
	by lausanne.zbh.uni-hamburg.de (Postfix) with ESMTP id EB3E51C06DA
	for <grub-devel@gnu.org>; Sun, 27 Sep 2009 15:00:51 +0200 (CEST)
Message-ID: <4ABF6203.1040009@zbh.uni-hamburg.de>
Date: Sun, 27 Sep 2009 15:00:51 +0200
From: Stefan Bienert <bienert@zbh.uni-hamburg.de>
User-Agent: Thunderbird 2.0.0.23 (X11/20090923)
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <4AB65A8C.9020809@zbh.uni-hamburg.de>	<1253641375.2840.32.camel@fz.local>	<4AB90F3F.7020904@zbh.uni-hamburg.de>	<ca0f59980909221127l44459a9fucbf4730b08fe1d70@mail.gmail.com>	<4AB92F99.3020302@zbh.uni-hamburg.de>	<ca0f59980909222003v3a48c967n6ec8a8f7fb8e4248@mail.gmail.com>	<4ABBBC1B.7020102@zbh.uni-hamburg.de>	<4ABE0A5A.7020709@zbh.uni-hamburg.de>	<ca0f59980909260613q789d8064v1d664f911088d8f1@mail.gmail.com>	<4ABF4F23.1010506@zbh.uni-hamburg.de>
	<a5d587fb0909270448q69762f3eu1a3c86273f3c9a37@mail.gmail.com>
In-Reply-To: <a5d587fb0909270448q69762f3eu1a3c86273f3c9a37@mail.gmail.com>
X-Enigmail-Version: 0.95.7
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: AIX 4.3.2 and earlier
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
X-List-Received-Date: Sun, 27 Sep 2009 13:01:08 -0000

Michal Suchanek wrote:
> 2009/9/27 Stefan Bienert <bienert@zbh.uni-hamburg.de>:
>>>> - The menu is rather small, is it possible to expand the display to
>>>> 1280x800?
>>>>
>>>> - Since I own a Macbook, I want my boot manager nice and shiny. How do I
>>>> set the looks? E.g. Background image? Couldn't find helpful info in the
>>>> manual-draft.
>>> If you use my repo, you can enable graphic mode for EFI, it even
>>> allows you to set a background image. Add these lines in grub.cfg:
>>> set gfxmode="0x0"
>>> loadfont /unifont.pf2
>>> terminal_output.gfxterm
>>> background_image /splash.png
>> So, my grub.cfg now contains:
>>
>> set gfxmode="0x0"
>> search --set --file /boot/unifont.pf2
>> loadfont /boot/unifont.pf2
>> terminal_output.gfxterm
>> search --set --file /boot/splash.jpg
>> background_image /boot/splash.jpg
>>
>> But this does not work. I also tried loading gfxterm in the
>> grub2-console. Even with insmod video, insmod efi_fb before.
>> If I cast terminal_output.gfxterm to the console, grub2 seems to hang.
>>
> 
> Guess it might be broken.
> 
> Who has actually tested efi graphics, and on what hardware?
> 
> Does it clear/reset graphics before it hangs? If not we could perhaps
> add some debug prints to find out what it is doing before the hang.

For me, the screen freezes, so graphics seem not to be cleared.

> I could perhaps try the efi graphics driver on some iMacs later
> this/next week (depending on the location where you are reading this).

That would be nice. I use Bean's repository.

greetings,

Stefan


