Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NT7Ng-0002QS-FG
	for mharc-grub-devel@gnu.org; Fri, 08 Jan 2010 00:27:28 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NT7Nf-0002PL-0l
	for grub-devel@gnu.org; Fri, 08 Jan 2010 00:27:27 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NT7Na-0002MA-31
	for grub-devel@gnu.org; Fri, 08 Jan 2010 00:27:26 -0500
Received: from [199.232.76.173] (port=37076 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NT7NZ-0002M3-Uh
	for grub-devel@gnu.org; Fri, 08 Jan 2010 00:27:21 -0500
Received: from mail-yw0-f177.google.com ([209.85.211.177]:46155)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bruce.dubbs@gmail.com>) id 1NT7NZ-0001LT-Ll
	for grub-devel@gnu.org; Fri, 08 Jan 2010 00:27:21 -0500
Received: by ywh7 with SMTP id 7so10720799ywh.24
	for <grub-devel@gnu.org>; Thu, 07 Jan 2010 21:27:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=HyazsaIGNrvvjk8Opehv0gFg451GbSu+bxJ/dH7VTPo=;
	b=WpS8el1t/1a8N+2ZnmXSWQefZEt3nDpRadDH64jnZGZ87CXSF0cBUww5Gv8of+/LRO
	hiYjce7wh0SgVlnwcId/5FKuIaHbKjOak81uknMiT6HfRWj8GOlgspPzEUyhwAB9HBsQ
	719zcifdqD3gp5nVVGcgV5oaXMVmAtcJmFdH4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=BfT6HY5qQ6Rpl7kpj7M/jgJsrb81OgAhcTgX7P9s/M6bPgo68jBPvColNtI86qN5RS
	celsnWcyXmNSk9BTJpgXe5nGW7R8/hZupDypRek+f1DIn+NKrnnQqXzRzhWWLeV9lhMP
	KjNNirz4LRvFYz/KikR/xdgycmkq1G+Az1msM=
Received: by 10.150.117.14 with SMTP id p14mr2151642ybc.76.1262928438711;
	Thu, 07 Jan 2010 21:27:18 -0800 (PST)
Received: from ?192.168.0.75? (cpe-24-174-183-197.satx.res.rr.com
	[24.174.183.197])
	by mx.google.com with ESMTPS id 5sm9119305yxd.17.2010.01.07.21.27.17
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 07 Jan 2010 21:27:17 -0800 (PST)
Message-ID: <4B46C234.2010506@gmail.com>
Date: Thu, 07 Jan 2010 23:27:16 -0600
From: Bruce Dubbs <bruce.dubbs@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US;
	rv:1.8.1.16) Gecko/20080722 SeaMonkey/1.1.11
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20091207172522.GA31361@riva.ucam.org>	<20091209214915.GF7093@thorin>	<20091209230443.GH6439@riva.ucam.org>	<20091210005527.GB15546@thorin>	<20091210081252.GI6439@riva.ucam.org>	<20091224211827.GH12122@thorin>
	<20091226132551.GA20730@thorin>	<20100106160023.GS5847@riva.ucam.org>	<20100107213010.GE26340@thorin>
	<4B465DBD.6010400@gmail.com> <20100107223309.GD5847@riva.ucam.org>
In-Reply-To: <20100107223309.GD5847@riva.ucam.org>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [RFC] Dynamic device.map
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 08 Jan 2010 05:27:27 -0000

Colin Watson wrote:
> On Thu, Jan 07, 2010 at 04:18:37PM -0600, Bruce Dubbs wrote:
>> Robert Millan wrote:
>>> On Wed, Jan 06, 2010 at 04:00:23PM +0000, Colin Watson wrote:
>>>>> Just leave it with (/dev/foo).
>>>> You mean literally with the parentheses? I don't understand, since /dev/
>>>> names will be unintelligible to GRUB when running outside an operating
>>>> system.
>>> Yes.  This just means we'd have "set root=(/dev/foo)" statements in grub.cfg,
>>> but those are just meant as a backward compatibility hack for pre-UUID GRUB
>>> installs.
>> Are you are implying that UUID will be the only way?  I don't use  
>> initrd's on my systems so I need root=(hd0,x) or root=(/dev/foo).
>> AFAIK initrd is the only way to load with UUIDs.
> 
> I think you're mixing up two different things. There are two 'root'
> variables involved:
> 
>   1) GRUB's 'root' variable, its base for filesystem operations
>   2) The root= parameter passed to the Linux kernel, which identifies
>      the desired root filesystem
> 
> Robert is talking about 1), but whether you use an initrd/initramfs is
> only relevant to 2).

OK, I didn't realize set root was capable of using UUIDs.  I did know 
that the two root entries were different.  I got that mixed up with the 
search command combined with the root=UUID=... which I think needs initrd.

Do I have it right now?

Should 'set root' be renamed to 'set grubroot'?  I think something like 
that would prevent some confusion.

   -- Bruce





