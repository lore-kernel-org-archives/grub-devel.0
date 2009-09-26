Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MreCX-0002Aa-RU
	for mharc-grub-devel@gnu.org; Sat, 26 Sep 2009 16:49:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MreCV-00029l-SR
	for grub-devel@gnu.org; Sat, 26 Sep 2009 16:49:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MreCP-00027F-Jo
	for grub-devel@gnu.org; Sat, 26 Sep 2009 16:49:02 -0400
Received: from [199.232.76.173] (port=33970 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MreCP-00027B-HH
	for grub-devel@gnu.org; Sat, 26 Sep 2009 16:48:57 -0400
Received: from rzaixsrv2.rrz.uni-hamburg.de ([134.100.32.71]:63438)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <bienert@zbh.uni-hamburg.de>) id 1MreCO-0002KZ-V4
	for grub-devel@gnu.org; Sat, 26 Sep 2009 16:48:57 -0400
Received: from wendelstein.zbh.uni-hamburg.de (wendelstein.zbh.uni-hamburg.de
	[134.100.209.3])
	by rzaixsrv2.rrz.uni-hamburg.de (8.13.6/8.12.9) with ESMTP id
	n8QKmt2K014110
	for <grub-devel@gnu.org>; Sat, 26 Sep 2009 22:48:55 +0200
Received: from localhost (localhost [127.0.0.1])
	by wendelstein.zbh.uni-hamburg.de (Postfix) with ESMTP id 4CFB920109
	for <grub-devel@gnu.org>; Sat, 26 Sep 2009 22:48:55 +0200 (CEST)
Received: from wendelstein.zbh.uni-hamburg.de ([127.0.0.1])
	by localhost (wendelstein [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id 14577-10 for <grub-devel@gnu.org>;
	Sat, 26 Sep 2009 22:48:50 +0200 (CEST)
Received: from lausanne.zbh.uni-hamburg.de (lausanne.zbh.uni-hamburg.de
	[134.100.209.143])
	by wendelstein.zbh.uni-hamburg.de (Postfix) with ESMTP id 9D14020108
	for <grub-devel@gnu.org>; Sat, 26 Sep 2009 22:48:50 +0200 (CEST)
Received: from [127.0.0.1] (localhost [127.0.0.1])
	by lausanne.zbh.uni-hamburg.de (Postfix) with ESMTP id 7A1481C06DC
	for <grub-devel@gnu.org>; Sat, 26 Sep 2009 22:48:50 +0200 (CEST)
Message-ID: <4ABE7E32.70604@zbh.uni-hamburg.de>
Date: Sat, 26 Sep 2009 22:48:50 +0200
From: Stefan Bienert <bienert@zbh.uni-hamburg.de>
User-Agent: Thunderbird 2.0.0.23 (X11/20090923)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <4AB65A8C.9020809@zbh.uni-hamburg.de>	<4AB8E0DE.4040908@zbh.uni-hamburg.de>	<a5d587fb0909220741x17843680p11ddcab190ca4e64@mail.gmail.com>	<4AB8EA28.5010209@zbh.uni-hamburg.de>	<a5d587fb0909220829g6ba446d7p20f8dd67291d4467@mail.gmail.com>	<4AB90A90.7000703@zbh.uni-hamburg.de>	<1253641375.2840.32.camel@fz.local>	<4AB90F3F.7020904@zbh.uni-hamburg.de>	<ca0f59980909221127l44459a9fucbf4730b08fe1d70@mail.gmail.com>	<4AB92F99.3020302@zbh.uni-hamburg.de>	<ca0f59980909222003v3a48c967n6ec8a8f7fb8e4248@mail.gmail.com>	<4ABBBC1B.7020102@zbh.uni-hamburg.de>	<4ABE0A5A.7020709@zbh.uni-hamburg.de>	<4ABE245E.5030909@gmail.com>
	<4ABE71A6.6000707@zbh.uni-hamburg.de>
	<1253995266.4058.6.camel@fz.local>
In-Reply-To: <1253995266.4058.6.camel@fz.local>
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
X-List-Received-Date: Sat, 26 Sep 2009 20:49:04 -0000

And another "Hi",

update: Using '--file' in the search did the trick! I really start
loving Grub2: Really faster booting, seems to be easy to configure...

>>>> 2 days of booting with grub2 in EFI mode and still happy...
>>>>
>>>> Now I have several further questions:
>>>>
>>>> - Depending on whether an USB disk is connected, or not, the hd numbers
>>>> change. Is there a setup to avoid changing the numbers in the entries on
>>>> boot?
>>>>   
>>> Use UUIDs
>> What is that?
> 
> http://en.wikipedia.org/wiki/UUID

You know, you make feeling me like a noob again.

>>  Where do I get it from? 
> 
> grub-probe -t fs_uuid /
> or grub-probe -t fs_uuid -d /dev/sda1
> 
>> How do I incorporate this into
>> grub.cg?

> search --set --fs-uuid abc-123...

Just for the sake of completion: abc-123.../path/to/kernel?

I prefer using the search for a file, since I may switch disks without
resetting the uuid.

Now for the eye-candy...

greetings and many, many thanks,

Stefan


