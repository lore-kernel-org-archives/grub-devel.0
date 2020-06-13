Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jk1Vm-0006QG-9o
	for mharc-grub-devel@gnu.org; Sat, 13 Jun 2020 04:27:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40836)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1jk1Vk-0006Q6-B9
 for grub-devel@gnu.org; Sat, 13 Jun 2020 04:27:32 -0400
Received: from mx3.molgen.mpg.de ([141.14.17.11]:57197 helo=mx1.molgen.mpg.de)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1jk1Vi-0002cD-Aw
 for grub-devel@gnu.org; Sat, 13 Jun 2020 04:27:32 -0400
Received: from [192.168.0.6] (ip5f5af4f5.dynamic.kabel-deutschland.de
 [95.90.244.245])
 (using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id ECA452002EE10;
 Sat, 13 Jun 2020 10:27:16 +0200 (CEST)
Subject: Clear background in GNU/Linux (was: Request for a feature)
To: Brian Kaye <bdk@unb.ca>
References: <YQXPR0101MB2102001383B90D0DF452AEE8C2810@YQXPR0101MB2102.CANPRD01.PROD.OUTLOOK.COM>
From: Paul Menzel <pmenzel@molgen.mpg.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <8988ec0c-d27c-9e39-f861-912c03669208@molgen.mpg.de>
Date: Sat, 13 Jun 2020 10:27:16 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.9.0
MIME-Version: 1.0
In-Reply-To: <YQXPR0101MB2102001383B90D0DF452AEE8C2810@YQXPR0101MB2102.CANPRD01.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=141.14.17.11; envelope-from=pmenzel@molgen.mpg.de;
 helo=mx1.molgen.mpg.de
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/06/13 04:27:17
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001, URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
X-Spam_action: no action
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
X-List-Received-Date: Sat, 13 Jun 2020 08:27:32 -0000

Dear Brian,


Am 12.06.20 um 02:33 schrieb Brian Kaye:
> I have been able to have grub2 display a background image on my
> fedora linux system. It works as long as I don't use secure boot.
> After I have my selection the image remains on the screen until the
> boot is complete and I see a login screen. Fedora adds a spinner
> during this process. What I would like to see is the framebuffer
> cleared to black (zeroed??) similar to the code in
> gfxterm_background.c
>    
> 
> if (grub_gfxterm_background.bitmap)
>      {
>        grub_video_bitmap_destroy (grub_gfxterm_background.bitmap);
>        grub_gfxterm_background.bitmap = 0;
>        grub_gfxterm_background.blend_text_bg = 0;
> 
>        /* Mark whole screen as dirty.  */
>        grub_gfxterm_schedule_repaint ();
>      }
> 
> 
> Just don't know where to put the code and what the real code would be.

I do not fully understand, what you want to accomplish.

But, you can disable ACPI BGRT in the Linux kernel with by adding 
`bgrt_disable` to the Linux command line.

Otherwise, you should probably look into Plymouth, on how to configure 
the background in GNU/Linux [1].

[…]


Kind regards,

Paul


[1]: https://wiki.archlinux.org/index.php/plymouth

