Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PhMtc-00008K-9M
	for mharc-grub-devel@gnu.org; Mon, 24 Jan 2011 08:55:52 -0500
Received: from [140.186.70.92] (port=54265 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PhMtZ-00007H-Kh
	for grub-devel@gnu.org; Mon, 24 Jan 2011 08:55:51 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gcbgd-grub-devel@m.gmane.org>) id 1PhMtW-0001aw-Lf
	for grub-devel@gnu.org; Mon, 24 Jan 2011 08:55:47 -0500
Received: from lo.gmane.org ([80.91.229.12]:46588)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gcbgd-grub-devel@m.gmane.org>) id 1PhMtW-0001aV-C1
	for grub-devel@gnu.org; Mon, 24 Jan 2011 08:55:46 -0500
Received: from list by lo.gmane.org with local (Exim 4.69)
	(envelope-from <gcbgd-grub-devel@m.gmane.org>) id 1PhMtS-0004Xz-0N
	for grub-devel@gnu.org; Mon, 24 Jan 2011 14:55:42 +0100
Received: from adsl-69-234-182-235.dsl.irvnca.pacbell.net ([69.234.182.235])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Mon, 24 Jan 2011 14:55:41 +0100
Received: from w41ter by adsl-69-234-182-235.dsl.irvnca.pacbell.net with local
	(Gmexim 0.1 (Debian)) id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Mon, 24 Jan 2011 14:55:41 +0100
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: walt <w41ter@gmail.com>
Date: Mon, 24 Jan 2011 05:55:20 -0800
Message-ID: <ihk0cf$33u$1@dough.gmane.org>
References: <AANLkTimI6GhO01kgo7icpoGRegNrvgT-JQe_ddW5BP5w@mail.gmail.com>
	<ihi3lv$2ik$1@dough.gmane.org>
	<4D3CC4A0.7000502@isaac.cedarswampstudios.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@dough.gmane.org
X-Gmane-NNTP-Posting-Host: adsl-69-234-182-235.dsl.irvnca.pacbell.net
User-Agent: Mozilla/5.0 (X11; Linux i686;
	rv:2.0b10pre) Gecko/20110121 Thunderbird/3.3a2
In-Reply-To: <4D3CC4A0.7000502@isaac.cedarswampstudios.org>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: hybrid DOS/GPT and BIOS Boot Partition
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 24 Jan 2011 13:55:51 -0000

On 01/23/2011 04:15 PM, Isaac Dupree wrote:
> On 01/23/11 15:39, walt wrote:
>> Is there a way to make this configuration work? (I've used gdisk to
>> convert DOS partition tables to GPT, so far.)
>
> Yes... make a BIOS Boot Partition!

Well, that's pretty obvious.  The part I missed is that there is actually
is such a partition type ef02, and gdisk knows about it -- but I didn't :)

Thanks for the good info.



