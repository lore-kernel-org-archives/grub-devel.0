Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cWInc-0007j5-9j
	for mharc-grub-devel@gnu.org; Wed, 25 Jan 2017 03:19:24 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54005)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cWInZ-0007it-JS
	for grub-devel@gnu.org; Wed, 25 Jan 2017 03:19:22 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cWInY-0007yn-6N
	for grub-devel@gnu.org; Wed, 25 Jan 2017 03:19:21 -0500
Received: from mail-qt0-x244.google.com ([2607:f8b0:400d:c0d::244]:34629)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1cWInY-0007yS-1d
	for grub-devel@gnu.org; Wed, 25 Jan 2017 03:19:20 -0500
Received: by mail-qt0-x244.google.com with SMTP id a29so29919750qtb.1
	for <grub-devel@gnu.org>; Wed, 25 Jan 2017 00:19:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=piDNM3ebLoJ2LZ4H/HWB2+jvumLT2zvSIQj51OJuAX8=;
	b=sh5ldQ7dTIFwlgxkzc53J4pEGrCX3z0lwhIg7GxJh2U25/zy9gCetMzeEqNBU+WLC0
	b5t3NN9j8FIEGkrVDymlvS059pHGn6AQQITkVyqztdhVoQd2vG2iZSwWdn1rKpjNeDSU
	Qohy7WjJ84bU2zTEsU0uf8Wdq68rQmufDSUqTmtBMOWtW9TC8nNy8aQc7bBBFmQc4XDg
	FnjEYBH4iqoHd0IYZF3uTRwEYip424YcY/3B0KyUkZZmq8WjfpHGdjeuJqmDrvE9oB5A
	WfZwxFFJqhJ9Kl1UPzt+aJTlt0T3wcvhfbK2KTGKBLNs1bjFuXsLEG6IF0nJfibaAfn/
	u9xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=piDNM3ebLoJ2LZ4H/HWB2+jvumLT2zvSIQj51OJuAX8=;
	b=tUU+xagKeoa4aKOeYYgxA+Glwu05KwY3QFwSYsQjoTOmc7RE+WBVGcZZ19MZ4bo8M4
	R9Olcs5QZbc6nLZjtzF7x3aOyFTXlHa3+lgiIMUU3RuI4xAbzifC0yX3oxNF4gG8/xrR
	v3Dn6hJkFpYPw3p9+gwyqs9EAViprS9W2OsViXfzDHY7GUAJVsl9Ha34sFoww9R43Joo
	2NDc9gGRpUPm6Kmjh1WSe0q2/yHagBD/zzjpZXJRVX7HV+1z9FXDFimKToBx6X6P/8MM
	w1OmzVlu7Vo32/JfoQX3+/GS9ZPyFaL07gJtNpCIuXnZQLSiu7xXUW83XBYOTdQH7S+g
	KUmA==
X-Gm-Message-State: AIkVDXIXXeAYrUumTtOodP0omR9bCLwQNvuhtUQ3JeqWYy2bJQFCXmFZztPUBNRom1jlkO3tH3m1fEdzFyc1Og==
X-Received: by 10.200.51.100 with SMTP id u33mr32196943qta.110.1485332359421; 
	Wed, 25 Jan 2017 00:19:19 -0800 (PST)
MIME-Version: 1.0
Received: by 10.200.41.245 with HTTP; Wed, 25 Jan 2017 00:19:19 -0800 (PST)
In-Reply-To: <20170125080946.GC16351@linux-9gqx.suse.de>
References: <1484874801-15420-1-git-send-email-ken.lin@hpe.com>
	<CAA91j0VtpjBk2GzXUR8U_k4sOYpfu2KuNp0gRqwhvApDZCX+RQ@mail.gmail.com>
	<20170125080946.GC16351@linux-9gqx.suse.de>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Date: Wed, 25 Jan 2017 11:19:19 +0300
Message-ID: <CAA91j0XBeKJRuw8JNRdrZNWZ-8PH3sDbMM=Ew-2b6C1V4QDBEg@mail.gmail.com>
Subject: Re: [RFC 0/2] UEFI-based HTTP Boot
To: The development of GNU GRUB <grub-devel@gnu.org>, Ken Lin <ken.lin@hpe.com>,
	"Chang, Clay (HPS OE-Linux TDC)" <clayc@hpe.com>, kengyu@hpe.com,
	ljk@hpe.com, 
	"Ruan, Michael (HPS OE-Linux/VMware TDC)" <michael.ruan@hpe.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400d:c0d::244
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 25 Jan 2017 08:19:23 -0000

On Wed, Jan 25, 2017 at 11:09 AM, Michael Chang <mchang@suse.com> wrote:
> On Fri, Jan 20, 2017 at 05:50:56PM +0300, Andrei Borzenkov wrote:
>> On Fri, Jan 20, 2017 at 4:13 AM, Ken Lin <ken.lin@hpe.com> wrote:
>> > This RFC patchset is stacked on the previous HTTP boot patchset:
>> > https://lists.gnu.org/archive/html/grub-devel/2016-12/msg00088.html
>> > It re-uses some code from it, e.g. the DCHPACK
>> > with vendor_class_identifier=HTTPClient.
>> >
>> > Instead of implementing HTTP and HTTPS boot totally from software,
>> > UEFI firmware already defines APIs for HTTP(s).
>> > Please check UEFI spec. 2.5 and plus for the detail:
>> >
>> > 28.6 EFI HTTP Protocols
>> >
>>
>> Without reviewing patches themselves - we usually prefer to rely on
>> firmware as little as possible. We already have HTTP support, so what
>> is missing in grub that requires what amounts to full
>> re-implementation? Cannot we rather fix our HTTP support instead? This
>> will automatically benefit all supported platforms, of which EFI is
>> just one.
>
> Nothing wrong in providing firmware based approach in addition to grub's native
> stack of getting the similar things done.

You cannot both shut off all layered protocols on physical adapter and
makes use of these layered protocols. This will need to implement
alternative networking stack first.

> And there's no prioity for what has
> to be implemented first imho. Occasionally people would prefer firmware based
> stack because they need new features it provides that haven't been worked out
> in grub, such as the https or fibre networks, or simply to avoid bug from grub,
> like the SNP woes among some UEFI box.
>
> Thanks,
> Michael
>
>>
>> > Then why two implementations? For older UEFI firmwares (UEFI 2.4 and older),
>> > the HTTP(s) APIs are not available. In the case,
>> > Grub can fall back to the software-based implementation.
>> > In the first patch of this patchset, grub-core/net/drivers/efi/efihttp.c:76 to 81
>> > is the code to query if the HTTP Protocol is supported by the UEFI firmware.
>> >
>> > This patchset was tested on QEMU+OVMF and it works flawlessly.
>> >
>> > The main goals of this RFC is to ask for opinions and suggestion to make
>> > the first patch modularized as much as possible.
>> > In the second patch, there is some codes related TCP re-transmission
>> > that need to pass by for the HTTP Boot to work.
>> >
>> > More details are described in the logs of each patch.
>> >
>> >
>> > Ken Lin (2):
>> >   net: add efihttp to do HTTP(S) Boot by UEFI HTTP Protocol
>> >   net: workaround to bypass corruption of the efihttp function pointer
>> >
>> >  grub-core/Makefile.core.def         |   1 +
>> >  grub-core/net/bootp.c               |   6 +
>> >  grub-core/net/drivers/efi/efihttp.c | 386 ++++++++++++++++++++++++++++++++++++
>> >  grub-core/net/drivers/efi/efinet.c  |   1 +
>> >  grub-core/net/net.c                 |  39 +++-
>> >  include/grub/efi/api.h              |  17 ++
>> >  include/grub/efi/http.h             | 221 +++++++++++++++++++++
>> >  include/grub/err.h                  |   3 +-
>> >  include/grub/net.h                  |   1 +
>> >  9 files changed, 672 insertions(+), 3 deletions(-)
>> >  create mode 100755 grub-core/net/drivers/efi/efihttp.c
>> >  create mode 100755 include/grub/efi/http.h
>> >
>> > --
>> > 2.7.4
>> >
>> >
>> > _______________________________________________
>> > Grub-devel mailing list
>> > Grub-devel@gnu.org
>> > https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

