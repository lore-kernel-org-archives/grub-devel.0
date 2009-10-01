Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MtHMD-00020w-La
	for mharc-grub-devel@gnu.org; Thu, 01 Oct 2009 04:49:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MtHMB-0001yK-Av
	for grub-devel@gnu.org; Thu, 01 Oct 2009 04:49:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MtHMA-0001wF-2q
	for grub-devel@gnu.org; Thu, 01 Oct 2009 04:49:46 -0400
Received: from [199.232.76.173] (port=58632 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MtHM9-0001vo-M4
	for grub-devel@gnu.org; Thu, 01 Oct 2009 04:49:45 -0400
Received: from fg-out-1718.google.com ([72.14.220.159]:42564)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <james.dutton@gmail.com>) id 1MtHM8-0005Ys-Ny
	for grub-devel@gnu.org; Thu, 01 Oct 2009 04:49:45 -0400
Received: by fg-out-1718.google.com with SMTP id e21so1489121fga.12
	for <grub-devel@gnu.org>; Thu, 01 Oct 2009 01:49:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=njvc3sB7nsmW7QpqUs7gRVvXwgQYJcZJN2RUbjDFvAA=;
	b=B6hnSd8Zgj00jdg1CENHvrq1B1mb3oPSuLuo72tR4rvaZxrU1jX3pQbNvnsGSQogHQ
	g1hQzoYvVWkiy0GXmFZ8zeyDiuFbI8eI+9sCcCsuO+73qX6VbUUx26Qjc6UdcMc579TO
	uwWd1cLIAu8bO0/trqlRX+okCBjgvDtVaOqJo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=G1agbQxmXZ0xSxrDKt3LoN9hB4VeH1wWQM4Dzqbw6z+eZ1z+LMclKRxj6p3k2o0j1o
	jQ5UYzhg5eviQhvapDHLWZg6uKQi44w93HkZtHe00FYxB2kJl8DiLEuPND0tdd7LMZu4
	CUWWIEncz34W7sPU/p0nFx7rbpV2tuv3Y25J0=
MIME-Version: 1.0
Received: by 10.86.220.11 with SMTP id s11mr913798fgg.47.1254386983207; Thu, 
	01 Oct 2009 01:49:43 -0700 (PDT)
In-Reply-To: <4AC3AD3B.5020007@impulze.org>
References: <4AC2B06F.5020302@impulze.org>
	<ad2655cb0909300126y17b7fda2wb68916a078091ea2@mail.gmail.com>
	<4AC3AD3B.5020007@impulze.org>
Date: Thu, 1 Oct 2009 09:49:43 +0100
Message-ID: <ad2655cb0910010149p4b5ddde6q108c57068a97d721@mail.gmail.com>
From: James Courtier-Dutton <james.dutton@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Faulty BIOS or GRUB issue (USB Stick won't boot)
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
X-List-Received-Date: Thu, 01 Oct 2009 08:49:47 -0000

2009/9/30 Daniel Mierswa <impulze@impulze.org>:
> On 30.09.2009 10:26, James Courtier-Dutton wrote:
>>
>> Can you do a
>> fdisk -u -l /dev/sdb
>
> But of course.
>
> Disk /dev/usb1: 1041 MB, 1041961984 bytes
> 33 heads, 61 sectors/track, 1010 cylinders, total 2035082 sectors
> Units =3D sectors of 1 * 512 =3D 512 bytes
> Disk identifier: 0x00000000
>
> =A0 =A0 Device Boot =A0 =A0 =A0Start =A0 =A0 =A0 =A0 End =A0 =A0 =A0Block=
s =A0 Id =A0System
>

From that, you do not appear to have a partition table, therefore you
will not have an embedded area at all, and so grub will not install.
usb sticks can be formatted in two ways.
1) with a partition sector and partitions like a Hard Disk.
(embedded area exists)
2) with no partition sector and no partitions like a Floppy Disk. (no
embedded area exists)

You will probably have to add partitions to your flash disk so that
grub can be installed on it.
WARNING: Changing partitions will wipe all the usb stick contents and
possibly your Hard Disk contents (if you mistype the device name)


