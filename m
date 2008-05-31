Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K2Wx1-0001ML-A9
	for mharc-grub-devel@gnu.org; Sat, 31 May 2008 15:41:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K2Wx0-0001Lt-Ii
	for grub-devel@gnu.org; Sat, 31 May 2008 15:41:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K2Wwy-0001KH-Rl
	for grub-devel@gnu.org; Sat, 31 May 2008 15:41:14 -0400
Received: from [199.232.76.173] (port=44518 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K2Wwy-0001K2-Ij
	for grub-devel@gnu.org; Sat, 31 May 2008 15:41:12 -0400
Received: from ti-out-0910.google.com ([209.85.142.185]:29474)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K2Wwy-0004bx-Bd
	for grub-devel@gnu.org; Sat, 31 May 2008 15:41:12 -0400
Received: by ti-out-0910.google.com with SMTP id u5so142468tia.10
	for <grub-devel@gnu.org>; Sat, 31 May 2008 12:41:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=jASGx5HGzO2jdPAmSrjZ9Nbhw0y8FIJxrNPzSlwWyF4=;
	b=btxQvCwjr7jsmgyRp0eaDhEHcJYKwRphGqbsPkAg483EHm/5v3xT9EI7UUgtq5Ai/Q5r6ILNdjEHuikNkwGAaBXzc1iS0w5XAzpyv2382mF1Z72OJprDZVPY+lh3OuFhI7orMDgHH0LJO8/Y5mmQCv9IrtW+0iZJKcHA5MV5tXc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=TsquinTOxC1J9B1vKf1a+n8Wr8TjUpdKMXvjFG498jFEIMqfNiv86jAXCRUyPFZ721jO9jnBzjYowmmo05wwsDzXgXY46tQkK1o1CRZeeZK1d5MkGIrCYRn+A3J4CVr8cnTDsARU3dmx+20a+HClrucXZFqEh20/spebRRX+w6w=
Received: by 10.110.46.3 with SMTP id t3mr984725tit.30.1212262869940;
	Sat, 31 May 2008 12:41:09 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sat, 31 May 2008 12:41:09 -0700 (PDT)
Message-ID: <ca0f59980805311241q25ad8b79ne6642ebedccfbb37@mail.gmail.com>
Date: Sun, 1 Jun 2008 03:41:09 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080531193055.GC25920@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <1212185676.18496.9.camel@dv>
	<ca0f59980805302238r53909795ve80685d6d57c4acd@mail.gmail.com>
	<ca0f59980805302243v6c3174f5i544510b9ef89d136@mail.gmail.com>
	<20080531193055.GC25920@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Searching UUID on floppies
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
X-List-Received-Date: Sat, 31 May 2008 19:41:14 -0000

On Sun, Jun 1, 2008 at 3:30 AM, Robert Millan <rmh@aybabtu.com> wrote:
> On Sat, May 31, 2008 at 01:43:13PM +0800, Bean wrote:
>>
>> BTW, if you merely need to change the scan order instead of disabling
>> it, you can just change the order the device is reported in biosdisk.
>
> Sounds nice.  I see you already included this change with your patch in
> the "findroot" thread.  Do you mind if we check this in before resolving
> the other stuff?  I uploaded the UUID-capable version to Debian yesterday
> and almost can hear the users complaining about annoying floppy probes ;-)

Feel free to commit it.

-- 
Bean


