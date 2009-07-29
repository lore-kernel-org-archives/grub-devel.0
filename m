Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MVzkx-000649-9k
	for mharc-grub-devel@gnu.org; Tue, 28 Jul 2009 23:23:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MVzkv-00062K-J7
	for grub-devel@gnu.org; Tue, 28 Jul 2009 23:23:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MVzkr-00060D-7e
	for grub-devel@gnu.org; Tue, 28 Jul 2009 23:23:05 -0400
Received: from [199.232.76.173] (port=56146 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MVzkr-00060A-0i
	for grub-devel@gnu.org; Tue, 28 Jul 2009 23:23:01 -0400
Received: from mx20.gnu.org ([199.232.41.8]:25550)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <bean123ch@gmail.com>) id 1MVzkq-0005I0-Jp
	for grub-devel@gnu.org; Tue, 28 Jul 2009 23:23:00 -0400
Received: from mail-pz0-f202.google.com ([209.85.222.202])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MVzko-00053r-Mq
	for grub-devel@gnu.org; Tue, 28 Jul 2009 23:22:58 -0400
Received: by pzk40 with SMTP id 40so312803pzk.14
	for <grub-devel@gnu.org>; Tue, 28 Jul 2009 20:22:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=FEHHtwkwG0ZqF0sg/rMlHyLcrYIleV5WFbF43kXAwfI=;
	b=rNYgdQmRgxm7N83RLjwXGIfs/06L1qASEX7r7GC059ci+epiyg+EwcMbxJfbdOYY5s
	SzEygjb1Xk0Z61rPIoLEtbVYoe1EMTRqsoZ6kyAZsgaBgkEtr2iYmdabni52HBIxLIUW
	vR2avmLPqxN0I32/FaILxnhweZepT7vQaEkqw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=l0Flbs2pUkPz2tiagUd+0iL27oR0BNsNhOi4Aqy2jQ0uaIGcptgxYN+CXMbQbAlZBS
	sAxvZhtCx3AXhoKjx0AbXGqcB1OJ/lhX2A8f6aZOImfirZAH0pvFPuGMJMQEgu4IN+U4
	YxvQ7Z8rxsZSzOyk1U5ashUhLqd/wZOYUhUWE=
MIME-Version: 1.0
Received: by 10.140.201.7 with SMTP id y7mr5795856rvf.204.1248837776424; Tue, 
	28 Jul 2009 20:22:56 -0700 (PDT)
In-Reply-To: <20090728174223.GC32726@thorin>
References: <ca0f59980907180711v43dd94d9ya9241873c8bd3f17@mail.gmail.com>
	<1340f8530907191211o53119415nf7510cc1e7a89ee1@mail.gmail.com>
	<ca0f59980907191234o286574b3j94a60760abff5eae@mail.gmail.com>
	<1340f8530907271358g2634fe16w15d4297b1b8f30df@mail.gmail.com>
	<ca0f59980907272027o6fb0df5fk640cd35e79ce6a5f@mail.gmail.com>
	<ca0f59980907280657n7d7dc65ay50b98595be9ace8@mail.gmail.com>
	<ca0f59980907280815x17dfd0bdg4d987736250b7555@mail.gmail.com>
	<20090728174223.GC32726@thorin>
Date: Wed, 29 Jul 2009 11:22:56 +0800
Message-ID: <ca0f59980907282022u3444e8c6m19ba357127b53a4b@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH] Bug fix for LVM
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
X-List-Received-Date: Wed, 29 Jul 2009 03:23:06 -0000

On Wed, Jul 29, 2009 at 1:42 AM, Robert Millan<rmh@aybabtu.com> wrote:
> On Tue, Jul 28, 2009 at 11:15:09PM +0800, Bean wrote:
>> - =A0buf2 =3D grub_zalloc (size);
>> + =A0buf2 =3D grub_malloc (size);
>> =A0 =A0if (!buf2)
>> =A0 =A0 =A0return grub_errno;
>>
>> + =A0grub_memset (buf, 0, size);
>
> We just received 'buf' as parameter. =A0Why do we have to zero it here?

Hi,

Because we are in a recovery function, the original content may not be
correct, we need to clear it out before continue.

>
>> +static int
>> +probe_raid_level (grub_disk_t disk)
>> +{
>> + =A0if (disk->dev->id !=3D GRUB_DISK_DEVICE_RAID_ID)
>> + =A0 =A0return -1;
>> +
>> + =A0return ((struct grub_raid_array *) disk->data)->level;
>> +}
>
> Since this an ad-hoc function, could you put it in the same block that
> needs it? =A0If 'static' qualifier is present, it won't result in nested
> function AFAICT.

It's used by the next function probe, so unless we use nested
function, it can't be placed closer.

--=20
Bean


