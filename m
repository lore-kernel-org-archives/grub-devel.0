Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RFN0S-0000PJ-TB
	for mharc-grub-devel@gnu.org; Sun, 16 Oct 2011 05:27:44 -0400
Received: from eggs.gnu.org ([140.186.70.92]:52574)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1RFN0Q-0000PC-K3
	for grub-devel@gnu.org; Sun, 16 Oct 2011 05:27:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1RFN0P-0006nx-Md
	for grub-devel@gnu.org; Sun, 16 Oct 2011 05:27:42 -0400
Received: from mail-iy0-f169.google.com ([209.85.210.169]:42396)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1RFN0P-0006nt-GE
	for grub-devel@gnu.org; Sun, 16 Oct 2011 05:27:41 -0400
Received: by iagf6 with SMTP id f6so3880670iag.0
	for <grub-devel@gnu.org>; Sun, 16 Oct 2011 02:27:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=Rrxk/og90AZwtsKYJbChk4tYnUYw1VJba4p8APbcaEI=;
	b=aNNmQxjQkvNru7yDIStXpWUWf04cJeahJdLY+9y9n25s/ElZ9TpmFu3+bRSV9H8eeD
	Zee1UwSzXVnzgY5DLIfuOSpVbC+DmTO+bznxRYPS8eCCEQFklDHAu9scXsIjBwOy4GBj
	oIwD5/ug721dCneBBzzxq4v7u2+uW2ez+bQoM=
MIME-Version: 1.0
Received: by 10.42.159.1 with SMTP id j1mr29428347icx.20.1318757260827; Sun,
	16 Oct 2011 02:27:40 -0700 (PDT)
Sender: rmh.aybabtu@gmail.com
Received: by 10.42.217.74 with HTTP; Sun, 16 Oct 2011 02:27:40 -0700 (PDT)
In-Reply-To: <DBAE4FC5-08F4-49F3-AA1C-8E2E254D733B@oracle.com>
References: <624ACA48-86E4-4ECB-A975-A47B1FB7F7E6@gmail.com>
	<CAOfDtXOFuXCsPQ3A4MrYz1+XjgQOECZqs009ackzi4V2r5=SYw@mail.gmail.com>
	<DBAE4FC5-08F4-49F3-AA1C-8E2E254D733B@oracle.com>
Date: Sun, 16 Oct 2011 11:27:40 +0200
X-Google-Sender-Auth: geOPjZJqcG074Z0b7yRLjAbvsS0
Message-ID: <CAOfDtXNA7fC53CZrpqPSmSWGh9T_oxyMQ2UPCm1Bv9S1KFxfAw@mail.gmail.com>
Subject: Re: getroot for ZFS without libzfs?
From: Robert Millan <rmh@gnu.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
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
X-List-Received-Date: Sun, 16 Oct 2011 09:27:43 -0000

2011/10/15 Seth Goldberg <seth.goldberg@oracle.com>:
> Hi,
>
> =C2=A0Have you tested this with phcoder's experimental zfs branch that ha=
s mirroring support?

No.  I guess I might have duplicated some work; where's that branch?
I'll try to rebase my patch.

> What is the device node list used for? To list devices that each need gru=
b installed, or for something else?

grub-probe internally needs access to the raw devices because it wants
to use GRUB codepaths to obtain fs_uuid and such.

--=20
Robert Millan

