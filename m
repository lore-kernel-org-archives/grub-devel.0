Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CK672-0005K1-Bl
	for mharc-grub-devel@gnu.org; Tue, 19 Oct 2004 22:22:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CK670-0005Jp-9A
	for grub-devel@gnu.org; Tue, 19 Oct 2004 22:22:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CK66z-0005Jd-T0
	for grub-devel@gnu.org; Tue, 19 Oct 2004 22:22:02 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CK66z-0005Ja-QO
	for grub-devel@gnu.org; Tue, 19 Oct 2004 22:22:01 -0400
Received: from [207.217.120.133] (helo=asmtp-a063f31.pas.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CK5zS-0005SF-5Z
	for grub-devel@gnu.org; Tue, 19 Oct 2004 22:14:14 -0400
Received: from user-0vvde2s.cable.mindspring.com ([63.246.184.92]
	helo=[10.0.0.2])
	by asmtp-a063f31.pas.sa.earthlink.net with asmtp (Exim 4.34)
	id 1CK5zR-0001Xq-Lo
	for grub-devel@gnu.org; Tue, 19 Oct 2004 19:14:13 -0700
Mime-Version: 1.0 (Apple Message framework v619)
Content-Transfer-Encoding: 7bit
Message-Id: <BA753978-223D-11D9-AB55-000A95A0560C@penguinppc.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
To: The development of GRUB 2 <grub-devel@gnu.org>
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Tue, 19 Oct 2004 21:14:10 -0500
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79fc9c707e5686eb21e6150b3925661332350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.92
Subject: device syntax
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
X-List-Received-Date: Wed, 20 Oct 2004 02:22:02 -0000

I was thinking about how GRUB specifies device paths using 
"(device,partition)/path" syntax. That's a problem because Open 
Firmware device paths can contain commas. The legal character list is 
the alphanumerics plus ", . _ + -". My Mac's video card is named 
"ATY,Rage128y", and I'm pretty sure I've seen disks with commas in 
their names.

I think what we need is architecture-specific functions that can parse 
a device path into device, partition, and path parts. That would mean 
different syntaxes for the different ports, but I think this is the way 
to go. I see there is already a grub_file_get_device_name() function 
used in a few places; what about also providing 
grub_file_get_partition() and grub_file_get_path() functions?

-Hollis



