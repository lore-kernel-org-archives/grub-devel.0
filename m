Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OESYL-00088D-4i
	for mharc-grub-devel@gnu.org; Tue, 18 May 2010 15:34:09 -0400
Received: from [140.186.70.92] (port=57480 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OESYH-00086V-Bf
	for grub-devel@gnu.org; Tue, 18 May 2010 15:34:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cpghost@cordula.ws>) id 1OESYC-0004ZC-Sk
	for grub-devel@gnu.org; Tue, 18 May 2010 15:34:02 -0400
Received: from mail-ew0-f216.google.com ([209.85.219.216]:51124)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cpghost@cordula.ws>) id 1OESYC-0004Z2-Jm
	for grub-devel@gnu.org; Tue, 18 May 2010 15:34:00 -0400
Received: by ewy8 with SMTP id 8so1832687ewy.8
	for <grub-devel@gnu.org>; Tue, 18 May 2010 12:33:59 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.213.0.212 with SMTP id 20mr3371304ebc.43.1274211238130; Tue, 
	18 May 2010 12:33:58 -0700 (PDT)
Received: by 10.213.28.76 with HTTP; Tue, 18 May 2010 12:33:58 -0700 (PDT)
X-Originating-IP: [93.203.37.34]
In-Reply-To: <4BF2DE4F.7070209@gmail.com>
References: <AANLkTikUe1KfFG2RPDESO4gyQksic6bpZGRL-b5SqjmJ@mail.gmail.com>
	<AANLkTinv0YLZWLLiv2uBS08qPpSTC4z_qhYY2fY-UFm7@mail.gmail.com>
	<4BF2DE4F.7070209@gmail.com>
Date: Tue, 18 May 2010 21:33:58 +0200
Message-ID: <AANLkTilWh112M9zv62M021h_b3vrQGwutWzRArCa83Qb@mail.gmail.com>
From: "C. P. Ghost" <cpghost@cordula.ws>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Are BSD partitions not supported?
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
X-List-Received-Date: Tue, 18 May 2010 19:34:07 -0000

2010/5/18 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> C. P. Ghost wrote:
>> On Sun, May 16, 2010 at 6:24 PM, C. P. Ghost <cpghost@cordula.ws> wrote:
>>
>>> is support for BSD partitions (or maybe ufs2) broken in grub2 (1.98)?
>>>
>>
>> No replies so far? Could a developer *please* have a closer look
>> at this?
>>
>>
> Your mail is quite long and looks like a tech support request. If it is
> such it's not right mailing list. Use help-grub@gnu.org or IRC. If it's
> a bug report please supply an image file which triggers bug.
> BSD partitions are supported as long as part_msdos and part_bsd (not
> necessary in release) are loaded.

(2nd try, mailer swallowed the attachment)

Thank you for replying.

Of course, it is a bug report. The steps to create the image are
very detailed and should be enough to reproduce the bug on a
FreeBSD/amd64 system.

Here's a 362k 7z-compressed image of a 25MB disk
that contains one slice 's1' with a BSD partition 'a' and
a UFS2 filesystem on it:

http://www.cordula.ws/tempdir/bsddisk.7z

Don't expect it to boot, because grub-install wasn't able
to complete the task (grub-probe failed as in the long mail).
The file system contains the /boot/grub/* files though: those
were properly installed by grub-install. Just not the MBR.

If I can provide more help, please do ask. :)

>> TIA,
>> -cpghost.
>
> --
> Regards
> Vladimir '=F6-coder/phcoder' Serbinenko

-cpghost.

--=20
Cordula's Web. http://www.cordula.ws/

