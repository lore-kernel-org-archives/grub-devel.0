Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p4ghQ-0002FW-8f
	for mharc-grub-devel@gnu.org; Mon, 12 Dec 2022 06:10:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scholz@novelsense.com>)
 id 1p4ggs-00023C-Jw
 for grub-devel@gnu.org; Mon, 12 Dec 2022 06:09:48 -0500
Received: from mo4-p00-ob.smtp.rzone.de ([81.169.146.218])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scholz@novelsense.com>)
 id 1p4ggo-0006HF-Fz
 for grub-devel@gnu.org; Mon, 12 Dec 2022 06:09:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1670843376;
 s=strato-dkim-0002; d=novelsense.com;
 h=Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:Cc:Date:
 From:Subject:Sender;
 bh=o6mQ+EwO6xaA426FolqVEcTI0JVjNf621NGhuCAH0Ag=;
 b=OvNAUY7OHbCsigyKwY4DVmXqHOPCOxyxLOUW1p7SqWDoyuBGkaMOXzkQ/wsiMOflbU
 +4BF4Hkkt9TfmjOZWmXVNGM9LCXVejo3xYMA24ZhUl1NnXC7X5MTDX6pVgKJ+Zp/aXHJ
 ECQKuyFePY3iqBy96Tkem3B+PAn5mouu01MXDCDEcczr9+8bx6iE5loHkSKFlI/IVWRm
 XwW7/Wew9R/UVRbDl6A51erVuEHS0naATXpljDoIS1KZMWe2FtjBnQF3NYXFDG0wxSgJ
 BfVLVG/gKILJOBdbl6OW/TdXNATUVRRwAeItYqRF/HoKi+ukIFPkq1F5ajNq5aDWbQzN
 0Y9w==
Authentication-Results: strato.com;
    dkim=none
X-RZG-AUTH: ":P28MekyyW/FuRqQOhYGtJMr0YcvcIev3suY5UMBvBvWNn7e+3B2e7YmK3xpD9sVXkCkcAg=="
X-RZG-CLASS-ID: mo00
Received: from mail-vs1-f41.google.com by smtp.strato.de (RZmta 48.2.1 AUTH)
 with ESMTPSA id m281d2yBCB9aF7V
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
 (Client did not present a certificate) for <grub-devel@gnu.org>;
 Mon, 12 Dec 2022 12:09:36 +0100 (CET)
Received: by mail-vs1-f41.google.com with SMTP id k185so10818610vsc.2
 for <grub-devel@gnu.org>; Mon, 12 Dec 2022 03:09:36 -0800 (PST)
X-Gm-Message-State: ANoB5pk4gIeniKlfFvDCDDA54WFkAxo1ZXtoysQiZ/NTdNT0Z1IB7VbF
 L4aiueXFlScmeQQF0mMbV/97VqYsu6OU24MUuA==
X-Google-Smtp-Source: AA0mqf6aEBrbOwrajzuQSYX0FwrtPht2Ulxo+GDpF6y/YMznwWL16Msey6a8ObP9zgNsmSDKrczpNCAPpy5Lx4pv/1M=
X-Received: by 2002:a05:6102:1354:b0:3b1:3bb4:3d7e with SMTP id
 j20-20020a056102135400b003b13bb43d7emr11964498vsl.8.1670843375771; Mon, 12
 Dec 2022 03:09:35 -0800 (PST)
MIME-Version: 1.0
References: <032301d8de3f$990fe010$cb2fa030$@novelsense.com>
 <20221020173602.ls3hbhtnwhis4mrl@tomti.i.net-space.pl>
 <00f501d8e79b$1073c7c0$315b5740$@novelsense.com>
 <45d8f1f2-9df5-fda8-d003-d61aef4f83e1@gmail.com>
 <00a001d9097d$7dd0d3e0$79727ba0$@novelsense.com>
 <ec2ce3b8-ab81-ac3d-0c92-2d430eeb3b6f@gmail.com>
In-Reply-To: <ec2ce3b8-ab81-ac3d-0c92-2d430eeb3b6f@gmail.com>
From: Markus Scholz <scholz@novelsense.com>
Date: Mon, 12 Dec 2022 12:09:25 +0100
X-Gmail-Original-Message-ID: <CAHrgMXxYKRVGu9rzACrFRp+_2LL4Br_AAfcpLUL915OmwHNdjA@mail.gmail.com>
Message-ID: <CAHrgMXxYKRVGu9rzACrFRp+_2LL4Br_AAfcpLUL915OmwHNdjA@mail.gmail.com>
Subject: Re: AW: AW: Adding --set to videoinfo to retrieve current video
 resolution
To: Zhang Boyang <zhangboyang.id@gmail.com>
Cc: Markus Scholz <scholz@novelsense.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000e3665005ef9f89ee"
Received-SPF: none client-ip=81.169.146.218;
 envelope-from=scholz@novelsense.com; helo=mo4-p00-ob.smtp.rzone.de
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_PASS=-0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 12 Dec 2022 11:09:53 -0000

--000000000000e3665005ef9f89ee
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

thank you again for your reply and explanation. Despite the different
focus, I am still looking forward to try out your additions.

Regarding my videoinfo patch I submitted them using git to the mailing
list. What is the best way forward here?

Since its just a single file and no deep changes maybe the effort is no too
much... Would you be so kind/able to review them or should I reach out to
Daniel for this?
Since I am new to the grub process I am not sure how to get the changes in.

Thank you and best
Markus


Zhang Boyang <zhangboyang.id@gmail.com> schrieb am Sa., 10. Dez. 2022,
12:32:

> Hi,
>
> On 2022/12/6 22:17, Markus Scholz wrote:
> > Hi Zhang,
> >
> > now I need to apologize for my very late reply.. sorry!
> > I saw that you also went ahead as you said with committing the highdpi
> patches.
> >
> > Anyways, regarding the high DPI question:
> > until now we have mostly focused on different screen resolutions in our
> customer offerings and simply chose the font
> > size based on visual testing. So we did not attempt to solve this
> "mathematically".
> >
> > E.g. right now use:
> > - x_res >=3D 1024; bootmenu font ubuntu regular 20 (large theme)
> > - x_res =3D=3D 1204; bootmenu font ubuntu regular 17 (medium theme)
> > - x_res < 1024 & unknown ; bootmenu font ubuntu regular 15 (small theme=
)
> >
> > I don=E2=80=99t know if this helpful for you but that=E2=80=99s the cur=
rent state we are
> using to keep
> > the text readable given different resolutions. Of course, for the
> different fonts/themes
> > (small, medium, large) the screens still look different i.e. the user
> experience is not consistent.
> > Maybe using your highDPI patch it will become much easier to
> > make the appearance consistent and more appealing across different
> screen resolutions.
> >
>
> Thanks for explaining your solution. My font scaling patches can't give
> user consistent experience, because it only accept integer scaling factor=
s.
>
> By the way, Debian CDs use a fixed 800x600 resolution as far as I know,
> and the user experience is consistent. However, its appearance is blurry
> and this doesn't work on buggy firmwares which do not allow to switch to
> 800x600 resolution.
>
> > Note that we exclusively use gfxmode for our application, avoiding text
> mode.
> > We believe that, for our application, this gives a much more polished
> and mature look&feel.
> >
>
> Unfortunately my patches only work on gfxterm and there is no support
> for gfxmenu yet (at least for now).
>
> Nevertheless, I think it's good to have both my patches and your
> patches, because I think we are focusing on different things.
>
> Best Regards,
> Zhang Boyang
>
>
> > Also thank you for your recommendation for the patch submission.
> > I will attempt to send another reply to this thread with the help of gi=
t
> patch asap.
> >
> > Best
> > Markus
> >
> >
> > -----Urspr=C3=BCngliche Nachricht-----
> > Von: grub-devel-bounces+scholz=3Dnovelsense.com@gnu.org
> <grub-devel-bounces+scholz=3Dnovelsense.com@gnu.org> Im Auftrag von Zhang
> Boyang
> > Gesendet: Montag, 7. November 2022 08:56
> > An: Markus Scholz <scholz@novelsense.com>; grub-devel@gnu.org
> > Cc: phcoder@gmail.com; pmenzel@molgen.mpg.de; 'Daniel Kiper' <
> dkiper@net-space.pl>
> > Betreff: Re: AW: Adding --set to videoinfo to retrieve current video
> resolution
> >
> > Hi,
> >
> > Sorry for late reply... I think my patch is almost independent of
> Markus's, and it would be good to have both. However, I think there are
> some point we can share opinions. I'd like to ask your opinions of the
> mechanism of choosing font size automatically. In my patch (preliminary),
> it scales Unifont(16x16) M times on a N x 1080p screen, with M =3D
> pow(2,ceil(log2(N))), e.g. 2x when (1080p, 2160p], 4x when (2160p, 4320p]=
,
> 8x when (4320p, 8640p]. This approach seems not good enough, and it might
> not suitable for custom themes. What's your opinion on this from your
> perspective? I will probably go back to work on my HiDPI patch after few
> weeks.
> >
> > By the way, if I understand correctly, you patch seems reversed, and
> your mail client seems corrupted your patch. You might find "git
> format-patch" and "git send-email" useful :)
> >
> > Best Regards,
> > Zhang Boyang
> >
> >
> > On 2022/10/24 19:23, Markus Scholz wrote:
> >> Hi all,
> >>
> >> * I checked the links by Daniel (thanks for providing).
> >> * As I understand it Zhangs patches aim to add a high dpi scaling
> >> feature for the fonts
> >> * In contrast, the patch I submitted (albeit having a similar
> >> use-case) adds the possibility for grub "scripts" / config files to
> >> access & act upon the currently used display resolution
> >> * for me both things would have their merit and independent use-cases
> >>
> >> What is your opinion on having both features?
> >>
> >> Besides, I am willing to help progress both features - if someone can
> >> guide me /give a hint how to proceed best?
> >>
> >> Thank you
> >> Markus
> >>
> >>
> >> -----Urspr=C3=BCngliche Nachricht-----
> >> Von: Daniel Kiper <dkiper@net-space.pl>
> >> Gesendet: Donnerstag, 20. Oktober 2022 19:36
> >> An: Markus Scholz <scholz@novelsense.com>
> >> Cc: grub-devel@gnu.org; phcoder@gmail.com; pmenzel@molgen.mpg.de;
> >> zhangboyang.id@gmail.com
> >> Betreff: Re: Adding --set to videoinfo to retrieve current video
> >> resolution
> >>
> >> Adding Paul, Vladimir, and Zhang...
> >>
> >> On Wed, Oct 12, 2022 at 03:36:13PM +0200, Markus Scholz wrote:
> >>> Dear Grub Developers,
> >>>
> >>> recently we faced the problem the author in this old thread faced:
> >>> - https://lists.gnu.org/archive/html/grub-devel/2012-10/msg00009.html
> >>>
> >>> Ie. our theme wouldn't display properly due to different screen
> >> resolutions.
> >>> Hence, I wanted to change specifically the font size of our theme
> >>> given the current resolution.
> >>> While the videoinfo module provides info about the current resolution
> >>> I wasn't able to discover any way to get the info from the booted
> >>> grub.
> >>>
> >>> Following the aforementioned thread, I therefore patched the
> >>> videoinfo mod to add the ability of a -set switch just like commands
> >>> like "smbinfo" or "search" have.
> >>>
> >>> Ie. the documentation of the videoinfo call could change as follows:
> >>>
> >>> Command: videoinfo [--set var | [WxH]xD]
> >>>
> >>>       Retrieve available video modes. If --set is given, assign the
> >>> currently active resolution to var.
> >>>       If --set is not provided the available video modes are listed.
> >>>       If resolution is given, show only matching modes.
> >>>
> >>> Attached is my patch proposal for the module; I probably made a lot
> >>> mistakes wrt.
> >>> coding style and guidelines - please bear with me.
> >>>
> >>> I would be grateful regarding feedback what I could do / how I could
> >>> improve the patch to make it part of grub? If it possible at all with
> >>> this
> >> approach?
> >>
> >> I think fix for similar problem has been proposed here [1] and I
> >> commented it here [2]. Sadly it ended in limbo. Could you work with
> >> Zhang on this issue?
> >>
> >> Daniel
> >>
> >> [1]
> >> https://lists.gnu.org/archive/html/grub-devel/2022-06/msg00143.html
> >> [2]
> >> https://lists.gnu.org/archive/html/grub-devel/2022-07/msg00027.html
> >>
> >>> Thank you for your reply & best,
> >>> Markus
> >>>
> >>> ---
> >>>
> >>> --- grub-mod/grub-core/commands/videoinfo.c 2022-10-12
> >>> 13:30:54.992451000 +0000
> >>> +++ grub/grub-core/commands/videoinfo.c     2022-10-12
> >> 13:31:37.715512000 +0000
> >>> @@ -30,7 +30,6 @@ GRUB_MOD_LICENSE ("GPLv3+");  struct hook_ctx  {
> >>>      unsigned height, width, depth;
> >>> -  unsigned char set_variable;
> >>>      struct grub_video_mode_info *current_mode;  };
> >>>
> >>> @@ -39,9 +38,6 @@ hook (const struct grub_video_mode_info  {
> >>>      struct hook_ctx *ctx =3D hook_arg;
> >>>
> >>> -  if (ctx->set_variable) /* if variable should be set don't print
> >>> all modes */
> >>> -    return 0;
> >>> -
> >>>      if (ctx->height && ctx->width && (info->width !=3D ctx->width ||
> >>> info->height !=3D ctx->height))
> >>>        return 0;
> >>>
> >>> @@ -136,40 +132,31 @@ grub_cmd_videoinfo (grub_command_t cmd _
> >>>      grub_video_adapter_t adapter;
> >>>      grub_video_driver_id_t id;
> >>>      struct hook_ctx ctx;
> >>> -
> >>> -  ctx.height =3D ctx.width =3D ctx.depth =3D ctx.set_variable =3D 0;
> >>> -
> >>> +
> >>> +  ctx.height =3D ctx.width =3D ctx.depth =3D 0;
> >>>      if (argc)
> >>>        {
> >>> -      if (argc =3D=3D 2 && grub_memcmp(args[0], "--set", sizeof ("--=
set")
> -
> >> 1)
> >>> =3D=3D 0 )
> >>> -  ctx.set_variable =3D 1;
> >>> -      else
> >>> -        {
> >>>          const char *ptr;
> >>>          ptr =3D args[0];
> >>>          ctx.width =3D grub_strtoul (ptr, &ptr, 0);
> >>>          if (grub_errno)
> >>> -  return grub_errno;
> >>> +   return grub_errno;
> >>>          if (*ptr !=3D 'x')
> >>> -  return grub_error (GRUB_ERR_BAD_ARGUMENT,
> >>> -        N_("invalid video mode specification `%s'"),
> >>> -        args[0]);
> >>> +   return grub_error (GRUB_ERR_BAD_ARGUMENT,
> >>> +                      N_("invalid video mode specification `%s'"),
> >>> +                      args[0]);
> >>>          ptr++;
> >>>          ctx.height =3D grub_strtoul (ptr, &ptr, 0);
> >>>          if (grub_errno)
> >>> -  return grub_errno;
> >>> +   return grub_errno;
> >>>          if (*ptr =3D=3D 'x')
> >>> -  {
> >>> -    ptr++;
> >>> -    ctx.depth =3D grub_strtoul (ptr, &ptr, 0);
> >>> -    if (grub_errno)
> >>> -      return grub_errno;
> >>> -  }
> >>> -        }
> >>> -
> >>> +   {
> >>> +     ptr++;
> >>> +     ctx.depth =3D grub_strtoul (ptr, &ptr, 0);
> >>> +     if (grub_errno)
> >>> +       return grub_errno;
> >>> +   }
> >>>        }
> >>> -
> >>> -
> >>>
> >>>    #ifdef GRUB_MACHINE_PCBIOS
> >>>      if (grub_strcmp (cmd->name, "vbeinfo") =3D=3D 0) @@ -177,23 +164=
,20
> >>> @@ grub_cmd_videoinfo (grub_command_t cmd _  #endif
> >>>
> >>>      id =3D grub_video_get_driver_id ();
> >>> -  if (!ctx.set_variable)
> >>> -    {
> >>> -grub_puts_ (N_("List of supported video modes:")); -grub_puts_
> >>> (N_("Legend: mask/position=3Dred/green/blue/reserved"));
> >>> -    }
> >>> -
> >>> +
> >>> +  grub_puts_ (N_("List of supported video modes:"));  grub_puts_
> >>> + (N_("Legend: mask/position=3Dred/green/blue/reserved"));
> >>> +
> >>>      FOR_VIDEO_ADAPTERS (adapter)
> >>>      {
> >>>        struct grub_video_mode_info info;
> >>>        struct grub_video_edid_info edid_info;
> >>> -    if (!ctx.set_variable)
> >>> -  grub_printf_ (N_("Adapter `%s':\n"), adapter->name);
> >>> +
> >>> +    grub_printf_ (N_("Adapter `%s':\n"), adapter->name);
> >>>
> >>>        if (!adapter->iterate)
> >>>          {
> >>> -        if (!ctx.set_variable)
> >>> -    grub_puts_ (N_("  No info available"));
> >>> +   grub_puts_ (N_("  No info available"));
> >>>     continue;
> >>>          }
> >>>
> >>> @@ -202,18 +186,7 @@ grub_puts_ (N_("Legend: mask/position=3Dre
> >>>        if (adapter->id =3D=3D id)
> >>>          {
> >>>     if (grub_video_get_info (&info) =3D=3D GRUB_ERR_NONE)
> >>> -    {
> >>> -      ctx.current_mode =3D &info;
> >>> -      if (ctx.set_variable)
> >>> -        {
> >>> -    /* set grub env var to current mode */
> >>> -    char screen_wxh[20];
> >>> -    unsigned int width =3D info.width;
> >>> -    unsigned int height =3D info.height;
> >>> -    grub_snprintf (screen_wxh, 20, "%ux%u", width, height);
> >>> -    grub_env_set (args[1], screen_wxh);
> >>> -        }
> >>> -    }
> >>> +     ctx.current_mode =3D &info;
> >>>     else
> >>>       /* Don't worry about errors.  */
> >>>       grub_errno =3D GRUB_ERR_NONE;
> >>> @@ -263,26 +236,19 @@ GRUB_MOD_INIT(videoinfo)
> >>>                            /* TRANSLATORS: "x" has to be entered in,
> >>>                               like an identifier, so please don't
> >>>                               use better Unicode codepoints.  */
> >>> -                          N_("[--set var | [WxH]xD]"),
> >>> -                          N_("Retrieve available video modes. "
> >>> -             "--set is given, assign the currently"
> >>> -             "active resolution to var. If --set "
> >>> -             "is not provided the available video "
> >>> -             "modes are listed. If resolution is "
> >>> -             "given, show only matching modes."));
> >>> -
> >>> +                          N_("[WxH[xD]]"),
> >>> +                          N_("List available video modes. If "
> >>> +                                "resolution is given show only modes=
"
> >>> +                                " matching it."));
> >>>    #ifdef GRUB_MACHINE_PCBIOS
> >>>      cmd_vbe =3D grub_register_command ("vbeinfo", grub_cmd_videoinfo=
,
> >>>                                /* TRANSLATORS: "x" has to be entered
> in,
> >>>                                   like an identifier, so please don't
> >>>                                   use better Unicode codepoints.  */
> >>> -                              N_("[--set var | [WxH]xD]"),
> >>> -           N_("Retrieve available video modes. "
> >>> -           "--set is given, assign the currently"
> >>> -           "active resolution to var. If --set "
> >>> -           "is not provided the available video "
> >>> -           "modes are listed. If resolution is "
> >>> -           "given, show only matching modes."));
> >>> +                              N_("[WxH[xD]]"),
> >>> +                              N_("List available video modes. If "
> >>> +                                 "resolution is given show only mode=
s"
> >>> +                                 " matching it."));
> >>>    #endif
> >>>    }
> >>
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >
>

--000000000000e3665005ef9f89ee
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>Hi,=C2=A0</div><div dir=3D"auto"><br></div><div dir=
=3D"auto">thank you again for your reply and explanation. Despite the diffe=
rent focus, I am still looking forward to try out your additions.=C2=A0</di=
v><div dir=3D"auto"><br></div><div dir=3D"auto">Regarding my videoinfo patc=
h I submitted them using git to the mailing list. What is the best way forw=
ard here?</div><div dir=3D"auto"><br></div><div dir=3D"auto">Since its just=
 a single file and no deep changes maybe the effort is no too much... Would=
 you be so kind/able to review them or should I reach out to Daniel for thi=
s?=C2=A0</div><div dir=3D"auto">Since I am new to the grub process I am not=
 sure how to get the changes in.=C2=A0</div><div dir=3D"auto"><br></div><di=
v dir=3D"auto">Thank you and best</div><div dir=3D"auto">Markus=C2=A0</div>=
<div dir=3D"auto"><br></div><div dir=3D"auto"><br><div class=3D"gmail_quote=
" dir=3D"auto"><div dir=3D"ltr" class=3D"gmail_attr">Zhang Boyang &lt;<a hr=
ef=3D"mailto:zhangboyang.id@gmail.com">zhangboyang.id@gmail.com</a>&gt; sch=
rieb am Sa., 10. Dez. 2022, 12:32:<br></div><blockquote class=3D"gmail_quot=
e" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">=
Hi,<br>
<br>
On 2022/12/6 22:17, Markus Scholz wrote:<br>
&gt; Hi Zhang,<br>
&gt; <br>
&gt; now I need to apologize for my very late reply.. sorry!<br>
&gt; I saw that you also went ahead as you said with committing the highdpi=
 patches.<br>
&gt; <br>
&gt; Anyways, regarding the high DPI question:<br>
&gt; until now we have mostly focused on different screen resolutions in ou=
r customer offerings and simply chose the font<br>
&gt; size based on visual testing. So we did not attempt to solve this &quo=
t;mathematically&quot;.<br>
&gt; <br>
&gt; E.g. right now use:<br>
&gt; - x_res &gt;=3D 1024; bootmenu font ubuntu regular 20 (large theme)<br=
>
&gt; - x_res =3D=3D 1204; bootmenu font ubuntu regular 17 (medium theme)<br=
>
&gt; - x_res &lt; 1024 &amp; unknown ; bootmenu font ubuntu regular 15 (sma=
ll theme)<br>
&gt; <br>
&gt; I don=E2=80=99t know if this helpful for you but that=E2=80=99s the cu=
rrent state we are using to keep<br>
&gt; the text readable given different resolutions. Of course, for the diff=
erent fonts/themes<br>
&gt; (small, medium, large) the screens still look different i.e. the user =
experience is not consistent.<br>
&gt; Maybe using your highDPI patch it will become much easier to<br>
&gt; make the appearance consistent and more appealing across different scr=
een resolutions.<br>
&gt; <br>
<br>
Thanks for explaining your solution. My font scaling patches can&#39;t give=
 <br>
user consistent experience, because it only accept integer scaling factors.=
<br>
<br>
By the way, Debian CDs use a fixed 800x600 resolution as far as I know, <br=
>
and the user experience is consistent. However, its appearance is blurry <b=
r>
and this doesn&#39;t work on buggy firmwares which do not allow to switch t=
o <br>
800x600 resolution.<br>
<br>
&gt; Note that we exclusively use gfxmode for our application, avoiding tex=
t mode.<br>
&gt; We believe that, for our application, this gives a much more polished =
and mature look&amp;feel.<br>
&gt; <br>
<br>
Unfortunately my patches only work on gfxterm and there is no support <br>
for gfxmenu yet (at least for now).<br>
<br>
Nevertheless, I think it&#39;s good to have both my patches and your <br>
patches, because I think we are focusing on different things.<br>
<br>
Best Regards,<br>
Zhang Boyang<br>
<br>
<br>
&gt; Also thank you for your recommendation for the patch submission.<br>
&gt; I will attempt to send another reply to this thread with the help of g=
it patch asap.<br>
&gt; <br>
&gt; Best<br>
&gt; Markus<br>
&gt; <br>
&gt; <br>
&gt; -----Urspr=C3=BCngliche Nachricht-----<br>
&gt; Von: grub-devel-bounces+scholz=3D<a href=3D"mailto:novelsense.com@gnu.=
org" target=3D"_blank" rel=3D"noreferrer">novelsense.com@gnu.org</a> &lt;gr=
ub-devel-bounces+scholz=3D<a href=3D"mailto:novelsense.com@gnu.org" target=
=3D"_blank" rel=3D"noreferrer">novelsense.com@gnu.org</a>&gt; Im Auftrag vo=
n Zhang Boyang<br>
&gt; Gesendet: Montag, 7. November 2022 08:56<br>
&gt; An: Markus Scholz &lt;<a href=3D"mailto:scholz@novelsense.com" target=
=3D"_blank" rel=3D"noreferrer">scholz@novelsense.com</a>&gt;; <a href=3D"ma=
ilto:grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">grub-devel@gn=
u.org</a><br>
&gt; Cc: <a href=3D"mailto:phcoder@gmail.com" target=3D"_blank" rel=3D"nore=
ferrer">phcoder@gmail.com</a>; <a href=3D"mailto:pmenzel@molgen.mpg.de" tar=
get=3D"_blank" rel=3D"noreferrer">pmenzel@molgen.mpg.de</a>; &#39;Daniel Ki=
per&#39; &lt;<a href=3D"mailto:dkiper@net-space.pl" target=3D"_blank" rel=
=3D"noreferrer">dkiper@net-space.pl</a>&gt;<br>
&gt; Betreff: Re: AW: Adding --set to videoinfo to retrieve current video r=
esolution<br>
&gt; <br>
&gt; Hi,<br>
&gt; <br>
&gt; Sorry for late reply... I think my patch is almost independent of Mark=
us&#39;s, and it would be good to have both. However, I think there are som=
e point we can share opinions. I&#39;d like to ask your opinions of the mec=
hanism of choosing font size automatically. In my patch (preliminary), it s=
cales Unifont(16x16) M times on a N x 1080p screen, with M =3D pow(2,ceil(l=
og2(N))), e.g. 2x when (1080p, 2160p], 4x when (2160p, 4320p], 8x when (432=
0p, 8640p]. This approach seems not good enough, and it might not suitable =
for custom themes. What&#39;s your opinion on this from your perspective? I=
 will probably go back to work on my HiDPI patch after few weeks.<br>
&gt; <br>
&gt; By the way, if I understand correctly, you patch seems reversed, and y=
our mail client seems corrupted your patch. You might find &quot;git format=
-patch&quot; and &quot;git send-email&quot; useful :)<br>
&gt; <br>
&gt; Best Regards,<br>
&gt; Zhang Boyang<br>
&gt; <br>
&gt; <br>
&gt; On 2022/10/24 19:23, Markus Scholz wrote:<br>
&gt;&gt; Hi all,<br>
&gt;&gt;<br>
&gt;&gt; * I checked the links by Daniel (thanks for providing).<br>
&gt;&gt; * As I understand it Zhangs patches aim to add a high dpi scaling<=
br>
&gt;&gt; feature for the fonts<br>
&gt;&gt; * In contrast, the patch I submitted (albeit having a similar<br>
&gt;&gt; use-case) adds the possibility for grub &quot;scripts&quot; / conf=
ig files to<br>
&gt;&gt; access &amp; act upon the currently used display resolution<br>
&gt;&gt; * for me both things would have their merit and independent use-ca=
ses<br>
&gt;&gt;<br>
&gt;&gt; What is your opinion on having both features?<br>
&gt;&gt;<br>
&gt;&gt; Besides, I am willing to help progress both features - if someone =
can<br>
&gt;&gt; guide me /give a hint how to proceed best?<br>
&gt;&gt;<br>
&gt;&gt; Thank you<br>
&gt;&gt; Markus<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; -----Urspr=C3=BCngliche Nachricht-----<br>
&gt;&gt; Von: Daniel Kiper &lt;<a href=3D"mailto:dkiper@net-space.pl" targe=
t=3D"_blank" rel=3D"noreferrer">dkiper@net-space.pl</a>&gt;<br>
&gt;&gt; Gesendet: Donnerstag, 20. Oktober 2022 19:36<br>
&gt;&gt; An: Markus Scholz &lt;<a href=3D"mailto:scholz@novelsense.com" tar=
get=3D"_blank" rel=3D"noreferrer">scholz@novelsense.com</a>&gt;<br>
&gt;&gt; Cc: <a href=3D"mailto:grub-devel@gnu.org" target=3D"_blank" rel=3D=
"noreferrer">grub-devel@gnu.org</a>; <a href=3D"mailto:phcoder@gmail.com" t=
arget=3D"_blank" rel=3D"noreferrer">phcoder@gmail.com</a>; <a href=3D"mailt=
o:pmenzel@molgen.mpg.de" target=3D"_blank" rel=3D"noreferrer">pmenzel@molge=
n.mpg.de</a>;<br>
&gt;&gt; <a href=3D"mailto:zhangboyang.id@gmail.com" target=3D"_blank" rel=
=3D"noreferrer">zhangboyang.id@gmail.com</a><br>
&gt;&gt; Betreff: Re: Adding --set to videoinfo to retrieve current video<b=
r>
&gt;&gt; resolution<br>
&gt;&gt;<br>
&gt;&gt; Adding Paul, Vladimir, and Zhang...<br>
&gt;&gt;<br>
&gt;&gt; On Wed, Oct 12, 2022 at 03:36:13PM +0200, Markus Scholz wrote:<br>
&gt;&gt;&gt; Dear Grub Developers,<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; recently we faced the problem the author in this old thread fa=
ced:<br>
&gt;&gt;&gt; - <a href=3D"https://lists.gnu.org/archive/html/grub-devel/201=
2-10/msg00009.html" rel=3D"noreferrer noreferrer" target=3D"_blank">https:/=
/lists.gnu.org/archive/html/grub-devel/2012-10/msg00009.html</a><br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; Ie. our theme wouldn&#39;t display properly due to different s=
creen<br>
&gt;&gt; resolutions.<br>
&gt;&gt;&gt; Hence, I wanted to change specifically the font size of our th=
eme<br>
&gt;&gt;&gt; given the current resolution.<br>
&gt;&gt;&gt; While the videoinfo module provides info about the current res=
olution<br>
&gt;&gt;&gt; I wasn&#39;t able to discover any way to get the info from the=
 booted<br>
&gt;&gt;&gt; grub.<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; Following the aforementioned thread, I therefore patched the<b=
r>
&gt;&gt;&gt; videoinfo mod to add the ability of a -set switch just like co=
mmands<br>
&gt;&gt;&gt; like &quot;smbinfo&quot; or &quot;search&quot; have.<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; Ie. the documentation of the videoinfo call could change as fo=
llows:<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; Command: videoinfo [--set var | [WxH]xD]<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0Retrieve available video modes. If -=
-set is given, assign the<br>
&gt;&gt;&gt; currently active resolution to var.<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0If --set is not provided the availab=
le video modes are listed.<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0If resolution is given, show only ma=
tching modes.<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; Attached is my patch proposal for the module; I probably made =
a lot<br>
&gt;&gt;&gt; mistakes wrt.<br>
&gt;&gt;&gt; coding style and guidelines - please bear with me.<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; I would be grateful regarding feedback what I could do / how I=
 could<br>
&gt;&gt;&gt; improve the patch to make it part of grub? If it possible at a=
ll with<br>
&gt;&gt;&gt; this<br>
&gt;&gt; approach?<br>
&gt;&gt;<br>
&gt;&gt; I think fix for similar problem has been proposed here [1] and I<b=
r>
&gt;&gt; commented it here [2]. Sadly it ended in limbo. Could you work wit=
h<br>
&gt;&gt; Zhang on this issue?<br>
&gt;&gt;<br>
&gt;&gt; Daniel<br>
&gt;&gt;<br>
&gt;&gt; [1]<br>
&gt;&gt; <a href=3D"https://lists.gnu.org/archive/html/grub-devel/2022-06/m=
sg00143.html" rel=3D"noreferrer noreferrer" target=3D"_blank">https://lists=
.gnu.org/archive/html/grub-devel/2022-06/msg00143.html</a><br>
&gt;&gt; [2]<br>
&gt;&gt; <a href=3D"https://lists.gnu.org/archive/html/grub-devel/2022-07/m=
sg00027.html" rel=3D"noreferrer noreferrer" target=3D"_blank">https://lists=
.gnu.org/archive/html/grub-devel/2022-07/msg00027.html</a><br>
&gt;&gt;<br>
&gt;&gt;&gt; Thank you for your reply &amp; best,<br>
&gt;&gt;&gt; Markus<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; ---<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; --- grub-mod/grub-core/commands/videoinfo.c 2022-10-12<br>
&gt;&gt;&gt; 13:30:54.992451000 +0000<br>
&gt;&gt;&gt; +++ grub/grub-core/commands/videoinfo.c=C2=A0 =C2=A0 =C2=A0202=
2-10-12<br>
&gt;&gt; 13:31:37.715512000 +0000<br>
&gt;&gt;&gt; @@ -30,7 +30,6 @@ GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);=C2=A0=
 struct hook_ctx=C2=A0 {<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 unsigned height, width, depth;<br>
&gt;&gt;&gt; -=C2=A0 unsigned char set_variable;<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 struct grub_video_mode_info *current_mode;=
=C2=A0 };<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; @@ -39,9 +38,6 @@ hook (const struct grub_video_mode_info=C2=
=A0 {<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 struct hook_ctx *ctx =3D hook_arg;<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; -=C2=A0 if (ctx-&gt;set_variable) /* if variable should be set=
 don&#39;t print<br>
&gt;&gt;&gt; all modes */<br>
&gt;&gt;&gt; -=C2=A0 =C2=A0 return 0;<br>
&gt;&gt;&gt; -<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 if (ctx-&gt;height &amp;&amp; ctx-&gt;widt=
h &amp;&amp; (info-&gt;width !=3D ctx-&gt;width ||<br>
&gt;&gt;&gt; info-&gt;height !=3D ctx-&gt;height))<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 return 0;<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; @@ -136,40 +132,31 @@ grub_cmd_videoinfo (grub_command_t cmd _=
<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 grub_video_adapter_t adapter;<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 grub_video_driver_id_t id;<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 struct hook_ctx ctx;<br>
&gt;&gt;&gt; -<br>
&gt;&gt;&gt; -=C2=A0 ctx.height =3D ctx.width =3D ctx.depth =3D ctx.set_var=
iable =3D 0;<br>
&gt;&gt;&gt; -<br>
&gt;&gt;&gt; +<br>
&gt;&gt;&gt; +=C2=A0 ctx.height =3D ctx.width =3D ctx.depth =3D 0;<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 if (argc)<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
&gt;&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 if (argc =3D=3D 2 &amp;&amp; grub_memcmp=
(args[0], &quot;--set&quot;, sizeof (&quot;--set&quot;) -<br>
&gt;&gt; 1)<br>
&gt;&gt;&gt; =3D=3D 0 )<br>
&gt;&gt;&gt; -=C2=A0 ctx.set_variable =3D 1;<br>
&gt;&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 else<br>
&gt;&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const char *ptr;<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ptr =3D args[0];<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ctx.width =3D grub_strtoul (=
ptr, &amp;ptr, 0);<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (grub_errno)<br>
&gt;&gt;&gt; -=C2=A0 return grub_errno;<br>
&gt;&gt;&gt; +=C2=A0 =C2=A0return grub_errno;<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (*ptr !=3D &#39;x&#39;)<b=
r>
&gt;&gt;&gt; -=C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT,<br>
&gt;&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 N_(&quot;invalid video mode speci=
fication `%s&#39;&quot;),<br>
&gt;&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 args[0]);<br>
&gt;&gt;&gt; +=C2=A0 =C2=A0return grub_error (GRUB_ERR_BAD_ARGUMENT,<br>
&gt;&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 N_(&quot;invalid video mode specification `%s&#39;&quot;)=
,<br>
&gt;&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 args[0]);<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ptr++;<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ctx.height =3D grub_strtoul =
(ptr, &amp;ptr, 0);<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (grub_errno)<br>
&gt;&gt;&gt; -=C2=A0 return grub_errno;<br>
&gt;&gt;&gt; +=C2=A0 =C2=A0return grub_errno;<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (*ptr =3D=3D &#39;x&#39;)=
<br>
&gt;&gt;&gt; -=C2=A0 {<br>
&gt;&gt;&gt; -=C2=A0 =C2=A0 ptr++;<br>
&gt;&gt;&gt; -=C2=A0 =C2=A0 ctx.depth =3D grub_strtoul (ptr, &amp;ptr, 0);<=
br>
&gt;&gt;&gt; -=C2=A0 =C2=A0 if (grub_errno)<br>
&gt;&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 return grub_errno;<br>
&gt;&gt;&gt; -=C2=A0 }<br>
&gt;&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
&gt;&gt;&gt; -<br>
&gt;&gt;&gt; +=C2=A0 =C2=A0{<br>
&gt;&gt;&gt; +=C2=A0 =C2=A0 =C2=A0ptr++;<br>
&gt;&gt;&gt; +=C2=A0 =C2=A0 =C2=A0ctx.depth =3D grub_strtoul (ptr, &amp;ptr=
, 0);<br>
&gt;&gt;&gt; +=C2=A0 =C2=A0 =C2=A0if (grub_errno)<br>
&gt;&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_errno;<br>
&gt;&gt;&gt; +=C2=A0 =C2=A0}<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
&gt;&gt;&gt; -<br>
&gt;&gt;&gt; -<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 #ifdef GRUB_MACHINE_PCBIOS<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 if (grub_strcmp (cmd-&gt;name, &quot;vbein=
fo&quot;) =3D=3D 0) @@ -177,23 +164,20<br>
&gt;&gt;&gt; @@ grub_cmd_videoinfo (grub_command_t cmd _=C2=A0 #endif<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 id =3D grub_video_get_driver_id ();<br>
&gt;&gt;&gt; -=C2=A0 if (!ctx.set_variable)<br>
&gt;&gt;&gt; -=C2=A0 =C2=A0 {<br>
&gt;&gt;&gt; -grub_puts_ (N_(&quot;List of supported video modes:&quot;)); =
-grub_puts_<br>
&gt;&gt;&gt; (N_(&quot;Legend: mask/position=3Dred/green/blue/reserved&quot=
;));<br>
&gt;&gt;&gt; -=C2=A0 =C2=A0 }<br>
&gt;&gt;&gt; -<br>
&gt;&gt;&gt; +<br>
&gt;&gt;&gt; +=C2=A0 grub_puts_ (N_(&quot;List of supported video modes:&qu=
ot;));=C2=A0 grub_puts_<br>
&gt;&gt;&gt; + (N_(&quot;Legend: mask/position=3Dred/green/blue/reserved&qu=
ot;));<br>
&gt;&gt;&gt; +<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 FOR_VIDEO_ADAPTERS (adapter)<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 {<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 struct grub_video_mode_info info;<b=
r>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 struct grub_video_edid_info edid_in=
fo;<br>
&gt;&gt;&gt; -=C2=A0 =C2=A0 if (!ctx.set_variable)<br>
&gt;&gt;&gt; -=C2=A0 grub_printf_ (N_(&quot;Adapter `%s&#39;:\n&quot;), ada=
pter-&gt;name);<br>
&gt;&gt;&gt; +<br>
&gt;&gt;&gt; +=C2=A0 =C2=A0 grub_printf_ (N_(&quot;Adapter `%s&#39;:\n&quot=
;), adapter-&gt;name);<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!adapter-&gt;iterate)<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
&gt;&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!ctx.set_variable)<br>
&gt;&gt;&gt; -=C2=A0 =C2=A0 grub_puts_ (N_(&quot;=C2=A0 No info available&q=
uot;));<br>
&gt;&gt;&gt; +=C2=A0 =C2=A0grub_puts_ (N_(&quot;=C2=A0 No info available&qu=
ot;));<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0continue;<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; @@ -202,18 +186,7 @@ grub_puts_ (N_(&quot;Legend: mask/positio=
n=3Dre<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (adapter-&gt;id =3D=3D id)<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0if (grub_video_get_info (&amp;info) =3D=3D =
GRUB_ERR_NONE)<br>
&gt;&gt;&gt; -=C2=A0 =C2=A0 {<br>
&gt;&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 ctx.current_mode =3D &amp;info;<br>
&gt;&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 if (ctx.set_variable)<br>
&gt;&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
&gt;&gt;&gt; -=C2=A0 =C2=A0 /* set grub env var to current mode */<br>
&gt;&gt;&gt; -=C2=A0 =C2=A0 char screen_wxh[20];<br>
&gt;&gt;&gt; -=C2=A0 =C2=A0 unsigned int width =3D info.width;<br>
&gt;&gt;&gt; -=C2=A0 =C2=A0 unsigned int height =3D info.height;<br>
&gt;&gt;&gt; -=C2=A0 =C2=A0 grub_snprintf (screen_wxh, 20, &quot;%ux%u&quot=
;, width, height);<br>
&gt;&gt;&gt; -=C2=A0 =C2=A0 grub_env_set (args[1], screen_wxh);<br>
&gt;&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
&gt;&gt;&gt; -=C2=A0 =C2=A0 }<br>
&gt;&gt;&gt; +=C2=A0 =C2=A0 =C2=A0ctx.current_mode =3D &amp;info;<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0else<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0/* Don&#39;t worry about errors.=C2=
=A0 */<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_errno =3D GRUB_ERR_NONE;<br>
&gt;&gt;&gt; @@ -263,26 +236,19 @@ GRUB_MOD_INIT(videoinfo)<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* TRANSLATORS: &quot;x&quot; has to be =
entered in,<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0like an identifier, so plea=
se don&#39;t<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0use better Unicode codepoin=
ts.=C2=A0 */<br>
&gt;&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 N_(&quot;[--set var | [WxH]xD]&quot;),<br>
&gt;&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 N_(&quot;Retrieve available video modes. &q=
uot;<br>
&gt;&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;--set i=
s given, assign the currently&quot;<br>
&gt;&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;active =
resolution to var. If --set &quot;<br>
&gt;&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;is not =
provided the available video &quot;<br>
&gt;&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;modes a=
re listed. If resolution is &quot;<br>
&gt;&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;given, =
show only matching modes.&quot;));<br>
&gt;&gt;&gt; -<br>
&gt;&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 N_(&quot;[WxH[xD]]&quot;),<br>
&gt;&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 N_(&quot;List available video modes. If &qu=
ot;<br>
&gt;&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;resolution is gi=
ven show only modes&quot;<br>
&gt;&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot; matching it.&qu=
ot;));<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 #ifdef GRUB_MACHINE_PCBIOS<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 cmd_vbe =3D grub_register_command (&quot;v=
beinfo&quot;, grub_cmd_videoinfo,<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* TRANSLATORS: &quot;x&qu=
ot; has to be entered in,<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0like an ident=
ifier, so please don&#39;t<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0use better Un=
icode codepoints.=C2=A0 */<br>
&gt;&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 N_(&quot;[--set var | [WxH]xD=
]&quot;),<br>
&gt;&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0N_(&quot;Retrieve av=
ailable video modes. &quot;<br>
&gt;&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;--set is given=
, assign the currently&quot;<br>
&gt;&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;active resolut=
ion to var. If --set &quot;<br>
&gt;&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;is not provide=
d the available video &quot;<br>
&gt;&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;modes are list=
ed. If resolution is &quot;<br>
&gt;&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;given, show on=
ly matching modes.&quot;));<br>
&gt;&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 N_(&quot;[WxH[xD]]&quot;),<br=
>
&gt;&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 N_(&quot;List available video=
 modes. If &quot;<br>
&gt;&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;resolution=
 is given show only modes&quot;<br>
&gt;&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot; matching =
it.&quot;));<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 #endif<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 }<br>
&gt;&gt;<br>
&gt; <br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"norefer=
rer">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listi=
nfo/grub-devel</a><br>
&gt; <br>
</blockquote></div></div></div>

--000000000000e3665005ef9f89ee--

