Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Gusi9-00041R-RD
	for mharc-grub-devel@gnu.org; Thu, 14 Dec 2006 10:41:29 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Gusi7-000404-IU
	for grub-devel@gnu.org; Thu, 14 Dec 2006 10:41:27 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Gusi5-0003zV-Nf
	for grub-devel@gnu.org; Thu, 14 Dec 2006 10:41:27 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Gusi5-0003zQ-KM
	for grub-devel@gnu.org; Thu, 14 Dec 2006 10:41:25 -0500
Received: from [212.71.128.78] (helo=drak.ucw.cz)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1Gusi5-0007tA-GI
	for grub-devel@gnu.org; Thu, 14 Dec 2006 10:41:25 -0500
Received: from drak.ucw.cz (localhost [127.0.0.1])
	by drak.ucw.cz (Postfix) with ESMTP id 5059CE
	for <grub-devel@gnu.org>; Thu, 14 Dec 2006 16:41:23 +0100 (CET)
Received: from 195.113.21.135 (SquirrelMail authenticated user ebik)
	by drak.ucw.cz with HTTP; Thu, 14 Dec 2006 16:41:23 +0100 (CET)
Message-ID: <39849.195.113.21.135.1166110883.squirrel@drak.ucw.cz>
In-Reply-To: <200612132200.15609.okuji@enbug.org>
References: <20061204144520.GL3690@schottelius.org>
	<200612122346.23678.okuji@enbug.org> <457FB665.3050305@lockie.ca>
	<200612132200.15609.okuji@enbug.org>
Date: Thu, 14 Dec 2006 16:41:23 +0100 (CET)
From: =?iso-8859-2?Q?Tom=E1=B9_Ebenlendr?= <ebik@drak.ucw.cz>
To: "The development of GRUB 2" <grub-devel@gnu.org>
User-Agent: SquirrelMail/1.5.1
MIME-Version: 1.0
Content-Type: text/plain;charset=iso-8859-2
Content-Transfer-Encoding: quoted-printable
Subject: Re: disk vs partition numbering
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
X-List-Received-Date: Thu, 14 Dec 2006 15:41:27 -0000


Dne 13 Prosinec 2006, 22:00, Yoshinori K. Okuji napsal(a):
> On Wednesday 13 December 2006 09:14, James Lockie wrote:
>
>> I take that back, software should work without having to read the
>> manual, grub legacy was NOT like that for me.
>
> Exactly. It is ideal that one can use software without reading a manual
> appropriately. The reality is different, but we should make effort to g=
et
> closer to this goal.
>
>> Maybe grub should use the way of designating a disk/partition in the
>> same way as what OS it is running on? Yes, being different for each OS=
.
>> :-)
>>
>
> Unfortunately, this would cause strange behaviors. For example, suppose
> that you have installed GRUB into a floppy or CD-R. When you bring it t=
o
> another computer, how should GRUB behave? Mimic the operating system on
> which GRUB was installed? Mimic the operating system the user is trying=
 to
> boot? If you have multiple operating systems installed, which one???
>
> Okuji

The only think grub may (should?) mimic is bios. IBM-PC compatible bios
has no 'visible' numbering. I would choose 0-based, (subtracting 0x80
is better for me than 0x81), but I'm not a beginner.

Another thing is, that we can add possibility to change naming scheme
by some module. Then, at the beginning of config file will be something
like 'renamedevices --linuxstyle', and then we can use (hda,1).


--
                            Tomas Ebenlendr
                            http://drak.ucw.cz/ebik



