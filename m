Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LhWfW-0003YL-Vu
	for mharc-grub-devel@gnu.org; Wed, 11 Mar 2009 18:12:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LhWfV-0003Xu-04
	for grub-devel@gnu.org; Wed, 11 Mar 2009 18:12:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LhWfU-0003Xh-5n
	for grub-devel@gnu.org; Wed, 11 Mar 2009 18:12:52 -0400
Received: from [199.232.76.173] (port=40033 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LhWfU-0003Xe-3m
	for grub-devel@gnu.org; Wed, 11 Mar 2009 18:12:52 -0400
Received: from main.gmane.org ([80.91.229.2]:54734 helo=ciao.gmane.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <gcbgd-grub-devel@m.gmane.org>)
	id 1LhWfT-0006yb-Kl
	for grub-devel@gnu.org; Wed, 11 Mar 2009 18:12:51 -0400
Received: from list by ciao.gmane.org with local (Exim 4.43)
	id 1LhWfS-0006lS-Ap
	for grub-devel@gnu.org; Wed, 11 Mar 2009 22:12:50 +0000
Received: from 65.111.170.175 ([65.111.170.175])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Wed, 11 Mar 2009 22:12:50 +0000
Received: from grante by 65.111.170.175 with local (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Wed, 11 Mar 2009 22:12:50 +0000
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: Grant Edwards <grante@visi.com>
Date: Wed, 11 Mar 2009 22:12:37 +0000 (UTC)
Message-ID: <gp9d0l$ad1$1@ger.gmane.org>
References: <gp6th0$qlr$1@ger.gmane.org> <gp6u7p$sc8$1@ger.gmane.org>
	<48f46e890903101858k73ca6673qc56dac25fad8d0d0@mail.gmail.com>
	<gp8k24$d44$1@ger.gmane.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@ger.gmane.org
X-Gmane-NNTP-Posting-Host: 65.111.170.175
User-Agent: slrn/pre0.9.9-102 (Linux)
Sender: news <news@ger.gmane.org>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: Boot delay when using grub.efi on Mac Mini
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
X-List-Received-Date: Wed, 11 Mar 2009 22:12:53 -0000

On 2009-03-11, Grant Edwards <grante@visi.com> wrote:
> On 2009-03-11, Peter Cros <pxwpxw8@gmail.com> wrote:
>> Hi,
>>
>>
>> Try the other instructions for MacBook
>>
>>
>> http://grub.enbug.org/TestingOnMacbook ( recentlu updated )
>>
>> including bless --folder --file --setBoot
>>
>> (not --mount)
>
> When I do that, it still goes through 15 of the 2-second
> time-wasting operations, then it boots directly into OS-X.
> I was under the impression that the --folder version only
> worked if grub was installed in the default HFS filesystem.
>
> Changing back to the "--mount" version of the bless command
> results in the same 30-second delay, but at least it loads
> grub.efi.

Moving grub from the EFI FAT32 partition to the HFS+ partition
eliminates the 30-second delay.  In this case the status looks
like this:

bash-3.2# bless -info /Volumes 
finderinfo[0]: 660564 => Blessed System Folder is /Users/grante/grub
finderinfo[1]: 660651 => Blessed System File is /Users/grante/grub/grub.efi
finderinfo[2]:      0 => Open-folder linked list empty
finderinfo[3]:      0 => No OS 9 + X blessed 9 folder
finderinfo[4]:      0 => Unused field unset
finderinfo[5]: 660564 => OS X blessed folder is /Users/grante/grub
64-bit VSDB volume id:  0x21144BD3838779F5

bash-3.2# nvram -p
SystemAudioVolume       s
efi-boot-device-data    %02%01%0c%00%d0A%03%0a%00%00%00%00%01%01%06%00%02%1f%03%12%0a%00%02%00%00%00%00%00%04%01*%00%02%00%00%00(@%06%00%00%00%00%00`%b8F%09%00%00%00%00w%9b?%8b%d0%b7%00@%8fo%c7-%0d%eb>%0d%02%02%7f%ff%04%00
platform-uuid   %00%00%00%00%00%00%10%00%80%00%00%1f%f3FC%d0
efi-boot-device <array><dict><key>IOMatch</key><dict><key>IOProviderClass</key><string>IOMedia</string><key>IOPropertyMatch</key><dict><key>UUID</key><string>8B3F9B77-B7D0-4000-8F6F-C72D0DEB3E0D</string></dict></dict><key>BLLastBSDName</key><string>disk0s2</string></dict></array>%00


-- 
Grant Edwards                   grante             Yow! Should I get locked
                                  at               in the PRINCICAL'S
                               visi.com            OFFICE today -- or have
                                                   a VASECTOMY??



