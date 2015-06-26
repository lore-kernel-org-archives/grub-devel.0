Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Z8Oz7-0006Uq-4e
	for mharc-grub-devel@gnu.org; Fri, 26 Jun 2015 04:27:41 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46085)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fajar@fajar.net>) id 1Z8Oz5-0006TV-2w
	for grub-devel@gnu.org; Fri, 26 Jun 2015 04:27:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fajar@fajar.net>) id 1Z8Oz1-00059x-Ra
	for grub-devel@gnu.org; Fri, 26 Jun 2015 04:27:39 -0400
Received: from mail-ie0-f172.google.com ([209.85.223.172]:34540)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fajar@fajar.net>) id 1Z8Oz1-00059s-OB
	for grub-devel@gnu.org; Fri, 26 Jun 2015 04:27:35 -0400
Received: by iebmu5 with SMTP id mu5so70852366ieb.1
	for <grub-devel@gnu.org>; Fri, 26 Jun 2015 01:27:35 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=8xdQwk1D2mpiiNNwa7lMshphjFFR6w898kILHpwSop4=;
	b=ICV0xGax//rBe5AuFmrudbwdPV5camiNRaHp2HT3b1mHhUpdp3VDW3sPgcVzddrdhk
	AxbDw22eAXEg5DuNqMELIeqxE2NHRHBbQ5PJkz31lBY8KX+Bpw01DnIalvVkxXv0n9/6
	VNCa5spdAy84uobKorvGpZ1QYzZoIOhBXaGn2CmFsL3I+PUdDUFhfJuOabfKwe0CcOM3
	3Emj+gQqpZzqv6yAHiPaLCPze3rZFbBmNM/pMjzwbUxGshHbOMEi2/0cFkPSlmYz2CGO
	PJIbq7N1vot/bzzHdb4jZPACzRsP+O2kFUi4nHF1XCmHPjuzKrLCQLGFo8hjoN8gucbB
	ZkLg==
X-Gm-Message-State: ALoCoQmNBngzOg7cwklFpX9AMU9eEmnCwDk43GJBLqieE5J8Bx0zL0HjaU1BxOMQt8yA1JzU82dd
MIME-Version: 1.0
X-Received: by 10.107.163.146 with SMTP id m140mr562958ioe.85.1435307255155;
	Fri, 26 Jun 2015 01:27:35 -0700 (PDT)
Received: by 10.36.130.194 with HTTP; Fri, 26 Jun 2015 01:27:35 -0700 (PDT)
In-Reply-To: <20150626111446.04b9ebe9@opensuse.site>
References: <BLU437-SMTP62F8809585FEC0CF717EB8F6AF0@phx.gbl>
	<20150626111446.04b9ebe9@opensuse.site>
Date: Fri, 26 Jun 2015 15:27:35 +0700
Message-ID: <CAG1y0sdADisUmt4gOOz-+L=akrPy2HydTFmG_a_fXQTkbV69_w@mail.gmail.com>
Subject: Re: grub2 and touch screen
From: "Fajar A. Nugraha" <list@fajar.net>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.223.172
Cc: Theodore Christophe <mission_theodore@hotmail.com>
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
X-List-Received-Date: Fri, 26 Jun 2015 08:27:40 -0000

On Fri, Jun 26, 2015 at 3:14 PM, Andrei Borzenkov <arvidjaar@gmail.com> wro=
te:
> =D0=92 Wed, 24 Jun 2015 14:06:42 +0200
> Theodore Christophe <mission_theodore@hotmail.com> =D0=BF=D0=B8=D1=88=D0=
=B5=D1=82:
>
>> hello all,
>>
>> First of all, thank-you for your works.
>>
>> I have installed Fedora21 on my laptop (Medion all in one) with dual
>> boot, and every-thing is working fine.
>> Grub2 give me the choice between win8.1 and FC21, and other rescue.
>>
>> BUT when I use my laptop as touch pad (by removing the screen), with no
>> keyboard, I could not select the boot I want to use. Fedora is the
>> default and the touch screen is working fine after.
>>
>> Do you think that grub can manage the touch screen (something like two
>> button win81 and FC21) ?
>>
>
> Somebody would need to write driver for it (assuming it is technically
> possible in firmware at all). I think I have seen reports that using
> hardware buttons worked for selecting menu entries, but it may be
> hardware dependent.
>
> As Michael, I think adding support for hardware buttons looks more
> promising.


How does grub currently support the hardware buttons?

On Asus T300 Chi, the EFI boot menu reads volume + and - buttons as up
and down, while windows button function as "enter". However grub reads
volume + as "enter" as well, so I only have volume - (down) for moving
between menu entries.

--=20
Fajar

