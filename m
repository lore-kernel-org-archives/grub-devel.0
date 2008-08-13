Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KTKYv-0003Xq-4S
	for mharc-grub-devel@gnu.org; Wed, 13 Aug 2008 13:55:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KTKYt-0003XK-PC
	for grub-devel@gnu.org; Wed, 13 Aug 2008 13:55:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KTKYs-0003X3-C9
	for grub-devel@gnu.org; Wed, 13 Aug 2008 13:55:07 -0400
Received: from [199.232.76.173] (port=53459 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KTKYs-0003X0-7x
	for grub-devel@gnu.org; Wed, 13 Aug 2008 13:55:06 -0400
Received: from mail1.gleim.com ([209.208.68.245]:45379)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <emallcut@gleim.com>) id 1KTKYr-0003c9-PQ
	for grub-devel@gnu.org; Wed, 13 Aug 2008 13:55:05 -0400
Received: by mail1.gleim.com (Postfix, from userid 8)
	id D5EE11142B2; Wed, 13 Aug 2008 13:55:04 -0400 (EDT)
Received: from mail.gleim.com (core.teamgleim.com [172.17.0.231])
	by mail1.gleim.com (Postfix) with ESMTP id BB65211429E;
	Wed, 13 Aug 2008 13:55:04 -0400 (EDT)
Received: from [172.17.128.107] (edwardallcutt.pc.teamgleim.com
	[172.17.128.107])
	by mail.gleim.com (Postfix) with ESMTP id 3F5B713FCEB9;
	Wed, 13 Aug 2008 13:54:57 -0400 (EDT)
Message-ID: <48A31FEB.60502@gleim.com>
Date: Wed, 13 Aug 2008 13:54:51 -0400
From: Edward Allcutt <emallcut@gleim.com>
User-Agent: Thunderbird 2.0.0.16 (Windows/20080708)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <48A30377.2060707@gleim.com> <20080813170351.GA4255@thorin>
In-Reply-To: <20080813170351.GA4255@thorin>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Linux 2.4-2.6
Cc: 494589@bugs.debian.org
Subject: Re: grub-setup fails with "error message = file not found"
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
X-List-Received-Date: Wed, 13 Aug 2008 17:55:07 -0000

Robert Millan wrote:
> On Wed, Aug 13, 2008 at 11:53:27AM -0400, Edward Allcutt wrote:
>> [2] http://dev.teamgleim.com/~emallcut/grub2/sda.mbr.gz
>> [3] http://dev.teamgleim.com/~emallcut/grub2/sda1.gz
> 
> Those scattered pieces of disk are not very useful.  My suspicion is that
> grub-setup has trashed your GPT metadata.  Can you verify that all your
> partitions are still readable from real GRUB, and that files are accessible
> as well? (from a rescue disk or so)
Just booted from a floppy image created by latest upstream. It read the 
GPT data just fine.

I'll see if I can juggle the existing partitions sufficiently to fit a 
dedicated boot partition.

-- 
Edward Allcutt
Network Operations


