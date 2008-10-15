Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KqBoX-0008Iu-0v
	for mharc-grub-devel@gnu.org; Wed, 15 Oct 2008 15:13:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KqBoV-0008IN-EB
	for grub-devel@gnu.org; Wed, 15 Oct 2008 15:13:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KqBoT-0008Ho-Sj
	for grub-devel@gnu.org; Wed, 15 Oct 2008 15:13:43 -0400
Received: from [199.232.76.173] (port=47239 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KqBoT-0008Hl-Qv
	for grub-devel@gnu.org; Wed, 15 Oct 2008 15:13:41 -0400
Received: from arnold.marlboro.edu ([206.192.68.78]:54258)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <ml@isaac.cedarswampstudios.org>) id 1KqBoT-00089H-Jm
	for grub-devel@gnu.org; Wed, 15 Oct 2008 15:13:41 -0400
Received: from akbar.marlboro.edu (akbar.marlboro.edu [10.1.2.5])
	by arnold.marlboro.edu (Postfix) with ESMTP id 844ED17A0A3
	for <grub-devel@gnu.org>; Wed, 15 Oct 2008 15:13:33 -0400 (EDT)
Received: from xyz.marlboro.edu (xyz.marlboro.edu [10.1.2.29])
	by akbar.marlboro.edu (Postfix) with ESMTP id 7F09B11E558
	for <grub-devel@gnu.org>; Wed, 15 Oct 2008 15:13:33 -0400 (EDT)
Received: from [10.1.4.50] (mdhcp50.marlboro.edu [10.1.4.50])
	by xyz.marlboro.edu (Postfix) with ESMTP id 689373AC01C
	for <grub-devel@gnu.org>; Wed, 15 Oct 2008 15:13:30 -0400 (EDT)
Message-ID: <48F640DA.90202@isaac.cedarswampstudios.org>
Date: Wed, 15 Oct 2008 15:13:30 -0400
From: Isaac Dupree <ml@isaac.cedarswampstudios.org>
User-Agent: Thunderbird 2.0.0.17 (X11/20080925)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <874p3ki1vk.fsf@jidanni.org>
In-Reply-To: <874p3ki1vk.fsf@jidanni.org>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Marlboro-MailScanner-Information: Please contact techsupport@marlboro.edu
	for more information
X-Marlboro-MailScanner: Found to be clean, clean
X-Marlboro-Information: Please contact techsupport@marlboro.edu for more
	information
X-Marlboro-MailScanner-ID: 844ED17A0A3.8E08B
X-Marlboro-SpamCheck: not spam (whitelisted), SpamAssassin (not cached,
	score=-4.399, required 6, autolearn=disabled, ALL_TRUSTED -1.80,
	BAYES_00 -2.60)
X-Marlboro-MailScanner-From: ml@isaac.cedarswampstudios.org
X-Marlboro-MailScanner-Watermark: 1224702814.10774@o4AddxqeljGe3iVu187jgg
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: grub-install message should mention --recheck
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
X-List-Received-Date: Wed, 15 Oct 2008 19:13:44 -0000

jidanni@jidanni.org wrote:
> Please implement these changes in making this typical grub-install
> message. Thanks.
> 
>      # grub-install /dev/hda
>      Installation finished. No error reported.
>      This is the contents of the device map /boot/grub/device.map.
> -    Check if this is correct or not. If any of the lines is incorrect,
> -    fix it and re-run the script `grub-install'.
> +    If not correct try --recheck, or fix and rerun.

but the original message was much more clear about what you 
should do.  And what do you mean by --recheck.. is this 
correct interpretation?:

-- Check if this is correct or not. If any of the lines is 
incorrect, try `grub-install --recheck` (or is it 
`grub-install --recheck /dev/hda`?).  Or (under what 
circumstances should you try which solution?) edit 
/boot/grub/device.map, and then re-run grub-install (i.e., 
`grub-install /dev/hda`).

-Isaac


