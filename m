Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XWLCR-0002yE-VM
	for mharc-grub-devel@gnu.org; Tue, 23 Sep 2014 04:11:51 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40115)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arbiel.perlacremaz@gmx.fr>) id 1XWLCJ-0002ws-BL
	for grub-devel@gnu.org; Tue, 23 Sep 2014 04:11:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arbiel.perlacremaz@gmx.fr>) id 1XWLCB-0005GO-UQ
	for grub-devel@gnu.org; Tue, 23 Sep 2014 04:11:43 -0400
Received: from mout.gmx.net ([212.227.15.18]:49826)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arbiel.perlacremaz@gmx.fr>) id 1XWLCB-0005FJ-L3
	for grub-devel@gnu.org; Tue, 23 Sep 2014 04:11:35 -0400
Received: from [192.168.1.13] ([31.34.87.55]) by mail.gmx.com (mrgmx002) with
	ESMTPSA (Nemesis) id 0Md3ZK-1XoYZG23kY-00I9ny for
	<grub-devel@gnu.org>; Tue, 23 Sep 2014 10:11:28 +0200
Message-ID: <54212B29.80907@gmx.fr>
Date: Tue, 23 Sep 2014 10:11:21 +0200
From: Arbiel Perlacremaz <arbiel.perlacremaz@gmx.fr>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Thunderbird/31.1.1
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Having the configuration file embedded into core.img look for
	the grub partition by its label
References: <54208B55.7060100@gmx.fr> <5420AC43.7060303@gmail.com>
In-Reply-To: <5420AC43.7060303@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-Provags-ID: V03:K0:yWBlAAyS30A+Oua8QA6HP6Ofl6hie49rdl8UilEw31QkjEGoWMQ
	Kie7cuZmUMazj3QneGOvxUh6qn03xZKAr+5oO0CmUD/Rk8hIRkVWfKXgxD05z7FL6KIzKLR
	qo43S8k4NQ46fnpFmvUdEIL6PxdZ6jFp7jYw8FdXtOcTfp1Dc03ZIEGHMl4YN9sMV0AO0pq
	oRr5TdELAVxTdOxiRH5kQ==
X-UI-Out-Filterresults: notjunk:1;
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 212.227.15.18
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
X-List-Received-Date: Tue, 23 Sep 2014 08:11:49 -0000

Having the grub directory on the external device is not what I'm looking
for.

I indeed use several external devices and I've installed GRUB on each of
them so that it is always available, whatsoever my configuration is. To
avoid confusion when updating GRUB, all my fstab files mount a unique
directory, always the same, on /boot/grub. This is the reason why I want
GRUB on my hard drive.


Le 23/09/2014 01:09, Vladimir 'φ-coder/phcoder' Serbinenko a écrit :
> On 22.09.2014 22:49, Arbiel Perlacremaz wrote:
>> Hi
>>
>> A way I'm using to avoid any Window's reinstallation to overwrite GRUB
>> in a multiboot environment is to install the later on the MBR of a USB
>> key. That way, when booting with no key pluged, the PC boots into
>> Windows and when booting with the key pluged, the PC boots according to
>> the choice of the user in the grub menu's.
>>
>> I do locate the grub.cfg file in a partition of the internal hard drive.
>> In such a situation, grub-install embeddes a config file which reads
>> something like
>>
>>     search.fs_uuid 367C9BBD7C9B75F9 root hd0,msdos1
>>     set prefix=($root)'/'
>>
>> This is great.
>>
>> However, any undesired modification by any piece of software of the
>> partition's uuid will prevent GRUB to find it and lead to a boot
>> failure. As the Windows partition is less prone to such modifications as
>> Linux partitions, I do locate the grub.cfg file in that Windows
>> partition. However it would be more straightforward to locate the file
>> into a Linux partition, and to have grub search this partition by its label.
>>
>> How could this be done ? If this can't presently be done, can it be
>> included in a future grub release ?
> use --boot-directory to place all files on usb stick and make it load
> any other grub.cfg you might want.
>> Regards
>>
>> Arbiel
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


