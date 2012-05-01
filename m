Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SPJ1Y-00006a-JU
	for mharc-grub-devel@gnu.org; Tue, 01 May 2012 15:46:12 -0400
Received: from eggs.gnu.org ([208.118.235.92]:48777)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SPJ1V-000057-GF
	for grub-devel@gnu.org; Tue, 01 May 2012 15:46:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SPJ1T-0002h6-Le
	for grub-devel@gnu.org; Tue, 01 May 2012 15:46:09 -0400
Received: from mail-qa0-f48.google.com ([209.85.216.48]:48667)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SPJ1T-0002gr-Ee
	for grub-devel@gnu.org; Tue, 01 May 2012 15:46:07 -0400
Received: by qady23 with SMTP id y23so2737241qad.14
	for <grub-devel@gnu.org>; Tue, 01 May 2012 12:46:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=GkURIHmcb+lPdxiGNlIX2sAOavSs97heNVBZnQv1He0=;
	b=hyJvE2KU2fXN89KNu/mO+mjebPy8MY4Qm0c+rWLctC/HDWVFBuu/1Rn2d0/dSCVSDd
	itjK8DPfUJt4G8NlTWTtIZzQy8NkdHtZCWhrTUvoWoGjCSzGo5a05+TvrkHqHhovyDZk
	RhNrcONaYd4txVeWrCSfBjmsvXlKfZyZD6eR1h+q3saCaARrnOatFm3vhXC5lR/IP/Zg
	TOzInVtbzi+S3fiGy3tJWmYeaqdQA9S0sxFvV6s4d7I+psxEm9j+eZINfl4pufymwFqT
	OgVU9nH3TxsjSZIZnEAndHSDJxMkk983RTlUv+J6mEzXVCjAFZDGCxQaXgc5wwflrRlm
	VDgw==
MIME-Version: 1.0
Received: by 10.224.182.201 with SMTP id cd9mr8903022qab.90.1335901565773;
	Tue, 01 May 2012 12:46:05 -0700 (PDT)
Received: by 10.229.222.197 with HTTP; Tue, 1 May 2012 12:46:03 -0700 (PDT)
In-Reply-To: <4FA034B2.2030400@gmail.com>
References: <CAF-6-Q3wDjwHRCmuAgc8BWkJaASjOH7RULbyxU7N0qywigSA7Q@mail.gmail.com>
	<4FA034B2.2030400@gmail.com>
Date: Wed, 2 May 2012 03:46:03 +0800
Message-ID: <CAF-6-Q2nj3Jh7e=0dovm6RDSa8FY9jJgT3mEB33Y3Y-MVDd9Tw@mail.gmail.com>
Subject: Re: Mysterious memory corruption bug
From: Bean <bean123ch@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.216.48
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 01 May 2012 19:46:10 -0000

On Wed, May 2, 2012 at 3:08 AM, Vladimir '=F6-coder/phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> On 01.05.2012 20:53, Bean wrote:
>> Hi,
>>
>> Thanks to Vladimir's memory patch, it's actually quite easy to
>> reproduce mysterious issue.
>>
>> First, there are two memory leaks in ip.c.
>>
>> It allocates the rsm but never frees it. free_rsm frees its content,
>> but not the pointer itself. You can see it in printmem at ip.c:473
>> =A0 =A0 =A0 rsm =3D grub_malloc (sizeof (*rsm));
>>
>> Another problem is at ip.c:594:
>> =A0 return handle_dgram (ret, card, src_hwaddress,
>> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0hwaddress, pr=
oto, &source, &dest,
>> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0ttl);
>> here, ret is netbuff. grub_netbuff_alloc get a buffer for both data
>> and header (data go first), so when it frees the data pointer, the
>> header goes away as well. But here, the header is allocated separately
>> so that it's not free using , you can see it from printmem at ip.c:580
>> =A0 =A0 =A0 ret =3D grub_malloc (sizeof (*ret));
>>
>> Now here's the tricky part, when i fix both problem, it actually when
>> you call this: (memdisk size is 19,180, just in case it matters).
>>
>> testspeed /memdisk
>>
>> So there must be a memory corruption somewhere.
> You can check for memory corruptions by calling grub_mm_check often
> enough in the code.

Hi,

Thanks for the tip. But when I add a few grub_mm_check and printf here
and there, it doesn't halt any more. So this could be a memory
overflown issue or even compiler bug, very strange indeed.

--=20
Best wishes
Bean

