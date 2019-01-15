Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gjVUx-0002QP-EF
	for mharc-grub-devel@gnu.org; Tue, 15 Jan 2019 15:39:47 -0500
Received: from eggs.gnu.org ([209.51.188.92]:50465)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prarit@redhat.com>) id 1gjVUt-0002MQ-4B
	for grub-devel@gnu.org; Tue, 15 Jan 2019 15:39:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prarit@redhat.com>) id 1gjVUq-0006kz-0m
	for grub-devel@gnu.org; Tue, 15 Jan 2019 15:39:42 -0500
Received: from mx1.redhat.com ([209.132.183.28]:64392)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <prarit@redhat.com>) id 1gjVUo-0006bc-MC
	for grub-devel@gnu.org; Tue, 15 Jan 2019 15:39:39 -0500
Received: from smtp.corp.redhat.com (int-mx05.intmail.prod.int.phx2.redhat.com
	[10.5.11.15])
	(using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mx1.redhat.com (Postfix) with ESMTPS id 549347266F;
	Tue, 15 Jan 2019 20:39:31 +0000 (UTC)
Received: from prarit.bos.redhat.com (prarit-guest.khw1.lab.eng.bos.redhat.com
	[10.16.200.63])
	by smtp.corp.redhat.com (Postfix) with ESMTP id 0FDC761523;
	Tue, 15 Jan 2019 20:39:23 +0000 (UTC)
Subject: Re: [PATCH] grub: add grub variable update functionality
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, aruiz@redhat.com, mleitner@redhat.com,
	javierm@redhat.com
References: <20190104125342.8987-1-prarit@redhat.com>
	<20190114154927.wq22hnvjkvm73t5l@tomti.i.net-space.pl>
From: Prarit Bhargava <prarit@redhat.com>
Message-ID: <9f63a5e7-7490-3b98-46fc-5d5a69ecee2e@redhat.com>
Date: Tue, 15 Jan 2019 15:39:22 -0500
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:60.0) Gecko/20100101
	Thunderbird/60.3.1
MIME-Version: 1.0
In-Reply-To: <20190114154927.wq22hnvjkvm73t5l@tomti.i.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Language: en-GB
Content-Transfer-Encoding: 7bit
X-Scanned-By: MIMEDefang 2.79 on 10.5.11.15
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-4.5.16
	(mx1.redhat.com [10.5.110.39]);
	Tue, 15 Jan 2019 20:39:31 +0000 (UTC)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 209.132.183.28
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 15 Jan 2019 20:39:45 -0000



On 1/14/19 10:49 AM, Daniel Kiper wrote:
> On Fri, Jan 04, 2019 at 07:53:42AM -0500, Prarit Bhargava wrote:
>> Please be aware I am NOT subscribed to grub-devel.
>>
>> P.
>>
>> ---8<---
>>
>> Customers and users of the kernel are commenting that there is no way to update
>> a grub variable without copy and pasting the existing data.
>>
>> For example,
>>
>> [10:57 AM root@intel-wildcatpass-07 grub-2.02]# ./grub-editenv list
>> saved_entry=0
>> next_entry=
>> kernelopts=root=/dev/mapper/rhel_intel--wildcatpass--07-root ro crashkernel=auto resume=/dev/mapper/rhel_intel--wildcatpass--07-swap rd.lvm.lv=rhel_intel-wildcatpass-07/root rd.lvm.lv=rhel_intel-wildcatpass-07/swap console=ttyS0,115200n81  ignore_loglevel
>> [10:57 AM root@intel-wildcatpass-07 grub-2.02]# ./grub-editenv - set kernelopts="root=/dev/mapper/rhel_intel--wildcatpass--07-root ro crashkernel=auto resume=/dev/mapper/rhel_intel--wildcatpass--07-swap rd.lvm.lv=rhel_intel-wildcatpass-07/root rd.lvm.lv=rhel_intel-wildcatpass-07/swap console=ttyS0,115200n81  ignore_loglevel newarg"
>> [10:57 AM root@intel-wildcatpass-07 grub-2.02]# ./grub-editenv list
>> saved_entry=0
>> next_entry=
>> kernelopts=root=/dev/mapper/rhel_intel--wildcatpass--07-root ro crashkernel=auto resume=/dev/mapper/rhel_intel--wildcatpass--07-swap rd.lvm.lv=rhel_intel-wildcatpass-07/root rd.lvm.lv=rhel_intel-wildcatpass-07/swap console=ttyS0,115200n81  ignore_loglevel newarg
>>
>> which is cumbersome.
>>
>> Add functionality to add to an existing variable.  For example,
>>
>> [10:58 AM root@intel-wildcatpass-07 grub-2.02]# ./grub-editenv list
>> saved_entry=0
>> next_entry=
>> kernelopts=root=/dev/mapper/rhel_intel--wildcatpass--07-root ro crashkernel=auto resume=/dev/mapper/rhel_intel--wildcatpass--07-swap rd.lvm.lv=rhel_intel-wildcatpass-07/root rd.lvm.lv=rhel_intel-wildcatpass-07/swap console=ttyS0,115200n81  ignore_loglevel
>> [10:58 AM root@intel-wildcatpass-07 grub-2.02]# ./grub-editenv - set kernelopts+="newarg"
>> [10:59 AM root@intel-wildcatpass-07 grub-2.02]# ./grub-editenv list
>> saved_entry=0
>> next_entry=
>> kernelopts=root=/dev/mapper/rhel_intel--wildcatpass--07-root ro crashkernel=auto resume=/dev/mapper/rhel_intel--wildcatpass--07-swap rd.lvm.lv=rhel_intel-wildcatpass-07/root rd.lvm.lv=rhel_intel-wildcatpass-07/swap console=ttyS0,115200n81  ignore_loglevel newarg
>>
>> Signed-off-by: Prarit Bhargava <prarit@redhat.com>
>> Cc: mleitner@redhat.com
>> Cc: pjones@redhat.com
>> Cc: javierm@redhat.com
>> Cc: aruiz@redhat.com
>> ---
>>  grub-core/lib/envblk.c    | 61 +++++++++++++++++++++++++++++++++++++++
>>  include/grub/lib/envblk.h |  1 +
>>  util/grub-editenv.c       | 25 +++++++++++++++-
>>  3 files changed, 86 insertions(+), 1 deletion(-)
>>
>> diff --git a/grub-core/lib/envblk.c b/grub-core/lib/envblk.c
>> index 230e0e9d9abe..8ddbe2e8267e 100644
>> --- a/grub-core/lib/envblk.c
>> +++ b/grub-core/lib/envblk.c
>> @@ -295,3 +295,64 @@ grub_envblk_iterate (grub_envblk_t envblk,
>>        p = find_next_line (p, pend);
>>      }
>>  }
>> +
>> +int
>> +grub_envblk_add (grub_envblk_t envblk, const char *name, const char *add)
> 
> s/grub_envblk_add/grub_envblk_extend/?

Hi Daniel, thanks for the valuable feedback.

After reading your comments I saw that using grub_envblk_iterate() to modify the
entry was easier than attempting to parse everything myself.  I've added that to
my v2.  Unfortunately this means I'm skipping over some of your comments which
are no longer applicable to v2.

> 
>> +{
>> +  char *current, *new, *ostart, *pstart, *pend;
>> +  int newsize, ret = 1;
>> +
>> +  /* get a copy of the existing entry */
>> +  pstart = envblk->buf + sizeof (GRUB_ENVBLK_SIGNATURE) - 1;
>> +  pstart = grub_strstr (pstart, name);
> 
> grub_strcmp() instead of grub_strstr()?
> 
> Even if not what will happen if e.g. env file contains this line among others:
> 
> xyx=kernelopts
> 
>> +  if (!pstart)
>> +  {
>> +     ret = -1; /* existing entry not found */
>> +     goto out;
> 
> s/out/err/

Applied to v2.

> 
>> +  }
>> +  pend = grub_strchr (pstart, '\n');
> 
> If grub_strcmp() then you do not need this...
> 
>> +  if (!pend || pend > (envblk->buf + envblk->size))
>> +  {
>> +     ret = -1; /* existing entry not found */
>> +     goto out;
>> +  }
>> +
>> +  current = grub_zalloc (pend - pstart + 1);
>> +  if (!current)
>> +  {
>> +     ret = -2; /* out of memory */
>> +     goto out;
>> +  }
>> +  grub_strncpy (current, pstart, (int)(pend - pstart));
> 
> Do we need (int) cast here?
> 
>> +  ostart = grub_strchr (current, '=');
>> +  ostart++;
>> +
>> +  /* create a buffer for the updated entry. */
> 
> Please start all comments with capital letter.

Applied to v2.

> 
>> +  newsize = grub_strlen (ostart) + grub_strlen (add) + 2;
>> +  new = grub_zalloc (newsize);
> 
> You do not need newsize here. Please drop it.

Applied to v2.

> 
>> +  if (!new)
>> +    {
>> +      return -2; /* out of memory */
> 
> May I ask you to use proper GRUB errors, e.g. GRUB_ERR_OUT_OF_MEMORY here.
> Please take a look at include/grub/err.h for more details.
> 

Applied to v2.

>> +      goto out;
>> +    }
>> +
>> +  grub_strcpy (new, ostart);
>> +  grub_memcpy (new + grub_strlen (new), " ", 1);
>> +  grub_strcpy (new + grub_strlen (new), add);
> 
> grub_snprintf() is your friend.

:) Applied to v2.  and "Duh." :)

> 
>> +  /* erase the current entry */
>> +  grub_envblk_delete (envblk, name);
>> +  /* add the updated entry */
>> +  if (!grub_envblk_set (envblk, name, new))
>> +    {
>> +      /* restore the original entry.  This should always work */
>> +      grub_envblk_set (envblk, name, ostart);
>> +      ret = 0;
> 
> s/0/GRUB_ERR_NONE/
> 

Applied to v2.

>> +    }
>> +
>> +out:
> 
> One space before label please.

Applied to v2.

> 
>> +  grub_free(new);
>> +  grub_free(current);
>> +  return ret;
> 
> Please add empty line before return.

Applied to v2.

> 
>> +}
>> diff --git a/include/grub/lib/envblk.h b/include/grub/lib/envblk.h
>> index c3e655921709..2a0f09e3435b 100644
>> --- a/include/grub/lib/envblk.h
>> +++ b/include/grub/lib/envblk.h
>> @@ -37,6 +37,7 @@ void grub_envblk_delete (grub_envblk_t envblk, const char *name);
>>  void grub_envblk_iterate (grub_envblk_t envblk,
>>                            void *hook_data,
>>                            int hook (const char *name, const char *value, void *hook_data));
>> +int grub_envblk_add(grub_envblk_t envblk, const char *name, const char *add);
>>  void grub_envblk_close (grub_envblk_t envblk);
>>
>>  static inline char *
>> diff --git a/util/grub-editenv.c b/util/grub-editenv.c
>> index 118e89fe57fe..2df81a20b6bc 100644
>> --- a/util/grub-editenv.c
>> +++ b/util/grub-editenv.c
>> @@ -210,15 +210,38 @@ set_variables (const char *name, int argc, char *argv[])
>>    while (argc)
>>      {
>>        char *p;
>> +      int add = 0;
>>
>>        p = strchr (argv[0], '=');
>>        if (! p)
>>          grub_util_error (_("invalid parameter %s"), argv[0]);
>>
>> +      if ( *(p - 1) == '+')
> 
> This is not safe. What will happen if "p" points to the first character in argv[0]?
> 
>> +        {
>> +          add = 1;
>> +          *(p - 1) = 0;
> 
> I am not sure why you need to zero this. Anyway, I think that you do not
> need "add" variable and code can be optimized further. IMO you can use
> one "if" and "continue". This should suffice to differentiate between
> set and add/extend cases.

The commandline is

./grub-editenv - set prarit="hello"

which results in

prarit=hello

In this case argv[0] is 'prarit=hello' and we really want to pass only 'prarit'
as the argument.  The simple way this is done in the existing code is to write a
'0' to the equal sign.

Similarly,

./grub-editenv - set prarit+="hello"

I need to write a 0 to the plus sign and the equal sign, ie

          *(p - 1) = 0;
          *(p++) = 0;

While correct it is confusing to look at :).  I'll think of another option for v2.

P.

> 
>> +        }
>>        *(p++) = 0;
>>
>> -      if (! grub_envblk_set (envblk, argv[0], p))
>> +      if (!add && ! grub_envblk_set (envblk, argv[0], p))
>>          grub_util_error ("%s", _("environment block too small"));
>> +      else if (add) {
>> +        int ret;
>> +        ret = grub_envblk_add (envblk, argv[0], p);
>> +        switch (ret) {
>> +        case (0):
>> +          grub_util_error ("%s", _("environment block too small"));
>> +          break;
>> +        case (-1):
>> +          grub_util_error("%s", _("existing entry not found"));
>> +          break;
>> +        case (-2):
>> +          grub_util_error("%s", _("out of memory error"));
> 
> Please put "default:" here and drop everything below.
> 
>> +          break;
>> +        default:
>> +          break;
>> +        }
>> +      }
> 
> Daniel
> 

