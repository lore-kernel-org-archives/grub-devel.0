Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LjxE1-0000SG-0i
	for mharc-grub-devel@gnu.org; Wed, 18 Mar 2009 10:58:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LjxE0-0000Rz-1q
	for grub-devel@gnu.org; Wed, 18 Mar 2009 10:58:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LjxDv-0000QC-8s
	for grub-devel@gnu.org; Wed, 18 Mar 2009 10:58:31 -0400
Received: from [199.232.76.173] (port=40851 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LjxDv-0000Q9-5O
	for grub-devel@gnu.org; Wed, 18 Mar 2009 10:58:27 -0400
Received: from mail-fx0-f166.google.com ([209.85.220.166]:35164)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1LjxDu-0007ZQ-Oj
	for grub-devel@gnu.org; Wed, 18 Mar 2009 10:58:26 -0400
Received: by fxm10 with SMTP id 10so81440fxm.42
	for <grub-devel@gnu.org>; Wed, 18 Mar 2009 07:58:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=fh+NNzqN1iAZfGYCZ6zEzA7alnORbEQL0bINr9zMtgY=;
	b=Tg8ThHzZB1apSleCPyUcd1zTCY7lMwdrf1ehzpUw1kAKq2yU+J6DnW1bUTElfEMpI5
	4peDrzRUnYVa3JcCDf+zzOjY7qpn49ZqIATUV1j3sc0ecPO8xR6F/OSPwV9IVG7pugfE
	hCA7Fuf6+/j2WrD6OxP6DzVoVXzvfmJbE2SIU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=i82uE+omj7jOZb20U+JFs+69mBVwJbC1r/Iq5sBpDaWZwBt7LLZGDubsSnl1rBKSUe
	TB20AlS/cqFQcLmj6KRusiZaCxPSRq/2JSDb75wTnVF76nM82clKXL1TiBHVpKIV0FEY
	pjeoTRX7ha5/YuiJOdYbymH6eRDBvmEJ15wYs=
Received: by 10.103.212.2 with SMTP id o2mr574663muq.131.1237388305295;
	Wed, 18 Mar 2009 07:58:25 -0700 (PDT)
Received: from ?82.130.79.102? (ifw-public-dock-102-dhcp.ethz.ch
	[82.130.79.102])
	by mx.google.com with ESMTPS id i7sm410809mue.44.2009.03.18.07.58.24
	(version=SSLv3 cipher=RC4-MD5); Wed, 18 Mar 2009 07:58:25 -0700 (PDT)
Message-ID: <49C10C11.9070003@gmail.com>
Date: Wed, 18 Mar 2009 15:58:25 +0100
From: phcoder <phcoder@gmail.com>
User-Agent: Thunderbird 2.0.0.19 (X11/20090105)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <fd8d61830903180608l2ad4b32ag8122fbc748c64515@mail.gmail.com>	<fd8d61830903180622w622c5892wf92ad2d7de73ad00@mail.gmail.com>	<49C0F96A.5080807@gmail.com>	<fd8d61830903180654k20ec5c4p94fb84dcd41df695@mail.gmail.com>	<49C1009E.2080709@gmail.com>
	<fd8d61830903180715k464fd772nc3ba8011a7f21a90@mail.gmail.com>
In-Reply-To: <fd8d61830903180715k464fd772nc3ba8011a7f21a90@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: multiboot module in grub2 --with-platform=efi --target=i386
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
X-List-Received-Date: Wed, 18 Mar 2009 14:58:32 -0000

No code will be commited before correct testing
uzer cheg wrote:
> Ok.
> 
> I mean is hard for you to commit you code into SVN?
> Anyway I hope that you inform me when it will be possible to test.
> Isn't it?
> 
> Thank you.
> 
> 
>> You don't need to. commit=upload. download=checkout. See instructions on
>> grub.enbug.org
>> uzer cheg wrote:
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


-- 

Regards
Vladimir 'phcoder' Serbinenko


