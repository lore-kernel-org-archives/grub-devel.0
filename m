Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mq6Tk-0000RG-KT
	for mharc-grub-devel@gnu.org; Tue, 22 Sep 2009 10:36:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mq6Th-0000QL-Pp
	for grub-devel@gnu.org; Tue, 22 Sep 2009 10:36:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mq6Td-0000PO-BO
	for grub-devel@gnu.org; Tue, 22 Sep 2009 10:36:25 -0400
Received: from [199.232.76.173] (port=35960 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mq6Td-0000PL-7s
	for grub-devel@gnu.org; Tue, 22 Sep 2009 10:36:21 -0400
Received: from rzaixsrv2.rrz.uni-hamburg.de ([134.100.32.71]:59344)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <bienert@zbh.uni-hamburg.de>) id 1Mq6Tc-0008A2-GJ
	for grub-devel@gnu.org; Tue, 22 Sep 2009 10:36:20 -0400
Received: from wendelstein.zbh.uni-hamburg.de (wendelstein.zbh.uni-hamburg.de
	[134.100.209.3])
	by rzaixsrv2.rrz.uni-hamburg.de (8.13.6/8.12.9) with ESMTP id
	n8MEaHqt048300
	for <grub-devel@gnu.org>; Tue, 22 Sep 2009 16:36:17 +0200
Received: from localhost (localhost [127.0.0.1])
	by wendelstein.zbh.uni-hamburg.de (Postfix) with ESMTP id 91810164D72
	for <grub-devel@gnu.org>; Tue, 22 Sep 2009 16:36:17 +0200 (CEST)
Received: from wendelstein.zbh.uni-hamburg.de ([127.0.0.1])
	by localhost (wendelstein [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id 12010-01 for <grub-devel@gnu.org>;
	Tue, 22 Sep 2009 16:36:13 +0200 (CEST)
Received: from lausanne.zbh.uni-hamburg.de (lausanne.zbh.uni-hamburg.de
	[134.100.209.143])
	by wendelstein.zbh.uni-hamburg.de (Postfix) with ESMTP id 19BF2164D70
	for <grub-devel@gnu.org>; Tue, 22 Sep 2009 16:36:13 +0200 (CEST)
Received: from [127.0.0.1] (localhost [127.0.0.1])
	by lausanne.zbh.uni-hamburg.de (Postfix) with ESMTP id EFBDF1C0C28
	for <grub-devel@gnu.org>; Tue, 22 Sep 2009 16:36:12 +0200 (CEST)
Message-ID: <4AB8E0DE.4040908@zbh.uni-hamburg.de>
Date: Tue, 22 Sep 2009 16:36:14 +0200
From: Stefan Bienert <bienert@zbh.uni-hamburg.de>
User-Agent: Thunderbird 2.0.0.23 (X11/20090912)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <4AB65A8C.9020809@zbh.uni-hamburg.de>
	<4AB689CA.3030404@gmail.com>	<4AB7C750.3050200@zbh.uni-hamburg.de>	<4AB7ECDD.8030007@zbh.uni-hamburg.de>
	<a5d587fb0909220701x20395bd9k2917cbc9b9a43a5c@mail.gmail.com>
In-Reply-To: <a5d587fb0909220701x20395bd9k2917cbc9b9a43a5c@mail.gmail.com>
X-Enigmail-Version: 0.95.7
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: AIX 4.3.2 and earlier
Subject: Re: Grub2 and Efi (MacBook 5,1)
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
X-List-Received-Date: Tue, 22 Sep 2009 14:36:26 -0000

>>> This is my grub-mkimage line:
>>> grub-mkimage -o grub.efi part_gpt hfsplus fat ext2 normal chain boot
>>> configfile part_apple appleldr
>>>
>>> Next I try to include all modules.
>>>
>>> greetings,
>>>
>>> Stefan
>> OK, now I've included ALL modules BUT kernel in yesterdays SVN version
>> and I'm at the same state as with 1.96: Menu appears, items can be
>> choosed but the system hangs after giving some, what I guess is, video data.
>>
>>
> 
> Why noefi?
> 
> Doesn't this cause problems?

There is no module noefi.mod in my lib/grub2/x86_64.

greetings

Stefan



