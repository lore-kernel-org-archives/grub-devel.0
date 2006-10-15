Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GZ878-0005CQ-IH
	for mharc-grub-devel@gnu.org; Sun, 15 Oct 2006 11:41:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GZ876-000598-W1
	for grub-devel@gnu.org; Sun, 15 Oct 2006 11:41:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GZ875-000558-N9
	for grub-devel@gnu.org; Sun, 15 Oct 2006 11:41:20 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GZ875-00053w-GF
	for grub-devel@gnu.org; Sun, 15 Oct 2006 11:41:19 -0400
Received: from [147.87.98.10] (helo=mail.blastwave.org)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1GZ8G0-0000vW-FX
	for grub-devel@gnu.org; Sun, 15 Oct 2006 11:50:32 -0400
Received: from localhost (localhost [127.0.0.1])
	by mail.blastwave.org (Postfix) with ESMTP id 65C3CF940
	for <grub-devel@gnu.org>; Sun, 15 Oct 2006 17:41:17 +0200 (MEST)
X-Virus-Scanned: amavisd-new at blastwave.org
Received: from mail.blastwave.org ([127.0.0.1])
	by localhost (enterprise.blastwave.org [127.0.0.1]) (amavisd-new,
	port 10024) with LMTP id 4w6g0clsQMs1 for <grub-devel@gnu.org>;
	Sun, 15 Oct 2006 17:41:15 +0200 (MEST)
Received: by mail.blastwave.org (Postfix, from userid 80)
	id 55E82F937; Sun, 15 Oct 2006 17:41:15 +0200 (MEST)
Received: from 24.146.17.108 (SquirrelMail authenticated user dclarke)
	by mail.blastwave.org with HTTP;
	Sun, 15 Oct 2006 11:41:15 -0400 (EDT)
Message-ID: <1241.24.146.17.108.1160926875.squirrel@mail.blastwave.org>
In-Reply-To: <45325591.6030909@gmail.com>
References: <200610151651.32868.okuji@enbug.org>
	<20061015153104.GA12994@coresystems.de> <45325591.6030909@gmail.com>
Date: Sun, 15 Oct 2006 11:41:15 -0400 (EDT)
From: "Dennis Clarke" <dclarke@blastwave.org>
To: "The development of GRUB 2" <grub-devel@gnu.org>
User-Agent: SquirrelMail/1.4.8
MIME-Version: 1.0
Content-Type: text/plain;charset=iso-8859-1
X-Priority: 3 (Normal)
Importance: Normal
Content-Transfer-Encoding: quoted-printable
Subject: Re: GRUB 1.95 is released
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
X-List-Received-Date: Sun, 15 Oct 2006 15:41:21 -0000


> Stefan Reinauer wrote:
>
>>* Yoshinori K. Okuji <okuji@enbug.org> [061015 16:51]:
>>
>>
>>>* Number partitions from 1 instead of 0. For instance, the first
>>>  partition of "hd0" is now "hd0,1" but not "hd0,0".
>>>
>>>
>>
>>Hm. What's the reason for being inconsistent here?
>>
>>If changing the partition naming scheme, I would have thought it'd
>>become hd1,1. But why is the first disk 0 and the first partition 1?
>>
>>Using Linux style names might make sense as well... hda1,...
>>
>>
>>
> It was already discussed plenty of times and the answer is that with
> BIOS it's impossible to guess the linux's names, so it would just
> confuse the users
>

Or it may be Solaris or OS/2 Warp or some OS not yet released.

dc



