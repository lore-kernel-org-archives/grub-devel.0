Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1CquwS-0007DP-Tu
	for mharc-grub-devel@gnu.org; Tue, 18 Jan 2005 10:06:48 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1CquwP-00079q-DY
	for grub-devel@gnu.org; Tue, 18 Jan 2005 10:06:45 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1CquwM-00078K-CE
	for grub-devel@gnu.org; Tue, 18 Jan 2005 10:06:42 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1CquwM-00077V-4z
	for grub-devel@gnu.org; Tue, 18 Jan 2005 10:06:42 -0500
Received: from [32.97.110.129] (helo=e31.co.us.ibm.com)
	by monty-python.gnu.org with esmtp (TLSv1:DES-CBC3-SHA:168)
	(Exim 4.34) id 1Cquix-0002BO-LR
	for grub-devel@gnu.org; Tue, 18 Jan 2005 09:52:51 -0500
Received: from westrelay02.boulder.ibm.com (westrelay02.boulder.ibm.com
	[9.17.195.11])
	by e31.co.us.ibm.com (8.12.10/8.12.9) with ESMTP id j0IEqom4367062
	for <grub-devel@gnu.org>; Tue, 18 Jan 2005 09:52:50 -0500
Received: from d03av02.boulder.ibm.com (d03av02.boulder.ibm.com [9.17.195.168])
	by westrelay02.boulder.ibm.com (8.12.10/NCO/VER6.6) with ESMTP id
	j0IEqo95295112
	for <grub-devel@gnu.org>; Tue, 18 Jan 2005 07:52:50 -0700
Received: from d03av02.boulder.ibm.com (loopback [127.0.0.1])
	by d03av02.boulder.ibm.com (8.12.11/8.12.11) with ESMTP id
	j0IEqokQ014629
	for <grub-devel@gnu.org>; Tue, 18 Jan 2005 07:52:50 -0700
Received: from [192.168.0.3] (sig-9-65-60-117.mts.ibm.com [9.65.60.117])
	by d03av02.boulder.ibm.com (8.12.11/8.12.11) with ESMTP id
	j0IEqooh014598
	for <grub-devel@gnu.org>; Tue, 18 Jan 2005 07:52:50 -0700
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <1D080FCA-64FE-11D9-B21C-000A95A0560C@penguinppc.org>
References: <1D080FCA-64FE-11D9-B21C-000A95A0560C@penguinppc.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <98B29D3E-6960-11D9-A482-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Tue, 18 Jan 2005 08:52:38 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
Subject: Re: device syntax again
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
X-List-Received-Date: Tue, 18 Jan 2005 15:06:46 -0000

On Jan 18, 2005, at 5:04 AM, Yoshinori K. Okuji wrote:

> On Tuesday 18 January 2005 06:25, Hollis Blanchard wrote:
>> Nobody has replied to my previous mail about device syntax, so I will
>> assume that means you all agree that I'm right about requiring
>> different device syntaxes for different architectures. ;)
>
> You assume that aliases are made by a firmware, but I actually meant
> that GRUB could make arbitrary aliases in itself, since GRUB has its
> own device drivers. For example:
>
> alias hd0 /path/to/a/device
>
> This does not have to call Open Firmware, because GRUB itself can map
> "hd0" to "/path/to/a/device" transparently.

(Your mail above is actually regarding device syntax, so I will reply 
to this thread instead.)

For now let's not talk about where aliases are created. What about my 
original question: grub has just booted, and when it asks what device 
it was booted from (the /chosen/bootpath property) it gets this:
	/pci@1f,0/pci@1,1/ide@3/disk@0,0
(that is the real "disk" device on Vincent's UltraSparc). The next 
thing we want to do is load a config file from the same device. What 
value should we put into "prefix"?

Is the only reason you're suggesting this "alias" scheme is to keep the 
PC-style device syntax? Please remember that PC BIOS has no native 
syntax, so grub had to create its own. That is fine, but other systems 
(like OpenBoot/Open Firmware and EFI) *do* have a native syntax, and 
one that does not easily fit into the manufactured syntax. Please do 
not try to unnaturally conform the native syntaxes to a primitive PC 
syntax. That will cause
1) complexity and bugs in code to translate between the two,
2) frustrating UI requirements ("no no, you have to run 'alias' 
first"), and
3) require users to learn yet another syntax.

If you don't agree with any of those three points, please let me know 
and I will provide examples.

-Hollis



