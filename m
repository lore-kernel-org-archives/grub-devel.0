Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iNGeK-00029G-QI
	for mharc-grub-devel@gnu.org; Wed, 23 Oct 2019 09:26:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:46329)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1iNGeH-00027X-GV
 for grub-devel@gnu.org; Wed, 23 Oct 2019 09:26:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1iNGeE-0006zG-4R
 for grub-devel@gnu.org; Wed, 23 Oct 2019 09:25:59 -0400
Received: from mx1.redhat.com ([209.132.183.28]:51206)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1iNGeC-0006yn-QC
 for grub-devel@gnu.org; Wed, 23 Oct 2019 09:25:57 -0400
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71])
 (using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
 (No client certificate requested)
 by mx1.redhat.com (Postfix) with ESMTPS id 4DD5FC04AC69
 for <grub-devel@gnu.org>; Wed, 23 Oct 2019 13:25:55 +0000 (UTC)
Received: by mail-wr1-f71.google.com with SMTP id 7so11029923wrl.2
 for <grub-devel@gnu.org>; Wed, 23 Oct 2019 06:25:55 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=LSZjxrBMXbj5kLL5wDt6d3MsMNaetOtSpzSJ5sSP6yo=;
 b=hLgkyyAUD44gMfjwAVUWTWBmCVeMVFTy6aLjl01pHWTpZ1gPW6BdEEMl5Ek6q9lI9P
 2Tn7ZtMmYT3p3V/mBY7kytvH0qVnmj9UQLnja0Fna9P1amLSz+dDp3BdFX8Xo/id6fq3
 F+zQUsqZYLMnN2101SS8ZASd8oRqNwuUZ7QlWwV4nBgoLkMViQZx67HxgBI+oBTdyb+j
 J9nptVKi8RGyw26d4BQBKR03kgqO79gD/1PhZJgkW30QHqN1yQguMHNySt4iSvJ5Cx3p
 zgT7PsKpKuGup/Dp+Fm7AaOZ30i6vS1ibV7eh2ouDlZHCIy7UaRAkg6aHROaiLazl6zE
 Odjw==
X-Gm-Message-State: APjAAAWmBbntZYob9DdiFbJejasOoMG7XS6BwzkSU7vpS7zgp64JBLhp
 V5appJMSDUA6P/6pnAgBxzolDhBjsFdDcWytq83sVYr84YgxznbxeqEtK8WajQqp+IIK+rZXoqL
 I7VsZnsrh6qo=
X-Received: by 2002:adf:ffc5:: with SMTP id x5mr5766439wrs.93.1571837153994;
 Wed, 23 Oct 2019 06:25:53 -0700 (PDT)
X-Google-Smtp-Source: APXvYqxev1Ikt3+tJLXwCzUM1qe1ZNv1aRKbzas5+Gc2+X1rPrXHkETyJStN1msZpxRfUagC4xPB+g==
X-Received: by 2002:adf:ffc5:: with SMTP id x5mr5766415wrs.93.1571837153695;
 Wed, 23 Oct 2019 06:25:53 -0700 (PDT)
Received: from [192.168.1.13] ([90.168.169.92])
 by smtp.gmail.com with ESMTPSA id n17sm10002612wrt.25.2019.10.23.06.25.52
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 23 Oct 2019 06:25:52 -0700 (PDT)
Subject: Re: [PATCH v3] Add GRUB_DISABLE_UUID
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Peter Jones <pjones@redhat.com>,
 Daniel Kiper <daniel.kiper@oracle.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
References: <20191022084428.5974-1-javierm@redhat.com>
 <20191023085500.7a36kkljuliufsgt@tomti.i.net-space.pl>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <41b85113-85aa-af8b-1e1e-061176684973@redhat.com>
Date: Wed, 23 Oct 2019 15:25:51 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.1.0
MIME-Version: 1.0
In-Reply-To: <20191023085500.7a36kkljuliufsgt@tomti.i.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 209.132.183.28
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 23 Oct 2019 13:26:03 -0000

On 10/23/19 10:55 AM, Daniel Kiper wrote:
> Adding Nicholas...
>

I thought that updated my CC list adding him but that wasn't the case...
 
> On Tue, Oct 22, 2019 at 10:44:28AM +0200, Javier Martinez Canillas wrote:
>> From: Peter Jones <pjones@redhat.com>
>>
>> The grub-mkconfig and 10_linux scripts by default attempt to use a UUID to
>> set the root kernel command line parameter and the $root GRUB environment
>> variable.
>>
>> The former can be disabled by setting the GRUB_DISABLE_LINUX_UUID variable
>> to "true", but there is currently no way to disable the latter.
>>
>> The generated grub config uses the search command with the --fs-uuid option
>> to find the device that has to be set as $root, i.e:
>>
>>  search --no-floppy --fs-uuid --set=root ...
>>
>> This is usually more reliable but in some cases it may not be appropriate,
>> so this patch introduces a new GRUB_DISABLE_UUID variable that can be used
>> to disable searching for the $root device by filesystem UUID.
>>
>> When disabled, the $root device will be set to the value specified in the
>> device.map as found by the grub-probe --target=compatibility_hint option.
>>
>> When setting GRUB_DISABLE_UUID=true, the GRUB_DISABLE_LINUX_UUID and
>> GRUB_DISABLE_LINUX_PARTUUID variables will also be set to "true" unless
>> these have been explicitly set to "false".
>>
>> That way, the GRUB_DISABLE_UUID variable can be used to force using the
>> device names for both GRUB and Linux.
>>
>> Signed-off-by: Peter Jones <pjones@redhat.com>
>> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
>> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> 
> Nicholas, are you OK with that patch right now? If yes and you could
> add your RB that would be perfect.
> 
>> ---
>>
>> Changes in v3:
>> - Make the patch more consistent with the logic in commit 51be3372ec8
>>   ("templates: Update grub script template files").
>> - Add Reviewed-by tag from Daniel Kiper.
>>
>> Changes in v2:
>> - Explain better in the commit message why the GRUB_DISABLE_UUID variable
>>   is needed and the difference with the existing GRUB_DISABLE_LINUX_UUID/
>>   GRUB_DISABLE_LINUX_PARTUUID variables.
>> - Remove logic that disabled setting the root cmdline param to either the
>>   filesystem UUID or partition UUID and instead use the existing variables
>>   to disable this.
>>
>>  docs/grub.texi            |  9 +++++++++
>>  util/grub-mkconfig.in     | 10 ++++++++++
>>  util/grub-mkconfig_lib.in |  4 ++--
>>  3 files changed, 21 insertions(+), 2 deletions(-)
>>
>> diff --git a/docs/grub.texi b/docs/grub.texi
>> index d788efe440f..c25ab7a5fe7 100644
>> --- a/docs/grub.texi
>> +++ b/docs/grub.texi
>> @@ -1441,6 +1441,15 @@ enable the use of partition UUIDs, set this option to @samp{false}.
>>  If this option is set to @samp{true}, disable the generation of recovery
>>  mode menu entries.
>>
>> +@item GRUB_DISABLE_UUID
>> +Normally, @command{grub-mkconfig} will generate menu entries that use
>> +universally-unique identifiers (UUIDs) to identify various filesystems to
>> +search for files.  This is usually more reliable, but in some cases it may
>> +not be appropriate.  To disable this use of UUIDs, set this option to
>> +@samp{true}. Setting this option to @samp{true}, will also set the options
>> +@samp{GRUB_DISABLE_LINUX_UUID} and @samp{GRUB_DISABLE_LINUX_PARTUUID} to
>> +@samp{true}, unless they have been explicilty set to @samp{false}.
>> +
>>  @item GRUB_VIDEO_BACKEND
>>  If graphical video support is required, either because the @samp{gfxterm}
>>  graphical terminal is in use or because @samp{GRUB_GFXPAYLOAD_LINUX} is set,
>> diff --git a/util/grub-mkconfig.in b/util/grub-mkconfig.in
>> index a6ce375ed18..fb7fd4902f4 100644
>> --- a/util/grub-mkconfig.in
>> +++ b/util/grub-mkconfig.in
>> @@ -158,6 +158,15 @@ if test -f ${sysconfdir}/default/grub ; then
>>    . ${sysconfdir}/default/grub
>>  fi
>>
>> +if [ "x${GRUB_DISABLE_UUID}" = "xtrue" ]; then
>> +  if [ -z "${GRUB_DISABLE_LINUX_UUID}" ]; then
>> +    GRUB_DISABLE_LINUX_UUID="true"
>> +  fi
>> +  if [ -z "${GRUB_DISABLE_LINUX_PARTUUID}" ]; then
>> +    GRUB_DISABLE_LINUX_PARTUUID="true"
>> +  fi
>> +fi
>> +
>>  # XXX: should this be deprecated at some point?
>>  if [ "x${GRUB_TERMINAL}" != "x" ] ; then
>>    GRUB_TERMINAL_INPUT="${GRUB_TERMINAL}"
>> @@ -227,6 +236,7 @@ export GRUB_DEFAULT \
>>    GRUB_DISABLE_LINUX_UUID \
>>    GRUB_DISABLE_LINUX_PARTUUID \
>>    GRUB_DISABLE_RECOVERY \
>> +  GRUB_DISABLE_UUID \
> 
> I will move this before GRUB_DISABLE_LINUX_UUID before committing.
> I hope this is not a problem for you.
> 

Yes, I'm OK with that. Thanks.

> Daniel
> 

Best regards,
-- 
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat

