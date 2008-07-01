Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KDY3P-00027E-2K
	for mharc-grub-devel@gnu.org; Tue, 01 Jul 2008 01:05:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KDY3J-00024i-Of
	for grub-devel@gnu.org; Tue, 01 Jul 2008 01:05:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KDY3H-00023Y-UK
	for grub-devel@gnu.org; Tue, 01 Jul 2008 01:05:16 -0400
Received: from [199.232.76.173] (port=34641 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KDY3H-00023N-PW
	for grub-devel@gnu.org; Tue, 01 Jul 2008 01:05:15 -0400
Received: from po-out-1718.google.com ([72.14.252.152]:61199)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KDY3H-0006Fc-Bd
	for grub-devel@gnu.org; Tue, 01 Jul 2008 01:05:15 -0400
Received: by po-out-1718.google.com with SMTP id c31so4465838poi.1
	for <grub-devel@gnu.org>; Mon, 30 Jun 2008 22:05:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=5FQfuxjp5GclpQ59a1QE/bXsZqsAVkiJpDtc/8kKAdM=;
	b=lPQqMKxt+qDymq3qv6bEiN8cYK5AH2VZW01qZk+WxjRQXcXJxwSpuWezFPA+QPhxCS
	CvE8E25s7YefRPU1yQ6NuoZx00DYXRFf6u/lkqEgagEJD6vwvDAhy4AgFhoyBR78kjk6
	yFVfSXUbQRrLLw261Fe9n9LyUkmundVazoGSY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=g81tUqDcRlT/tRobk+Uhk7pwWi2WyBkgF0obhNxo2K0Rkl/d3E6AttiAAT33Z8BkYO
	mn/FhZv+iIibM56hBBx8bcVOkyhkA9HY12PX/sFITiUJ/iuPplmUzShuDLsXWoe8SgMI
	Muu0VmWmYCUeTmgo1NA3orw+rbzF8Z1Tq9Fcg=
Received: by 10.141.29.21 with SMTP id g21mr3182155rvj.225.1214888714244;
	Mon, 30 Jun 2008 22:05:14 -0700 (PDT)
Received: by 10.141.66.21 with HTTP; Mon, 30 Jun 2008 22:05:14 -0700 (PDT)
Message-ID: <ca0f59980806302205h5adc64bvaa0572b451ef8d48@mail.gmail.com>
Date: Tue, 1 Jul 2008 13:05:14 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <g4bkuu$ii$1@ger.gmane.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <90305c1d0806290529x3b2b3fbcg4e681074cd3bc178@mail.gmail.com>
	<g48s44$2kv$1@ger.gmane.org>
	<ca0f59980806292159v6bbadf33lb57e2a494b55cf09@mail.gmail.com>
	<g4bkuu$ii$1@ger.gmane.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: New developer available :)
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
X-List-Received-Date: Tue, 01 Jul 2008 05:05:18 -0000

On Tue, Jul 1, 2008 at 5:59 AM, walt <w41ter@gmail.com> wrote:
> Bean wrote:
>>
>> On Mon, Jun 30, 2008 at 4:43 AM, walt<w41ter@gmail.com>  wrote:
>>>
>>> ...I'm using grub4dos because
>>> grub2 won't (yet) boot a floppy image or chainload Vista's bootmgr.
>
>> Hi,
>>
>> Well, you can actually achieve these function with some external
>> tools. Using memdisk, you can emulate a floppy/harddisk image, and
>> with loadbin, you can chainload ntldr/bootmgr/grldr/stage2, etc.
>
> Hi Bean,
>
> Have you tried booting a dos floppy image with memdisk lately?
>
> I just tried memdisk-3.52 on two different machines using both legacy
> and grub2, and nothing worked.  After printing several lines of info
> and some hex numbers it prints this:
>
> Loading boot sector...booting...
> Starting...
>
> and then the machine hangs forever, needing a hard reset to reboot.
> My test image was made from a fresh and tested floppy which I made
> using WinXP.
>
> Can anyone duplicate this?  Or not?

Hi,

Perhaps you can try some older version as well, like 3.11 or so. Also,
you can add raw or bigraw parameter to memdisk, it instructs memdisk
to access memory directly instead of relying on int 15, which can be
buggy in some machine.

-- 
Bean


