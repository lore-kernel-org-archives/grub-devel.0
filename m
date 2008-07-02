Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KDwwU-0007mF-Cl
	for mharc-grub-devel@gnu.org; Wed, 02 Jul 2008 03:39:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KDwwS-0007ky-Me
	for grub-devel@gnu.org; Wed, 02 Jul 2008 03:39:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KDwwR-0007jv-9z
	for grub-devel@gnu.org; Wed, 02 Jul 2008 03:39:52 -0400
Received: from [199.232.76.173] (port=32989 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KDwwQ-0007jo-U4
	for grub-devel@gnu.org; Wed, 02 Jul 2008 03:39:50 -0400
Received: from mx20.gnu.org ([199.232.41.8]:19117)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <bean123ch@gmail.com>) id 1KDwwQ-0000Kh-VN
	for grub-devel@gnu.org; Wed, 02 Jul 2008 03:39:51 -0400
Received: from rv-out-0708.google.com ([209.85.198.241])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KDwwP-0002JF-MG
	for grub-devel@gnu.org; Wed, 02 Jul 2008 03:39:49 -0400
Received: by rv-out-0708.google.com with SMTP id k29so312739rvb.6
	for <grub-devel@gnu.org>; Wed, 02 Jul 2008 00:39:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=rktuH1jN565i9ZIS1G/l9YwRwD7qZ7VdTmjPWKzYPlY=;
	b=nl0qKAJ+8PKtHtqpa2izYdYCSexhno2aLDaV8AOvjZuh30AV1LbdKgnxm4vUIVY1/B
	huoILDYCuidXANforbAUEoJAYPfoid6x6r6eJ2NOjJVd+SsJ7rFhW+asawEpB+qFPR5/
	uQckmC+IgjZdWP+Y26NXR60/LC75QdNcxIlR4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=JhBSoZ5fHrVHoS9BvCDoWx7NdX9y8gJIYaYzswAK0PVFVr6+BsPI90ZVhw2dSz/zVi
	oAsmU37zhs5l2b1dsU6QHhPN9/So4BwoeAgOYB/Ai0wJWFiFKkJSvk06/+JMJyKSbWiS
	OsHqRADvEcO6ZZBZQ28+vmQxddUE1BbJxyL94=
Received: by 10.141.37.8 with SMTP id p8mr4192182rvj.256.1214984389430;
	Wed, 02 Jul 2008 00:39:49 -0700 (PDT)
Received: by 10.141.66.21 with HTTP; Wed, 2 Jul 2008 00:39:49 -0700 (PDT)
Message-ID: <ca0f59980807020039h1fcd3ae6p9e37ca77bdd0880f@mail.gmail.com>
Date: Wed, 2 Jul 2008 15:39:49 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080701155427.GA6985@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980806130007u25b35b31l70028fe2c488ca8e@mail.gmail.com>
	<20080614193028.GB840@thorin>
	<ca0f59980806141244t6ed39f11x7768c1cbd8105472@mail.gmail.com>
	<20080615132552.GA17222@thorin>
	<ca0f59980806150709w386f9fc7q132aecda13c87bc3@mail.gmail.com>
	<ca0f59980806300606p11dfcf0frd64b46cb1a3a2df5@mail.gmail.com>
	<20080701155427.GA6985@thorin>
X-detected-kernel: by mx20.gnu.org: Linux 2.6 (newer, 2)
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: [PATCH] Save/Load environment variable support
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
X-List-Received-Date: Wed, 02 Jul 2008 07:39:53 -0000

On Tue, Jul 1, 2008 at 11:54 PM, Robert Millan <rmh@aybabtu.com> wrote:
> On Mon, Jun 30, 2008 at 09:06:28PM +0800, Bean wrote:
>> Hi,
>>
>> This is the new patch, some changes:
>>
>> 1, envblk.h, remove GRUB_ENVBLK_RDIR and the like, they're not needed
>> in this patch.
>> 2, util/envblk.c, use grub_* function for string manipulation.
>> 3, commands/loadenv.c, use grub_disk_read/grub_disk_write to
>> read/write disk, the problem of lower level api is that they don't
>> update the cache.
>>
>> If there is no problem, I'd like to commit this soon.
>
> Fine with me!

Committed.

-- 
Bean


