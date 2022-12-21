Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p810a-00074e-JP
	for mharc-grub-devel@gnu.org; Wed, 21 Dec 2022 10:27:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1p810Y-00073V-MO
 for grub-devel@gnu.org; Wed, 21 Dec 2022 10:27:50 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1p810X-0007Ej-0b
 for grub-devel@gnu.org; Wed, 21 Dec 2022 10:27:50 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43230 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2170812AbiLUP1o (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 21 Dec 2022 16:27:44 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 21 Dec 2022 16:27:40 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v4 12/15] gdb: Allow running user-defined commands at
 GRUB start
Message-ID: <20221221152740.wgd36zj4yn5aufiz@tomti.i.net-space.pl>
References: <20221216052938.224564-1-development@efficientek.com>
 <20221216052938.224564-13-development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20221216052938.224564-13-development@efficientek.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 21 Dec 2022 15:27:51 -0000

On Thu, Dec 15, 2022 at 11:29:35PM -0600, Glenn Washburn wrote:
> A new command, run_on_start, is created which handles some complexities
> of the EFI platform when breaking on GRUB start. If GRUB start is hooked,
> run "onstart" command if it is defned.
>
> Signed-off-by: Glenn Washburn <development@efficientek.com>
> ---
>  grub-core/gdb_grub.in | 38 ++++++++++++++++++++++++++++++++++++++
>  1 file changed, 38 insertions(+)
>
> diff --git a/grub-core/gdb_grub.in b/grub-core/gdb_grub.in
> index 8ae6344edf..3b3cea1a4d 100644
> --- a/grub-core/gdb_grub.in
> +++ b/grub-core/gdb_grub.in
> @@ -36,6 +36,8 @@ end
>  define dynamic_load_symbols
>  	dynamic_load_kernel_exec_symbols $arg0
>
> +	run_on_start
> +
>  	# We may have been very late to loading the kernel.exec symbols and
>  	# and modules may already be loaded. So load symbols for any already
>  	# loaded.
> @@ -134,6 +136,41 @@ document runtime_load_module
>  	Load module symbols at runtime as they are loaded.
>  end
>
> +define run_on_start
> +	# TODO: Add check to see if _start symbol is defined, if not, then
> +	# the symbols have not yet been loaded and this command will not work.
> +	watch *_start
> +	set $break_efi_start_bpnum = $bpnum
> +	commands
> +		silent
> +		delete $break_efi_start_bpnum
> +		break _start

s/break/hbreak/?

> +		commands
> +			silent
> +			delete $break_efi_start_bpnum
> +			set $onstart_name = "onstart"
> +			is_user_command $onstart_name
> +			if $ret
> +				onstart
> +			end
> +			continue
> +		end
> +		set $break_efi_start_bpnum = $bpnum
> +		continue
> +	end
> +end
> +document run_on_start
> +	On some targets, such as x86_64-efi, even if you know where the
> +	firmware will load the grub image, you can not simply set a break

Nit, s/grub/GRUB/...

> +	point before the image is loaded because loading the image
> +	overwrites the break point in memory. So setup a hardware watch
> +	point, which does not have that problem, and if that gets triggered,
> +	then reset the break point. If a user-defined command named
> +	"onstart" exists it will be run after the start is hit.
> +	NOTE: This assumes symbols have already been correctly loaded for
> +	the EFI application.
> +end
> +
>  ###
>
>  set confirm off
> @@ -151,6 +188,7 @@ if ! $runonce
>  		exec-file kernel.exec
>  	else
>  		file kernel.exec
> +		run_on_start
>  		runtime_load_module
>  	end

Daniel

