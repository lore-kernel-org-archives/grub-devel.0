Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KXNSD-0000NP-FZ
	for mharc-grub-devel@gnu.org; Sun, 24 Aug 2008 17:48:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KXNSA-0000MZ-VQ
	for grub-devel@gnu.org; Sun, 24 Aug 2008 17:48:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KXNS9-0000MB-Dt
	for grub-devel@gnu.org; Sun, 24 Aug 2008 17:48:54 -0400
Received: from [199.232.76.173] (port=35806 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KXNS9-0000M8-Bf
	for grub-devel@gnu.org; Sun, 24 Aug 2008 17:48:53 -0400
Received: from zero.voxel.net ([69.9.191.6]:38959)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mike@flyn.org>) id 1KXNS9-00028B-2P
	for grub-devel@gnu.org; Sun, 24 Aug 2008 17:48:53 -0400
Received: from [192.168.0.102] (nc-76-6-122-239.dhcp.embarqhsd.net
	[76.6.122.239])
	by zero.voxel.net (Postfix) with ESMTP id 9568D175BC53
	for <grub-devel@gnu.org>; Sun, 24 Aug 2008 17:48:52 -0400 (EDT)
Mime-Version: 1.0 (Apple Message framework v753.1)
In-Reply-To: <bda1cfca0808240332r1a035d48y3a733151033f5cf2@mail.gmail.com>
References: <D66EB55D-9B5F-443D-BFBC-55A159876879@flyn.org>
	<20080823120218.GB29813@thorin>
	<2B1377C7-7692-419B-885D-A6F96A7CB40A@flyn.org>
	<bda1cfca0808240332r1a035d48y3a733151033f5cf2@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; delsp=yes; format=flowed
Message-Id: <C9856E4F-DC01-4064-B923-B5B060A5942F@flyn.org>
Content-Transfer-Encoding: quoted-printable
From: "W. Michael Petullo" <mike@flyn.org>
Date: Sun, 24 Aug 2008 17:48:49 -0400
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.753.1)
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: Modifying GRUB to read DMI data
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
X-List-Received-Date: Sun, 24 Aug 2008 21:48:55 -0000


On Aug 24, 2008, at 6:32 AM, Javier Mart=EDn wrote:

> 2008/8/24 W. Michael Petullo <mike@flyn.org>:
>>>> I am interested in modifying GRUB to read DMI data from my BIOS
>>>> (i.e., the data dmidecode reads). The SMBIOS specification seems to
>>>> state that the Plug-n-Play function interface is deprecated =20
>>>> while the
>>>> table-based interface requires a processor running in 32- or 64-bit
>>>> protected mode. Does anyone know where I could find information =20
>>>> on a
>>>> non-deprecated method to read DMI data while in real mode?
>>>
>>> But you just said this can be done by parsing tables in i386 32-=20
>>> bit mode,
>>> why not just do that?
>>>
>>> Btw, which information do you need to obtain from there?

>> I was under the impression that the DMI tables could be stored =20
>> above 1MB,
>> and that these memory locations were not easily accessible when in =20=

>> real
>> mode.
>>
>> I have now found that, at least in my hardware's case, the DMI =20
>> tables are
>> below 1MB and easily read. Is this the case for all hardware?
>>
>> I have a client that has a piece of hardware that provides an =20
>> electronic key
>> via DMI when a physical key is inserted into the device. I am =20
>> writing a
>> command that will read that key and store it in GRUB's environment =20=

>> for
>> Michael Gorven's LUKS module to pick up.

> The environment of a GRUB module is 32-bit pmode - you can "directly"
> access DMI: why do you need real mode?

I don't need real mode. But, I thought GRUB ran in real mode and =20
protected mode was not enabled until the kernel enabled it. So, it =20
looks like this is much more straightforward that I had thought.

Mike



