Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SMhnf-0006iP-3U
	for mharc-grub-devel@gnu.org; Tue, 24 Apr 2012 11:37:07 -0400
Received: from eggs.gnu.org ([208.118.235.92]:51901)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <thomas.frauendorfer@googlemail.com>)
	id 1SMhnY-0006i7-EP
	for grub-devel@gnu.org; Tue, 24 Apr 2012 11:37:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <thomas.frauendorfer@googlemail.com>)
	id 1SMhnV-0005mY-MW
	for grub-devel@gnu.org; Tue, 24 Apr 2012 11:37:00 -0400
Received: from mail-pz0-f51.google.com ([209.85.210.51]:53581)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <thomas.frauendorfer@googlemail.com>)
	id 1SMhnV-0005m8-CH
	for grub-devel@gnu.org; Tue, 24 Apr 2012 11:36:57 -0400
Received: by dadz8 with SMTP id z8so1031518dad.38
	for <grub-devel@gnu.org>; Tue, 24 Apr 2012 08:36:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=googlemail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=cNBCbYF6Df/qvo8PEgj094fMhfM9c31Dl47TQ6gel1w=;
	b=U4DOREWDo8xnswOOMtHHHISSy8P35EqlL0Dp/8w0LUIHMnd5+0IXv0Hxo5ERpspy4I
	DI4kho3B+hgxH3gxuBEwKAJiZyhRJXW9WL53uN5hM+VngNlnm1LcNAdQ0wpE+DG4Y/qn
	7PG8i9/W/tdvtXWsrzmSx2KMNAeJxHc13FPilKzZs9I8vjZdFtZc+0/4FEk/cYSaw+7C
	Zm+VOtgS+Avj7xUARrCNwkyCwonxLXjLSmstkOv72OSYTiLUKOA9oLFaYjtzsyHhydwt
	tffLWjiqpLRwLz1XpDMjp/ilR5F52ymJmUAcAtS6Wwz2zQt04s4ubeJ9Bq1SSatq7CJk
	+msg==
MIME-Version: 1.0
Received: by 10.68.232.101 with SMTP id tn5mr4583791pbc.97.1335281814213; Tue,
	24 Apr 2012 08:36:54 -0700 (PDT)
Received: by 10.68.41.97 with HTTP; Tue, 24 Apr 2012 08:36:53 -0700 (PDT)
In-Reply-To: <CAF-6-Q0RSmZfx1hYShNjhi=eG_Dkn=8NBDB+FehEsnxv5Gj5_g@mail.gmail.com>
References: <CAF-6-Q2=O+waSt9jaWvEzMHj5iHRBFP7TejncQ8n-S6X4Weuqw@mail.gmail.com>
	<4F956F96.6030502@gmail.com>
	<CAF-6-Q0BtFC6S0fdoUz+yRL=NGVzHBAduHcgE2OJfLBLEPJ-RA@mail.gmail.com>
	<4F957816.9030104@gmail.com>
	<CAF-6-Q0RSmZfx1hYShNjhi=eG_Dkn=8NBDB+FehEsnxv5Gj5_g@mail.gmail.com>
Date: Tue, 24 Apr 2012 17:36:53 +0200
Message-ID: <CAChj19PPZZif5AQaRe8Nx=Uwa7ot-SNM-=B3AhZ+U9Gftd1VOQ@mail.gmail.com>
Subject: Re: [PATCH] bug fix for ntfs
From: Thomas Frauendorfer <thomas.frauendorfer@googlemail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.210.51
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
X-List-Received-Date: Tue, 24 Apr 2012 15:37:06 -0000

On Mon, Apr 23, 2012 at 6:03 PM, Bean <bean123ch@gmail.com> wrote:
> Hi,
>
>>>>> 2, Previous version doesn't return blocklist information for small
>>>>> files embed in MFT, this patch fixes it. For example, create a
>>>>> 512-byte file test in ntfs and try this command:
>>>>>
>>>>> grub-fstest /ntfs.img blocklist /test
>>>> It looks like this part of patch has issues. Like that it doesn't handle
>>>> the case when the read is split across 2 sectors or if MFT entry is at
>>>> offset >=1024. Or that it adds some checks (like "invalid mft offset")
>>>> which weren't there previously and which would make GRUB bail out on
>>>> weird FS even if user doesn't want blocklists.
>>> MFT in ntfs is only 1024 bytes, and it must be sector aligned, so if
>>> this test fails, there is serious problem with the fs (or the driver).
>> Is it true for 4K sector NTFS?
>
> Yeah, I've tried 64K block size and MFT is still 1024 bytes, it just
> pack multiple MFT in a single allocation unit.

When I formated a disk with 4K sectors in Windows it used a complete
sector for each MFT record. The block size is not relevant for the MFT
record size, but the sector size of the disk is.

