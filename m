Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mq5vb-0001Oq-9H
	for mharc-grub-devel@gnu.org; Tue, 22 Sep 2009 10:01:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mq5vZ-0001Mw-9s
	for grub-devel@gnu.org; Tue, 22 Sep 2009 10:01:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mq5vY-0001Md-Ib
	for grub-devel@gnu.org; Tue, 22 Sep 2009 10:01:08 -0400
Received: from [199.232.76.173] (port=55414 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mq5vY-0001MY-Dk
	for grub-devel@gnu.org; Tue, 22 Sep 2009 10:01:08 -0400
Received: from fg-out-1718.google.com ([72.14.220.158]:55254)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1Mq5vW-0000xB-Q6
	for grub-devel@gnu.org; Tue, 22 Sep 2009 10:01:07 -0400
Received: by fg-out-1718.google.com with SMTP id 22so1261639fge.12
	for <grub-devel@gnu.org>; Tue, 22 Sep 2009 07:01:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type; bh=JjV56ccmC54+IPEqCUUIwy/SFLQuzqR+GatYTcZFHWM=;
	b=oWBEO7GYOS1pySgnlJZauTTntfzL2c0TOKxXhBtY/IwYB6XXy2hELgpwwv9Aokjm/b
	ikhWOxJtaECDnI+sEbGz1eWWS1Gzn1szF3KBm8GLR3DUutk+oFo/oF/mX4j6OHHF4+47
	1upesgGoNFGH/1ZxSUeLB89wnQDeSBWtPygLE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=Xulgghlg8GQD0ebp6kOJ6MzrR5xH/nben6gMKD8Q0ezk0GMx6KDOeJPIK150SgCe8G
	NWbGx7+ZJWetDCRsOgYywvXgM5XQpVFeuXNcM6A2oPQJnjhOJcaVSPASZyoTvTnls5Jh
	NURtVTVYS1VAheA7Ay4EZByLcV0RMirZPsLPQ=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.231.15 with SMTP id d15mr876163fgh.74.1253628065730; Tue, 
	22 Sep 2009 07:01:05 -0700 (PDT)
In-Reply-To: <4AB7ECDD.8030007@zbh.uni-hamburg.de>
References: <4AB65A8C.9020809@zbh.uni-hamburg.de> <4AB689CA.3030404@gmail.com>
	<4AB7C750.3050200@zbh.uni-hamburg.de>
	<4AB7ECDD.8030007@zbh.uni-hamburg.de>
Date: Tue, 22 Sep 2009 16:01:05 +0200
X-Google-Sender-Auth: cd31c5e9fa63fa18
Message-ID: <a5d587fb0909220701x20395bd9k2917cbc9b9a43a5c@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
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
X-List-Received-Date: Tue, 22 Sep 2009 14:01:09 -0000

2009/9/21 Stefan Bienert <bienert@zbh.uni-hamburg.de>:
>> This is my grub-mkimage line:
>> grub-mkimage -o grub.efi part_gpt hfsplus fat ext2 normal chain boot
>> configfile part_apple appleldr
>>
>> Next I try to include all modules.
>>
>> greetings,
>>
>> Stefan
>
> OK, now I've included ALL modules BUT kernel in yesterdays SVN version
> and I'm at the same state as with 1.96: Menu appears, items can be
> choosed but the system hangs after giving some, what I guess is, video data.
>
>

Why noefi?

Doesn't this cause problems?

Thanks

Michal


