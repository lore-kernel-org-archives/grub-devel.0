Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MNznx-0001ji-Dp
	for mharc-grub-devel@gnu.org; Mon, 06 Jul 2009 21:49:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MNznv-0001iC-Ue
	for grub-devel@gnu.org; Mon, 06 Jul 2009 21:49:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MNznr-0001h7-EE
	for grub-devel@gnu.org; Mon, 06 Jul 2009 21:49:07 -0400
Received: from [199.232.76.173] (port=48694 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MNznr-0001h4-8r
	for grub-devel@gnu.org; Mon, 06 Jul 2009 21:49:03 -0400
Received: from main.gmane.org ([80.91.229.2]:56016 helo=ciao.gmane.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <gcbgd-grub-devel@m.gmane.org>)
	id 1MNznq-0000se-Lo
	for grub-devel@gnu.org; Mon, 06 Jul 2009 21:49:03 -0400
Received: from list by ciao.gmane.org with local (Exim 4.43)
	id 1MNznn-00085u-SR
	for grub-devel@gnu.org; Tue, 07 Jul 2009 01:48:59 +0000
Received: from ppp121-45-187-234.lns11.adl2.internode.on.net ([121.45.187.234])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Tue, 07 Jul 2009 01:48:59 +0000
Received: from arthur.marsh by ppp121-45-187-234.lns11.adl2.internode.on.net
	with local (Gmexim 0.1 (Debian)) id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Tue, 07 Jul 2009 01:48:59 +0000
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: Arthur Marsh <arthur.marsh@internode.on.net>
Date: Tue, 07 Jul 2009 11:16:55 +0930
Message-ID: <f1mai6-i35.ln1@ppp121-45-136-118.lns11.adl6.internode.on.net>
References: <20090706211303.23809.9322.stgit@mj.roinet.com>
	<4hjai6-uo6.ln1@ppp121-45-136-118.lns11.adl6.internode.on.net>
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@ger.gmane.org
X-Gmane-NNTP-Posting-Host: ppp121-45-187-234.lns11.adl2.internode.on.net
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20090701)
In-Reply-To: <4hjai6-uo6.ln1@ppp121-45-136-118.lns11.adl6.internode.on.net>
Sender: news <news@ger.gmane.org>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH] Refactor commands/search.c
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
X-List-Received-Date: Tue, 07 Jul 2009 01:49:08 -0000

Arthur Marsh wrote, on 07/07/09 10:33:
> Pavel Roskin wrote, on 2009-07-07 06:43:
>> ChangeLog:
>>
>>     * commands/search.c (search_file): Merge into ...
>>     (search_fs): ... this.  On error, don't output what we were
>>     looking for.  Accept search type as argument.
>>     (grub_cmd_search): Pass search type to search_fs().
> 
> I tried this on current SVN, and am now getting "device not found" errors.
> 
> My /boot/grub/device.map is:
> 
> (hd0)   /dev/hda
> (hd1)   /dev/disk/by-id/scsi-SIBM_DCAS-34330W_F3T92021
> #(hd2)   /dev/disk/by-id/usb-Verbatim_STORE_N_GO_078A18B40293-0:0
> #(hd2)   /dev/disk/by-id/usb-Flash_Drive_AU_USB2.0_OGUN4WMN-0:0
> (hd3) /dev/hdc
> 
> all 3 uncommented devices do exist.
> 
> For more details see:
> https://savannah.gnu.org/bugs/?26834 search for UUID fails with 
> dedicated /boot filesystem on disk larger than what BIOS sees
> 
> I'll try commenting out all but /dev/hda and re-running update-grub.

when I try to boot grub2, I get two very quick

error: no such device

at the grub command prompt when I do ls I get:

(hd0) (hd0,1) (hd1) (hd2) (fd0)
error: no such device

It would be good to know *what* is leading to the "error: no such device".

Regards,

Arthur Marsh.



