Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K71gS-0000Od-Lg
	for mharc-grub-devel@gnu.org; Fri, 13 Jun 2008 01:18:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K71gP-0000Nb-Cv
	for grub-devel@gnu.org; Fri, 13 Jun 2008 01:18:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K71gN-0000N2-Dj
	for grub-devel@gnu.org; Fri, 13 Jun 2008 01:18:40 -0400
Received: from [199.232.76.173] (port=51236 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K71gM-0000Mt-Uy
	for grub-devel@gnu.org; Fri, 13 Jun 2008 01:18:39 -0400
Received: from ti-out-0910.google.com ([209.85.142.190]:3784)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K71gM-0007mN-6W
	for grub-devel@gnu.org; Fri, 13 Jun 2008 01:18:38 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1173229tia.10
	for <grub-devel@gnu.org>; Thu, 12 Jun 2008 22:18:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=j2aNPIiUvmn6OFIi3q4J1+pmVZNGHLHQkqhE+x0K6/A=;
	b=tLYJzVjBFthH8lkgirSbmjXxsCS60TqyaS4aAtcvVM8AoV9LjhNKlA6/IN65WtzRl7
	5OU+FeI1mX1gg3EPU8DAzpdXl+uR27hn2YbtERjs2Uy8/onnTf/xq6W9vpZ8tozGSvL8
	dbhx+kSbLLL9a8O6nLvHgKj5jpNilT4mNmtkQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=sDcErucHpIeEfwDIEPV5afUHibWPUmQDcTzI1+GSCbYpoS7fStjtQzBZt35beaFLZV
	egfiXlEedOO9mfAtWIjclyjZMU8hJ6gz/dktU0Rd75t/2E/TAMdSGcUTYPjTiFG0tu8V
	zrTb/Z+c9+xy7FsklFnKbU0kdVmzJZzV6ZWYM=
Received: by 10.110.26.20 with SMTP id 20mr1363950tiz.23.1213334316389;
	Thu, 12 Jun 2008 22:18:36 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Thu, 12 Jun 2008 22:18:36 -0700 (PDT)
Message-ID: <ca0f59980806122218t3126c242ye1079630c36f28a1@mail.gmail.com>
Date: Fri, 13 Jun 2008 13:18:36 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080613010027.9d9kem7y80gowow4-cebfxv@webmail.spamcop.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20080604233536.GA21711@thorin> <1213138695.2345.4.camel@dv>
	<ca0f59980806102225i3cd88ef2o7369981219e2f117@mail.gmail.com>
	<20080612022223.4xwra53cw0go0s8w-cebfxv@webmail.spamcop.net>
	<ca0f59980806120251m7d3ef9cbq8c073079c983718f@mail.gmail.com>
	<1213287918.20094.4.camel@dv>
	<ca0f59980806122048n799ef52eue7af82888e0f0fee@mail.gmail.com>
	<20080613003101.fwx0nb86ckk08cgk-cebfxv@webmail.spamcop.net>
	<ca0f59980806122139j6588ce36p3ce5197f3ee5380b@mail.gmail.com>
	<20080613010027.9d9kem7y80gowow4-cebfxv@webmail.spamcop.net>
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
X-List-Received-Date: Fri, 13 Jun 2008 05:18:41 -0000

On Fri, Jun 13, 2008 at 1:00 PM, Pavel Roskin <proski@gnu.org> wrote:
> Quoting Bean <bean123ch@gmail.com>:
>
>> On Fri, Jun 13, 2008 at 12:31 PM, Pavel Roskin <proski@gnu.org> wrote:
>>>
>>> Quoting Bean <bean123ch@gmail.com>:
>>>
>>>> After more thoughts, I think the current method still have problem.
>>>> grub_disk_read reads up to 8192 bytes at a time, which can be larger
>>>> than the block size.
>>>
>>> But we never ask grub_disk_read() to read across the block boundary in
>>> grub_fshelp_read().  The code takes care of it.  I assume
>>> grub_disk_read()
>>> would not write more than requested to the buffer.
>>
>> grub_disk_read would attempt to read up to GRUB_DISK_CACHE_SIZE and
>> put the result in a cache, then copy the necessary part to output.
>
> Then I don't see any problem with it.  Maybe you could give an example?
>
>>>> Unless all or none of the sectors in the same
>>>> block is mapped, we end up reading the wrong sector. So we need to do
>>>> the mapping inside grub_disk_read.
>>>
>>> But mapping is done for blocks, not for sectors.  grub_fshelp_map_block()
>>> clearly assumes that for every filesystem.
>>
>> block size is fs related, but most are less than 8192 bytes.
>
> I don't understand why caching would have any effect.  It should be
> transparent for higher layers, like caching inside the hard drive.  If
> caching is not transparent, then it's broken.

Hi,

I'm sorry I got a little confused. Your method does work, no need to
worry about it now.

-- 
Bean


