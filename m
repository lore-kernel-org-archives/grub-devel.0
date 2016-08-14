Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bYvrq-0004pB-H5
	for mharc-grub-devel@gnu.org; Sun, 14 Aug 2016 09:54:22 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33290)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1bYvrn-0004p1-JR
	for grub-devel@gnu.org; Sun, 14 Aug 2016 09:54:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1bYvrk-00077r-DS
	for grub-devel@gnu.org; Sun, 14 Aug 2016 09:54:19 -0400
Received: from mout.gmx.net ([212.227.15.19]:50066)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1bYvrk-00077m-2r
	for grub-devel@gnu.org; Sun, 14 Aug 2016 09:54:16 -0400
Received: from scdbackup.webframe.org ([91.8.173.247]) by mail.gmx.com
	(mrgmx001) with ESMTPSA (Nemesis) id 0MCtNr-1bQvWX3Drn-009kEO for
	<grub-devel@gnu.org>; Sun, 14 Aug 2016 15:54:14 +0200
Date: Sun, 14 Aug 2016 15:55:50 +0200
From: "Thomas Schmitt" <scdbackup@gmx.net>
To: grub-devel@gnu.org
Subject: Re: Grub module to return partuuid of a device such as (hd0,
	gpt1) at boot time
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
References: <194b639a-3830-4076-f485-ec699a5d188e@gmail.com>
In-Reply-To: <194b639a-3830-4076-f485-ec699a5d188e@gmail.com>
Message-Id: <35415886001541044910@scdbackup.webframe.org>
X-Provags-ID: V03:K0:IlDAeHAZIBRLpfui2fF7APwL3yWfAdBK5EKx9t90djEcTAx+oL6
	n6XSRjEgUzRBI969xUUNfqTpn7MRfQQW+j8CLXNbDIsAKMVYWHWUQG06fhfTt7yk3Ebv2Jd
	YksRq+uW+6a42P/Vl6SNiYkz1IOKWIo7/B87xUMbteIK1yPGPnqxYsS8gZSAWrP2zxiqIyB
	+AdqXJrmt1nNAm9oKQlbQ==
X-UI-Out-Filterresults: notjunk:1;V01:K0:INROwoDomo0=:xas7TQB6mSmLTWlE1OHQXR
	7fJ/Qvyexx8kwim/QOGKOQymMRh6zWzZyOurwnjm2/Ov/LqYh7YKSjOt8inMfnlUuWLLk9EQm
	dozreUxVtyMhc5mXUsCYRRS489Bn89POveHC+Z9pbGwG9PsHLOF6XhoFunmMiw8FiClvBPbwM
	+vCvV73eOnv/lKHlCDgRgo3AEM+3RI2maJXGLQPrJjebB5G2TZtALq/vkBfZ4vfEr2NkTlL4o
	Rp5CtyiHqUfPEeVX15vyoOn6HTIjY59MZfQNhlcoBrEq5eZnBMYqMaAfwY9bRinsVcLFLvDWa
	fNJu2lJNewQSdJAm7UynJ/cRtx74LVKtT5eGx0r3dFSR8wzc2vXC4DhlIbjYNvk0Ur+8Vwuqs
	b836r8emKJSXo5WQiDP6AIJ8rPvdM3GFQz7AZJnR524Oq+CNitIU4w5jRkX2jwsmEzPeNpQ1v
	H2RI06yu7oOyWdXRa54X5ty/LvAtYvqhKbdAq7gXREgdV24KZ34yypKl/amw7oFA9O4qL0e1p
	zqgDGZsSmGffqF//qXQ7oyFtQwLrhMJ/8ntPwRJEftyZTgoq499pfNBlvdMKRAS0xUomgJFqD
	VCneCbKmUEP7LuNUM7+Nfu4h/mmROk6kNYbr7DUa+2WCT0qlQbKjMuc0++kNSgOIJatUg9mcx
	xSug97vMIqqvegZz405l4V/I4O/+F5M/YBDVVYiZRqASsGFBSLCtQWFZTUPm3kSbwov4FnRSg
	+qBHr7H2KTTzBtAOB4EMa+8JwAYXfe9RvB5k/ASutB0v49b/3uROEpLdRnBF3poMVlgIQ+qsq
	j+HCNd/
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 212.227.15.19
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
X-List-Received-Date: Sun, 14 Aug 2016 13:54:20 -0000

Hi,

i wrote:
> > i could not reliably determine where to put the version nibble.

Andrei Borzenkov wrote:
> According to UEFI Appendix A it goes into 7-th byte (starting with 0) of
> binary representation of EFI GUID.

And RFC 4122 with its big-endian representation puts it into byte 6.


> Currently textual representation of UUID/GUID is
> uint32-uint16-uint16-rest_as_individual_bytes

I believe to understand that both specs prescribe the same text form
(big endian hex) but different binary form. It may well be that it
is meant twice swapped and thus identical ... but i know at least of
Matthew Garrett's GPT code in isohybrid.c which would then have gotten
it wrong.

In effect one simply cannot trust a GUID, which has undergone conversion
from text to binary and/or vice versa, to bear the same byte sex in
the first 8 bytes as the same GUID with a different conversion history.

One may trust that any reasonable converter applies the swapping in
a consistent way to uint32-uint16-uint16. So there should be only one
twin GUID resulting from conversion confusion.
   3cd0f966-2a50-444b-b6b4-2925fe82429a
   66f9d03c-502a-4b44-b6b4-2925fe82429a
Some programmer could come to the idea to swap the forth component, too.
   3cd0f966-2a50-444b-b4b6-2925fe82429a
   66f9d03c-502a-4b44-b4b6-2925fe82429a

This all is no problem if the GUIDs in question do not have a history
of different conversions before they get compared.
Straight uuidgen -> xorriso -> GRUB for all GUIDs in question should
yield an unambiguous situation.


> proposed option for xorriso must have defined semantic.

I decided for RFC 4122 because it matches with a plain byte string
where the first binary byte is printed as first two hex digits.

The upcomming man page says:

  --gpt_disk_guid value
      Control  whether  an emerging GPT shall get a randomly generated
      disk GUID or whether the GUID is supplied by  the  user.   Value
      "random"  is  default.  Value "modification-date" produces a low
      quality GUID from the value set by option --modification-date=.
      A string of 32 hex digits, or a RFC 4122 compliant  GUID  string
      may be used to set the disk GUID directly.
      E.g.  --gpt_disk_guid 2303cd2a-73c7-424a-a298-25632da7f446
      The  partition GUIDs get generated by minimally varying the disk
      GUID.

The upcomming libisofs API 1.4.6 clarifies on binary level:

  The partition GUIDs will be generated in a reproducible way by exoring a
  little-endian 32 bit counter with the disk GUID beginning at byte offset 9.


xorriso and libisofs do not participate in text format speculation.
libisofs API states about the report format of iso_image_report_system_area():

  GPT disk GUID      :      hex_digits
       32 hex digits giving the byte string of the disk's GUID

E.g.

  GPT disk GUID      :      dea3cb6ac9ad314481d46ecc024fdcf0

No '-' means no doubt. (Actually one can just insert '-' to get RFC 4122.)

man xorriso encourages the reader to get the API text from

  xorriso -report_system_area help | less

by saying:

  -report_system_area mode
       With  mode  plain  print a report about the information found in
       the System Area of the loaded ISO image. [...]
       With mode help print a text which explains the  meaning  of  the
       lines  put  out  by  "plain".
       [...]

Well, who reads the manual, anyways ...


Super nitpicking (nobody cares in practice, obviously):

Andrei Borzenkov wrote:
> Appendix A does not
> really tell anything about how GUIDs are actually generated.

My copy of UEFI 2.4 talks of "timestamp" and "IEEE 802 address obtained
from a network card".
  This appendix for GUID defines a 60-bit timestamp format that is used
  to generate the GUID. [...] This time value will not roll over until the
  year 3400 AD.

I think it is perky or simply a bug to state in one single paragraph:
  All EFI GUIDs (Globally Unique Identifiers) have the format described
  in RFC 4122 [...]. TimeLow, TimeMid, TimeHighAndVersion fields in the
  EFI are encoded as little endian.  


Have a nice day :)

Thomas


