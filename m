Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Hvctc-0001fc-Lv
	for mharc-grub-devel@gnu.org; Tue, 05 Jun 2007 13:32:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Hvcta-0001eu-Rg
	for grub-devel@gnu.org; Tue, 05 Jun 2007 13:32:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HvctZ-0001e5-AD
	for grub-devel@gnu.org; Tue, 05 Jun 2007 13:32:38 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HvctZ-0001dx-03
	for grub-devel@gnu.org; Tue, 05 Jun 2007 13:32:37 -0400
Received: from 245.red-80-24-127.staticip.rima-tde.net ([80.24.127.245]
	helo=manazas.ensanjose.net) by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <adrian15@raulete.net>) id 1HvctX-0001Sc-Sa
	for grub-devel@gnu.org; Tue, 05 Jun 2007 13:32:36 -0400
Received: from localhost (manazas.ensanjose.net [127.0.0.1])
	by manazas.ensanjose.net (Postfix) with ESMTP id A644FD32AE
	for <grub-devel@gnu.org>; Tue,  5 Jun 2007 19:32:33 +0200 (CEST)
Received: from manazas.ensanjose.net ([127.0.0.1])
	by localhost (manazas.ensanjose.net [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id 07831-06 for <grub-devel@gnu.org>;
	Tue, 5 Jun 2007 19:32:33 +0200 (CEST)
Received: from [192.168.1.8] (163.Red-83-34-181.dynamicIP.rima-tde.net
	[83.34.181.163])
	by manazas.ensanjose.net (Postfix) with ESMTP id 4E011D321B
	for <grub-devel@gnu.org>; Tue,  5 Jun 2007 19:32:33 +0200 (CEST)
Message-ID: <46659E30.90808@raulete.net>
Date: Tue, 05 Jun 2007 19:32:32 +0200
From: adrian15 <adrian15@raulete.net>
User-Agent: Mozilla Thunderbird 1.0.7 (Windows/20050923)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <200706041604.l54G4p0v029961@correoredir01.dinaserver.com>
In-Reply-To: <200706041604.l54G4p0v029961@correoredir01.dinaserver.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-kernel: Linux 2.4-2.6
Subject: Re: GSoC: CD-ROM booting options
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
X-List-Received-Date: Tue, 05 Jun 2007 17:32:39 -0000

> Do we want to be able to boot the computer from GRUB2 installed on a
> medium (whatever it may be), then be able to boot from a CD  (in
> whatever mode - emulation or no emulation)?
> 
> Do we also want to be able to boot the computer through the BIOS from
> a CD on which GRUB2 was installed and continue booting from the CD
> (like GRUB legacy does)?
> 
> Do we want to support both?
> 
> Personally, I think both are important to support, but I want to see
> what the majority of developers and users think we should support.

	Although a lot of people want you to begin with the second option and
although it's a good thing for an hipothetical super grub2 disk... I
want to remind you what's the okuji thought about this:

=======
>> My name is Alex Roman and I have been selected as a Summer of Code
>> > > student for the GRUB2 project. I will be adding CD-ROM booting
>> > > functionality to GRUB2.
> >
> > Welcome! Cdrom booting funcionality for grub2 is a good piece of news.
> >
>> > > The first stage of the project will attempt to use BIOS calls
>> > > to achieve this functionality (which is, of course, dependent on the
>> > > BIOS's capabilities, standards compliance, etc.).
> >
> > Ok. That's how it works in Grub legacy I suppose.

Nope. This is a different thing. This is a new feature which is not
present in GRUB Legacy.

Although people often mistake this, booting a CD from GRUB is quite
different from booting a GRUB installed into a CD. GRUB Legacy has the
latter feature, but not the former one.

GRUB 2 needs to support both cases, but I prefer to see something not
present in GRUB Legacy implemented in GRUB 2 first.

=======

But do as you want, maybe it is better to begin with the easiest task
and then doing the more difficult task.

adrian15



