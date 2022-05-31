Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nw1t1-0006bx-3G
	for mharc-grub-devel@gnu.org; Tue, 31 May 2022 09:26:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34822)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangboyang.id@gmail.com>)
 id 1nw1sx-0006ao-55
 for grub-devel@gnu.org; Tue, 31 May 2022 09:26:11 -0400
Received: from mail-pj1-x102b.google.com ([2607:f8b0:4864:20::102b]:52136)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <zhangboyang.id@gmail.com>)
 id 1nw1sq-0001tZ-Ml
 for grub-devel@gnu.org; Tue, 31 May 2022 09:26:10 -0400
Received: by mail-pj1-x102b.google.com with SMTP id cx11so5378930pjb.1
 for <grub-devel@gnu.org>; Tue, 31 May 2022 06:26:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=message-id:date:mime-version:user-agent:subject:content-language:to
 :references:from:in-reply-to:content-transfer-encoding;
 bh=tF3QDIqF5Z36UWuddU7DXUhAmDJeKSbwFGDwNJM/1FY=;
 b=SVZzZrS1mwLwXozd+B229MrBx8lY4r9u8mqYLfYQztnFo6igC0xrooB2EKKEY0rw+3
 6oKIGkMdqQeY8F4x1ESP0mYjv7NOE1yGZxCrH29vdlV4VYl7L0Xr/P6LfZtHTNgm81Qo
 NBnmxUI1c8kaGSgNdAzFexunwAx7KO9RCmSs8KhYiMNR2Xxo8NEI7FKsTHakFD9ytqOY
 tQ8rzxcSvO9BHAbpl7P8YqxPUlstOtmP5vN46ZpTi00m9d0b/z9Z2vohVuRO5sszFXmS
 wkG/AUNw0Yrq7miitBkQNwsdrvZOekwTXm5gYHH0t36SKx6sbMCP8V4vrGunqRMeLk8l
 19XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:message-id:date:mime-version:user-agent:subject
 :content-language:to:references:from:in-reply-to
 :content-transfer-encoding;
 bh=tF3QDIqF5Z36UWuddU7DXUhAmDJeKSbwFGDwNJM/1FY=;
 b=J6Vsz0fcgFCAuHu8SnsIc5uXuCwW5fIc/XH5eEycxCNAM5rmjdejADR3H8lQbYWcaC
 WQZGhNkwUBeTsgyiMKr4oJh1caGRnvwo4S2WtnNw+vFkWTlXDL/0WOt4h2muVEE0/rqn
 kuekAuTH8+BwClnl53hm0SyhenC7m8RcNhmnS25T/MFSvFiGYod89xesG660UhMlL8mD
 LRajELgZJBB8TJFYAEmf/R0WfS5h0l2Ep/jNWwmaUTCShD6NJaeW7m8vk8RJY0rslxyl
 iMNFm58qHPyomEMo/FDFVBELITDDnC35w1a7c/sRvJzBtRghjrlQ84w6dfUkKbb88fs1
 Zlgw==
X-Gm-Message-State: AOAM533mNOBpQSi8WWsA8rpPyDJCVr2EvCBXoSXiP1VRTva/D4PXsKdp
 fPGCEgcodYZIEpoX/lhhJb3oG5cZQrI=
X-Google-Smtp-Source: ABdhPJzSbrJKxJf/kzyFXIXYCvkfmc1i4QpSEUnL3T6r5zXcEkUa/GGz8aN1Idqr/mH7lewKjbcB0w==
X-Received: by 2002:a17:90b:4d0e:b0:1e2:bcd7:c68c with SMTP id
 mw14-20020a17090b4d0e00b001e2bcd7c68cmr16583539pjb.74.1654003563211; 
 Tue, 31 May 2022 06:26:03 -0700 (PDT)
Received: from [0.0.0.0]
 (ec2-13-113-80-70.ap-northeast-1.compute.amazonaws.com. [13.113.80.70])
 by smtp.gmail.com with ESMTPSA id
 f13-20020a62380d000000b0050dc7628142sm10656643pfa.28.2022.05.31.06.26.01
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 31 May 2022 06:26:02 -0700 (PDT)
Message-ID: <e2923c99-aa60-6f8f-cc24-f41aaf58bd17@gmail.com>
Date: Tue, 31 May 2022 21:26:00 +0800
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.9.1
Subject: Re: [PATCH 1/2] font: Add font scaling feature to
 grub_font_draw_glyph()
Content-Language: en-US
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
References: <20220531104450.427508-1-zhangboyang.id@gmail.com>
 <CAEaD8JNrY42Qsww7NM-8i6pZisc=tYD3T64YKhp2vh_KV-7mxA@mail.gmail.com>
From: Zhang Boyang <zhangboyang.id@gmail.com>
In-Reply-To: <CAEaD8JNrY42Qsww7NM-8i6pZisc=tYD3T64YKhp2vh_KV-7mxA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102b;
 envelope-from=zhangboyang.id@gmail.com; helo=mail-pj1-x102b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 NICE_REPLY_A=-0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 31 May 2022 13:26:11 -0000

Hi,

All scaled glyphs share one buffer, and the static local pointer 
'buffer' points to that shared buffer. So the malloc() only occurs when 
current glyph size is bigger than all previous glyphs. Once a new buffer 
is allocated, future glyphs smaller than current will not require a 
malloc().

Best Regards,
Zhang Boyang


On 2022/5/31 20:51, Vladimir 'phcoder' Serbinenko wrote:
> We should avoid mallocs on every character as mallocs can be slow. Can we
> instead save scaled versions and reuse them so that we need to do mallocs
> only once per glyph instead of every time it's used?
> 
> Le mar. 31 mai 2022, 13:21, Zhang Boyang <zhangboyang.id@gmail.com> a
> écrit :
> 
>> This patch adds an argument 'scale' to grub_font_draw_glyph(). If
>> scale > 1, then the function will scale the bitmap of the drawing glyph
>> on the fly, and draw the scaled glyph. The scaled bitmap is placed in a
>> local static buffer, so it will not affect the glyph or font itself.
>>
>> Signed-off-by: Zhang Boyang <zhangboyang.id@gmail.com>
>> ---
>>   grub-core/commands/videotest.c |  4 +--
>>   grub-core/font/font.c          | 54 ++++++++++++++++++++++++++++++----
>>   grub-core/gfxmenu/font.c       |  2 +-
>>   grub-core/term/gfxterm.c       |  2 +-
>>   include/grub/font.h            |  3 +-
>>   5 files changed, 55 insertions(+), 10 deletions(-)
>>
>> diff --git a/grub-core/commands/videotest.c
>> b/grub-core/commands/videotest.c
>> index ac145afc2..d95ee411d 100644
>> --- a/grub-core/commands/videotest.c
>> +++ b/grub-core/commands/videotest.c
>> @@ -87,7 +87,7 @@ grub_cmd_videotest (grub_command_t cmd __attribute__
>> ((unused)),
>>         return grub_error (GRUB_ERR_BAD_FONT, "no font loaded");
>>
>>       glyph = grub_font_get_glyph (fixed, '*');
>> -    grub_font_draw_glyph (glyph, color, 200 ,0);
>> +    grub_font_draw_glyph (glyph, color, 200, 0, 1);
>>
>>       color = grub_video_map_rgb (255, 255, 255);
>>
>> @@ -148,7 +148,7 @@ grub_cmd_videotest (grub_command_t cmd __attribute__
>> ((unused)),
>>         {
>>          color = grub_video_map_color (i);
>>          palette[i] = color;
>> -       grub_font_draw_glyph (glyph, color, 16 + i * 16, 220);
>> +       grub_font_draw_glyph (glyph, color, 16 + i * 16, 220, 1);
>>         }
>>     }
>>
>> diff --git a/grub-core/font/font.c b/grub-core/font/font.c
>> index 42189c325..ab74fddee 100644
>> --- a/grub-core/font/font.c
>> +++ b/grub-core/font/font.c
>> @@ -1568,9 +1568,12 @@ grub_font_construct_glyph (grub_font_t hinted_font,
>>      side location of the character.  */
>>   grub_err_t
>>   grub_font_draw_glyph (struct grub_font_glyph * glyph,
>> -                     grub_video_color_t color, int left_x, int baseline_y)
>> +                     grub_video_color_t color, int left_x, int baseline_y,
>> +                     int scale)
>>   {
>>     struct grub_video_bitmap glyph_bitmap;
>> +  static grub_uint8_t *buffer = NULL;
>> +  static grub_size_t max_buffer_size = 0;
>>
>>     /* Don't try to draw empty glyphs (U+0020, etc.).  */
>>     if (glyph->width == 0 || glyph->height == 0)
>> @@ -1601,11 +1604,52 @@ grub_font_draw_glyph (struct grub_font_glyph *
>> glyph,
>>                            &glyph_bitmap.mode_info.fg_alpha);
>>     glyph_bitmap.data = glyph->bitmap;
>>
>> -  int bitmap_left = left_x + glyph->offset_x;
>> -  int bitmap_bottom = baseline_y - glyph->offset_y;
>> -  int bitmap_top = bitmap_bottom - glyph->height;
>> +  /* Try to scale glyph bitmap */
>> +  grub_size_t new_buffer_size =
>> +    ((glyph->width * scale) * (glyph->height * scale) + 7) / 8;
>> +  if (scale > 1)
>> +    {
>> +      if (max_buffer_size < new_buffer_size)
>> +       {
>> +         grub_uint8_t *new_buffer = grub_malloc(new_buffer_size);
>> +         if (new_buffer)
>> +           {
>> +             grub_free(buffer);
>> +             buffer = new_buffer;
>> +             max_buffer_size = new_buffer_size;
>> +           }
>> +       }
>> +      if (max_buffer_size < new_buffer_size)
>> +       {
>> +         /* Unable to alloc buffer, fallback to no-scale */
>> +         scale = 1;
>> +       }
>> +    }
>> +  if (scale > 1)
>> +    {
>> +      /* FIXME: Scale bitmap pixel by pixel is slow */
>> +      int i, j;
>> +      grub_memset(buffer, 0, new_buffer_size);
>> +      for (i = 0; i < glyph->height * scale; i++)
>> +       for (j = 0; j < glyph->width * scale; j++)
>> +         {
>> +           int n = (i / scale) * glyph->width + (j / scale);
>> +           int m = i * (glyph->width * scale) + j;
>> +           int pixel = (glyph->bitmap[n / 8] >> (7 - n % 8)) & 1;
>> +           buffer[m / 8] |= pixel << (7 - m % 8);
>> +         }
>> +      glyph_bitmap.mode_info.width = glyph->width * scale;
>> +      glyph_bitmap.mode_info.height = glyph->height * scale;
>> +      glyph_bitmap.mode_info.pitch = glyph->width * scale;
>> +      glyph_bitmap.data = buffer;
>> +    }
>> +
>> +  int bitmap_left = left_x + glyph->offset_x * scale;
>> +  int bitmap_bottom = baseline_y - glyph->offset_y * scale;
>> +  int bitmap_top = bitmap_bottom - glyph->height * scale;
>>
>>     return grub_video_blit_bitmap (&glyph_bitmap, GRUB_VIDEO_BLIT_BLEND,
>>                                   bitmap_left, bitmap_top,
>> -                                0, 0, glyph->width, glyph->height);
>> +                                0, 0,
>> +                                glyph->width * scale, glyph->height *
>> scale);
>>   }
>> diff --git a/grub-core/gfxmenu/font.c b/grub-core/gfxmenu/font.c
>> index 756c24f20..ed59ca954 100644
>> --- a/grub-core/gfxmenu/font.c
>> +++ b/grub-core/gfxmenu/font.c
>> @@ -67,7 +67,7 @@ grub_font_draw_string (const char *str, grub_font_t font,
>>            err = grub_errno;
>>            goto out;
>>          }
>> -      err = grub_font_draw_glyph (glyph, color, x, baseline_y);
>> +      err = grub_font_draw_glyph (glyph, color, x, baseline_y, 1);
>>         if (err)
>>          goto out;
>>         x += glyph->device_width;
>> diff --git a/grub-core/term/gfxterm.c b/grub-core/term/gfxterm.c
>> index 3c468f459..4512dee6f 100644
>> --- a/grub-core/term/gfxterm.c
>> +++ b/grub-core/term/gfxterm.c
>> @@ -656,7 +656,7 @@ paint_char (unsigned cx, unsigned cy)
>>     /* Render glyph to text layer.  */
>>     grub_video_set_active_render_target (text_layer);
>>     grub_video_fill_rect (bgcolor, x, y, width, height);
>> -  grub_font_draw_glyph (glyph, color, x, y + ascent);
>> +  grub_font_draw_glyph (glyph, color, x, y + ascent, 1);
>>     grub_video_set_active_render_target (render_target);
>>
>>     /* Mark character to be drawn.  */
>> diff --git a/include/grub/font.h b/include/grub/font.h
>> index 708fa42ac..5d66ba523 100644
>> --- a/include/grub/font.h
>> +++ b/include/grub/font.h
>> @@ -141,7 +141,8 @@ struct grub_font_glyph *EXPORT_FUNC
>> (grub_font_get_glyph_with_fallback) (grub_fo
>>
>>   grub_err_t EXPORT_FUNC (grub_font_draw_glyph) (struct grub_font_glyph
>> *glyph,
>>                                                 grub_video_color_t color,
>> -                                              int left_x, int baseline_y);
>> +                                              int left_x, int baseline_y,
>> +                                              int scale);
>>
>>   int
>>   EXPORT_FUNC (grub_font_get_constructed_device_width) (grub_font_t
>> hinted_font,
>> --
>> 2.30.2
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

