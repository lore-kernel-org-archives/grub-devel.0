Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1CsFPD-0005mS-Vf
	for mharc-grub-devel@gnu.org; Sat, 22 Jan 2005 02:10:00 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1CsFPC-0005lG-H5
	for grub-devel@gnu.org; Sat, 22 Jan 2005 02:09:58 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1CsFPB-0005ju-2u
	for grub-devel@gnu.org; Sat, 22 Jan 2005 02:09:57 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1CsFPA-0005jQ-TF
	for grub-devel@gnu.org; Sat, 22 Jan 2005 02:09:57 -0500
Received: from [209.86.89.63] (helo=smtpauth03.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CsFCx-0002B5-Ow
	for grub-devel@gnu.org; Sat, 22 Jan 2005 01:57:19 -0500
Received: from [63.246.184.147] (helo=[192.168.0.3])
	by smtpauth03.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1CsFCx-0006r8-FM
	for grub-devel@gnu.org; Sat, 22 Jan 2005 01:57:19 -0500
Mime-Version: 1.0 (Apple Message framework v619)
Content-Transfer-Encoding: 7bit
Message-Id: <D956D30E-6C42-11D9-9A0A-000A95A0560C@penguinppc.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
To: The development of GRUB 2 <grub-devel@gnu.org>
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Sat, 22 Jan 2005 00:57:15 -0600
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79a744056baccb5583dd2ad02fa43a29bb350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.147
Subject: iterate return values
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
X-List-Received-Date: Sat, 22 Jan 2005 07:09:58 -0000

I'm having trouble seeing my Apple-partitioned disk with pc.mod loaded. 
The trouble seems to be a misunderstanding about how iterate methods 
should return.

When a hook is passed to grub_partition_iterate, it is applied to 
partmap->iterate. However, the partition map's iterate functions can 
return non-zero in case of error (such as "not a PC partition map"). 
Non-zero is then propagated back to grub_partition_map_iterate, and the 
iteration stops. In that case we should clearly keep going to try 
another partition map type.

However, the other case is that the hook itself returned non-zero, 
indicating it wishes to stop the iteration. As far as I can see there 
is no way to distinguish this from the above case. Or are there 
actually any hooks that want to stop iteration? If not, the test in 
grub_partition_map_iterate can go. (But that doesn't seem to fix my 
problem either... sigh.)

-Hollis



