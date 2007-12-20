Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J5Bto-0000kj-2L
	for mharc-grub-devel@gnu.org; Wed, 19 Dec 2007 22:16:40 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J5Btl-0000k6-Fb
	for grub-devel@gnu.org; Wed, 19 Dec 2007 22:16:37 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J5Btk-0000jq-OS
	for grub-devel@gnu.org; Wed, 19 Dec 2007 22:16:37 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J5Btk-0000jn-IN
	for grub-devel@gnu.org; Wed, 19 Dec 2007 22:16:36 -0500
Received: from ug-out-1314.google.com ([66.249.92.168])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mehmettev@gmail.com>) id 1J5Btk-0004jP-SJ
	for grub-devel@gnu.org; Wed, 19 Dec 2007 22:16:37 -0500
Received: by ug-out-1314.google.com with SMTP id a2so449993ugf.48
	for <grub-devel@gnu.org>; Wed, 19 Dec 2007 19:16:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:date:to:subject:from:organization:content-type:mime-version:references:content-transfer-encoding:message-id:in-reply-to:user-agent:sender;
	bh=tDW4GNuEnrFexZ4/u2+uej0hBRzLVTXcgT0arOwvNHM=;
	b=ubStEPA3C4kpiOiI3YJRfna/ltx69/GT4JuJU4AFr37XV+0cV8iFR/91EJUhhJ5mY/eLDuaUzg9kWIU7G+4iO/xmZcjs6v8N44MjBrckFL/DbUeZmA+IBDvJZa4uEP2q5EZU1xHiLrJIIY5eehN+s0MZqa39mAQTLmckaFb6LsY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=date:to:subject:from:organization:content-type:mime-version:references:content-transfer-encoding:message-id:in-reply-to:user-agent:sender;
	b=EH3/ZLBivwiS5vk4j6KnL7Uf83SxdbIp9LkZwxW2IleUkqY18j29jKrTX8gm8FuLHIE5DxkvgCKj6b1X1XNQ2Kv4Z9JBGW16FJwZ4dzAJHFIdMHvoUJge1vnNSoQUEqBfGqIskwg3M1Jl+//O4aqr9jl4l8E1em0DOp3sNFmvww=
Received: by 10.67.196.4 with SMTP id y4mr2960248ugp.39.1198120594904;
	Wed, 19 Dec 2007 19:16:34 -0800 (PST)
Received: from metu-833acedf8e ( [144.122.128.217])
	by mx.google.com with ESMTPS id e1sm6667666ugf.34.2007.12.19.19.16.32
	(version=SSLv3 cipher=OTHER); Wed, 19 Dec 2007 19:16:33 -0800 (PST)
Date: Thu, 20 Dec 2007 05:16:25 +0200
To: "The development of GRUB 2" <grub-devel@gnu.org>
From: mehmet <e144107@metu.edu.tr>
Organization: metu
Content-Type: text/plain; format=flowed; delsp=yes; charset=iso-8859-9
MIME-Version: 1.0
References: <7081850b0712181337y794898e6m263f2763302cdcde@mail.gmail.com>
Content-Transfer-Encoding: 8bit
Message-ID: <op.t3l51njgiu4mnu@metu-833acedf8e>
In-Reply-To: <7081850b0712181337y794898e6m263f2763302cdcde@mail.gmail.com>
User-Agent: Opera Mail/9.24 (Win32)
Sender: =?UTF-8?B?bWVobWV0IMO2emF5ZMSxbg==?= <mehmettev@gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Reading a kernel from a NTFS partition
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
X-List-Received-Date: Thu, 20 Dec 2007 03:16:38 -0000

Nobody answers?
I also wonder that if it could be done in seconds so we can use linux  
within windows (in a ntfs folder for example).

Tue, 18 Dec 2007 23:37:28 +0200 tarihinde Zeus Gómez <zeus@aluzina.org>  
wrote:

> Hi all,
>
> I would like to know if there is a module to read a kernel file from a  
> NTFS
> partition and a initrd file (for example).
>
> This is theorically possible because read-only mode to NTFS partitions  
> was
> possible a long time ago, and now with the ntfs-3g fuse module in Linux,
> read/write access is quite stable too. So, this could be possible to be
> implemented in Grub....
>
> Is something done??
>
>
> Thank you,
> Zeus.



-- 
Mehmet T. ÖZAYDIN


