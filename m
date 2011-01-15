Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PduAv-0008OW-1Z
	for mharc-grub-devel@gnu.org; Fri, 14 Jan 2011 19:39:25 -0500
Received: from [140.186.70.92] (port=52399 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PduAt-0008NT-2O
	for grub-devel@gnu.org; Fri, 14 Jan 2011 19:39:23 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1PduAr-0007f6-QQ
	for grub-devel@gnu.org; Fri, 14 Jan 2011 19:39:22 -0500
Received: from rcsinet10.oracle.com ([148.87.113.121]:29499)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1PduAr-0007ev-LN
	for grub-devel@gnu.org; Fri, 14 Jan 2011 19:39:21 -0500
Received: from rcsinet13.oracle.com (rcsinet13.oracle.com [148.87.113.125])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.2) with ESMTP id
	p0F0dHc0028806
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Sat, 15 Jan 2011 00:39:18 GMT
Received: from acsmt353.oracle.com (acsmt353.oracle.com [141.146.40.153])
	by rcsinet13.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	p0F0dF4O017155
	for <grub-devel@gnu.org>; Sat, 15 Jan 2011 00:39:15 GMT
Received: from abhmt002.oracle.com by acsmt354.oracle.com
	with ESMTP id 927808681295051938; Fri, 14 Jan 2011 16:38:58 -0800
Received: from rebs (/10.142.243.74) by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 14 Jan 2011 16:38:57 -0800
Date: Fri, 14 Jan 2011 16:37:13 -0800 (PST)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <201101150121.59016.szymon@janc.net.pl>
Message-ID: <alpine.GSO.2.00.1101141635070.101788@oretfbsg>
References: <201101150121.59016.szymon@janc.net.pl>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Support for unknown size and not seekable files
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
X-List-Received-Date: Sat, 15 Jan 2011 00:39:24 -0000

Hi,

   Thanks for this.  What's the goal of this patch?  It seems that it marks the 
size and unknown until it gets to the metadata that indicates the file's size, 
then updates the size to the correct size, right?  Where do you see this being 
useful?  It would seems that even with this patch, one would still need to 
read a gzipped file twice to be able to get its size, then allocate a 
contiguous buffer large enough to hold the entire thing (if that is desired 
(which, in some cases, it is :))).

  Thanks,
  --S

Quoting Szymon Janc, who wrote the following on Sat, 15 Jan 2011:

> Hello,
>
> First patch adds support for GRUB_FILE_SIZE_UNKNOW file size in grub_file_read
> and grub_file_seek functions.
>
> Second and third add GRUB_FILE_SIZE_UNKNOW support for gzio and xzio when
> dealing with not easily seekable files.
>
>
> Should be usefull for reading compressed files over pxe.
>
> Testing and comments are welcome :)
>
> -- 
> Szymon K. Janc
> szymon@janc.net.pl // GG: 1383435
>

