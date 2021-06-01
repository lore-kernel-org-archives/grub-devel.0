Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lo4yn-0008OF-I2
	for mharc-grub-devel@gnu.org; Tue, 01 Jun 2021 10:02:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50964)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lo4yi-0008M0-RC
 for grub-devel@gnu.org; Tue, 01 Jun 2021 10:02:46 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:60975)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lo4yg-0005rn-Oh
 for grub-devel@gnu.org; Tue, 01 Jun 2021 10:02:44 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:44214 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2104873AbhFAOCb (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 1 Jun 2021 16:02:31 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 1 Jun 2021 16:02:28 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Dimitri John Ledkov <xnox@ubuntu.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v6] grub-install: Add backup and restore
Message-ID: <20210601140228.d4jx7qgtqsvwlvnb@tomti.i.net-space.pl>
References: <20210601103536.98237-1-xnox@ubuntu.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210601103536.98237-1-xnox@ubuntu.com>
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
X-List-Received-Date: Tue, 01 Jun 2021 14:02:46 -0000

On Tue, Jun 01, 2021 at 11:35:36AM +0100, Dimitri John Ledkov wrote:
> Refactor clean_grub_dir to create a backup of all the files, instead
> of just irrevocably removing them as the first action. If available,
> register atexit handle to restore the backup if errors occur before
> point of no return, or remove the backup if everything was
> successful. If atexit is not available, the backup remains on disk for
> manual recovery.
>
> Some platforms defined a point of no return, i.e. after modules & core
> images were updated. Failures from any commands after that stage are
> ignored, and backup is cleanedup. For example, on EFI platforms update
> is not reverted when efibootmgr fails.
>
> Extra care is taken to ensure atexit handler is only invoked by the
> parent process and not any children forks. Some older grub codebases
> can invoke parent atexit hooks from forks, which can mess up the
> backup.
>
> This allows safer upgrades of MBR & modules, such that
> modules/images/fonts/translations are consistent with MBR in case of
> errors. For example accidental grub-install /dev/non-existent-disk
> currently clobbers and upgrades modules in /boot/grub, despite not
> actually updating any MBR.
>
> This patch only handles backup and restore of files copied to
> /boot/grub. This patch does not perform backup (or restoration) of MBR
> itself or blocklists. Thus when installing i386-pc platform,
> corruption may still occur with MBR and blocklists which will not be
> attempted to be automatically recovered.
>
> Also add modinfo.sh and *.efi to the cleanup/backup/restore codepath,
> to ensure it is also cleaned / backed up / restored.
>
> Signed-off-by: Dimitri John Ledkov <xnox@ubuntu.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com> except...

[...]

> +#ifdef HAVE_ATEXIT
> +static size_t backup_dirs_size = 0;
> +static char **backup_dirs = NULL;
> +static pid_t backup_process = 0;
> +static int grub_install_backup_ponr = 0;
> +
> +void grub_set_install_backup_ponr(void)
> +{
> +  grub_install_backup_ponr = 1;
> +}
> +#else
> +void grub_set_install_backup_ponr(void)
> +{
> +}

This stub should be defined in header file as I proposed. Then compiler
is able to optimize it out. I will fix this before committing...

Thanks for preparing updated patch,

Daniel

