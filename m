Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cyDIS-0008L5-4k
	for mharc-grub-devel@gnu.org; Wed, 12 Apr 2017 04:06:36 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53833)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <list@xenhideout.nl>) id 1cyDIP-0008Ku-BT
	for grub-devel@gnu.org; Wed, 12 Apr 2017 04:06:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <list@xenhideout.nl>) id 1cyDIL-0007DL-9h
	for grub-devel@gnu.org; Wed, 12 Apr 2017 04:06:33 -0400
Received: from smtp1.signet.nl ([83.96.147.43]:42180)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <list@xenhideout.nl>) id 1cyDIL-0007CJ-4T
	for grub-devel@gnu.org; Wed, 12 Apr 2017 04:06:29 -0400
Received: from webmail.dds.nl (app1.dds.nl [81.21.136.61])
	by smtp1.signet.nl (Postfix) with ESMTP id 4053B36818
	for <grub-devel@gnu.org>; Wed, 12 Apr 2017 10:06:27 +0200 (CEST)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
Date: Wed, 12 Apr 2017 10:06:27 +0200
From: Xen <list@xenhideout.nl>
To: grub-devel@gnu.org
Subject: Re: Grub2, can the following be done
In-Reply-To: <8e9b87a7f963f19271f0992867cf308a@xenhideout.nl>
References: <1491947516.31748.4.camel@gmail.com>
	<CAEaD8JNcgJzTt5+5Fcg7aF8tTq8wtVPMXtY11PGpRjj=9RLDsA@mail.gmail.com>
	<19ced075-c8ea-d5bd-489e-5e57a87bd9d5@gmail.com>
	<8e9b87a7f963f19271f0992867cf308a@xenhideout.nl>
Message-ID: <d2f9a64d7d882c21c3d7d1695950c4a6@xenhideout.nl>
X-Sender: list@xenhideout.nl
User-Agent: Roundcube Webmail/1.2.4
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 83.96.147.43
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 12 Apr 2017 08:06:34 -0000

Xen schreef op 12-04-2017 9:47:
> Andrei Borzenkov schreef op 12-04-2017 5:26:
> 
>> For PCBIOS having each distribution install its GRUB in own partition
>> and chainloading it is well understood and established practice, but 
>> it
>> makes it rather hard to auto-detect and incorporate such boot blocks.

Pardon the confusion, I thought I was responding to Leslie.

If you can't autodetect other systems at config-generation very well 
then it seems simple:

- let each system autodetect itself, put a file representing that on 
disk, let the other installations know about this config file location, 
let them source it in while generating their own config.

If you want a more live updated system you will still need one master 
config that gets updated by all systems as Leslie proposes but this 
could imply a directory with "self" snippets.

