Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PL108-0007Ll-Il
	for mharc-grub-devel@gnu.org; Tue, 23 Nov 2010 17:06:12 -0500
Received: from [140.186.70.92] (port=58451 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PL0zj-0007E2-Lc
	for grub-devel@gnu.org; Tue, 23 Nov 2010 17:06:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sgi@dskd.dk>) id 1PL0zP-0000H9-40
	for grub-devel@gnu.org; Tue, 23 Nov 2010 17:05:47 -0500
Received: from designskolenkolding.dk ([217.60.12.73]:48904 helo=mail.dskd.dk)
	by eggs.gnu.org with esmtp (Exim 4.71) (envelope-from <sgi@dskd.dk>)
	id 1PL0zO-0000GS-Se
	for grub-devel@gnu.org; Tue, 23 Nov 2010 17:05:27 -0500
Received: from [172.16.1.8] (217.157.130.7) by exchange2007.dskd.dk
	(172.16.1.12) with Microsoft SMTP Server id 8.1.436.0; Tue, 23 Nov 2010
	23:05:23 +0100
Message-ID: <4CEC3AA2.3020206@dskd.dk>
Date: Tue, 23 Nov 2010 23:05:22 +0100
From: =?UTF-8?B?U8O4cmVuIEdyw7hubmluZyBJdmVyc2Vu?= <sgi@dskd.dk>
User-Agent: Mozilla/5.0 (Macintosh; U; Intel Mac OS X 10.6; en-US;
	rv:1.9.2.8) Gecko/20100802 Thunderbird/3.1.2
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4CEBE3A8.8030104@dskd.dk>	<20101123155758.GD12909@caffeine.csclub.uwaterloo.ca>	<4CEC0003.8080606@dskd.dk>	<20101123181744.GE12909@caffeine.csclub.uwaterloo.ca>	<4CEC0702.8060200@dskd.dk>	<20101123192355.GF12909@caffeine.csclub.uwaterloo.ca>	<4CEC1F24.2080104@dskd.dk>
	<20101123210043.GG12909@caffeine.csclub.uwaterloo.ca>
In-Reply-To: <20101123210043.GG12909@caffeine.csclub.uwaterloo.ca>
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
X-List-Received-Date: Tue, 23 Nov 2010 22:06:10 -0000

  Yes, I'll try to reproduce it ... I'll make a new bootia32.efi image=20
as well and see if I'll be able to make it work ;)

Thanks though!

On 23/11/10 22.00, Lennart Sorensen wrote:
> On Tue, Nov 23, 2010 at 09:08:04PM +0100, S=C3=B8ren Gr=C3=B8nning Iverse=
n wrote:
>>   It's the 32-bit version of the first generation Mac Pro and it's
>> actualy already booting properly - but last time I checked, the multboot
>> feature didn't work ...
>>
>> Regular boot via EFI works like a charm!
> Well that's always a good thing.
>
> I unfortunately know nothing about multiboot (OK, nothing _useful_),
> so I don't think I can help there.
>
> An error message or something might help out though.
>

