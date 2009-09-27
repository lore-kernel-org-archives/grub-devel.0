Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mrwwx-000302-16
	for mharc-grub-devel@gnu.org; Sun, 27 Sep 2009 12:50:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mrwwu-0002zx-I0
	for grub-devel@gnu.org; Sun, 27 Sep 2009 12:50:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mrwwp-0002zk-6n
	for grub-devel@gnu.org; Sun, 27 Sep 2009 12:50:11 -0400
Received: from [199.232.76.173] (port=43568 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mrwwp-0002zh-3G
	for grub-devel@gnu.org; Sun, 27 Sep 2009 12:50:07 -0400
Received: from rzaixsrv2.rrz.uni-hamburg.de ([134.100.32.71]:60022)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <bienert@zbh.uni-hamburg.de>) id 1Mrwwo-0001Zb-IM
	for grub-devel@gnu.org; Sun, 27 Sep 2009 12:50:06 -0400
Received: from wendelstein.zbh.uni-hamburg.de (wendelstein.zbh.uni-hamburg.de
	[134.100.209.3])
	by rzaixsrv2.rrz.uni-hamburg.de (8.13.6/8.12.9) with ESMTP id
	n8RGo4KC068714
	for <grub-devel@gnu.org>; Sun, 27 Sep 2009 18:50:05 +0200
Received: from localhost (localhost [127.0.0.1])
	by wendelstein.zbh.uni-hamburg.de (Postfix) with ESMTP id E29C9164D1F
	for <grub-devel@gnu.org>; Sun, 27 Sep 2009 18:50:04 +0200 (CEST)
Received: from wendelstein.zbh.uni-hamburg.de ([127.0.0.1])
	by localhost (wendelstein [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id 25231-01 for <grub-devel@gnu.org>;
	Sun, 27 Sep 2009 18:50:00 +0200 (CEST)
Received: from lausanne.zbh.uni-hamburg.de (lausanne.zbh.uni-hamburg.de
	[134.100.209.143])
	by wendelstein.zbh.uni-hamburg.de (Postfix) with ESMTP id 3798A164D09
	for <grub-devel@gnu.org>; Sun, 27 Sep 2009 18:50:00 +0200 (CEST)
Received: from [127.0.0.1] (localhost [127.0.0.1])
	by lausanne.zbh.uni-hamburg.de (Postfix) with ESMTP id 1B8001C0C29
	for <grub-devel@gnu.org>; Sun, 27 Sep 2009 18:50:00 +0200 (CEST)
Message-ID: <4ABF97B7.7020400@zbh.uni-hamburg.de>
Date: Sun, 27 Sep 2009 18:49:59 +0200
From: Stefan Bienert <bienert@zbh.uni-hamburg.de>
User-Agent: Thunderbird 2.0.0.23 (X11/20090923)
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <4AB65A8C.9020809@zbh.uni-hamburg.de>	<ca0f59980909222003v3a48c967n6ec8a8f7fb8e4248@mail.gmail.com>	<4ABBBC1B.7020102@zbh.uni-hamburg.de>	<4ABE0A5A.7020709@zbh.uni-hamburg.de>	<ca0f59980909260613q789d8064v1d664f911088d8f1@mail.gmail.com>	<4ABF4F23.1010506@zbh.uni-hamburg.de>	<a5d587fb0909270448q69762f3eu1a3c86273f3c9a37@mail.gmail.com>	<4ABF6203.1040009@zbh.uni-hamburg.de>	<ca0f59980909270811s65329138p582754540f5c5903@mail.gmail.com>	<4ABF884F.2080502@zbh.uni-hamburg.de>
	<a5d587fb0909270915t66c77aa1r5072fbdea58ad4c9@mail.gmail.com>
In-Reply-To: <a5d587fb0909270915t66c77aa1r5072fbdea58ad4c9@mail.gmail.com>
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
X-List-Received-Date: Sun, 27 Sep 2009 16:50:13 -0000

Michal Suchanek wrote:
> 2009/9/27 Stefan Bienert <bienert@zbh.uni-hamburg.de>:
>> Bean wrote:
>>> On Sun, Sep 27, 2009 at 9:00 PM, Stefan Bienert
>>> <bienert@zbh.uni-hamburg.de> wrote:
>>>> For me, the screen freezes, so graphics seem not to be cleared.
>>>>
>>>>> I could perhaps try the efi graphics driver on some iMacs later
>>>>> this/next week (depending on the location where you are reading this).
>>>> That would be nice. I use Bean's repository.
>>> Hi,
>>>
>>> Most likely it doesn't get the frame buffer address right, so screen
>>> is written to somewhere else, this also consist with the fact you
>>> don't see any console output until x starts.
>>>
>>> BTW, when you use the linux command, it should show some line about
>>> detected video card info, can you paste it here.
>>>
>> Ok, here is what I get after choosing the linux menu entry. Everything
>> before the menu shows up, is to quick to read.
>>
>> OUTPUT-Start
>> Rom image present.
>>  [Linux-bzimage, setup=0x2c00, size=0x2784a0]
>>  Video mode: 1280x800-32
>>  Frame buffer base: 0x80010000
>>  Video line length: 8192
>> OUTPUT-End
>>
>> I hope this is the requested info. Do provide other stuff, I probably
>> need a detailed instruction.
>>
>> BTW, I cannot switch to terminal from X after starting with Grub2.
> 
> Meaning that the keyboard combo does nothing or that switching to the
> console does nothing?
> 
> It should not do anything visible if the console is drawn in a wrong
> place as  suggested.

Screen switches to "nothing". So X switches to the console and then the
screen stays black.

greetings,

Stefan


