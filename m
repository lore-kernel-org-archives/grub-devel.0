Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RvArq-0004G2-6d
	for mharc-grub-devel@gnu.org; Wed, 08 Feb 2012 11:59:38 -0500
Received: from eggs.gnu.org ([140.186.70.92]:50627)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RvArj-0004Fu-01
	for grub-devel@gnu.org; Wed, 08 Feb 2012 11:59:36 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RvArd-000299-9P
	for grub-devel@gnu.org; Wed, 08 Feb 2012 11:59:30 -0500
Received: from mail-gx0-f169.google.com ([209.85.161.169]:59136)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RvArd-000295-5Y
	for grub-devel@gnu.org; Wed, 08 Feb 2012 11:59:25 -0500
Received: by ggnf1 with SMTP id f1so435419ggn.0
	for <grub-devel@gnu.org>; Wed, 08 Feb 2012 08:59:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc:content-type:content-transfer-encoding;
	bh=ve1UtB+ITP3LsjG6ULyil/zY0DjdF+kv/mCvNs0g9Lo=;
	b=ZRuj3VOOFrAuFyN2csJF2DibQ23h4/bBDixR8GwShHMh3nN0HN5Dhi9mHM+mLWuCrK
	kjR/rDu8PlfwOoi81QWcLpBC3Ovmc2ZsbfPf9dkxalUdiAxY8DVMJtaxcbKAbrGm6wgp
	TMIkk+um91zBWj7dwlFAE4txvJ4NdShzahge8=
Received: by 10.182.47.41 with SMTP id a9mr26517580obn.43.1328720364271; Wed,
	08 Feb 2012 08:59:24 -0800 (PST)
MIME-Version: 1.0
Received: by 10.182.50.234 with HTTP; Wed, 8 Feb 2012 08:59:04 -0800 (PST)
In-Reply-To: <CAMPnHXxb--xZJHTo3kkLz4q5zgBYTNzvB8_9R-E2Ne=w1dnHTQ@mail.gmail.com>
References: <1328543585-23977-1-git-send-email-mjg@redhat.com>
	<1328543585-23977-3-git-send-email-mjg@redhat.com>
	<CAMPnHXxqNo=7awxGdXtGepPMsWqs-zXJ6eZkmRnC4ggDn9KimQ@mail.gmail.com>
	<CAMPnHXw4cOt60GQq3QkC9UfaQtFwRRqxpjo5aXG6UO8x2AvroQ@mail.gmail.com>
	<20120206163814.GB32368@srcf.ucam.org>
	<CAMPnHXztZ3zHTKPeskCefSObSsh+xB2yYzk9pS7a9he8H3ZtEg@mail.gmail.com>
	<CAMPnHXxxUibg-7U7fh3X-zw_d7xsbSLv1Luec_HgroLqaPwwiA@mail.gmail.com>
	<CAMPnHXxb--xZJHTo3kkLz4q5zgBYTNzvB8_9R-E2Ne=w1dnHTQ@mail.gmail.com>
From: Keshav P R <the.ridikulus.rat@gmail.com>
Date: Wed, 8 Feb 2012 22:29:04 +0530
Message-ID: <CAMPnHXw0pqvwARnFC+5-XQ8_JsCJ6s0Zn+Di-t8hMaAFcWSOYw@mail.gmail.com>
Subject: Re: [PATCH V2 3/3] Update Linux loader to follow the kernel's
	preferences
To: Matthew Garrett <mjg59@srcf.ucam.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.161.169
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Wed, 08 Feb 2012 16:59:36 -0000

On Wed, Feb 8, 2012 at 22:26, Keshav P R <the.ridikulus.rat@gmail.com> wrot=
e:
> On Mon, Feb 6, 2012 at 22:19, Keshav P R <the.ridikulus.rat@gmail.com> wr=
ote:
>> On Mon, Feb 6, 2012 at 22:10, Keshav P R <the.ridikulus.rat@gmail.com> w=
rote:
>>> On Mon, Feb 6, 2012 at 22:08, Matthew Garrett <mjg59@srcf.ucam.org> wro=
te:
>>>> On Mon, Feb 06, 2012 at 10:00:30PM +0530, Keshav P R wrote:
>>>>> loader/i386/pc/plan9_module-plan9.o `test -f 'loader/i386/pc/plan9.c'
>>>>> || echo './'`loader/i386/pc/plan9.c
>>>>> loader/i386/pc/plan9.c: In function 'grub_cmd_plan9':
>>>>> loader/i386/pc/plan9.c:420:9: error: too few arguments to function
>>>>> 'grub_relocator_alloc_chunk_addr'
>>>>> ../include/grub/relocator.h:34:1: note: declared here
>>>>> loader/i386/pc/plan9.c:451:9: error: too few arguments to function
>>>>> 'grub_relocator_alloc_chunk_addr'
>>>>> ../include/grub/relocator.h:34:1: note: declared here
>>>>> make[3]: *** [loader/i386/pc/plan9_module-plan9.o] Error 1
>>>>>
>>>>>
>>>>> with all the three V2 patches applied in order (didn't try V1). No
>>>>> error in x86_64-efi compile.
>>>>
>>>> Sigh. Sorry, I missed that the plan9 loader had been added. Just add a=
 0
>>>> as an additional argument to grub_relocator_alloc_chunk_addr() in
>>>> plan9.c.
>>>>
>>>
>>> Any other files that require this change?
>>>
>>
>> After applying the patch, "git grep -n
>> grub_relocator_alloc_chunk_addr" shows, among them the to-be-changed
>> files (I think)
>>
>> grub-core/loader/i386/coreboot/chainloader.c:71: =C2=A0err =3D
>> grub_relocator_alloc_chunk_addr (relocator, &ch,
>> grub-core/loader/i386/pc/chainloader.c:168: =C2=A0 =C2=A0err =3D
>> grub_relocator_alloc_chunk_addr (rel, &ch, 0x7C00,
>> grub-core/loader/i386/pc/chainloader.c:173: =C2=A0 =C2=A0err =3D
>> grub_relocator_alloc_chunk_addr (rel, &ch,
>> grub-core/loader/i386/pc/plan9.c:419: =C2=A0 =C2=A0err =3D
>> grub_relocator_alloc_chunk_addr (rel, &ch, GRUB_PLAN9_CONFIG_ADDR,
>> grub-core/loader/i386/pc/plan9.c:450: =C2=A0 =C2=A0err =3D
>> grub_relocator_alloc_chunk_addr (rel, &ch, GRUB_PLAN9_TARGET,
>> grub-core/loader/i386/pc/pxechainloader.c:133: =C2=A0 =C2=A0err =3D
>> grub_relocator_alloc_chunk_addr (rel, &ch, 0x7c00, imagesize);
>>
>>
>>>> --
>>>> Matthew Garrett | mjg59@srcf.ucam.org
>
> Patch attached that fixes the remaining files (atleast i386-pc build succ=
eeds)
>

Just got the V3 patches in my mailbox with the changes added. Thanks
for the patch.

- Keshav

