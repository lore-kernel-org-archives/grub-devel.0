Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LWfdL-0000EA-M3
	for mharc-grub-devel@gnu.org; Mon, 09 Feb 2009 18:33:47 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LWfdJ-0000D0-QR
	for grub-devel@gnu.org; Mon, 09 Feb 2009 18:33:45 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LWfdJ-0000CO-4f
	for grub-devel@gnu.org; Mon, 09 Feb 2009 18:33:45 -0500
Received: from [199.232.76.173] (port=39673 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LWfdJ-0000CB-1U
	for grub-devel@gnu.org; Mon, 09 Feb 2009 18:33:45 -0500
Received: from freyalise.ephaone.org ([88.191.57.15]:59775)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <misc@mandriva.org>) id 1LWfdI-0001st-OG
	for grub-devel@gnu.org; Mon, 09 Feb 2009 18:33:44 -0500
Received: from [192.168.30.71] (unknown [78.224.16.7])
	by freyalise.ephaone.org (Postfix) with ESMTPSA id 136D53E86C
	for <grub-devel@gnu.org>; Tue, 10 Feb 2009 00:33:40 +0100 (CET)
Message-Id: <40D65437-36FB-4305-AFB1-14E1DB3E4915@mandriva.org>
From: Michael Scherer <misc@mandriva.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20090209170748.GB26034@thorin>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed; delsp=yes
Content-Transfer-Encoding: quoted-printable
Mime-Version: 1.0 (Apple Message framework v930.3)
Date: Tue, 10 Feb 2009 00:33:36 +0100
References: <48f46e890902090424sc91d00eycceea4244d27a3b7@mail.gmail.com>
	<acc911d90902090438l4b7d5822s6ea051c4d81da131@mail.gmail.com>
	<20090209141234.GE4394@thorin>
	<acc911d90902090626h5677d9bbv7c2bfe7758b1e33f@mail.gmail.com>
	<20090209144344.GD4841@thorin>
	<a5d587fb0902090656q5872c835sd8c07dd84d962d50@mail.gmail.com>
	<20090209170748.GB26034@thorin>
X-Mailer: Apple Mail (2.930.3)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub.efi x86_64 on Apple 64bit efi models - status of testing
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
X-List-Received-Date: Mon, 09 Feb 2009 23:33:46 -0000


Le 9 f=E9vr. 09 =E0 18:07, Robert Millan a =E9crit :

> On Mon, Feb 09, 2009 at 03:56:42PM +0100, Michal Suchanek wrote:
>>>> So usb_keyboard is not loaded
>>>> automatically or is it?
>>>
>>> No.  First we need it to be complete / stable and add support for =20=

>>> EHCI
>>> (btw, anyone feels like writing an EHCI driver?).
>>
>> Is EHCi driver needed for keyboard support?
>>
>> I was under the impression that keyboards always appear connected to
>> the low-full speed root hub, not the hihg-speed one.
>
> This would change things.  Can someone confirm?


Using system-profiler, it show me that the webcam is connected on a =20
High speed usb bus, and not the
keyboard :

USB Bus:

       Host Controller Location: Built In USB
       Host Controller Driver: AppleUSBUHCI
       PCI Device ID: 0x27c8
       PCI Revision ID: 0x0002
       PCI Vendor ID: 0x8086
       Bus Number: 0x1d

         Apple Internal Keyboard / Trackpad:

           Product ID: 0x021b
           Vendor ID: 0x05ac  (Apple Inc.)
           Version: 0.18
           Speed: Up to 12 Mb/sec
           Manufacturer: Apple Computer
           Location ID: 0x1d200000
           Current Available (mA): 500
           Current Required (mA): 40


this make sense, as a high speed bus is not really needed for a =20
keyboard, I guess.

--=20
Michael Scherer





