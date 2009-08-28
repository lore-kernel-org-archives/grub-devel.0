Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mh23f-0000v9-Rs
	for mharc-grub-devel@gnu.org; Fri, 28 Aug 2009 10:04:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mh23d-0000uH-Gz
	for grub-devel@gnu.org; Fri, 28 Aug 2009 10:04:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mh23Y-0000sH-Aj
	for grub-devel@gnu.org; Fri, 28 Aug 2009 10:04:00 -0400
Received: from [199.232.76.173] (port=38076 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mh23Y-0000sE-52
	for grub-devel@gnu.org; Fri, 28 Aug 2009 10:03:56 -0400
Received: from mail-px0-f176.google.com ([209.85.216.176]:45659)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Mh23X-0002be-IY
	for grub-devel@gnu.org; Fri, 28 Aug 2009 10:03:55 -0400
Received: by pxi6 with SMTP id 6so1978673pxi.27
	for <grub-devel@gnu.org>; Fri, 28 Aug 2009 07:03:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=gdG9WbuZ/4C/O3ICKyaEulkfVle5gAcTTtck0AF4+7U=;
	b=s37rdyVGQcwxZeowPsv82Ff2aQaCXtYQUvNN8K+pZgWQXosAbTfKthPOToWktf9Ih+
	CaPBJE4wqEXSyE5qk88rkw+O5zJV+/L2GVXvPDnb2O35rRNUu31g2g88yBQ/v0Ra2cBp
	PzLFtVbDde0+j9BQkU1WvAPbt9S50vYvj0BNU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=jTnyL8StxGPsh46jSqEjQFGCnGFjOW/WNAY0P5EuA2kjUfgXRGaqde0LHEgHwJW+YU
	0BXfjIAOSRntUa7hGqjHjyLYZKJ4Yh7HPiPUVfZ9Z4tmyxecHyzbkRelU5DFN4+7w2TV
	tqiX3ZlwbN4wJpxnEJkB1obNoh/d37sIViRGQ=
MIME-Version: 1.0
Received: by 10.140.135.20 with SMTP id i20mr509088rvd.145.1251468234810; Fri, 
	28 Aug 2009 07:03:54 -0700 (PDT)
In-Reply-To: <20090828125459.GG15030@thorin>
References: <ca0f59980908160303w22408389u274716602545cba5@mail.gmail.com>
	<d7ead6de0908170622m9051a68k92003112e1278c63@mail.gmail.com>
	<ca0f59980908170722n2a9c046n72cdc1ec5fca3357@mail.gmail.com>
	<ca0f59980908271057s16bea024tb896b420da949943@mail.gmail.com>
	<20090828125459.GG15030@thorin>
Date: Fri, 28 Aug 2009 22:03:54 +0800
Message-ID: <ca0f59980908280703l27a7b8c0l9403571629160761@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [GITGRUB] FB driver for OLPC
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
X-List-Received-Date: Fri, 28 Aug 2009 14:04:02 -0000

On Fri, Aug 28, 2009 at 8:54 PM, Robert Millan<rmh@aybabtu.com> wrote:
> On Fri, Aug 28, 2009 at 01:57:59AM +0800, Bean wrote:
>> Hi,
>>
>> Update:
>>
>> Extends the driver to support powerpc-ieee1275. It's quite similar to
>> i386-ieee1275, but it uses 8-bit indexed color instead of 16-bit
>> color.
>
> Hi,
>
> You forgot to attach it?

Hi,

It's in my repo. This patch relies on the new mode_type/mode_mask
interface of phcoder's patch, so it currently can't be compiled again
svn tree.

-- 
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


