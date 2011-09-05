Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1R0f2a-000571-81
	for mharc-grub-devel@gnu.org; Mon, 05 Sep 2011 15:41:08 -0400
Received: from eggs.gnu.org ([140.186.70.92]:56975)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hramrach@gmail.com>) id 1R0f2X-00056b-BS
	for grub-devel@gnu.org; Mon, 05 Sep 2011 15:41:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <hramrach@gmail.com>) id 1R0f2W-0005cE-55
	for grub-devel@gnu.org; Mon, 05 Sep 2011 15:41:05 -0400
Received: from mail-pz0-f44.google.com ([209.85.210.44]:50284)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hramrach@gmail.com>) id 1R0f2V-0005bW-TB
	for grub-devel@gnu.org; Mon, 05 Sep 2011 15:41:04 -0400
Received: by pzk36 with SMTP id 36so9796961pzk.17
	for <grub-devel@gnu.org>; Mon, 05 Sep 2011 12:41:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:from:date
	:x-google-sender-auth:message-id:subject:to:content-type
	:content-transfer-encoding;
	bh=B36lH3j5mQ5Yp9ZPcbl9cLTGHGXlydE10RtAA3oPIto=;
	b=XdUaDhKcVb4L9LS/PaLEneLOEz7aLzJ4wz9ayvv6wtOTbxVRpz0r9TSGxwYvu+qwV/
	upSgz+1vtjAbF2JEiN0FLB1mHKIr4Yu20RJtt/0BgdqHuPDqDF0BRhBgGlY4yEMpznRo
	/6vh5z3aJb/bryqSbT5E9MHUA91SZf7pRTeMM=
Received: by 10.68.34.9 with SMTP id v9mr580375pbi.26.1315251662209; Mon, 05
	Sep 2011 12:41:02 -0700 (PDT)
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.142.226.16 with HTTP; Mon, 5 Sep 2011 12:40:42 -0700 (PDT)
In-Reply-To: <4E54C70A.8050503@gmail.com>
References: <CAOMqctR7bkfgax6nz+K9RLT5pahOUg-ZpWwtFVOQgwZ=uZzWcA@mail.gmail.com>
	<4E54C70A.8050503@gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
Date: Mon, 5 Sep 2011 21:40:42 +0200
X-Google-Sender-Auth: I3X08BblpmtpzgoEqXlcnkhCZPc
Message-ID: <CAOMqctRQKf0e9CpTG4H8GVABWZUwrQb4+8Mos0Wnu5--FVkT-g@mail.gmail.com>
Subject: Re: Timeout broken with serial port
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.210.44
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 05 Sep 2011 19:41:06 -0000

2011/8/24 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 24.08.2011 11:16, Michal Suchanek wrote:
>> Hello,
>>
>> I was experiencing a mysterious error with grub. It would not boot
>> with timeout set.
>>
>> It turns out that setting serial IO disables timeout.
> Check your contacts. Bad contacts are known to send noise on I/O which
> GRUB interprets as keypresses.

I did not have the cable connected at all at the other end. Connecting
it to my notebook resolves the problem.

Still it is definitely a bug in Grub that it interprets noise as keypresses=
.

Is there not DTR line?

If every switch with serial console failed to boot when there is
nothing connected to it there would be no internet. This is not how a
serial enabled device should behave.

Thanks

Michal

