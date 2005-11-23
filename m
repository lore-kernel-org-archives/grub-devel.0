Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Eekdw-00057j-5O
	for mharc-grub-devel@gnu.org; Tue, 22 Nov 2005 21:45:56 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Eekdu-00055P-50
	for grub-devel@gnu.org; Tue, 22 Nov 2005 21:45:54 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Eekds-00053G-F5
	for grub-devel@gnu.org; Tue, 22 Nov 2005 21:45:53 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Eekds-000530-8K
	for grub-devel@gnu.org; Tue, 22 Nov 2005 21:45:52 -0500
Received: from [209.86.89.64] (helo=smtpauth04.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Eekds-00012D-AC
	for grub-devel@gnu.org; Tue, 22 Nov 2005 21:45:52 -0500
Received: from [63.246.184.80] (helo=[192.168.0.101])
	by smtpauth04.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1Eekdr-0004fG-En
	for grub-devel@gnu.org; Tue, 22 Nov 2005 21:45:51 -0500
Mime-Version: 1.0 (Apple Message framework v623)
In-Reply-To: <200510201547.51345.T.E.Baldwin99@members.leeds.ac.uk>
References: <200510201547.51345.T.E.Baldwin99@members.leeds.ac.uk>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <476c7c464d6d5cdd3f9a25cef68636a2@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Tue, 22 Nov 2005 20:45:50 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.623)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79ea74a2a7b4b6876bd9e60ec2c120328f350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: Linux/ADFS partition table support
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
X-List-Received-Date: Wed, 23 Nov 2005 02:45:54 -0000

On Oct 20, 2005, at 9:47 AM, Timothy Baldwin wrote:

> Here is support for Linux/ADFS partition tables, which is used for 
> Linux
> partitions on discs connected to the motherboard interface of systems 
> which
> run RISC OS.  Since it shares a structure with the RISC OS disc API, 
> that has
> been separated into a header file.

FYI, I have just committed some modifications to partmap/acorn.c. 
Specifically:
- sorting stack variables by size minimizes alignment padding
- fixed two of these: "passing arg 5 of `grub_disk_read' from 
incompatible pointer type"
- renamed "find" to "acorn_partition_map_find"
- moved stack variable definitions to the beginning of each function
- changed "unsigned" to "unsigned int"

If nothing else, these last three keep the code style similar to the 
rest of the codebase.

-Hollis



