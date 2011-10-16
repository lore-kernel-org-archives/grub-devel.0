Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RFN6R-0001rG-5p
	for mharc-grub-devel@gnu.org; Sun, 16 Oct 2011 05:33:55 -0400
Received: from eggs.gnu.org ([140.186.70.92]:42741)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1RFN6P-0001r9-FI
	for grub-devel@gnu.org; Sun, 16 Oct 2011 05:33:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1RFN6O-0007wI-Cn
	for grub-devel@gnu.org; Sun, 16 Oct 2011 05:33:53 -0400
Received: from mail-iy0-f169.google.com ([209.85.210.169]:50528)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1RFN6N-0007wD-VA
	for grub-devel@gnu.org; Sun, 16 Oct 2011 05:33:52 -0400
Received: by iagf6 with SMTP id f6so3885983iag.0
	for <grub-devel@gnu.org>; Sun, 16 Oct 2011 02:33:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	bh=nlVHjhJxM5cdwi7bKr+x/mdeoBwvjqEycH8a8ALQGdM=;
	b=orGGnuOb6ASzEex4TIfk1um262Aly+LLhC80EzXRKF+kxoGerLDvgWdhSPgCk14CF3
	zOaxJ1gZ9YC8BnpzyVs+Yf+UbCsiKRVDTIGUOb30FnR/g5rGEewuTq6YyE5gtiI9SJoq
	hKrwBmovRwvHQMlg2YzCc6rBy2kvaA8jVCWNc=
MIME-Version: 1.0
Received: by 10.42.155.202 with SMTP id v10mr29275835icw.36.1318757631423;
	Sun, 16 Oct 2011 02:33:51 -0700 (PDT)
Sender: rmh.aybabtu@gmail.com
Received: by 10.42.217.74 with HTTP; Sun, 16 Oct 2011 02:33:51 -0700 (PDT)
In-Reply-To: <CAOfDtXNA7fC53CZrpqPSmSWGh9T_oxyMQ2UPCm1Bv9S1KFxfAw@mail.gmail.com>
References: <624ACA48-86E4-4ECB-A975-A47B1FB7F7E6@gmail.com>
	<CAOfDtXOFuXCsPQ3A4MrYz1+XjgQOECZqs009ackzi4V2r5=SYw@mail.gmail.com>
	<DBAE4FC5-08F4-49F3-AA1C-8E2E254D733B@oracle.com>
	<CAOfDtXNA7fC53CZrpqPSmSWGh9T_oxyMQ2UPCm1Bv9S1KFxfAw@mail.gmail.com>
Date: Sun, 16 Oct 2011 11:33:51 +0200
X-Google-Sender-Auth: 7jcjj9TZEO-JwvU6dTi-G2ZlQeQ
Message-ID: <CAOfDtXONCmqrQ9xGxvtwS+GyKA9C5f+k95iUKCduua-_QgR_hw@mail.gmail.com>
Subject: Re: getroot for ZFS without libzfs?
From: Robert Millan <rmh@gnu.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.210.169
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
X-List-Received-Date: Sun, 16 Oct 2011 09:33:54 -0000

2011/10/16 Robert Millan <rmh@gnu.org>:
>> What is the device node list used for? To list devices that each need grub installed, or for something else?
>
> grub-probe internally needs access to the raw devices because it wants
> to use GRUB codepaths to obtain fs_uuid and such.

In other words: to use same ZFS codepaths directly on raw device as
they will be used when real GRUB boots.

-- 
Robert Millan

