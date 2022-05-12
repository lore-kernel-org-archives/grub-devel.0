Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1np20H-0004dO-AP
	for mharc-grub-devel@gnu.org; Thu, 12 May 2022 02:08:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59046)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1np20G-0004br-6P
 for grub-devel@gnu.org; Thu, 12 May 2022 02:08:48 -0400
Received: from mx3.molgen.mpg.de ([141.14.17.11]:44055 helo=mx1.molgen.mpg.de)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1np20E-0001Xl-2s
 for grub-devel@gnu.org; Thu, 12 May 2022 02:08:47 -0400
Received: from [192.168.0.2] (ip5f5aeace.dynamic.kabel-deutschland.de
 [95.90.234.206])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id 01E0561E6478B;
 Thu, 12 May 2022 08:08:32 +0200 (CEST)
Message-ID: <5ce3eb2f-951c-67c5-093d-08371851427f@molgen.mpg.de>
Date: Thu, 12 May 2022 08:08:32 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.8.1
Subject: Re: [PATCH 2/2] docs: Add documentation for the efitextmode command
Content-Language: en-US
To: Glenn Washburn <development@efficientek.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Gerd Hoffmann <kraxel@redhat.com>, Daniel Kiper <dkiper@net-space.pl>
References: <cover.1652324591.git.development@efficientek.com>
 <3f2a99621316eeb84272a97b7c2bd3f16fbc56ff.1652324591.git.development@efficientek.com>
From: Paul Menzel <pmenzel@molgen.mpg.de>
In-Reply-To: <3f2a99621316eeb84272a97b7c2bd3f16fbc56ff.1652324591.git.development@efficientek.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=141.14.17.11; envelope-from=pmenzel@molgen.mpg.de;
 helo=mx1.molgen.mpg.de
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, NICE_REPLY_A=-0.001,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 12 May 2022 06:08:48 -0000

Dear Glenn,


Thank you for the patch. Two small nits.

Am 12.05.22 um 05:07 schrieb Glenn Washburn:
> Signed-off-by: Glenn Washburn <development@efficientek.com>

*Add documentation for …* could be abbreviated to *Document …* in the 
git commit message summary.

> ---
>   docs/grub.texi | 23 +++++++++++++++++++++++
>   1 file changed, 23 insertions(+)
> 
> diff --git a/docs/grub.texi b/docs/grub.texi
> index 3b5522b0a..50ef28edd 100644
> --- a/docs/grub.texi
> +++ b/docs/grub.texi
> @@ -4202,6 +4202,7 @@ you forget a command, you can run the command @command{help}
>  * distrust::                    Remove a pubkey from trusted keys
>  * drivemap::                    Map a drive to another
>  * echo::                        Display a line of text
> +* efitextmode::                 Set/Get text output mode resolution
>  * eval::                        Evaluate agruments as GRUB commands
>  * export::                      Export an environment variable
>  * false::                       Do nothing, unsuccessfully
> @@ -4638,6 +4639,28 @@ character will print that character.
>   @end deffn
>   
>   
> +@node efitextmode
> +@subsection efitextmode
> +
> +@deffn Command efitextmode [min | max | mode_num]
> +When used with no arguments displays all available text output modes. The
> +set mode determines the columns and rows of the text display when in
> +text mode. An asterisk, @samp{*}, will be at the end of the line of the
> +currently set mode.
> +
> +Otherwise the command only takes a single parameter, which can be
> +@samp{min}, @samp{max}, or a mode number given by the listing when run
> +with no arguments. These arguments set the mode to the minimum, maximum,
> +and particular mode respectively.
> +
> +By default GRUB will start in whatever mode the EFI firmware defaults to.
> +There are firmwares known to setup the default mode such that output

The verb *set up* is spelled with a space.

> +behaves strangely. Setting the mode can fix this.

Should your device be mentioned in the documentation, and one of the 
strangeness be described?

> +
> +Note: This command is only available on EFI platforms.
> +@end deffn
> +
> +
>   @node eval
>   @subsection eval


Kind regards,

Paul

