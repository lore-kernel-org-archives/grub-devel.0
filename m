Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Ze2kk-0003PQ-W8
	for mharc-grub-devel@gnu.org; Mon, 21 Sep 2015 11:11:39 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58350)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dann.frazier@canonical.com>) id 1Ze2ki-0003Mv-PK
	for grub-devel@gnu.org; Mon, 21 Sep 2015 11:11:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dann.frazier@canonical.com>) id 1Ze2kg-0003Wa-3k
	for grub-devel@gnu.org; Mon, 21 Sep 2015 11:11:36 -0400
Received: from mail-yk0-f178.google.com ([209.85.160.178]:32910)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dann.frazier@canonical.com>) id 1Ze2kf-0003WN-Vr
	for grub-devel@gnu.org; Mon, 21 Sep 2015 11:11:34 -0400
Received: by ykft14 with SMTP id t14so105212809ykf.0
	for <grub-devel@gnu.org>; Mon, 21 Sep 2015 08:11:33 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=p7az+jivxjOt4BMpEj6h1I+TNprqjGUb8rOHKKofVNM=;
	b=OCIwLm3QXXPPZiuVKkyHpovehAkbVxZJWXalzaTN0cd2ddIvw8YW8TR/WJyZGdMIpa
	svhsuPmJErQx71WF9Veo3vTMlzHVHhRC9LMMlpI0s4ZGnPhRKneZLfBlGk4elYbBtww5
	A3/UuUp27odJieH2zvbBdHDoFs514c7zUnLdY1XfPkmpgzf6dzHtpTwNSq/GjyTkPzXL
	BGD3DAoTtCfVShXGs5TTPybswY0z+3gqSh8QTfHjV70XqTmKwJX114NzSRVWcXmP3vGs
	tt0mdccCoraT3r4FI6qS6+A9MCDb1FrclTNK0K1pR4l8zpyaleQyL/T6TgNXHUOyNIPe
	nirA==
X-Gm-Message-State: ALoCoQl1l4gQJvLj6B/2lf96dhKY28s0xy1lIsnGTAi+mlxroMcQ+6F9ZaadLeN6c+mDAGWpmzS+
MIME-Version: 1.0
X-Received: by 10.13.206.65 with SMTP id q62mr7801838ywd.160.1442848293005;
	Mon, 21 Sep 2015 08:11:33 -0700 (PDT)
Received: by 10.37.49.3 with HTTP; Mon, 21 Sep 2015 08:11:32 -0700 (PDT)
In-Reply-To: <CALdTtnuKfi=icBN-3zTX=ybiti5yxYJ80mY8Z7eXq69e29DwDA@mail.gmail.com>
References: <1439394805-8573-1-git-send-email-dann.frazier@canonical.com>
	<CAA91j0VrUSw_hE_LA5KOfv80dELMrqbX9iTyDDAx_OzjFtMcew@mail.gmail.com>
	<20150813210409.GA26195@fluid.dannf> <55D22CAA.3040200@gmail.com>
	<20150817215733.GA10858@fluid.dannf> <55D614A3.8070805@gmail.com>
	<CALdTtnuKfi=icBN-3zTX=ybiti5yxYJ80mY8Z7eXq69e29DwDA@mail.gmail.com>
Date: Mon, 21 Sep 2015 09:11:32 -0600
Message-ID: <CALdTtnvNLUGdLF2R5rJv9-4LgYs5YoAiab0uQHzn2_3dJ+Et4A@mail.gmail.com>
Subject: Re: [PATCH] Avoid NULL pointer dereference in progress module.
From: Dann Frazier <dann.frazier@canonical.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.160.178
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
X-List-Received-Date: Mon, 21 Sep 2015 15:11:38 -0000

On Fri, Aug 21, 2015 at 8:24 AM, Dann Frazier
<dann.frazier@canonical.com> wrote:
> On Thu, Aug 20, 2015 at 11:55 AM, Andrei Borzenkov <arvidjaar@gmail.com> =
wrote:
>> 18.08.2015 00:57, dann frazier =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>>>
>>> grub_net_fs_open() saves off a copy of the file structure it gets passe=
d
>>> and
>>> uses it to create a bufio structure. It then overwrites the passed in f=
ile
>>> structure with this new bufio structure. Since file->name doesn't get s=
et
>>> until we return back to grub_file_open(), it means that only the bufio
>>> structure gets a valid file->name. The "real" file's name is left
>>> uninitialized. This leads to a crash when the progress module hook is
>>> called
>>> on it. Fix this by adding a copy of the filename during the switcheroo.
>>
>>
>> Actually name was already saved off as device->net-name. What about atta=
ched
>> patch? I'll commit leak fix separately.
>
> It does seem like it pokes a hole in the fs abstraction, but it works for=
 me.

hey Andrei,
 Did you need anything more from me wrt this fix?

 -dann

>>
>>> grub_file_close() will free that string in the success case, we only ne=
ed
>>> to handle the free in an error. While we're at it, also fix a leaked fi=
le
>>> structure in the case that grub_strdup() fails when setting
>>> file->device->net->name.
>>>
>>> Finally, make progress more robust by checking for NULL before reading =
the
>>> name. Andrei noticed that this could occur if grub_strdup() fails in
>>> grub_file_open().
>>>
>>> Signed-off-by: dann frazier <dann.frazier@canonical.com>
>>> ---
>>>   grub-core/lib/progress.c |  3 +--
>>>   grub-core/net/net.c      | 14 +++++++++++++-
>>>   2 files changed, 14 insertions(+), 3 deletions(-)
>>>
>>> diff --git a/grub-core/lib/progress.c b/grub-core/lib/progress.c
>>> index 63a0767..2775554 100644
>>> --- a/grub-core/lib/progress.c
>>> +++ b/grub-core/lib/progress.c
>>> @@ -70,8 +70,7 @@ grub_file_progress_hook_real (grub_disk_addr_t sector
>>> __attribute__ ((unused)),
>>>         percent =3D grub_divmod64 (100 * file->progress_offset,
>>>                                  file->size, 0);
>>>
>>> -      partial_file_name =3D grub_strrchr (file->name, '/');
>>> -      if (partial_file_name)
>>> +      if (file->name && (partial_file_name =3D grub_strrchr (file->nam=
e,
>>> '/')))
>>>         partial_file_name++;
>>>         else
>>>         partial_file_name =3D "";
>>> diff --git a/grub-core/net/net.c b/grub-core/net/net.c
>>> index 21a4e94..9f83765 100644
>>> --- a/grub-core/net/net.c
>>> +++ b/grub-core/net/net.c
>>> @@ -1391,7 +1391,17 @@ grub_net_fs_open (struct grub_file *file_out, co=
nst
>>> char *name)
>>>     file->device->net->packs.last =3D NULL;
>>>     file->device->net->name =3D grub_strdup (name);
>>>     if (!file->device->net->name)
>>> -    return grub_errno;
>>> +    {
>>> +      grub_free (file);
>>> +      return grub_errno;
>>> +    }
>>> +  file->name =3D grub_strdup (name);
>>> +  if (!file->name)
>>> +    {
>>> +      grub_free (file->device->net->name);
>>> +      grub_free (file);
>>> +      return grub_errno;
>>> +    }
>>>
>>>     err =3D file->device->net->protocol->open (file, name);
>>>     if (err)
>>> @@ -1401,6 +1411,7 @@ grub_net_fs_open (struct grub_file *file_out, con=
st
>>> char *name)
>>>           grub_netbuff_free (file->device->net->packs.first->nb);
>>>           grub_net_remove_packet (file->device->net->packs.first);
>>>         }
>>> +      grub_free (file->name);
>>>         grub_free (file->device->net->name);
>>>         grub_free (file);
>>>         return err;
>>> @@ -1414,6 +1425,7 @@ grub_net_fs_open (struct grub_file *file_out, con=
st
>>> char *name)
>>>           grub_net_remove_packet (file->device->net->packs.first);
>>>         }
>>>         file->device->net->protocol->close (file);
>>> +      grub_free (file->name);
>>>         grub_free (file->device->net->name);
>>>         grub_free (file);
>>>         return grub_errno;
>>>
>>

