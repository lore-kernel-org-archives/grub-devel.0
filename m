Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KJJ38-0002q2-HU
	for mharc-grub-devel@gnu.org; Wed, 16 Jul 2008 22:16:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KJJ36-0002pr-Ln
	for grub-devel@gnu.org; Wed, 16 Jul 2008 22:16:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KJJ35-0002pa-Hi
	for grub-devel@gnu.org; Wed, 16 Jul 2008 22:16:52 -0400
Received: from [199.232.76.173] (port=60306 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KJJ35-0002pX-D6
	for grub-devel@gnu.org; Wed, 16 Jul 2008 22:16:51 -0400
Received: from ag-out-0708.google.com ([72.14.246.247]:14677)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KJJ34-0003hI-Rl
	for grub-devel@gnu.org; Wed, 16 Jul 2008 22:16:51 -0400
Received: by ag-out-0708.google.com with SMTP id 31so4558651agc.10
	for <grub-devel@gnu.org>; Wed, 16 Jul 2008 19:16:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=pSxEx0ONsufiyn5bSRPvbpCA9+6ziR9nFJPO39iWKtY=;
	b=vk1a/j9tMeJTD5PvIDbDD/A5XKi5ABT4S6Vk9d2ONPKfa0aowuttFpsSawjaDooO6k
	yoUF7M/HWTizulxqW6QgZ0kFj93ejQ3TzJvUJpTjeG7mO6DJ+w+o8D2RhCmqeHy2o4ct
	+t5DcPWxPrkseCHB2xrus+GyPHBEREpMEqn6A=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=HP2dwCP01ICoxoHWhFA7N193wstH55RXQHO+sAqnBniaqBq/wX4/UrSeH4qkUB3QEt
	tXo+2LYEpYDnJIY9uVXnND2a59no17SzZkaw9VqV3SzWf9nLeEUdFzgKLoIcIOEqe+ST
	cFZa8nJhYQ1UzRB3IU+gM4aEKbWAyds4hZ6XQ=
Received: by 10.110.49.6 with SMTP id w6mr653687tiw.6.1216261009342;
	Wed, 16 Jul 2008 19:16:49 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Wed, 16 Jul 2008 19:16:49 -0700 (PDT)
Message-ID: <ca0f59980807161916r27940e04je74966819bfcdf94@mail.gmail.com>
Date: Thu, 17 Jul 2008 10:16:49 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <ca0f59980807161900h1de9189ei1b1880b38d39fb8e@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <94a0ccbc0807160707k36c5f908q147a474e25fe8d5b@mail.gmail.com>
	<ca0f59980807161900h1de9189ei1b1880b38d39fb8e@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: GRUB2 cannot mount correct NTFS-partition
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
X-List-Received-Date: Thu, 17 Jul 2008 02:16:52 -0000

On Thu, Jul 17, 2008 at 10:00 AM, Bean <bean123ch@gmail.com> wrote:
> On Wed, Jul 16, 2008 at 10:07 PM, Oleg Strikov <oleg.strikov@gmail.com> wrote:
>> Hi!
>> I get strange problem, using grub2-current (and last releases as well)
>> - ntfs partition cannot be mounted due to incorrect MFT size. After
>> grub_printf() debug i collect some data:
>> MFT_SIZE = 1968 (too big!) = cluster_per_mft (246) * spc (8)
>> It looks like incorrect value :( but i get the same result on number
>> of my ntfs partitions.
>> Partitions can be mounted in linux/windows without any problems.
>>
>> What data should i collect to fully describe my problem?
>> Thanks!
>
> Hi,
>
> cluster_per_mft  is a signed number, 246 = -10, so size of mft is
> actually 2^10 = 1024, which is the default value. Your problem should
> be caused by something else.

Hi,

BTW, you can use fstest.exe to dump some useful information about ntfs
file system, download it at:

http://grub4dos.sourceforge.net/grub4dos/fstest.exe

Run the following commands:

fstest.exe info C:\
fstest.exe list C:\
fstest.exe inode C:\$MFT

-- 
Bean


