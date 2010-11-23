Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PKzA9-0004ye-AH
	for mharc-grub-devel@gnu.org; Tue, 23 Nov 2010 15:08:25 -0500
Received: from [140.186.70.92] (port=58318 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PKzA1-0004vZ-Vk
	for grub-devel@gnu.org; Tue, 23 Nov 2010 15:08:22 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sgi@dskd.dk>) id 1PKz9t-0000Mt-9B
	for grub-devel@gnu.org; Tue, 23 Nov 2010 15:08:17 -0500
Received: from designskolenkolding.dk ([217.60.12.73]:22248 helo=mail.dskd.dk)
	by eggs.gnu.org with esmtp (Exim 4.71) (envelope-from <sgi@dskd.dk>)
	id 1PKz9t-0000MJ-1D
	for grub-devel@gnu.org; Tue, 23 Nov 2010 15:08:09 -0500
Received: from [172.16.1.8] (217.157.130.7) by exchange2007.dskd.dk
	(172.16.1.12) with Microsoft SMTP Server id 8.1.436.0; Tue, 23 Nov 2010
	21:08:05 +0100
Message-ID: <4CEC1F24.2080104@dskd.dk>
Date: Tue, 23 Nov 2010 21:08:04 +0100
From: =?UTF-8?B?U8O4cmVuIEdyw7hubmluZyBJdmVyc2Vu?= <sgi@dskd.dk>
User-Agent: Mozilla/5.0 (Macintosh; U; Intel Mac OS X 10.6; en-US;
	rv:1.9.2.8) Gecko/20100802 Thunderbird/3.1.2
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4CEBE3A8.8030104@dskd.dk>	<20101123155758.GD12909@caffeine.csclub.uwaterloo.ca>	<4CEC0003.8080606@dskd.dk>	<20101123181744.GE12909@caffeine.csclub.uwaterloo.ca>	<4CEC0702.8060200@dskd.dk>
	<20101123192355.GF12909@caffeine.csclub.uwaterloo.ca>
In-Reply-To: <20101123192355.GF12909@caffeine.csclub.uwaterloo.ca>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Windows 2000 SP2+,
	XP SP1+ (seldom 98)
Subject: Re: GRUB2 EFI and multiboot.mod for use with Xen
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 23 Nov 2010 20:08:22 -0000

  It's the 32-bit version of the first generation Mac Pro and it's=20
actualy already booting properly - but last time I checked, the multboot=20
feature didn't work ...

Regular boot via EFI works like a charm!

On 23/11/10 20.23, Lennart Sorensen wrote:
> On Tue, Nov 23, 2010 at 07:25:06PM +0100, S=C3=B8ren Gr=C3=B8nning Iverse=
n wrote:
>> I have had no issues at all with grub2 on bios based PCs (only a small
>> issue with the Xen pv-ops dom0 kernel needing a kernel mode line to boot
>> correctly, but I always custom compile these kernels anyhow, so that was
>> of very minor importance ...
>>
>> But I'll give grub-efi-i386 an extra shot!
> Is EFI on your machine 32 or 64bit?
>
> http://grub.enbug.org/TestingOnMacbook seems to say that it matters on
> the Mac.
>

