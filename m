Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KMbOF-0003Rt-0t
	for mharc-grub-devel@gnu.org; Sat, 26 Jul 2008 00:28:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KMbOD-0003Rg-D9
	for grub-devel@gnu.org; Sat, 26 Jul 2008 00:28:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KMbOB-0003Qx-ML
	for grub-devel@gnu.org; Sat, 26 Jul 2008 00:28:17 -0400
Received: from [199.232.76.173] (port=40009 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KMbOB-0003Qq-Dt
	for grub-devel@gnu.org; Sat, 26 Jul 2008 00:28:15 -0400
Received: from ti-out-0910.google.com ([209.85.142.190]:18957)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KMbOB-0006cz-BU
	for grub-devel@gnu.org; Sat, 26 Jul 2008 00:28:15 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1655869tia.10
	for <grub-devel@gnu.org>; Fri, 25 Jul 2008 21:28:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=W1ScFxh5q0ubgMsevS7zeC/CTQtl6FpCK7HbIhZYGKc=;
	b=pUelhglp2XHJWG/hNFFHGOILpOQ4Alxu4IhVaHO6CWHlvEwkSxvera3QcCbS7vvcjN
	9vPKT4z33qb/eev4mJJBe2/X9jLujm3CS0aO+/jzrJcQcJ93dRAnMmzUhVeQ4z4dCMph
	BG4gggXt/58EHRURrlJzH2NTiMKJ/RwRYOB28=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=ve+0feFOaUKutH3EJlJWG3mZ3Xb4FDobQOhtEAsGFdSo0uLlOYz2FH9qbLV90px99o
	jxwRvGgMFpjYknw5wlqPoCakRjqZglIUMoDZzgqs9MfuLqNavTjUMquWx5HTzVt0OnFw
	if+t4/DTzibxvhyRkjyYaiOwdpxEZAL1i4YhM=
Received: by 10.110.92.8 with SMTP id p8mr2737448tib.25.1217046492103;
	Fri, 25 Jul 2008 21:28:12 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Fri, 25 Jul 2008 21:28:12 -0700 (PDT)
Message-ID: <ca0f59980807252128i2a479332ia725b04b42acb65b@mail.gmail.com>
Date: Sat, 26 Jul 2008 12:28:12 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080725205339.GH18149@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980807250938k5632157l1ab12a89d1f74bab@mail.gmail.com>
	<20080725205339.GH18149@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Misc patches for grub2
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
X-List-Received-Date: Sat, 26 Jul 2008 04:28:17 -0000

On Sat, Jul 26, 2008 at 4:53 AM, Robert Millan <rmh@aybabtu.com> wrote:
> On Sat, Jul 26, 2008 at 12:38:59AM +0800, Bean wrote:
>> 4. rename appleloader command to bootcamp
>>
>> The name appleloader may be a little confusing, bootcamp seems to be a
>> better choice.
>
> I'm not sure if this would comply with Apple trademarks.  What does this
> command do?

Hi,

It does the same thing as bootcamp, like loading legacy mbr, cd, etc.
Also, It doesn't do it by itself, it calls a special efi image
provided by the apple firmware.

-- 
Bean


