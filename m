Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CF2dD-00071P-LI
	for mharc-grub-devel@gnu.org; Tue, 05 Oct 2004 23:38:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CF2dC-00071K-2e
	for grub-devel@gnu.org; Tue, 05 Oct 2004 23:38:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CF2dB-00070w-CP
	for grub-devel@gnu.org; Tue, 05 Oct 2004 23:38:21 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CF2dB-00070t-8R
	for grub-devel@gnu.org; Tue, 05 Oct 2004 23:38:21 -0400
Received: from [207.217.120.253] (helo=audiogram.mail.pas.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CF2WD-0007kL-1o
	for grub-devel@gnu.org; Tue, 05 Oct 2004 23:31:09 -0400
Received: from user-0vvde2s.cable.mindspring.com ([63.246.184.92]
	helo=[10.0.0.2])
	by audiogram.mail.pas.earthlink.net with asmtp (Exim 4.34)
	id 1CF2WB-00036t-ME
	for grub-devel@gnu.org; Tue, 05 Oct 2004 20:31:07 -0700
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <871xgeu3sz.fsf@marco.marco-g.com>
References: <Pine.LNX.4.44.0410031802510.888-100000@localhost.localdomain>
	<871xgeu3sz.fsf@marco.marco-g.com>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <273E2AC0-1748-11D9-B4F2-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Tue, 5 Oct 2004 22:31:04 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec795198a9bceb4e73a3f5e0ad469b1592f4350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.92
Subject: Re: [ppc patch] support SCSI disks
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
X-List-Received-Date: Wed, 06 Oct 2004 03:38:22 -0000

On Oct 4, 2004, at 6:21 AM, Marco Gerards wrote:
>
> As far as I am concerned this patch can be committed.  So I will do
> that when I have the time for that.

Great!

>> +      else if ((! grub_strcmp (alias->type, "scsi"))
>> +	       || (! grub_strcmp (alias->type, "ide"))
>> +	       || (! grub_strcmp (alias->type, "ata")))
>
> What I meant with my previous email was finding these aliases that
> function as controller dynamically if possible.  But this is ok for
> now.

To handle something like USB devices, we would need to fully recurse 
below each node. The USB bus topology is represented in device tree 
nodes, so a USB block device could appear N levels deep below a "usb" 
alias. Firewire may be the same way. While I do have a USB flash 
device, my B&W G3's firmware doesn't recognize it as a block device, so 
I can't really test. However, this code supports SCSI for now, so I 
agree we can address the more general problem later.

>> +      /* XXX: Don't use hardcoded path lengths.  */
>> +      char childtype[64];
>> +      char childpath[64];
>> +      char childname[64];
>> +      char fullname[64];
>
> I assume you tested this length is sufficient.

"Works for me", but as we discussed once I would prefer a get_property 
function that returns malloc'ed data. There may indeed be systems whose 
bus topology is so deep that we exhaust these buffers.

-Hollis



