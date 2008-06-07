Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K4tAT-0005PI-3l
	for mharc-grub-devel@gnu.org; Sat, 07 Jun 2008 03:48:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K4tAR-0005NI-7e
	for grub-devel@gnu.org; Sat, 07 Jun 2008 03:48:51 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K4tAP-0005Kn-Ab
	for grub-devel@gnu.org; Sat, 07 Jun 2008 03:48:50 -0400
Received: from [199.232.76.173] (port=40704 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K4tAO-0005Ji-Io
	for grub-devel@gnu.org; Sat, 07 Jun 2008 03:48:49 -0400
Received: from ti-out-0910.google.com ([209.85.142.186]:47524)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K4tAN-0001jC-6H
	for grub-devel@gnu.org; Sat, 07 Jun 2008 03:48:47 -0400
Received: by ti-out-0910.google.com with SMTP id u5so412731tia.10
	for <grub-devel@gnu.org>; Sat, 07 Jun 2008 00:48:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=B0GQ/CNEvT1yNenl5EI6K1gszugn4Zf1F3EyjO+pEO8=;
	b=aX951a6tt8sQCsGwaqSPjfHial/i42V+oCzrMQmQFJE2lfybFm6T3HDxjppF1Gni0l
	zJI1mzr4S2fBW0x5x2405fY7OXz7aaGES/hYm2TVKkGxpUHzt58uc+S83heTCa8v9Qlw
	SaeVLhZpe4GVN18UfK8fn1Ax5oRDz0D7m9V14=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=j2Ze2+cclGM9N2CHTePJcVnwnZtVZ3i1oS4snpv9IviZIh9m5knt99R8HzDO5+GUiR
	ceq0Y+46sZTk4ik6JAiOXInfxL2j0FQ8wqKUidTW1LxT/qA7CkN2HvfZGKAQW6KOrk19
	vBWzmoHKOi6+n6QbbG+gklXhWin7S2L5foUZY=
Received: by 10.110.15.9 with SMTP id 9mr210865tio.44.1212824925185;
	Sat, 07 Jun 2008 00:48:45 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sat, 7 Jun 2008 00:48:45 -0700 (PDT)
Message-ID: <ca0f59980806070048g4d150845jeb8c145b14b2f7fc@mail.gmail.com>
Date: Sat, 7 Jun 2008 15:48:45 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080607023314.kftgc01au2o4c8sw-cebfxv@webmail.spamcop.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20080604233536.GA21711@thorin> <20080606155649.GA13255@thorin>
	<1212792832.1893.17.camel@dv> <20080606233843.GB7956@thorin>
	<20080607023314.kftgc01au2o4c8sw-cebfxv@webmail.spamcop.net>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] biosdisk / open_device() messing up offsets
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
X-List-Received-Date: Sat, 07 Jun 2008 07:48:51 -0000

On Sat, Jun 7, 2008 at 2:33 PM, Pavel Roskin <proski@gnu.org> wrote:
> Quoting Robert Millan <rmh@aybabtu.com>:
>
>> If not, then we'd have
>> to figure out why sector 0 of the partition can be accessed directly via
>> hexdump.
>
> As I understand, "(hd0,1)" doesn't refer to an extent of data, i.e. it not a
> file or a block list that can be opened like a file.  "(hd0,1)+1" is the
> first sector of the partition.  But "(hd0,1)" is not all sectors of the
> partition.  It the partition name.  It can be used in the "ls" command,
> whereas "(hd0,1)+1" cannot.
>
>>> By the way, the current GRUB just failed to install on my test system.
>>> After I rebooted it, GRUB hung on startup after showing "GRUB".
>>
>> Please run a regression test, if you can.
>
> The installation was broken by that patch, so I reverted it.  It's easy to
> check the installation by doing it on a mounted flash drive, so that the
> real boot device is not at risk.

Hi,

I believe the problem is with hexdump. It open the device with
grub_disk_open, which returns the disk object related to the beginning
of partition. However, it read it using disk->dev->read, which is a
low level api that use absolute address. It should be using
grub_disk_read instead.

BTW, I also find an ingesting situation when writing the load_env
command. The read hook return absolute address, so grub_disk_read
would not work. In that case, we have to use the low level
disk->dev->read.

-- 
Bean


