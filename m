Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nCSUq-0007HD-6Y
	for mharc-grub-devel@gnu.org; Tue, 25 Jan 2022 15:32:57 -0500
Received: from eggs.gnu.org ([209.51.188.92]:43606)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nCSUn-0007Gj-Oj
 for grub-devel@gnu.org; Tue, 25 Jan 2022 15:32:55 -0500
Received: from [2607:f8b0:4864:20::102a] (port=54916
 helo=mail-pj1-x102a.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nCSUW-0002tU-GK
 for grub-devel@gnu.org; Tue, 25 Jan 2022 15:32:40 -0500
Received: by mail-pj1-x102a.google.com with SMTP id r59so3275095pjg.4
 for <grub-devel@gnu.org>; Tue, 25 Jan 2022 12:32:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=PstEj2xyHuF53TGtEzTv6o/vi6dgYOWEkHiWbfRHhNY=;
 b=UlCBjv3cKK2yp1X3Du/w6VJ/etq9Qm3994DdRmqDCa/hDBBB4M/nrQIF7LW53eZdJU
 Fny1rIefxXTBc1A3WQSzyouSjk40giZB+uSeR38b/occJzO4bfdVUFpynwYgGc+ZtEKr
 gcrAkZE9f4ooMY3EG2MBBh35Dz9jGLp8iuTJk+QykZae40ya6VbDVKtOBfgsysFoqjoK
 GkWLo2NwEZQsi9omqUh6LmoYhyM0TSdVii41HYXEWfZgbpgngmuxhx7594NMa5HAnKLF
 GbpQXYAUAEDSnqISqYc1REfh/+P07ZqUQQKUAC/XouKDVaJ3hpxA/4y3HiOB2OyiXNYx
 PAog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=PstEj2xyHuF53TGtEzTv6o/vi6dgYOWEkHiWbfRHhNY=;
 b=DalflWMaC4oz5/HDmnOg052UJ/G0NApNCIdHBOoVkpVVKWs7DhQS5YPY7VJXNPoM7n
 oNt6yJIg2Ss3Vs3wvKhV7mZnfQSmBo6G21WRbvY4VXmYLvzKk7oWM8PAU9wW++6QhAym
 lGcJFH5bCNS5NYuKmpn9K9faaPWPzSemBUHOPcKpBbUlhCzIQyDNuJejJowK2b3A2vbl
 yvgDo6VttV53n8dlGZFcTN72f130ZG8CMHm/wqgjnsRKwW5yadhyoJlyz6AEiKNH2LIY
 tv/RQDU4NUz2jElB2gHi7r2oNVMUGiM1xkKhsHZDZ+lIrcEMPIG+IBNq/k3lO38T7VzL
 Dt/Q==
X-Gm-Message-State: AOAM5330qAqrEiRPNxqBeytvNxEXvne/DSi0+vLz3nfK/FL2rvt8NguX
 rOxKTRNKG0j+1YMo7NP9xal8BQ==
X-Google-Smtp-Source: ABdhPJy+BB0yZb9NKiQ1BBJz9z/+8sQ6S8BcqEPXWsEeygGbvvez09BflnzXKvIUMITi8BrfkZ+lyw==
X-Received: by 2002:a17:90a:7c0b:: with SMTP id
 v11mr5355218pjf.180.1643142754768; 
 Tue, 25 Jan 2022 12:32:34 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 (yal.riseup.net. [199.58.83.9])
 by smtp.gmail.com with ESMTPSA id j8sm22045217pfc.127.2022.01.25.12.32.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 25 Jan 2022 12:32:34 -0800 (PST)
Date: Tue, 25 Jan 2022 14:30:13 -0600
From: Glenn Washburn <development@efficientek.com>
To: Hernan Gatta <hegatta@linux.microsoft.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 0/5] Automatic TPM Disk Unlock
Message-ID: <20220125143013.6733fb78@crass-HP-ZBook-15-G2>
In-Reply-To: <1643033538-19024-1-git-send-email-hegatta@linux.microsoft.com>
References: <1643033538-19024-1-git-send-email-hegatta@linux.microsoft.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::102a
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::102a;
 envelope-from=development@efficientek.com; helo=mail-pj1-x102a.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-List-Received-Date: Tue, 25 Jan 2022 20:32:55 -0000

On Mon, 24 Jan 2022 06:12:13 -0800
Hernan Gatta <hegatta@linux.microsoft.com> wrote:

> This patch series adds support for automatically unlocking fully-encrypted disks
> using a TPM 2.0.
> 
> Currently, when GRUB encounters a fully-encrypted disk that it must access, its
> corresponding cryptodisk module (LUKS 1, LUKS2, or GELI) interactively prompts
> the user for a passphrase. An improvement to the boot process would be for GRUB
> to automatically retrieve the unlocking key for fully-encrypted disks from a
> protected location and to unlock these transparently. To this end, a TPM may be
> used to protect the unlocking key to a known-good state of the platform. Once
> the key is protected in this way, assuming that the platform remains
> trustworthy, GRUB can then utilize the TPM to release the key during boot and
> thus unlock fully-encrypted disks without user interaction. Such a model would
> not only be more convenient for end-users but also for virtual machines in cloud
> environments where no user is ever present.
> 
> Design
> ------
> 
> This patchset first adds a key protectors framework. This framework allows for
> key protector modules to register when loaded. A key protector is defined as a
> module that knows how to retrieve an unlocking key from a specific source. This
> patchset adds a single such key protector module that understands how to
> retrieve an unlocking key from a TPM 2.0 by unsealing a sealed key file via a
> Storage Root Key (SRK).
> 
> Additionally, this patchset expands the cryptomount command to accept a key
> protector parameter. This parameter carries the information necessary to select
> and parameterize a key protector to be used to retrieve an unlocking key for the
> disk in question. That is, given an invocation of cryptomount to mount a
> specific disk (e.g., "cryptomount (hd0,gpt2)", "cryptomount -u UUID"), a key
> protector can be used to automatically retrieve an unlocking key without an
> interactive prompt.
> 
> Lastly, this patchset also includes a new tool, grub-protect, that allows the
> user to seal a key file against a set of Platform Configuration Registers (PCRs)
> using an SRK. This sealed key file is expected to be stored in an unencrypted
> partition, such as the EFI System Partition (ESP), where GRUB can read it. The
> sealed key is then unsealed by the TPM2 key protector automatically, provided
> that the PCRs selected match on subsequent boots.

This series should include a documentation patch at a minimum. I would
also like to see a QEMU test added. But it should use my cryptomount
test series, which hasn't made it to master yet. So this shouldn't be a
hard requirement. It would be nice for someone more familiar with
Secure boot and TPM to figure out how to get it working in QEMU so we/I
can easily add it to the tests. It looks like this should work with
the required software[1].

Glenn

[1] https://en.opensuse.org/Software_TPM_Emulator_For_QEMU

> 
> Signed-off-by: Hernan Gatta <hegatta@linux.microsoft.com>
> 
> Hernan Gatta (5):
>   protectors: Add key protectors framework
>   tpm2: Add TPM Software Stack (TSS)
>   protectors: Add TPM2 Key Protector
>   cryptodisk: Support key protectors
>   util/grub-protect: Add new tool
> 
>  .gitignore                             |    1 +
>  Makefile.util.def                      |   17 +
>  configure.ac                           |    1 +
>  grub-core/Makefile.am                  |    1 +
>  grub-core/Makefile.core.def            |   10 +
>  grub-core/disk/cryptodisk.c            |   21 +-
>  grub-core/kern/protectors.c            |   98 +++
>  grub-core/tpm2/buffer.c                |  145 ++++
>  grub-core/tpm2/module.c                |  742 ++++++++++++++++++
>  grub-core/tpm2/mu.c                    |  807 +++++++++++++++++++
>  grub-core/tpm2/tcg2.c                  |  143 ++++
>  grub-core/tpm2/tpm2.c                  |  711 +++++++++++++++++
>  include/grub/protector.h               |   55 ++
>  include/grub/tpm2/buffer.h             |   65 ++
>  include/grub/tpm2/internal/functions.h |  117 +++
>  include/grub/tpm2/internal/structs.h   |  675 ++++++++++++++++
>  include/grub/tpm2/internal/types.h     |  372 +++++++++
>  include/grub/tpm2/mu.h                 |  292 +++++++
>  include/grub/tpm2/tcg2.h               |   34 +
>  include/grub/tpm2/tpm2.h               |   38 +
>  util/grub-protect.c                    | 1344 ++++++++++++++++++++++++++++++++
>  21 files changed, 5688 insertions(+), 1 deletion(-)
>  create mode 100644 grub-core/kern/protectors.c
>  create mode 100644 grub-core/tpm2/buffer.c
>  create mode 100644 grub-core/tpm2/module.c
>  create mode 100644 grub-core/tpm2/mu.c
>  create mode 100644 grub-core/tpm2/tcg2.c
>  create mode 100644 grub-core/tpm2/tpm2.c
>  create mode 100644 include/grub/protector.h
>  create mode 100644 include/grub/tpm2/buffer.h
>  create mode 100644 include/grub/tpm2/internal/functions.h
>  create mode 100644 include/grub/tpm2/internal/structs.h
>  create mode 100644 include/grub/tpm2/internal/types.h
>  create mode 100644 include/grub/tpm2/mu.h
>  create mode 100644 include/grub/tpm2/tcg2.h
>  create mode 100644 include/grub/tpm2/tpm2.h
>  create mode 100644 util/grub-protect.c
> 

