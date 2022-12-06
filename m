Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p2Ylg-0002nP-Jx
	for mharc-grub-devel@gnu.org; Tue, 06 Dec 2022 09:17:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scholz@novelsense.com>)
 id 1p2Yle-0002mg-LU
 for grub-devel@gnu.org; Tue, 06 Dec 2022 09:17:54 -0500
Received: from mo4-p00-ob.smtp.rzone.de ([85.215.255.24])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scholz@novelsense.com>)
 id 1p2Ylb-0004xO-DO
 for grub-devel@gnu.org; Tue, 06 Dec 2022 09:17:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1670336256;
 s=strato-dkim-0002; d=novelsense.com;
 h=Message-ID:Date:Subject:In-Reply-To:References:Cc:To:From:Cc:Date:
 From:Subject:Sender;
 bh=ANCz++LBRdXnMxkgID3AN11QK5uvsIbQXLKLFSRQ9Mo=;
 b=a0YDuFpyVxE6iRLrsFi2DiOdnaaTV1AMc1ZCvrTLVjqtOHQDafrml8qvKWXYcOjOgK
 813CCuuJQlYja69FniTDEUl0IfPBvn5tPcwMNU12lDMly+w8GjsGGUUSjIVgW5ybOgaq
 wOnl6iWYWaTRPT7w+nir6uUnmBrFArU9xEulQkhGYMkCWzn5b2u4P4WqsHWUICOg16Mv
 L9c3ellSInPJKBAL0ziYnFiNpb4aN6m9NRlxwuYK8RovDerhR3CJp0SnpJAZJPVQmwVy
 ow9O16yHTJ03mQvjg/QeA9PZ4X9qCDc6kOKB/bzaVV0Iq3ze8+2i12GW9lq+D4kV8P/Z
 MvJA==
Authentication-Results: strato.com;
    dkim=none
X-RZG-AUTH: ":P28MekyyW/FuRqQOhYGtJMr0YcvcIev3suY5UMBvEvA20G1vQGGVl+SI6/0G9/d2MQO8ybbslUOpv/M8eN8rx3kxbx0akVLOEj7mmVovzHSnaA=="
X-RZG-CLASS-ID: mo00
Received: from DESKTOP0NC8IKQ by smtp.strato.de (RZmta 48.2.1 AUTH)
 with ESMTPSA id m281d2yB6EHZtsf
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256 bits))
 (Client did not present a certificate);
 Tue, 6 Dec 2022 15:17:35 +0100 (CET)
From: "Markus Scholz" <scholz@novelsense.com>
To: "'The development of GNU GRUB'" <grub-devel@gnu.org>
Cc: <phcoder@gmail.com>, <pmenzel@molgen.mpg.de>,
 "'Daniel Kiper'" <dkiper@net-space.pl>,
 "'Zhang Boyang'" <zhangboyang.id@gmail.com>
References: <032301d8de3f$990fe010$cb2fa030$@novelsense.com>
 <20221020173602.ls3hbhtnwhis4mrl@tomti.i.net-space.pl>
 <00f501d8e79b$1073c7c0$315b5740$@novelsense.com>
 <45d8f1f2-9df5-fda8-d003-d61aef4f83e1@gmail.com>
In-Reply-To: <45d8f1f2-9df5-fda8-d003-d61aef4f83e1@gmail.com>
Subject: AW: AW: Adding --set to videoinfo to retrieve current video resolution
Date: Tue, 6 Dec 2022 15:17:36 +0100
Message-ID: <00a001d9097d$7dd0d3e0$79727ba0$@novelsense.com>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailer: Microsoft Outlook 16.0
Thread-Index: AQFLl7k4ZvZDucrDEG2kx8inGONqLAJc4q4AAbFSLBAB5NZkca9MLUtg
Content-Language: de
Received-SPF: none client-ip=85.215.255.24; envelope-from=scholz@novelsense.com;
 helo=mo4-p00-ob.smtp.rzone.de
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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
X-List-Received-Date: Tue, 06 Dec 2022 14:17:54 -0000

Hi Zhang,

now I need to apologize for my very late reply.. sorry!
I saw that you also went ahead as you said with committing the highdpi =
patches.

Anyways, regarding the high DPI question:
until now we have mostly focused on different screen resolutions in our =
customer offerings and simply chose the font
size based on visual testing. So we did not attempt to solve this =
"mathematically".

E.g. right now use:
- x_res >=3D 1024; bootmenu font ubuntu regular 20 (large theme)
- x_res =3D=3D 1204; bootmenu font ubuntu regular 17 (medium theme)
- x_res < 1024 & unknown ; bootmenu font ubuntu regular 15 (small theme) =


I don=E2=80=99t know if this helpful for you but that=E2=80=99s the =
current state we are using to keep
the text readable given different resolutions. Of course, for the =
different fonts/themes
(small, medium, large) the screens still look different i.e. the user =
experience is not consistent.
Maybe using your highDPI patch it will become much easier to
make the appearance consistent and more appealing across different =
screen resolutions.

Note that we exclusively use gfxmode for our application, avoiding text =
mode.
We believe that, for our application, this gives a much more polished =
and mature look&feel.

Also thank you for your recommendation for the patch submission.
I will attempt to send another reply to this thread with the help of git =
patch asap.

Best
Markus


-----Urspr=C3=BCngliche Nachricht-----
Von: grub-devel-bounces+scholz=3Dnovelsense.com@gnu.org =
<grub-devel-bounces+scholz=3Dnovelsense.com@gnu.org> Im Auftrag von =
Zhang Boyang
Gesendet: Montag, 7. November 2022 08:56
An: Markus Scholz <scholz@novelsense.com>; grub-devel@gnu.org
Cc: phcoder@gmail.com; pmenzel@molgen.mpg.de; 'Daniel Kiper' =
<dkiper@net-space.pl>
Betreff: Re: AW: Adding --set to videoinfo to retrieve current video =
resolution

Hi,

Sorry for late reply... I think my patch is almost independent of =
Markus's, and it would be good to have both. However, I think there are =
some point we can share opinions. I'd like to ask your opinions of the =
mechanism of choosing font size automatically. In my patch =
(preliminary), it scales Unifont(16x16) M times on a N x 1080p screen, =
with M =3D pow(2,ceil(log2(N))), e.g. 2x when (1080p, 2160p], 4x when =
(2160p, 4320p], 8x when (4320p, 8640p]. This approach seems not good =
enough, and it might not suitable for custom themes. What's your opinion =
on this from your perspective? I will probably go back to work on my =
HiDPI patch after few weeks.

By the way, if I understand correctly, you patch seems reversed, and =
your mail client seems corrupted your patch. You might find "git =
format-patch" and "git send-email" useful :)

Best Regards,
Zhang Boyang


On 2022/10/24 19:23, Markus Scholz wrote:
> Hi all,
>=20
> * I checked the links by Daniel (thanks for providing).
> * As I understand it Zhangs patches aim to add a high dpi scaling=20
> feature for the fonts
> * In contrast, the patch I submitted (albeit having a similar=20
> use-case) adds the possibility for grub "scripts" / config files to=20
> access & act upon the currently used display resolution
> * for me both things would have their merit and independent use-cases
>=20
> What is your opinion on having both features?
>=20
> Besides, I am willing to help progress both features - if someone can=20
> guide me /give a hint how to proceed best?
>=20
> Thank you
> Markus
>=20
>=20
> -----Urspr=C3=BCngliche Nachricht-----
> Von: Daniel Kiper <dkiper@net-space.pl>
> Gesendet: Donnerstag, 20. Oktober 2022 19:36
> An: Markus Scholz <scholz@novelsense.com>
> Cc: grub-devel@gnu.org; phcoder@gmail.com; pmenzel@molgen.mpg.de;=20
> zhangboyang.id@gmail.com
> Betreff: Re: Adding --set to videoinfo to retrieve current video=20
> resolution
>=20
> Adding Paul, Vladimir, and Zhang...
>=20
> On Wed, Oct 12, 2022 at 03:36:13PM +0200, Markus Scholz wrote:
>> Dear Grub Developers,
>>
>> recently we faced the problem the author in this old thread faced:
>> - https://lists.gnu.org/archive/html/grub-devel/2012-10/msg00009.html
>>
>> Ie. our theme wouldn't display properly due to different screen
> resolutions.
>> Hence, I wanted to change specifically the font size of our theme=20
>> given the current resolution.
>> While the videoinfo module provides info about the current resolution =

>> I wasn't able to discover any way to get the info from the booted=20
>> grub.
>>
>> Following the aforementioned thread, I therefore patched the=20
>> videoinfo mod to add the ability of a -set switch just like commands=20
>> like "smbinfo" or "search" have.
>>
>> Ie. the documentation of the videoinfo call could change as follows:
>>
>> Command: videoinfo [--set var | [WxH]xD]
>>
>>      Retrieve available video modes. If --set is given, assign the=20
>> currently active resolution to var.
>>      If --set is not provided the available video modes are listed.
>>      If resolution is given, show only matching modes.
>>
>> Attached is my patch proposal for the module; I probably made a lot=20
>> mistakes wrt.
>> coding style and guidelines - please bear with me.
>>
>> I would be grateful regarding feedback what I could do / how I could=20
>> improve the patch to make it part of grub? If it possible at all with =

>> this
> approach?
>=20
> I think fix for similar problem has been proposed here [1] and I=20
> commented it here [2]. Sadly it ended in limbo. Could you work with=20
> Zhang on this issue?
>=20
> Daniel
>=20
> [1]=20
> https://lists.gnu.org/archive/html/grub-devel/2022-06/msg00143.html
> [2]=20
> https://lists.gnu.org/archive/html/grub-devel/2022-07/msg00027.html
>=20
>> Thank you for your reply & best,
>> Markus
>>
>> ---
>>
>> --- grub-mod/grub-core/commands/videoinfo.c	2022-10-12
>> 13:30:54.992451000 +0000
>> +++ grub/grub-core/commands/videoinfo.c	2022-10-12
> 13:31:37.715512000 +0000
>> @@ -30,7 +30,6 @@ GRUB_MOD_LICENSE ("GPLv3+");  struct hook_ctx  {
>>     unsigned height, width, depth;
>> -  unsigned char set_variable;
>>     struct grub_video_mode_info *current_mode;  };
>>
>> @@ -39,9 +38,6 @@ hook (const struct grub_video_mode_info  {
>>     struct hook_ctx *ctx =3D hook_arg;
>>
>> -  if (ctx->set_variable) /* if variable should be set don't print=20
>> all modes */
>> -    return 0;
>> -
>>     if (ctx->height && ctx->width && (info->width !=3D ctx->width ||
>> info->height !=3D ctx->height))
>>       return 0;
>>
>> @@ -136,40 +132,31 @@ grub_cmd_videoinfo (grub_command_t cmd _
>>     grub_video_adapter_t adapter;
>>     grub_video_driver_id_t id;
>>     struct hook_ctx ctx;
>> -
>> -  ctx.height =3D ctx.width =3D ctx.depth =3D ctx.set_variable =3D 0;
>> -
>> +
>> +  ctx.height =3D ctx.width =3D ctx.depth =3D 0;
>>     if (argc)
>>       {
>> -      if (argc =3D=3D 2 && grub_memcmp(args[0], "--set", sizeof =
("--set") -
> 1)
>> =3D=3D 0 )
>> -  ctx.set_variable =3D 1;
>> -      else
>> -        {
>>         const char *ptr;
>>         ptr =3D args[0];
>>         ctx.width =3D grub_strtoul (ptr, &ptr, 0);
>>         if (grub_errno)
>> -  return grub_errno;
>> +	return grub_errno;
>>         if (*ptr !=3D 'x')
>> -  return grub_error (GRUB_ERR_BAD_ARGUMENT,
>> -        N_("invalid video mode specification `%s'"),
>> -        args[0]);
>> +	return grub_error (GRUB_ERR_BAD_ARGUMENT,
>> +			   N_("invalid video mode specification `%s'"),
>> +			   args[0]);
>>         ptr++;
>>         ctx.height =3D grub_strtoul (ptr, &ptr, 0);
>>         if (grub_errno)
>> -  return grub_errno;
>> +	return grub_errno;
>>         if (*ptr =3D=3D 'x')
>> -  {
>> -    ptr++;
>> -    ctx.depth =3D grub_strtoul (ptr, &ptr, 0);
>> -    if (grub_errno)
>> -      return grub_errno;
>> -  }
>> -        }
>> -
>> +	{
>> +	  ptr++;
>> +	  ctx.depth =3D grub_strtoul (ptr, &ptr, 0);
>> +	  if (grub_errno)
>> +	    return grub_errno;
>> +	}
>>       }
>> -
>> -
>>
>>   #ifdef GRUB_MACHINE_PCBIOS
>>     if (grub_strcmp (cmd->name, "vbeinfo") =3D=3D 0) @@ -177,23 =
+164,20=20
>> @@ grub_cmd_videoinfo (grub_command_t cmd _  #endif
>>
>>     id =3D grub_video_get_driver_id ();
>> -  if (!ctx.set_variable)
>> -    {
>> -grub_puts_ (N_("List of supported video modes:")); -grub_puts_
>> (N_("Legend: mask/position=3Dred/green/blue/reserved"));
>> -    }
>> -
>> +
>> +  grub_puts_ (N_("List of supported video modes:"));  grub_puts_
>> + (N_("Legend: mask/position=3Dred/green/blue/reserved"));
>> +
>>     FOR_VIDEO_ADAPTERS (adapter)
>>     {
>>       struct grub_video_mode_info info;
>>       struct grub_video_edid_info edid_info;
>> -    if (!ctx.set_variable)
>> -  grub_printf_ (N_("Adapter `%s':\n"), adapter->name);
>> +
>> +    grub_printf_ (N_("Adapter `%s':\n"), adapter->name);
>>
>>       if (!adapter->iterate)
>>         {
>> -        if (!ctx.set_variable)
>> -    grub_puts_ (N_("  No info available"));
>> +	grub_puts_ (N_("  No info available"));
>>   	continue;
>>         }
>>
>> @@ -202,18 +186,7 @@ grub_puts_ (N_("Legend: mask/position=3Dre
>>       if (adapter->id =3D=3D id)
>>         {
>>   	if (grub_video_get_info (&info) =3D=3D GRUB_ERR_NONE)
>> -    {
>> -      ctx.current_mode =3D &info;
>> -      if (ctx.set_variable)
>> -        {
>> -    /* set grub env var to current mode */
>> -    char screen_wxh[20];
>> -    unsigned int width =3D info.width;
>> -    unsigned int height =3D info.height;
>> -    grub_snprintf (screen_wxh, 20, "%ux%u", width, height);
>> -    grub_env_set (args[1], screen_wxh);
>> -        }
>> -    }
>> +	  ctx.current_mode =3D &info;
>>   	else
>>   	  /* Don't worry about errors.  */
>>   	  grub_errno =3D GRUB_ERR_NONE;
>> @@ -263,26 +236,19 @@ GRUB_MOD_INIT(videoinfo)
>>   			       /* TRANSLATORS: "x" has to be entered in,
>>   				  like an identifier, so please don't
>>   				  use better Unicode codepoints.  */
>> -			       N_("[--set var | [WxH]xD]"),
>> -			       N_("Retrieve available video modes. "
>> -             "--set is given, assign the currently"
>> -             "active resolution to var. If --set "
>> -             "is not provided the available video "
>> -             "modes are listed. If resolution is "
>> -             "given, show only matching modes."));
>> -
>> +			       N_("[WxH[xD]]"),
>> +			       N_("List available video modes. If "
>> +				     "resolution is given show only modes"
>> +				     " matching it."));
>>   #ifdef GRUB_MACHINE_PCBIOS
>>     cmd_vbe =3D grub_register_command ("vbeinfo", grub_cmd_videoinfo,
>>   				   /* TRANSLATORS: "x" has to be entered in,
>>   				      like an identifier, so please don't
>>   				      use better Unicode codepoints.  */
>> -				   N_("[--set var | [WxH]xD]"),
>> -           N_("Retrieve available video modes. "
>> -           "--set is given, assign the currently"
>> -           "active resolution to var. If --set "
>> -           "is not provided the available video "
>> -           "modes are listed. If resolution is "
>> -           "given, show only matching modes."));
>> +				   N_("[WxH[xD]]"),
>> +				   N_("List available video modes. If "
>> +				      "resolution is given show only modes"
>> +				      " matching it."));
>>   #endif
>>   }
>=20

_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
https://lists.gnu.org/mailman/listinfo/grub-devel


