Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZSnEz-0001mq-Og
	for mharc-grub-devel@gnu.org; Fri, 21 Aug 2015 10:24:21 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57951)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dann.frazier@canonical.com>) id 1ZSnEx-0001mV-Ru
	for grub-devel@gnu.org; Fri, 21 Aug 2015 10:24:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dann.frazier@canonical.com>) id 1ZSnEt-0003en-Rn
	for grub-devel@gnu.org; Fri, 21 Aug 2015 10:24:19 -0400
Received: from mail-yk0-f182.google.com ([209.85.160.182]:34398)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dann.frazier@canonical.com>) id 1ZSnEt-0003eg-NV
	for grub-devel@gnu.org; Fri, 21 Aug 2015 10:24:15 -0400
Received: by ykdt205 with SMTP id t205so71898339ykd.1
	for <grub-devel@gnu.org>; Fri, 21 Aug 2015 07:24:14 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=v58StUd0xlUpcCWxGqI4hE+xKi9nnZmytpKCbNJqEgE=;
	b=fANOoi/iKZqGAzU+D4n2A/J3IDat1agXPKcrcVYB6UquxvP2wpySELQHVDRx2AR/gh
	0UcUJcQrWsuGkySBPt7X8bUHHsHVs5f2zUNclsibGvu+4+aEHSmD1Z7LkFOQICRVfhT8
	9lJnXMRHI8vl5EuDv7pwDpbbxkKbyGlFa4zVSQxUGkqaSOLXot7A2XjFMEtt88QCKYlC
	qw7Ctz+56bKRZ8wvi5nWJ/18pkqY1SktTKLRf8QbCAA8oaUz6Jui4w/iQbMq8t7XdquB
	wXiFoc2vjrlZV4+VzBR1Q5Jllzu3Bt2ottRbVxXQpYT+GJHah71+N58BDhDm7rfVc0S8
	6p8w==
X-Gm-Message-State: ALoCoQmVwiyD9WSJO2n2SfWXA1fRDkCKFMy4xVJTHZyoOJZ2VelmaqTk/olXcLg/AmPM5yGFxQIu
MIME-Version: 1.0
X-Received: by 10.170.45.12 with SMTP id 12mr11404650ykn.26.1440167054393;
	Fri, 21 Aug 2015 07:24:14 -0700 (PDT)
Received: by 10.37.29.194 with HTTP; Fri, 21 Aug 2015 07:24:14 -0700 (PDT)
In-Reply-To: <55D614A3.8070805@gmail.com>
References: <1439394805-8573-1-git-send-email-dann.frazier@canonical.com>
	<CAA91j0VrUSw_hE_LA5KOfv80dELMrqbX9iTyDDAx_OzjFtMcew@mail.gmail.com>
	<20150813210409.GA26195@fluid.dannf> <55D22CAA.3040200@gmail.com>
	<20150817215733.GA10858@fluid.dannf> <55D614A3.8070805@gmail.com>
Date: Fri, 21 Aug 2015 08:24:14 -0600
Message-ID: <CALdTtnuKfi=icBN-3zTX=ybiti5yxYJ80mY8Z7eXq69e29DwDA@mail.gmail.com>
Subject: Re: [PATCH] Avoid NULL pointer dereference in progress module.
From: Dann Frazier <dann.frazier@canonical.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.160.182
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
X-List-Received-Date: Fri, 21 Aug 2015 14:24:21 -0000

On Thu, Aug 20, 2015 at 11:55 AM, Andrei Borzenkov <arvidjaar@gmail.com> wr=
ote:
> 18.08.2015 00:57, dann frazier =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>>
>> grub_net_fs_open() saves off a copy of the file structure it gets passed
>> and
>> uses it to create a bufio structure. It then overwrites the passed in fi=
le
>> structure with this new bufio structure. Since file->name doesn't get se=
t
>> until we return back to grub_file_open(), it means that only the bufio
>> structure gets a valid file->name. The "real" file's name is left
>> uninitialized. This leads to a crash when the progress module hook is
>> called
>> on it. Fix this by adding a copy of the filename during the switcheroo.
>
>
> Actually name was already saved off as device->net-name. What about attac=
hed
> patch? I'll commit leak fix separately.

It does seem like it pokes a hole in the fs abstraction, but it works for m=
e.

   -dann

>
>> grub_file_close() will free that string in the success case, we only nee=
d
>> to handle the free in an error. While we're at it, also fix a leaked fil=
e
>> structure in the case that grub_strdup() fails when setting
>> file->device->net->name.
>>
>> Finally, make progress more robust by checking for NULL before reading t=
he
>> name. Andrei noticed that this could occur if grub_strdup() fails in
>> grub_file_open().
>>
>> Signed-off-by: dann frazier <dann.frazier@canonical.com>
>> ---
>>   grub-core/lib/progress.c |  3 +--
>>   grub-core/net/net.c      | 14 +++++++++++++-
>>   2 files changed, 14 insertions(+), 3 deletions(-)
>>
>> diff --git a/grub-core/lib/progress.c b/grub-core/lib/progress.c
>> index 63a0767..2775554 100644
>> --- a/grub-core/lib/progress.c
>> +++ b/grub-core/lib/progress.c
>> @@ -70,8 +70,7 @@ grub_file_progress_hook_real (grub_disk_addr_t sector
>> __attribute__ ((unused)),
>>         percent =3D grub_divmod64 (100 * file->progress_offset,
>>                                  file->size, 0);
>>
>> -      partial_file_name =3D grub_strrchr (file->name, '/');
>> -      if (partial_file_name)
>> +      if (file->name && (partial_file_name =3D grub_strrchr (file->name=
,
>> '/')))
>>         partial_file_name++;
>>         else
>>         partial_file_name =3D "";
>> diff --git a/grub-core/net/net.c b/grub-core/net/net.c
>> index 21a4e94..9f83765 100644
>> --- a/grub-core/net/net.c
>> +++ b/grub-core/net/net.c
>> @@ -1391,7 +1391,17 @@ grub_net_fs_open (struct grub_file *file_out, con=
st
>> char *name)
>>     file->device->net->packs.last =3D NULL;
>>     file->device->net->name =3D grub_strdup (name);
>>     if (!file->device->net->name)
>> -    return grub_errno;
>> +    {
>> +      grub_free (file);
>> +      return grub_errno;
>> +    }
>> +  file->name =3D grub_strdup (name);
>> +  if (!file->name)
>> +    {
>> +      grub_free (file->device->net->name);
>> +      grub_free (file);
>> +      return grub_errno;
>> +    }
>>
>>     err =3D file->device->net->protocol->open (file, name);
>>     if (err)
>> @@ -1401,6 +1411,7 @@ grub_net_fs_open (struct grub_file *file_out, cons=
t
>> char *name)
>>           grub_netbuff_free (file->device->net->packs.first->nb);
>>           grub_net_remove_packet (file->device->net->packs.first);
>>         }
>> +      grub_free (file->name);
>>         grub_free (file->device->net->name);
>>         grub_free (file);
>>         return err;
>> @@ -1414,6 +1425,7 @@ grub_net_fs_open (struct grub_file *file_out, cons=
t
>> char *name)
>>           grub_net_remove_packet (file->device->net->packs.first);
>>         }
>>         file->device->net->protocol->close (file);
>> +      grub_free (file->name);
>>         grub_free (file->device->net->name);
>>         grub_free (file);
>>         return grub_errno;
>>
>

