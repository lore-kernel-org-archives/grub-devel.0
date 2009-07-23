Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MTx3s-0004YK-9z
	for mharc-grub-devel@gnu.org; Thu, 23 Jul 2009 08:06:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MTx3o-0004U0-Gt
	for grub-devel@gnu.org; Thu, 23 Jul 2009 08:06:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MTx3j-0004N6-Kv
	for grub-devel@gnu.org; Thu, 23 Jul 2009 08:06:07 -0400
Received: from [199.232.76.173] (port=32949 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MTx3j-0004Mq-G2
	for grub-devel@gnu.org; Thu, 23 Jul 2009 08:06:03 -0400
Received: from mail-ew0-f213.google.com ([209.85.219.213]:35376)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jpflori@gmail.com>) id 1MTx3i-00051G-VL
	for grub-devel@gnu.org; Thu, 23 Jul 2009 08:06:03 -0400
Received: by ewy9 with SMTP id 9so986538ewy.42
	for <grub-devel@gnu.org>; Thu, 23 Jul 2009 05:06:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:from:date:message-id:subject:to:content-type
	:content-transfer-encoding;
	bh=6teUadEfUytg518S5QFp2+9iZEgI9Q10UmVu55yXTF0=;
	b=C9M6QNCJPkeyK6QsNPxvgU+BIsNA4x01MIYY0LJqTnQ7YBnmEWSE1hrCAKP67ppzBv
	tXIKPfcSQ6ZF+eYSd+E7FIEj+p4yNe7iuUd9zaxsNl1/h7P3ZZFgaktrF7XFPOEj5mfn
	Zfn1H7moxje9Mu6/nampVYJtmS+yfNJkklJNw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type:content-transfer-encoding;
	b=B+pbhQzmbu2FVwZB6dMFCJy9Y7jsaJMydd8KC1OaxQyqZodi0wfh72aJIQu4KpCfJ7
	nsJRl3HiHATlgZdh1h4bEJoeSCy+XJTDyQGLIoswhvOePfScLrDZggI0Fx0441GoU8Fk
	dvrvoO5QyWF6jo2uZ8LfNqTKykU6vEKNDUmdE=
MIME-Version: 1.0
Received: by 10.216.52.76 with SMTP id d54mr621823wec.119.1248350762094; Thu, 
	23 Jul 2009 05:06:02 -0700 (PDT)
In-Reply-To: <d013d84b0907221511s4171c418w7aeaa88f8e724ed2@mail.gmail.com>
References: <d013d84b0907221500h690d263g4cd1b9949c53c4b8@mail.gmail.com> 
	<d013d84b0907221511s4171c418w7aeaa88f8e724ed2@mail.gmail.com>
From: Jean-Pierre Flori <jpflori@gmail.com>
Date: Thu, 23 Jul 2009 14:05:42 +0200
Message-ID: <d013d84b0907230505g3fd67ddcv33d3ddce50d10f31@mail.gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Fix chainloding + Chainloading into logical partitions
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
X-List-Received-Date: Thu, 23 Jul 2009 12:06:08 -0000

>On Thu, Jul 23, 2009 at 2:04 AM, Pavel Roskin<address@hidden> wrote:
>> On Thu, 2009-07-23 at 00:18 +0200, Vladimir 'phcoder' Serbinenko wrote:
>>
>>> There is strictly no need to do this restructuration. The real bug is
>>> different fix would be setting dev->disk->partition to 0 before
>>> calling grub_disk_read and restoring it afterwards. This part of code
>>> is changed anyway with my nested partition patch and I was hoping it
>>> could be applied quickly. Could you test nestpart branch of my
>>> repository?
With your version exerything seems to work fine.
Thanks a lot.
>>
>> I'm not comfortable to approve a 60k long patch that reorganizes the
>> code and fixed numerous bugs in the same time.  I'm sure bugs can be
>> fixed separately.
>>
>It fixed bugs because it replaced some parts of code with new
>constructions. So basically wht you ask is to do some work and then
>abandon, it additionally spending time rediffing patches. Similar
>thing happens when you ask to split patches but then all split go in
>without any discussion. Sorry, but this is just useless work
>> --
>> Regards,
>> Pavel Roskin
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> address@hidden
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>
>
>--
>Regards
>Vladimir 'phcoder' Serbinenko
>
>Personal git repository: http://repo.or.cz/w/grub2/phcoder.git

-- 
Jean-Pierre Flori


