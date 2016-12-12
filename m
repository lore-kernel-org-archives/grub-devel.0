Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cGNr3-0000sQ-Sx
	for mharc-grub-devel@gnu.org; Mon, 12 Dec 2016 05:29:09 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59911)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cGNqc-0000aU-FP
	for grub-devel@gnu.org; Mon, 12 Dec 2016 05:28:43 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cGNqX-0000Kr-HD
	for grub-devel@gnu.org; Mon, 12 Dec 2016 05:28:42 -0500
Received: from mail-qt0-f194.google.com ([209.85.216.194]:36594)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1cGNqX-0000FH-Cv
	for grub-devel@gnu.org; Mon, 12 Dec 2016 05:28:37 -0500
Received: by mail-qt0-f194.google.com with SMTP id n34so9152274qtb.3
	for <grub-devel@gnu.org>; Mon, 12 Dec 2016 02:28:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=ZiF8ryJ71XbvK3VczGeg9u09qjpYwb0pYYxXf27IQ5w=;
	b=X/7eJWUpuyAffnJivoJ4smz/ouikRxFAoJRqKOBXrSpjJ83k4mL01NyVvGZ9oA/e/Q
	upghKFqq2IpALhVAJ3dSwMm0cw9U8kH6cey6J4djM9iG69sup3aoqc4i7kPhD48Pum3e
	RnPaF61h9PyVel9ex/jN3TcHSMkOsCG30Hijvw2zRjx9nGLmsacUUgqU22Mak1npQzz8
	t//pAzZdbFFp+I8QpGXdS0/YQSW8c0uwWG93LmbCnJG80I68no7FuszpGI/F3A3KlWVj
	QTn4cRAen3kpw5wOZ9nSeZs7AZvdzJmo6NSpri3kLGYGoiACsLNNV+V0ndH8DD3Mrbfb
	BYiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=ZiF8ryJ71XbvK3VczGeg9u09qjpYwb0pYYxXf27IQ5w=;
	b=EIAH6NZFDvWahVK/BW8dP+rfMhoFJhNCJ7bTlPiEyIQVri0113zA9FcUrQSgUaDswL
	5yF2CS1slawYNYMrMnA9RW19bUl90cz39hRjGyBqwUsGFZowtHeR0iqzszoMY9jti0mh
	Uz4z0GCF8dvvXuRG1e24GuuKqgRxWeD7Zo8rS5L5Tt4e+0q+mrSlujI8SFoZ7uqj6YJe
	pjskm3iPk1Kt/lsku9gdicaOP8/S7XkR4xEOxGIwifTITv+mjfnGIvVaNpgw+3lhC+ch
	wGrOP47/bwrbjU4g24Gl6s8OGCfPtO5CsWIM4dm0YPzcAS5H4j6m1aJP5ETYsEBmleiC
	MUEg==
X-Gm-Message-State: AKaTC02X2E0JsrNr0R0F6zWEtW+Neo7yvcofKgz10E1gtgNdY0oYuIR2ge1SlzvPlKW+sJ02bQBtyQaB3nvU3A==
X-Received: by 10.200.37.7 with SMTP id 7mr90491748qtm.102.1481538435719; Mon,
	12 Dec 2016 02:27:15 -0800 (PST)
MIME-Version: 1.0
Received: by 10.237.55.67 with HTTP; Mon, 12 Dec 2016 02:27:15 -0800 (PST)
In-Reply-To: <584E7225.1020500@oracle.com>
References: <1480691405-15118-1-git-send-email-stanislav.kholmanskikh@oracle.com>
	<1480691405-15118-3-git-send-email-stanislav.kholmanskikh@oracle.com>
	<20161205155204.GC6024@router-fw-old.local.net-space.pl>
	<584E7225.1020500@oracle.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Date: Mon, 12 Dec 2016 13:27:15 +0300
Message-ID: <CAA91j0UwrGJiroY7Cvrux0CXO6253fCmVi7QByhTM1uhmUhN=A@mail.gmail.com>
Subject: Re: [PATCH V2 2/4] ofnet: move the allocation of the transmit buffer
	into a function
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: vasily.isaenko@oracle.com
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.216.194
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
X-List-Received-Date: Mon, 12 Dec 2016 10:28:44 -0000

While I agree with your reasons, it belongs to separate commit, and
definitely is out of place if you say in commit message "I'm moving
piece of code". Actually, it is not related to this patch series, so
feel free to send this cleanup as separate patch.

On Mon, Dec 12, 2016 at 12:47 PM, Stanislav Kholmanskikh
<stanislav.kholmanskikh@oracle.com> wrote:
>
>
> On 12/05/2016 06:52 PM, Daniel Kiper wrote:
>> On Fri, Dec 02, 2016 at 06:10:03PM +0300, Stanislav Kholmanskikh wrote:
>>> In the current code search_net_devices() uses the "alloc-mem" command
>>> from the IEEE1275 User Interface for allocation of the transmit buffer
>>> for the case when GRUB_IEEE1275_FLAG_VIRT_TO_REAL_BROKEN is set.
>>>
>>> I don't have hardware where this flag is set to verify if this
>>> workaround is still needed. However, further changes to ofnet will
>>> require to execute this workaround one more time. Therefore, to
>>> avoid possible duplication of code I'm moving this piece of
>>> code into a function.
>>>
>>> Signed-off-by: Stanislav Kholmanskikh <stanislav.kholmanskikh@oracle.com>
>>> ---
>>>  grub-core/net/drivers/ieee1275/ofnet.c |   71 ++++++++++++++++++++------------
>>>  1 files changed, 44 insertions(+), 27 deletions(-)
>>>
>>> diff --git a/grub-core/net/drivers/ieee1275/ofnet.c b/grub-core/net/drivers/ieee1275/ofnet.c
>>> index 8332d34..25559c8 100644
>>> --- a/grub-core/net/drivers/ieee1275/ofnet.c
>>> +++ b/grub-core/net/drivers/ieee1275/ofnet.c
>>> @@ -298,6 +298,48 @@ grub_ieee1275_net_config_real (const char *devpath, char **device, char **path,
>>>    }
>>>  }
>>>
>>> +/* Allocate memory with alloc-mem */
>>> +static void *
>>> +grub_ieee1275_alloc_mem (grub_size_t len)
>>> +{
>>> +  struct alloc_args
>>> +  {
>>> +    struct grub_ieee1275_common_hdr common;
>>> +    grub_ieee1275_cell_t method;
>>> +    grub_ieee1275_cell_t len;
>>> +    grub_ieee1275_cell_t catch;
>>> +    grub_ieee1275_cell_t result;
>>> +  }
>>> +  args;
>>> +
>>> +  if (grub_ieee1275_test_flag (GRUB_IEEE1275_FLAG_CANNOT_INTERPRET))
>>> +    {
>>> +      grub_error (GRUB_ERR_UNKNOWN_COMMAND, N_("interpret is not supported"));
>>> +      return NULL;
>>> +    }
>>> +
>>> +  INIT_IEEE1275_COMMON (&args.common, "interpret", 2, 2);
>>> +  args.len = len;
>>> +  args.method = (grub_ieee1275_cell_t) "alloc-mem";
>>> +
>>> +  if (IEEE1275_CALL_ENTRY_FN (&args) == -1 || args.catch)
>>> +    {
>>> +      grub_error (GRUB_ERR_INVALID_COMMAND, N_("alloc-mem failed"));
>>> +      return NULL;
>>> +    }
>>> +  else
>>> +    return (void *)args.result;
>>> +}
>>> +
>>> +static void *
>>> +ofnet_alloc_netbuf (grub_size_t len)
>>> +{
>>> +  if (grub_ieee1275_test_flag (GRUB_IEEE1275_FLAG_VIRT_TO_REAL_BROKEN))
>>> +    return grub_ieee1275_alloc_mem (len);
>>> +  else
>>> +    return grub_zalloc (len);
>>> +}
>>> +
>>>  static int
>>>  search_net_devices (struct grub_ieee1275_devalias *alias)
>>>  {
>>> @@ -414,39 +456,14 @@ search_net_devices (struct grub_ieee1275_devalias *alias)
>>>
>>>    card->txbufsize = ALIGN_UP (card->mtu, 64) + 256;
>>>
>>> -  if (grub_ieee1275_test_flag (GRUB_IEEE1275_FLAG_VIRT_TO_REAL_BROKEN))
>>> -    {
>>> -      struct alloc_args
>>> -      {
>>> -    struct grub_ieee1275_common_hdr common;
>>> -    grub_ieee1275_cell_t method;
>>> -    grub_ieee1275_cell_t len;
>>> -    grub_ieee1275_cell_t catch;
>>> -    grub_ieee1275_cell_t result;
>>> -      }
>>> -      args;
>>> -      INIT_IEEE1275_COMMON (&args.common, "interpret", 2, 2);
>>> -      args.len = card->txbufsize;
>>> -      args.method = (grub_ieee1275_cell_t) "alloc-mem";
>>> -
>>> -      if (IEEE1275_CALL_ENTRY_FN (&args) == -1
>>> -      || args.catch)
>>> -    {
>>> -      card->txbuf = 0;
>>> -      grub_error (GRUB_ERR_OUT_OF_MEMORY, N_("out of memory"));
>>> -    }
>>> -      else
>>> -    card->txbuf = (void *) args.result;
>>> -    }
>>> -  else
>>> -    card->txbuf = grub_zalloc (card->txbufsize);
>>> +  card->txbuf = ofnet_alloc_netbuf (card->txbufsize);
>>>    if (!card->txbuf)
>>>      {
>>>        grub_free (ofdata->path);
>>>        grub_free (ofdata);
>>>        grub_free (card);
>>>        grub_print_error ();
>>> -      return 0;
>>> +      return 1;
>>
>> Hmmm... This looks like an error...
>
> Look, here is what I see.
>
> The search_net_devices() function is called from grub_ofnet_findcards() as:
>
> grub_ieee1275_devices_iterate (search_net_devices);
>
> The grub_ieee1275_devices_iterate(hook) function is defined in
> grub-core/kern/ieee1275/openfw.c and what it does is basically calling
> the hook for each IEEE1275 device in the tree until:
> a) there are no more devices
> b) the hook returns a value != 1
>
> So if search_net_devices() returns 1 it means that further probing for
> network cards is stopped.
>
> I think that stopping further probes when a memory allocation function
> fails is fine and it aligns with the existing code at the top of the
> function, i.e. handling of the cases when allocating memory for 'card'
> and 'ofdata' fails.
>
> If I'm not mistaken, we may also need to update the block:
>
>   if (need_suffix)
>     ofdata->path = grub_malloc (grub_strlen (alias->path) + sizeof
> (SUFFIX));
>   else
>     ofdata->path = grub_malloc (grub_strlen (alias->path) + 1);
>   if (!ofdata->path)
>     {
>       grub_print_error ();
>       return 0;
>     }
>
> and add a 'return 1' + free some memory there.
>
> As for the other block:
>
>   pprop = (grub_uint8_t *) &prop;
>   if (grub_ieee1275_get_property (devhandle, "mac-address",
>                                   pprop, sizeof(prop), &prop_size)
>       && grub_ieee1275_get_property (devhandle, "local-mac-address",
>                                      pprop, sizeof(prop), &prop_size))
>     {
>       grub_error (GRUB_ERR_IO, "Couldn't retrieve mac address.");
>       grub_print_error ();
>       return 0;
>     }
>
> it seems we need to add free memory procedures here as well, but I'm not
> sure we need to return 1 here.
>
>
>
>>
>> Daniel
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

