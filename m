Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K6dzz-00020C-TZ
	for mharc-grub-devel@gnu.org; Thu, 12 Jun 2008 00:01:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K6dzy-0001zU-2c
	for grub-devel@gnu.org; Thu, 12 Jun 2008 00:01:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K6dzw-0001yi-Dx
	for grub-devel@gnu.org; Thu, 12 Jun 2008 00:01:17 -0400
Received: from [199.232.76.173] (port=54375 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K6dzw-0001ye-7t
	for grub-devel@gnu.org; Thu, 12 Jun 2008 00:01:16 -0400
Received: from c60.cesmail.net ([216.154.195.49]:42685)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1K6dzw-0003NF-1G
	for grub-devel@gnu.org; Thu, 12 Jun 2008 00:01:16 -0400
Received: from unknown (HELO epsilon2) ([192.168.1.60])
	by c60.cesmail.net with ESMTP; 12 Jun 2008 00:01:14 -0400
Received: from pool-71-175-119-254.phlapa.east.verizon.net
	(pool-71-175-119-254.phlapa.east.verizon.net [71.175.119.254]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Thu, 12 Jun 2008
	00:01:14 -0400
Message-ID: <20080612000114.sd6pgc9x4w8scw0w-cebfxv@webmail.spamcop.net>
Date: Thu, 12 Jun 2008 00:01:14 -0400
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
References: <20080604233536.GA21711@thorin>
	<ca0f59980806080449q1982d4f6r7d3f89b9abae9ac@mail.gmail.com>
	<1212950530.8619.7.camel@dv>
	<ca0f59980806081157v1d6fd59ducd9998c52a2196bc@mail.gmail.com>
	<1212975838.3863.35.camel@dv>
	<ca0f59980806091130n679c5d6av7301ccc738d92699@mail.gmail.com>
	<ca0f59980806100016k4f1307a9y16a260aab94a7887@mail.gmail.com>
	<1213122389.2348.21.camel@dv>
	<ca0f59980806101151m34dcd9a0pd575051d6f01398e@mail.gmail.com>
	<1213138695.2345.4.camel@dv>
	<ca0f59980806102225i3cd88ef2o7369981219e2f117@mail.gmail.com>
In-Reply-To: <ca0f59980806102225i3cd88ef2o7369981219e2f117@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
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
X-List-Received-Date: Thu, 12 Jun 2008 04:01:18 -0000

Quoting Bean <bean123ch@gmail.com>:

>> I think we should consider having a journaling layer above
>> grub_disk_read() that would do the substitution and avoid such bugs in
>> the future.
>
> This should be all right, but we need to move the journal support from
> fshelp.c to disk.c, anyone objects ?

No objection from me.  But if it's complicated, we can start with an  
ext2 specific function that would translate offset and size to block  
numbers, apply journal mappings and read the data.

-- 
Regards,
Pavel Roskin


