Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M6YfC-0001zl-5J
	for mharc-grub-devel@gnu.org; Tue, 19 May 2009 19:24:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M6YfA-0001xh-8u
	for grub-devel@gnu.org; Tue, 19 May 2009 19:24:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M6Yf4-0001vh-Q1
	for grub-devel@gnu.org; Tue, 19 May 2009 19:23:58 -0400
Received: from [199.232.76.173] (port=53091 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M6Yf4-0001ve-LA
	for grub-devel@gnu.org; Tue, 19 May 2009 19:23:54 -0400
Received: from c60.cesmail.net ([216.154.195.49]:48296)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1M6Yf4-0001p6-9X
	for grub-devel@gnu.org; Tue, 19 May 2009 19:23:54 -0400
Received: from unknown (HELO webmail2) ([192.168.1.183])
	by c60.cesmail.net with ESMTP; 19 May 2009 19:23:51 -0400
Received: from 72-165-98-67.dia.static.qwest.net
	(72-165-98-67.dia.static.qwest.net [72.165.98.67]) by
	webmail.spamcop.net
	(Horde MIME library) with HTTP; Tue, 19 May 2009 19:23:52 -0400
Message-ID: <20090519192352.d4pipex305cs0cwc-cebfxv@webmail.spamcop.net>
Date: Tue, 19 May 2009 19:23:52 -0400
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
References: <4A107F87.2020009@earthlink.net> <4A108338.9000302@earthlink.net>
	<b6a2187b0905171821v5d3dcd59h54ee5867901efe17@mail.gmail.com>
	<4A12DBF2.7050000@earthlink.net>
In-Reply-To: <4A12DBF2.7050000@earthlink.net>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=UTF-8;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Still getting segmentation fault!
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
X-List-Received-Date: Tue, 19 May 2009 23:24:00 -0000

Quoting BandiPat <magicpage91@earthlink.net>:

> Jeff Chua wrote:
>> On Mon, May 18, 2009 at 5:35 AM, BandiPat <magicpage91@earthlink.net> wrote:
>>> BandiPat wrote:
>>>> root[Y]# grub-install /dev/sda --recheck
>>>>
>>>> /usr/sbin/grub-install: line 307:   478 Segmentation fault $grub_setup
>>>> ${setup_verbose} ${setup_force} --directory=${grubdir}
>>>> --device-map=${device_map} ${install_device}
>>
>> Same error here. Reverting back to git prior to May 05 fixes the issue.

I guess the reason is because identify_partmap() in  
util/i386/pc/grub-setup.c got NESTED_FUNC_ATTR, but the  
grub_partition_iterate() prototype didn't get updated.

Either we need another round of NESTED_FUNC_ATTR propagation, or we  
should actually take a different approach here, as discussed recently.

-- 
Regards,
Pavel Roskin


