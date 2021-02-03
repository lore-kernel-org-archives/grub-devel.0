Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1l7P7W-00026g-59
	for mharc-grub-devel@gnu.org; Wed, 03 Feb 2021 15:51:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:37690)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1l7P7E-00023d-Pd
 for grub-devel@gnu.org; Wed, 03 Feb 2021 15:51:14 -0500
Received: from mx3.molgen.mpg.de ([141.14.17.11]:59037 helo=mx1.molgen.mpg.de)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1l7P78-000625-8T
 for grub-devel@gnu.org; Wed, 03 Feb 2021 15:51:07 -0500
Received: from [192.168.0.2] (ip5f5aea97.dynamic.kabel-deutschland.de
 [95.90.234.151])
 (using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id 65CB720645D7C;
 Wed,  3 Feb 2021 21:50:54 +0100 (CET)
Subject: Re: [PATCH 1/1] docs: luks2: Mention key derival function support
To: Petr Vorel <pvorel@suse.cz>
Cc: Patrick Steinhardt <ps@pks.im>, Daniel Kiper <daniel.kiper@oracle.com>,
 grub-devel@gnu.org
References: <20210203110219.11390-1-pvorel@suse.cz>
From: Paul Menzel <pmenzel@molgen.mpg.de>
Message-ID: <3930b875-1777-f654-78b9-26101898515c@molgen.mpg.de>
Date: Wed, 3 Feb 2021 21:50:53 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.7.0
MIME-Version: 1.0
In-Reply-To: <20210203110219.11390-1-pvorel@suse.cz>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=141.14.17.11; envelope-from=pmenzel@molgen.mpg.de;
 helo=mx1.molgen.mpg.de
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, NICE_REPLY_A=-0.178,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 03 Feb 2021 20:51:14 -0000

Dear Petr,


Thank you for your patch.

Am 03.02.21 um 12:02 schrieb Petr Vorel:
> To give users hint why Argon2 (the default in cryptsetup for LUKS2)
> does not work.
> 
> Signed-off-by: Petr Vorel <pvorel@suse.cz>
> ---

[…]

>   docs/grub.texi | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/docs/grub.texi b/docs/grub.texi
> index eeac9b2ce..7360da128 100644
> --- a/docs/grub.texi
> +++ b/docs/grub.texi
> @@ -4291,7 +4291,8 @@ devices; option @option{-b} configures all geli containers that have boot flag s
>   
>   GRUB suports devices encrypted using LUKS, LUKS2 and geli. Note that necessary
>   modules (@var{luks}, @var{luks2} and @var{geli}) have to be loaded manually
> -before this command can be used.
> +before this command can be used. For LUKS2 only the PBKDF2 key derival
> +function is supported (Argon2 is not yet supported).

Nit: I’d get rid of the parentheses.

> For LUKS2 only the PBKDF2 key derival function is supported, as
> Argon2 is not yet supported.

Either way:

Acked-by: Paul Menzel <pmenzel@molgen.mpg.de>


Kind regards,

Paul

