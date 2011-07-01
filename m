Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QcTyd-00041v-VT
	for mharc-grub-devel@gnu.org; Thu, 30 Jun 2011 23:01:08 -0400
Received: from eggs.gnu.org ([140.186.70.92]:42994)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <RockCui@viatech.com.cn>) id 1QcTya-00041T-PG
	for grub-devel@gnu.org; Thu, 30 Jun 2011 23:01:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <RockCui@viatech.com.cn>) id 1QcTyZ-0000sc-Ch
	for grub-devel@gnu.org; Thu, 30 Jun 2011 23:01:04 -0400
Received: from exchtp08.via.com.tw ([61.66.243.7]:55013)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <RockCui@viatech.com.cn>) id 1QcTyY-0000rq-Qx
	for grub-devel@gnu.org; Thu, 30 Jun 2011 23:01:03 -0400
Received: from mailtp.via.com.tw ([10.5.254.18]) by exchtp08.via.com.tw with
	Microsoft SMTPSVC(6.0.3790.4675); Fri, 1 Jul 2011 11:00:50 +0800
Received: from mailbj.viatech.com.cn ([10.2.254.21]) by mailtp.via.com.tw with
	Microsoft SMTPSVC(6.0.3790.4675); Fri, 1 Jul 2011 11:00:49 +0800
Received: from exchbj02.viatech.com.bj ([10.2.254.12]) by
	mailbj.viatech.com.cn with Microsoft SMTPSVC(6.0.3790.4675); 
	Fri, 1 Jul 2011 11:00:48 +0800
Received: from [10.2.8.35] ([10.2.8.35]) by exchbj02.viatech.com.bj with
	Microsoft SMTPSVC(6.0.3790.4675); Fri, 1 Jul 2011 11:00:48 +0800
Message-ID: <4E0D3864.4030408@viatech.com.cn>
Date: Fri, 01 Jul 2011 11:00:52 +0800
From: Rock Cui <rockcui@viatech.com.cn>
User-Agent: Mozilla/5.0 (X11; Linux i686;
	rv:5.0) Gecko/20110627 Thunderbird/5.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Grub2 can not detect usb disk
References: <4E030EF9.4060907@163.com>	<4E034071.9040205@gmail.com>	<4E03FD0C.2060400@163.com>	<4E084A56.1030908@163.com>	<4E084D04.4040001@gmail.com>	<4E0855C6.8060704@viatech.com.cn>	<4E085945.3010408@gmail.com>	<4E092C1B.70906@viatech.com.cn>	<4E095F02.9050504@gmail.com>	<4E0994B7.4080408@viatech.com.cn>	<4E099895.4060808@gmail.com>	<4E09A6C7.5090205@163.com>
	<4E09B613.1020904@gmail.com> <4E0BE1A5.6060009@163.com>
	<4E0C7D35.8070208@gmail.com>
In-Reply-To: <4E0C7D35.8070208@gmail.com>
Content-Type: text/plain; charset=windows-1252; format=flowed
Content-Transfer-Encoding: 8bit
X-OriginalArrivalTime: 01 Jul 2011 03:00:48.0136 (UTC)
	FILETIME=[13F7B080:01CC379B]
X-detected-operating-system: by eggs.gnu.org: Windows 2000 SP4, XP SP1+
X-Received-From: 61.66.243.7
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 01 Jul 2011 03:01:06 -0000

1. I have tried the "--with-platform=multiboot" option, but when booting 
it show me:
/*********************/
Welcome to GRUB!
out of memory
Aborted.
/*********************/
2. The /dev/mem you need , how can I get it? I want it should be from 
the "/" , then I must enter the ubuntu.
So I use the grub1.98 as coreboot payload and boot my ubuntu11.04. But 
when I copy the /dev/mem to a log file with "sudo",
I was told “You can not do it!” : (


> On 30.06.2011 04:38, Cui Lei wrote:
>> I have found the the last version which can boot my machine,  it is
>> the r2348. The r2349 can not boot it.
>> So I checked out the changelog from 2348 to 2349 :
>>
> Ironically I did it because i386-coreboot didn't work in my tests. Could
> you send me the first 128K of /dev/mem ? Meanwhile you can try
> i386-multiboot port.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


