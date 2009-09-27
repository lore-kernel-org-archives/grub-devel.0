Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MryoA-0001Zt-0v
	for mharc-grub-devel@gnu.org; Sun, 27 Sep 2009 14:49:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mryo7-0001Zf-O2
	for grub-devel@gnu.org; Sun, 27 Sep 2009 14:49:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mryo2-0001ZT-9S
	for grub-devel@gnu.org; Sun, 27 Sep 2009 14:49:14 -0400
Received: from [199.232.76.173] (port=44968 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mryo2-0001ZQ-3e
	for grub-devel@gnu.org; Sun, 27 Sep 2009 14:49:10 -0400
Received: from rzaixsrv2.rrz.uni-hamburg.de ([134.100.32.71]:63099)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <bienert@zbh.uni-hamburg.de>) id 1Mryo1-0008VS-I7
	for grub-devel@gnu.org; Sun, 27 Sep 2009 14:49:09 -0400
Received: from wendelstein.zbh.uni-hamburg.de (wendelstein.zbh.uni-hamburg.de
	[134.100.209.3])
	by rzaixsrv2.rrz.uni-hamburg.de (8.13.6/8.12.9) with ESMTP id
	n8RIn7XR027210
	for <grub-devel@gnu.org>; Sun, 27 Sep 2009 20:49:07 +0200
Received: from localhost (localhost [127.0.0.1])
	by wendelstein.zbh.uni-hamburg.de (Postfix) with ESMTP id A4DBE164D70
	for <grub-devel@gnu.org>; Sun, 27 Sep 2009 20:49:07 +0200 (CEST)
Received: from wendelstein.zbh.uni-hamburg.de ([127.0.0.1])
	by localhost (wendelstein [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id 26251-04 for <grub-devel@gnu.org>;
	Sun, 27 Sep 2009 20:49:03 +0200 (CEST)
Received: from lausanne.zbh.uni-hamburg.de (lausanne.zbh.uni-hamburg.de
	[134.100.209.143])
	by wendelstein.zbh.uni-hamburg.de (Postfix) with ESMTP id 11FEE164D08
	for <grub-devel@gnu.org>; Sun, 27 Sep 2009 20:49:03 +0200 (CEST)
Received: from [127.0.0.1] (localhost [127.0.0.1])
	by lausanne.zbh.uni-hamburg.de (Postfix) with ESMTP id EA4D21C0C2A
	for <grub-devel@gnu.org>; Sun, 27 Sep 2009 20:49:02 +0200 (CEST)
Message-ID: <4ABFB39E.8020105@zbh.uni-hamburg.de>
Date: Sun, 27 Sep 2009 20:49:02 +0200
From: Stefan Bienert <bienert@zbh.uni-hamburg.de>
User-Agent: Thunderbird 2.0.0.23 (X11/20090923)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <4AB65A8C.9020809@zbh.uni-hamburg.de>	<ca0f59980909222003v3a48c967n6ec8a8f7fb8e4248@mail.gmail.com>	<4ABBBC1B.7020102@zbh.uni-hamburg.de>	<4ABE0A5A.7020709@zbh.uni-hamburg.de>	<ca0f59980909260613q789d8064v1d664f911088d8f1@mail.gmail.com>	<4ABF4F23.1010506@zbh.uni-hamburg.de>	<a5d587fb0909270448q69762f3eu1a3c86273f3c9a37@mail.gmail.com>	<4ABF6203.1040009@zbh.uni-hamburg.de>	<ca0f59980909270811s65329138p582754540f5c5903@mail.gmail.com>	<4ABF884F.2080502@zbh.uni-hamburg.de>
	<ca0f59980909271139l166097d9vaa50ea2ceabc6971@mail.gmail.com>
In-Reply-To: <ca0f59980909271139l166097d9vaa50ea2ceabc6971@mail.gmail.com>
X-Enigmail-Version: 0.95.7
Content-Type: text/plain; charset=ISO-8859-1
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
X-List-Received-Date: Sun, 27 Sep 2009 18:49:16 -0000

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
> 
> Hi,
> 
> This looks legit for me, I don't know why it does work, perhaps it
> write to the other video card ?

Ohter video card? I have a Macbook, NOT a Macbook Pro. I have only one card!

>> BTW, I cannot switch to terminal from X after starting with Grub2.

> Yep, this is normal. EFI uses non zero gart address, but linux assume
> 0. X would reset gart, but after it exits, the original gart address
> is restored and which would cause problem.

OK, so we know that there is something broken but everything is behaving
 like one would expect in this situation? That sounds relatively optimistic.

greetings,

Stefan




