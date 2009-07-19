Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MSTEu-0006FI-HH
	for mharc-grub-devel@gnu.org; Sun, 19 Jul 2009 06:03:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MSTEt-0006EU-NT
	for grub-devel@gnu.org; Sun, 19 Jul 2009 06:03:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MSTEo-0006Bj-HO
	for grub-devel@gnu.org; Sun, 19 Jul 2009 06:03:27 -0400
Received: from [199.232.76.173] (port=50839 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MSTEo-0006Bg-6r
	for grub-devel@gnu.org; Sun, 19 Jul 2009 06:03:22 -0400
Received: from mail-pz0-f202.google.com ([209.85.222.202]:62240)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MSTEn-0001qJ-Tc
	for grub-devel@gnu.org; Sun, 19 Jul 2009 06:03:22 -0400
Received: by pzk40 with SMTP id 40so1228831pzk.14
	for <grub-devel@gnu.org>; Sun, 19 Jul 2009 03:03:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=OoaAslqHe4lDIIVLGGCZVMGSr5djsLcotcERIrGKCgk=;
	b=ULpjqqX2mTBZyS3cDVUEu0oLbwxkyWVsfI3N+lRMt3f8IvENtdv39iahwA6db1hKgu
	pxjR9qZVZh/TLsqP+ZWGa8OMtyCLmOSSFcIv99XE0W/3Gm4mOC1KFvtBazjPlSaT+QI4
	o5BJvulOagXSC/riUv+9PP/OHh3mRg0ZGl818=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=MdklJb4+bYQP/dT7t2FExI1gOwC1P+S3tOFa6caZCbCv1bA5PNFdmzk7ByuAWHiI/+
	k0SlxrGC5HSHDsay//DuCOWzzAK5WBa7A9PIVh5sDYdw0xJtAPv89mx/f1fATqFySk3p
	9jVjLEOaSIGRW/9815ZPbRr5149JWYjGU7jEk=
MIME-Version: 1.0
Received: by 10.114.185.8 with SMTP id i8mr5090295waf.85.1247997800970; Sun, 
	19 Jul 2009 03:03:20 -0700 (PDT)
In-Reply-To: <4A627C5A.5070700@isaac.cedarswampstudios.org>
References: <ca0f59980907140849p6948b904keace81e306b7f68d@mail.gmail.com>
	<4A627C5A.5070700@isaac.cedarswampstudios.org>
Date: Sun, 19 Jul 2009 18:03:20 +0800
Message-ID: <ca0f59980907190303k456202efu106d145b4d1e82ba@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] New object format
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
X-List-Received-Date: Sun, 19 Jul 2009 10:03:27 -0000

On Sun, Jul 19, 2009 at 9:52 AM, Isaac
Dupree<ml@isaac.cedarswampstudios.org> wrote:
> Bean wrote:
>>
>> Hi,
>>
>> This patch implement a new object format, the advantages are:
>>
>> Reduce size dramatically, some result:
>>
>> Size of all modules:
>>
>> original: 645575
>> new: 519093
>
> [I thought I sent this message a few days ago, guess not?]
>
> What are the compressed-size comparisons?

Hi,

An example (reiserfs on lvm on raid)

grub-mkimage -d . -o core.img pc biosdisk reiserfs lvm raid mdraid
raid5rec raid6rec

old: 33248
new: 31939

-- 
Bean


