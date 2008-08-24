Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KX6c6-00085O-2i
	for mharc-grub-devel@gnu.org; Sat, 23 Aug 2008 23:50:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KX6c4-000848-Ls
	for grub-devel@gnu.org; Sat, 23 Aug 2008 23:50:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KX6c2-00083N-8X
	for grub-devel@gnu.org; Sat, 23 Aug 2008 23:49:59 -0400
Received: from [199.232.76.173] (port=57655 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KX6c2-00083K-3c
	for grub-devel@gnu.org; Sat, 23 Aug 2008 23:49:58 -0400
Received: from zero.voxel.net ([69.9.191.6]:33910)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mike@flyn.org>) id 1KX6c1-0007zD-QC
	for grub-devel@gnu.org; Sat, 23 Aug 2008 23:49:57 -0400
Received: from [192.168.0.102] (nc-76-6-122-239.dhcp.embarqhsd.net
	[76.6.122.239])
	by zero.voxel.net (Postfix) with ESMTP id 30BEF175BB2F
	for <grub-devel@gnu.org>; Sat, 23 Aug 2008 23:49:17 -0400 (EDT)
Mime-Version: 1.0 (Apple Message framework v753.1)
In-Reply-To: <20080823120218.GB29813@thorin>
References: <D66EB55D-9B5F-443D-BFBC-55A159876879@flyn.org>
	<20080823120218.GB29813@thorin>
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
Message-Id: <2B1377C7-7692-419B-885D-A6F96A7CB40A@flyn.org>
Content-Transfer-Encoding: 7bit
From: "W. Michael Petullo" <mike@flyn.org>
Date: Sat, 23 Aug 2008 23:49:14 -0400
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
X-List-Received-Date: Sun, 24 Aug 2008 03:50:00 -0000

>> I am interested in modifying GRUB to read DMI data from my BIOS
>> (i.e., the data dmidecode reads). The SMBIOS specification seems to
>> state that the Plug-n-Play function interface is deprecated while the
>> table-based interface requires a processor running in 32- or 64-bit
>> protected mode. Does anyone know where I could find information on a
>> non-deprecated method to read DMI data while in real mode?
>
> But you just said this can be done by parsing tables in i386 32-bit  
> mode,
> why not just do that?
>
> Btw, which information do you need to obtain from there?

I was under the impression that the DMI tables could be stored above  
1MB, and that these memory locations were not easily accessible when  
in real mode.

I have now found that, at least in my hardware's case, the DMI tables  
are below 1MB and easily read. Is this the case for all hardware?

I have a client that has a piece of hardware that provides an  
electronic key via DMI when a physical key is inserted into the  
device. I am writing a command that will read that key and store it  
in GRUB's environment for Michael Gorven's LUKS module to pick up.

Mike


