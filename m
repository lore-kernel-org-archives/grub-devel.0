Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Cqune-0004WN-1m
	for mharc-grub-devel@gnu.org; Tue, 18 Jan 2005 09:57:42 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1CqunL-0004R2-Lt
	for grub-devel@gnu.org; Tue, 18 Jan 2005 09:57:24 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Cqumw-0004Fc-IS
	for grub-devel@gnu.org; Tue, 18 Jan 2005 09:57:05 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Cqumu-0004Dw-7g
	for grub-devel@gnu.org; Tue, 18 Jan 2005 09:56:56 -0500
Received: from [32.97.110.132] (helo=e34.co.us.ibm.com)
	by monty-python.gnu.org with esmtp (TLSv1:DES-CBC3-SHA:168)
	(Exim 4.34) id 1CquYX-0000Xy-4u
	for grub-devel@gnu.org; Tue, 18 Jan 2005 09:42:05 -0500
Received: from westrelay02.boulder.ibm.com (westrelay02.boulder.ibm.com
	[9.17.195.11])
	by e34.co.us.ibm.com (8.12.10/8.12.9) with ESMTP id j0IEg4aQ043724
	for <grub-devel@gnu.org>; Tue, 18 Jan 2005 09:42:04 -0500
Received: from d03av02.boulder.ibm.com (d03av02.boulder.ibm.com [9.17.195.168])
	by westrelay02.boulder.ibm.com (8.12.10/NCO/VER6.6) with ESMTP id
	j0IEg395207038
	for <grub-devel@gnu.org>; Tue, 18 Jan 2005 07:42:04 -0700
Received: from d03av02.boulder.ibm.com (loopback [127.0.0.1])
	by d03av02.boulder.ibm.com (8.12.11/8.12.11) with ESMTP id
	j0IEfx2x008353
	for <grub-devel@gnu.org>; Tue, 18 Jan 2005 07:41:59 -0700
Received: from [192.168.0.3] (sig-9-65-60-117.mts.ibm.com [9.65.60.117])
	by d03av02.boulder.ibm.com (8.12.11/8.12.11) with ESMTP id
	j0IEfxgw008278
	for <grub-devel@gnu.org>; Tue, 18 Jan 2005 07:41:59 -0700
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <200501181204.10144.okuji@enbug.org>
References: <6E8C0543-6911-11D9-A482-000A95A0560C@penguinppc.org>
	<200501181204.10144.okuji@enbug.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <1A9DE24E-695F-11D9-A482-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Tue, 18 Jan 2005 08:41:57 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
Subject: Re: internal device representation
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
X-List-Received-Date: Tue, 18 Jan 2005 14:57:40 -0000

On Jan 18, 2005, at 5:04 AM, Yoshinori K. Okuji wrote:

> On Tuesday 18 January 2005 06:25, Hollis Blanchard wrote:
>> Nobody has replied to my previous mail about device syntax, so I will
>> assume that means you all agree that I'm right about requiring
>> different device syntaxes for different architectures. ;)
>
> You assume that aliases are made by a firmware, but I actually meant
> that GRUB could make arbitrary aliases in itself, since GRUB has its
> own device drivers. For example:
> ...

You have not addressed the question raised in this mail, so I will try 
to rephrase it... this mail is not about user-visible syntax; this is 
about how we represent a device internally.

In the netboot case, we can boot like this:
	boot net:192.168.0.1,grubof,192.168.0.2
Inside grub, /chosen/bootpath looks like this:
	/pci@1f,0/pci@1,1/network@1,1

[So let's pretend we don't have any problem with commas or syntax (as 
that is the subject of the other mail), and we set the "prefix" 
variable to be "net" or "(nd0)" or whatever you like.]

Now we want to retrieve grub.conf. However, we can't just stick 
"grub.conf" on the end of that string and expect it to work: 
"(nd0)/grub.conf" would become "net:,grub.conf" to the OF driver, and 
now we have lost the server and client IP addresses.

This suggests that we need to preserve a separated device specifier, 
rather than flattening it into a string. The specifier must keep the 
device path and device arguments separated, for later recombination 
with the new filename.

struct device {
	char *device_path = "net"
	char *args = ["192.168.0.1", NULL, "192.168.0.2"]
}
... and the grub Open Firmware driver knows to insert "filename" into 
args[1].

-Hollis



