Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Cqmbq-0005Y8-Kk
	for mharc-grub-devel@gnu.org; Tue, 18 Jan 2005 01:12:58 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Cqmbp-0005W8-27
	for grub-devel@gnu.org; Tue, 18 Jan 2005 01:12:57 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Cqmbo-0005Ug-7S
	for grub-devel@gnu.org; Tue, 18 Jan 2005 01:12:56 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1CqmQK-0003Rq-B6
	for grub-devel@gnu.org; Tue, 18 Jan 2005 01:01:04 -0500
Received: from [209.86.89.61] (helo=smtpauth01.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CqlsN-0002TF-9y
	for grub-devel@gnu.org; Tue, 18 Jan 2005 00:25:59 -0500
Received: from [63.246.184.147] (helo=[192.168.0.3])
	by smtpauth01.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1CqlsN-00019j-5H
	for grub-devel@gnu.org; Tue, 18 Jan 2005 00:25:59 -0500
Mime-Version: 1.0 (Apple Message framework v619)
Content-Transfer-Encoding: 7bit
Message-Id: <6E8C0543-6911-11D9-A482-000A95A0560C@penguinppc.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
To: The development of GRUB 2 <grub-devel@gnu.org>
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Mon, 17 Jan 2005 23:25:57 -0600
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec794813aba4a7a7d5605b1ae1414a8cbee3350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.147
Subject: internal device representation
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
X-List-Received-Date: Tue, 18 Jan 2005 06:12:57 -0000

Nobody has replied to my previous mail about device syntax, so I will 
assume that means you all agree that I'm right about requiring 
different device syntaxes for different architectures. ;)

We also need to think about how to represent a device internally. Here 
are two complete Open Firmware file paths (using device aliases for 
simplicity). Everything preceding the colon is the device specifier; 
everything following the colon is an argument to the device's "open" 
method.
	disk:partition,filename
	net:siaddr,filename,ciaddr,giaddr,bootp-retries,tftp-retries

In the disk case, "filename" is the last part of the string, which is 
convenient in that it allows us to simply append a file path (e.g. 
"grub.conf") to a device specifier (e.g. "disk:partition,").

However, there is no guarantee that "filename" is the last device 
argument. As you can see in the TFTP (network) example, "filename" 
comes mid-string. If we boot grub via TFTP like that, we naturally must 
preserve all those arguments when retrieving grub.conf.

That suggests that when code calls e.g. grub_file_get_device_name(), 
the result is more complicated than a string. Instead it could be an 
architecture-specific structure, like this:
struct device {
	char *device_path; // e.g. "/pci@FF500000/isa@6/ide@i1f0/disk@0,0"
	char *args[]; // e.g. "partition", NULL
}

grub_file_get_device() would allocate and initialize this structure, 
passing it as an opaque type back to generic code. 
Architecture-specific code would know how many arguments to expect in 
the "args" array from the type of node specified by "device_path" (i.e. 
a getprop call for OF).

x86 could use the same string representation it does now:
struct device {
	char *name;
}
or it might even clean up some code to add
	int partition;
	char *filename;
but that's not necessary.

Please take a look at the generic code between grub_device_open() and 
driver ->open(). What sort of accessor functions would each 
architecture need to provide to manipulate a struct device, if any?

-Hollis



