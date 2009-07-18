Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MSFAM-0001bC-FM
	for mharc-grub-devel@gnu.org; Sat, 18 Jul 2009 15:01:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MSFAI-0001Z2-At
	for grub-devel@gnu.org; Sat, 18 Jul 2009 15:01:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MSFAD-0001X2-Fy
	for grub-devel@gnu.org; Sat, 18 Jul 2009 15:01:45 -0400
Received: from [199.232.76.173] (port=60926 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MSFAD-0001Wz-78
	for grub-devel@gnu.org; Sat, 18 Jul 2009 15:01:41 -0400
Received: from mail-bw0-f219.google.com ([209.85.218.219]:46478)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MSFAC-0005Lv-Hm
	for grub-devel@gnu.org; Sat, 18 Jul 2009 15:01:40 -0400
Received: by bwz19 with SMTP id 19so1586731bwz.42
	for <grub-devel@gnu.org>; Sat, 18 Jul 2009 12:01:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=X0ZiD//YcrRJydqRMYrqTLQsba/RSi/6yhFmi7LKQvU=;
	b=Qxm6Af8wr4ndKc1q2q3E8rf2yDAhPFtqZ7vVdP2riIzW3IBiy+JOe9QLp133Nv4L5P
	dwvh0mijghoCZFO7aLaODUzcJ7TufhvhSbYMsD3qsCrsggSPP1MoNSmJ1YUo4QNkqSWP
	RDY93nPBP/DXV3Jf+BMlYeoAF6dzYnQki4gIM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=hhg9IBRbjwIEYEDGQ1r4dWkWSF0HzxqW921P22oKOSntg2ZNi5fEJGnaj6UP1iBJ/4
	5tsfa9tYmLW2pKmCYtRF6uH3FhX8nBp4kMpolZs6ebPDSMl44+PD5kBSmWib5X0LVPF3
	12STtD3vlJRQISxb+4YJx1hUOeB/VAUSdoUPw=
MIME-Version: 1.0
Received: by 10.204.67.80 with SMTP id q16mr2353671bki.116.1247943698675; Sat, 
	18 Jul 2009 12:01:38 -0700 (PDT)
In-Reply-To: <20090718184555.GH8867@thorin>
References: <d7ead6de0907170941v377b4a95x283714d43fe6d885@mail.gmail.com>
	<20090717165140.GN11691@riva.ucam.org> <20090718184555.GH8867@thorin>
Date: Sat, 18 Jul 2009 21:01:38 +0200
Message-ID: <d7ead6de0907181201u2dd9d04cqc6caf07be9c16c86@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Fix when installing on pationless but partionable medium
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
X-List-Received-Date: Sat, 18 Jul 2009 19:01:47 -0000

On Sat, Jul 18, 2009 at 8:45 PM, Robert Millan<rmh@aybabtu.com> wrote:
> On Fri, Jul 17, 2009 at 05:51:40PM +0100, Colin Watson wrote:
>> On Fri, Jul 17, 2009 at 06:41:59PM +0200, Vladimir 'phcoder' Serbinenko =
wrote:
>> > Sometimes a media that can be partioned isn't really partioned. E.g.
>> > usb sticks. This is a patch to handle this situation. Unfortunately
>> > such medium is often formated with a flavour of FAT which shares its
>> > signature with MBR so it may be easily misidentified as
>> > pc_partition_table. Furthermore the same signature is shared with
>> > bootsectors including grub. One possibility is to try interpret disk
>> > as known filesystems and see if we succeed. But the problem is that
>> > the check for FAT are light and may result in false positives too. The
>> > only more or less advanced check there is a check for FATXX string.
>> > But I was about to propose to eliminate this check since I encountered
>> > a FAT filesystem without this string on friend's SD card formatted
>> > with symbian which he wanted to use as liveusb. Does anyone has a
>> > better idea?
>>
>> When checking for an MBR filesystem label, parted checks whether each of
>> partitions 1-4 has a boot indicator that's either 0 or 0x80, since as
>> you point out checking for the FAT signature suffers false positives; I
>> believe this algorithm matches that in the Linux kernel. Look at
>> libparted/labels/dos.c:msdos_probe(), which is already FSF-copyrighted
>> and GPLv3+. GRUB should use the same algorithm, and then the worst case
>> is that things will fail consistently.
>
> I might be missing something about this check, but GRUB doesn't require t=
hat
> the boot flag is present. =A0Therefore, its non presence doesn't imply th=
is is
> not a real msdos label.
>
He refers to boot flag as a byte in msdos structure which can only be
0x00 (not set) or 0x80 (set)
> --
> Robert Millan
>
> =A0The DRM opt-in fallacy: "Your data belongs to us. We will decide when =
(and
> =A0how) you may access your data; but nobody's threatening your freedom: =
we
> =A0still allow you to remove your data and not access it at all."
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


