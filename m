Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JHGAg-0003UH-10
	for mharc-grub-devel@gnu.org; Tue, 22 Jan 2008 05:15:58 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JHGAd-0003S8-LX
	for grub-devel@gnu.org; Tue, 22 Jan 2008 05:15:55 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JHGAb-0003O9-J4
	for grub-devel@gnu.org; Tue, 22 Jan 2008 05:15:54 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JHGAa-0003Nd-Ro
	for grub-devel@gnu.org; Tue, 22 Jan 2008 05:15:53 -0500
Received: from py-out-1112.google.com ([64.233.166.181])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JHGAb-0002Eb-22
	for grub-devel@gnu.org; Tue, 22 Jan 2008 05:15:53 -0500
Received: by py-out-1112.google.com with SMTP id u52so2826955pyb.1
	for <grub-devel@gnu.org>; Tue, 22 Jan 2008 02:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=ZAw3foRB31igES03OM8KrGMs7ssf11uXNVpq5+AExB0=;
	b=KD9TxIWJDMa2phXArWeEKXMxokjSMZkXASp5+IcCZx+YBL1LEGK9yTt8avwM3dKHsy4zz8WMPAEf5Ykz7j7l/5B9v0vhzCcHcCGbMQ0hX1nf5o8nr/qzTyiG8vRLzGmZtYCGTfJyhQ0kFlr8xySQbY13HT6ndZsGupI2pzHdc+U=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=IbvRoio5L0Nm2R8BJ2H8fwYWGVH85lyHxZvpXIGzGsbjLyYN3o3hYt8Wkua9RdiuNPj1LSXEJoZrRCEDtWhrWQW8/XKrKXQ4Eu/pjGzjpwE2Ks8cGVcj8Pz3Tl1zawXfYbMB0Xm8MglDWtY6CXNeY1gS0ytXnnp8MJoXUUz4Yfo=
Received: by 10.110.11.10 with SMTP id 10mr3304556tik.42.1200996950752;
	Tue, 22 Jan 2008 02:15:50 -0800 (PST)
Received: by 10.110.31.8 with HTTP; Tue, 22 Jan 2008 02:15:50 -0800 (PST)
Message-ID: <ca0f59980801220215m150bcf0dj59d83b7993302b8@mail.gmail.com>
Date: Tue, 22 Jan 2008 18:15:50 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <2102330288.1153621200993711176.JavaMail.coremail@bj163app124.163.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <2102330288.1153621200993711176.JavaMail.coremail@bj163app124.163.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Can anybody give out a list of file systems the GRUB2
	support?Thanks a lot.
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
X-List-Received-Date: Tue, 22 Jan 2008 10:15:56 -0000

2008/1/22 heguanbo <heguanbo@163.com>:
>  Dear all
>
> Can anybody give out a list of file systems the GRUB2 support?Thanks a lot.

file system modules are listed in fs.lst:

affs
cpio
ext2
fat
hfs
hfsplus
iso9660
jfs
minix
ntfs
reiserfs
sfs
ufs
xfs

-- 
Bean


