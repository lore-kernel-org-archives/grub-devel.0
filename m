Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p537o-0000dj-6q
	for mharc-grub-devel@gnu.org; Tue, 13 Dec 2022 06:07:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangboyang.id@gmail.com>)
 id 1p537j-0000dE-Hm
 for grub-devel@gnu.org; Tue, 13 Dec 2022 06:07:01 -0500
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <zhangboyang.id@gmail.com>)
 id 1p537h-00087U-1x
 for grub-devel@gnu.org; Tue, 13 Dec 2022 06:06:59 -0500
Received: by mail-pf1-x42f.google.com with SMTP id c13so1929335pfp.5
 for <grub-devel@gnu.org>; Tue, 13 Dec 2022 03:06:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to;
 bh=DQAUcA8brYn/7zKvHC/C6IPvJYMk7ekSh+PpByMypMo=;
 b=WLaQouZ1zZDWJqlQB8mHYo7oYzTgzH7CziIKdfV4wTApTqFQ8c0uMmwZUsmh7Gxu09
 ElJWvx5pRmN9Xmi/1z5DeTbdUqicUQGV0YcT7nt/HUCVA0eNYciajoNMparkaqcuQv8o
 SHcvYoHS7G7QpHCb7EVoJJbYU5sdaICg3aWt3viMY5oX5FYYEcne9KZf/rX1g3eXV3fd
 8ocUKy4myxWhboRWrmZWAsU/JKxyHoY1I+3XwTr1Jh0PXO74cKvrhSPz392/O6PA44pX
 riPciFzCB9xXC+oU1NEgaKDdT09HHSSzysxQWR+DktstD0Bxx+retHUlRzMvOrkGrAnC
 Gk3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=DQAUcA8brYn/7zKvHC/C6IPvJYMk7ekSh+PpByMypMo=;
 b=LPXgHi1o8dGLyx9p4sWbDxwETTh2+OvDI1ZKwD5FmSu8Hwknqb+wjxkZgJ1twcAhAl
 1+c7O/N+dn7h9L1z/S6MWU6PHyxS02wPOsoPOC+LCJ2kr6tDtZR59uni+qdhS9dCk5hf
 F+Z4CCvZM3ny2FGOBChqdFMDnnWN+vBg2RkLhUwqJzjB8SIdhnyRQ4RfTjlDHq17J7Vg
 h9PF/RNOML/8Kkq5lafGGBVXlzaqqjylXQyiFrVF5ni8NOBFzn00pufhEk0zi13sBg3P
 9UuH1wIg/lr8SbHGhbkESl8EgLXvhFgVOB3LM/qyBTtr/ti1EmQkZmx/sANU5J7I7juv
 8kZg==
X-Gm-Message-State: ANoB5pm7v1RWrcsizYf1JN3KzXSjLK5Z8CoQiMv5v3Gh5aBc/O5yWE+9
 W4cnsEehEv/ktXsPJDsEYv8=
X-Google-Smtp-Source: AA0mqf46Xdmu9q5tag8PSTQmeT1kmuOnzNuJY4y8dsrxlIslkBgqvLznSXTknRoLMoUojsWxfmzEnw==
X-Received: by 2002:a62:53c5:0:b0:563:cc80:fb66 with SMTP id
 h188-20020a6253c5000000b00563cc80fb66mr18304566pfb.0.1670929614651; 
 Tue, 13 Dec 2022 03:06:54 -0800 (PST)
Received: from [0.0.0.0]
 (ec2-13-113-80-70.ap-northeast-1.compute.amazonaws.com. [13.113.80.70])
 by smtp.gmail.com with ESMTPSA id
 x28-20020aa78f1c000000b0056bc5ad4862sm7458399pfr.28.2022.12.13.03.06.53
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 13 Dec 2022 03:06:54 -0800 (PST)
Message-ID: <11c0f4f4-2b6a-c632-d2b5-7da7c9c8ffd6@gmail.com>
Date: Tue, 13 Dec 2022 19:06:51 +0800
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.5.1
Subject: Re: AW: AW: Adding --set to videoinfo to retrieve current video
 resolution
To: Markus Scholz <scholz@novelsense.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
References: <032301d8de3f$990fe010$cb2fa030$@novelsense.com>
 <20221020173602.ls3hbhtnwhis4mrl@tomti.i.net-space.pl>
 <00f501d8e79b$1073c7c0$315b5740$@novelsense.com>
 <45d8f1f2-9df5-fda8-d003-d61aef4f83e1@gmail.com>
 <00a001d9097d$7dd0d3e0$79727ba0$@novelsense.com>
 <ec2ce3b8-ab81-ac3d-0c92-2d430eeb3b6f@gmail.com>
 <CAHrgMXxYKRVGu9rzACrFRp+_2LL4Br_AAfcpLUL915OmwHNdjA@mail.gmail.com>
Content-Language: en-US
From: Zhang Boyang <zhangboyang.id@gmail.com>
In-Reply-To: <CAHrgMXxYKRVGu9rzACrFRp+_2LL4Br_AAfcpLUL915OmwHNdjA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42f;
 envelope-from=zhangboyang.id@gmail.com; helo=mail-pf1-x42f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 NICE_REPLY_A=-0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 13 Dec 2022 11:07:02 -0000

Hi,

On 2022/12/12 19:09, Markus Scholz wrote:
> Hi,
> 
> thank you again for your reply and explanation. Despite the different
> focus, I am still looking forward to try out your additions.
> 
> Regarding my videoinfo patch I submitted them using git to the mailing
> list. What is the best way forward here?
> 

Maybe the only thing what can do now is wait... If you think the 
maintainers forget you patches, you can resend them like [PATCH RESEND 
1/1] after few days/weeks.

> Since its just a single file and no deep changes maybe the effort is no too
> much... Would you be so kind/able to review them or should I reach out to
> Daniel for this?

I'm not a maintainer of GRUB, so I'm not sure whether I have rights to 
send Reviewed-By tags. Although I think I can give some advice for these 
patches.

I think you can reach out to Daniel if you think these patches are 
forgotten.

> Since I am new to the grub process I am not sure how to get the changes in.

I'm also new to GRUB (and other open source projects).... So please 
forgive me if I said something misleading.

Best Regards,
Zhang Boyang


> 
> Thank you and best
> Markus
> 
> 
> Zhang Boyang <zhangboyang.id@gmail.com> schrieb am Sa., 10. Dez. 2022,
> 12:32:
> 
>> Hi,
>>
>> On 2022/12/6 22:17, Markus Scholz wrote:
>>> Hi Zhang,
>>>
>>> now I need to apologize for my very late reply.. sorry!
>>> I saw that you also went ahead as you said with committing the highdpi
>> patches.
>>>
>>> Anyways, regarding the high DPI question:
>>> until now we have mostly focused on different screen resolutions in our
>> customer offerings and simply chose the font
>>> size based on visual testing. So we did not attempt to solve this
>> "mathematically".
>>>
>>> E.g. right now use:
>>> - x_res >= 1024; bootmenu font ubuntu regular 20 (large theme)
>>> - x_res == 1204; bootmenu font ubuntu regular 17 (medium theme)
>>> - x_res < 1024 & unknown ; bootmenu font ubuntu regular 15 (small theme)
>>>
>>> I don’t know if this helpful for you but that’s the current state we are
>> using to keep
>>> the text readable given different resolutions. Of course, for the
>> different fonts/themes
>>> (small, medium, large) the screens still look different i.e. the user
>> experience is not consistent.
>>> Maybe using your highDPI patch it will become much easier to
>>> make the appearance consistent and more appealing across different
>> screen resolutions.
>>>
>>
>> Thanks for explaining your solution. My font scaling patches can't give
>> user consistent experience, because it only accept integer scaling factors.
>>
>> By the way, Debian CDs use a fixed 800x600 resolution as far as I know,
>> and the user experience is consistent. However, its appearance is blurry
>> and this doesn't work on buggy firmwares which do not allow to switch to
>> 800x600 resolution.
>>
>>> Note that we exclusively use gfxmode for our application, avoiding text
>> mode.
>>> We believe that, for our application, this gives a much more polished
>> and mature look&feel.
>>>
>>
>> Unfortunately my patches only work on gfxterm and there is no support
>> for gfxmenu yet (at least for now).
>>
>> Nevertheless, I think it's good to have both my patches and your
>> patches, because I think we are focusing on different things.
>>
>> Best Regards,
>> Zhang Boyang
>>
>>
>>> Also thank you for your recommendation for the patch submission.
>>> I will attempt to send another reply to this thread with the help of git
>> patch asap.
>>>
>>> Best
>>> Markus
>>>
>>>
>>> -----Ursprüngliche Nachricht-----
>>> Von: grub-devel-bounces+scholz=novelsense.com@gnu.org
>> <grub-devel-bounces+scholz=novelsense.com@gnu.org> Im Auftrag von Zhang
>> Boyang
>>> Gesendet: Montag, 7. November 2022 08:56
>>> An: Markus Scholz <scholz@novelsense.com>; grub-devel@gnu.org
>>> Cc: phcoder@gmail.com; pmenzel@molgen.mpg.de; 'Daniel Kiper' <
>> dkiper@net-space.pl>
>>> Betreff: Re: AW: Adding --set to videoinfo to retrieve current video
>> resolution
>>>
>>> Hi,
>>>
>>> Sorry for late reply... I think my patch is almost independent of
>> Markus's, and it would be good to have both. However, I think there are
>> some point we can share opinions. I'd like to ask your opinions of the
>> mechanism of choosing font size automatically. In my patch (preliminary),
>> it scales Unifont(16x16) M times on a N x 1080p screen, with M =
>> pow(2,ceil(log2(N))), e.g. 2x when (1080p, 2160p], 4x when (2160p, 4320p],
>> 8x when (4320p, 8640p]. This approach seems not good enough, and it might
>> not suitable for custom themes. What's your opinion on this from your
>> perspective? I will probably go back to work on my HiDPI patch after few
>> weeks.
>>>
>>> By the way, if I understand correctly, you patch seems reversed, and
>> your mail client seems corrupted your patch. You might find "git
>> format-patch" and "git send-email" useful :)
>>>
>>> Best Regards,
>>> Zhang Boyang
>>>
>>>
>>> On 2022/10/24 19:23, Markus Scholz wrote:
>>>> Hi all,
>>>>
>>>> * I checked the links by Daniel (thanks for providing).
>>>> * As I understand it Zhangs patches aim to add a high dpi scaling
>>>> feature for the fonts
>>>> * In contrast, the patch I submitted (albeit having a similar
>>>> use-case) adds the possibility for grub "scripts" / config files to
>>>> access & act upon the currently used display resolution
>>>> * for me both things would have their merit and independent use-cases
>>>>
>>>> What is your opinion on having both features?
>>>>
>>>> Besides, I am willing to help progress both features - if someone can
>>>> guide me /give a hint how to proceed best?
>>>>
>>>> Thank you
>>>> Markus
>>>>
>>>>
>>>> -----Ursprüngliche Nachricht-----
>>>> Von: Daniel Kiper <dkiper@net-space.pl>
>>>> Gesendet: Donnerstag, 20. Oktober 2022 19:36
>>>> An: Markus Scholz <scholz@novelsense.com>
>>>> Cc: grub-devel@gnu.org; phcoder@gmail.com; pmenzel@molgen.mpg.de;
>>>> zhangboyang.id@gmail.com
>>>> Betreff: Re: Adding --set to videoinfo to retrieve current video
>>>> resolution
>>>>
>>>> Adding Paul, Vladimir, and Zhang...
>>>>
>>>> On Wed, Oct 12, 2022 at 03:36:13PM +0200, Markus Scholz wrote:
>>>>> Dear Grub Developers,
>>>>>
>>>>> recently we faced the problem the author in this old thread faced:
>>>>> - https://lists.gnu.org/archive/html/grub-devel/2012-10/msg00009.html
>>>>>
>>>>> Ie. our theme wouldn't display properly due to different screen
>>>> resolutions.
>>>>> Hence, I wanted to change specifically the font size of our theme
>>>>> given the current resolution.
>>>>> While the videoinfo module provides info about the current resolution
>>>>> I wasn't able to discover any way to get the info from the booted
>>>>> grub.
>>>>>
>>>>> Following the aforementioned thread, I therefore patched the
>>>>> videoinfo mod to add the ability of a -set switch just like commands
>>>>> like "smbinfo" or "search" have.
>>>>>
>>>>> Ie. the documentation of the videoinfo call could change as follows:
>>>>>
>>>>> Command: videoinfo [--set var | [WxH]xD]
>>>>>
>>>>>        Retrieve available video modes. If --set is given, assign the
>>>>> currently active resolution to var.
>>>>>        If --set is not provided the available video modes are listed.
>>>>>        If resolution is given, show only matching modes.
>>>>>
>>>>> Attached is my patch proposal for the module; I probably made a lot
>>>>> mistakes wrt.
>>>>> coding style and guidelines - please bear with me.
>>>>>
>>>>> I would be grateful regarding feedback what I could do / how I could
>>>>> improve the patch to make it part of grub? If it possible at all with
>>>>> this
>>>> approach?
>>>>
>>>> I think fix for similar problem has been proposed here [1] and I
>>>> commented it here [2]. Sadly it ended in limbo. Could you work with
>>>> Zhang on this issue?
>>>>
>>>> Daniel
>>>>
>>>> [1]
>>>> https://lists.gnu.org/archive/html/grub-devel/2022-06/msg00143.html
>>>> [2]
>>>> https://lists.gnu.org/archive/html/grub-devel/2022-07/msg00027.html
>>>>
>>>>> Thank you for your reply & best,
>>>>> Markus
>>>>>
>>>>> ---
>>>>>
>>>>> --- grub-mod/grub-core/commands/videoinfo.c 2022-10-12
>>>>> 13:30:54.992451000 +0000
>>>>> +++ grub/grub-core/commands/videoinfo.c     2022-10-12
>>>> 13:31:37.715512000 +0000
>>>>> @@ -30,7 +30,6 @@ GRUB_MOD_LICENSE ("GPLv3+");  struct hook_ctx  {
>>>>>       unsigned height, width, depth;
>>>>> -  unsigned char set_variable;
>>>>>       struct grub_video_mode_info *current_mode;  };
>>>>>
>>>>> @@ -39,9 +38,6 @@ hook (const struct grub_video_mode_info  {
>>>>>       struct hook_ctx *ctx = hook_arg;
>>>>>
>>>>> -  if (ctx->set_variable) /* if variable should be set don't print
>>>>> all modes */
>>>>> -    return 0;
>>>>> -
>>>>>       if (ctx->height && ctx->width && (info->width != ctx->width ||
>>>>> info->height != ctx->height))
>>>>>         return 0;
>>>>>
>>>>> @@ -136,40 +132,31 @@ grub_cmd_videoinfo (grub_command_t cmd _
>>>>>       grub_video_adapter_t adapter;
>>>>>       grub_video_driver_id_t id;
>>>>>       struct hook_ctx ctx;
>>>>> -
>>>>> -  ctx.height = ctx.width = ctx.depth = ctx.set_variable = 0;
>>>>> -
>>>>> +
>>>>> +  ctx.height = ctx.width = ctx.depth = 0;
>>>>>       if (argc)
>>>>>         {
>>>>> -      if (argc == 2 && grub_memcmp(args[0], "--set", sizeof ("--set")
>> -
>>>> 1)
>>>>> == 0 )
>>>>> -  ctx.set_variable = 1;
>>>>> -      else
>>>>> -        {
>>>>>           const char *ptr;
>>>>>           ptr = args[0];
>>>>>           ctx.width = grub_strtoul (ptr, &ptr, 0);
>>>>>           if (grub_errno)
>>>>> -  return grub_errno;
>>>>> +   return grub_errno;
>>>>>           if (*ptr != 'x')
>>>>> -  return grub_error (GRUB_ERR_BAD_ARGUMENT,
>>>>> -        N_("invalid video mode specification `%s'"),
>>>>> -        args[0]);
>>>>> +   return grub_error (GRUB_ERR_BAD_ARGUMENT,
>>>>> +                      N_("invalid video mode specification `%s'"),
>>>>> +                      args[0]);
>>>>>           ptr++;
>>>>>           ctx.height = grub_strtoul (ptr, &ptr, 0);
>>>>>           if (grub_errno)
>>>>> -  return grub_errno;
>>>>> +   return grub_errno;
>>>>>           if (*ptr == 'x')
>>>>> -  {
>>>>> -    ptr++;
>>>>> -    ctx.depth = grub_strtoul (ptr, &ptr, 0);
>>>>> -    if (grub_errno)
>>>>> -      return grub_errno;
>>>>> -  }
>>>>> -        }
>>>>> -
>>>>> +   {
>>>>> +     ptr++;
>>>>> +     ctx.depth = grub_strtoul (ptr, &ptr, 0);
>>>>> +     if (grub_errno)
>>>>> +       return grub_errno;
>>>>> +   }
>>>>>         }
>>>>> -
>>>>> -
>>>>>
>>>>>     #ifdef GRUB_MACHINE_PCBIOS
>>>>>       if (grub_strcmp (cmd->name, "vbeinfo") == 0) @@ -177,23 +164,20
>>>>> @@ grub_cmd_videoinfo (grub_command_t cmd _  #endif
>>>>>
>>>>>       id = grub_video_get_driver_id ();
>>>>> -  if (!ctx.set_variable)
>>>>> -    {
>>>>> -grub_puts_ (N_("List of supported video modes:")); -grub_puts_
>>>>> (N_("Legend: mask/position=red/green/blue/reserved"));
>>>>> -    }
>>>>> -
>>>>> +
>>>>> +  grub_puts_ (N_("List of supported video modes:"));  grub_puts_
>>>>> + (N_("Legend: mask/position=red/green/blue/reserved"));
>>>>> +
>>>>>       FOR_VIDEO_ADAPTERS (adapter)
>>>>>       {
>>>>>         struct grub_video_mode_info info;
>>>>>         struct grub_video_edid_info edid_info;
>>>>> -    if (!ctx.set_variable)
>>>>> -  grub_printf_ (N_("Adapter `%s':\n"), adapter->name);
>>>>> +
>>>>> +    grub_printf_ (N_("Adapter `%s':\n"), adapter->name);
>>>>>
>>>>>         if (!adapter->iterate)
>>>>>           {
>>>>> -        if (!ctx.set_variable)
>>>>> -    grub_puts_ (N_("  No info available"));
>>>>> +   grub_puts_ (N_("  No info available"));
>>>>>      continue;
>>>>>           }
>>>>>
>>>>> @@ -202,18 +186,7 @@ grub_puts_ (N_("Legend: mask/position=re
>>>>>         if (adapter->id == id)
>>>>>           {
>>>>>      if (grub_video_get_info (&info) == GRUB_ERR_NONE)
>>>>> -    {
>>>>> -      ctx.current_mode = &info;
>>>>> -      if (ctx.set_variable)
>>>>> -        {
>>>>> -    /* set grub env var to current mode */
>>>>> -    char screen_wxh[20];
>>>>> -    unsigned int width = info.width;
>>>>> -    unsigned int height = info.height;
>>>>> -    grub_snprintf (screen_wxh, 20, "%ux%u", width, height);
>>>>> -    grub_env_set (args[1], screen_wxh);
>>>>> -        }
>>>>> -    }
>>>>> +     ctx.current_mode = &info;
>>>>>      else
>>>>>        /* Don't worry about errors.  */
>>>>>        grub_errno = GRUB_ERR_NONE;
>>>>> @@ -263,26 +236,19 @@ GRUB_MOD_INIT(videoinfo)
>>>>>                             /* TRANSLATORS: "x" has to be entered in,
>>>>>                                like an identifier, so please don't
>>>>>                                use better Unicode codepoints.  */
>>>>> -                          N_("[--set var | [WxH]xD]"),
>>>>> -                          N_("Retrieve available video modes. "
>>>>> -             "--set is given, assign the currently"
>>>>> -             "active resolution to var. If --set "
>>>>> -             "is not provided the available video "
>>>>> -             "modes are listed. If resolution is "
>>>>> -             "given, show only matching modes."));
>>>>> -
>>>>> +                          N_("[WxH[xD]]"),
>>>>> +                          N_("List available video modes. If "
>>>>> +                                "resolution is given show only modes"
>>>>> +                                " matching it."));
>>>>>     #ifdef GRUB_MACHINE_PCBIOS
>>>>>       cmd_vbe = grub_register_command ("vbeinfo", grub_cmd_videoinfo,
>>>>>                                 /* TRANSLATORS: "x" has to be entered
>> in,
>>>>>                                    like an identifier, so please don't
>>>>>                                    use better Unicode codepoints.  */
>>>>> -                              N_("[--set var | [WxH]xD]"),
>>>>> -           N_("Retrieve available video modes. "
>>>>> -           "--set is given, assign the currently"
>>>>> -           "active resolution to var. If --set "
>>>>> -           "is not provided the available video "
>>>>> -           "modes are listed. If resolution is "
>>>>> -           "given, show only matching modes."));
>>>>> +                              N_("[WxH[xD]]"),
>>>>> +                              N_("List available video modes. If "
>>>>> +                                 "resolution is given show only modes"
>>>>> +                                 " matching it."));
>>>>>     #endif
>>>>>     }
>>>>
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>>
> 

