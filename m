Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nC8ez-0007lO-N3
	for mharc-grub-devel@gnu.org; Mon, 24 Jan 2022 18:22:05 -0500
Received: from eggs.gnu.org ([209.51.188.92]:48952)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <didier@slint.fr>) id 1nC8ey-0007lC-DN
 for grub-devel@gnu.org; Mon, 24 Jan 2022 18:22:04 -0500
Received: from darkstar.slint.fr ([172.105.89.79]:47364)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <didier@slint.fr>) id 1nC8ew-0006CE-BG
 for grub-devel@gnu.org; Mon, 24 Jan 2022 18:22:04 -0500
Received: from [192.168.1.37] (men75-h08-176-172-247-100.dsl.sta.abo.bbox.fr
 [176.172.247.100])
 by darkstar.slint.fr (Postfix) with ESMTPSA id F0F192015B
 for <grub-devel@gnu.org>; Mon, 24 Jan 2022 23:21:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=slint.fr; s=default;
 t=1643062914; bh=3LWZNVb7yD2L5603hfREACuIa0Et8I714qynxKo3AxY=;
 h=Date:Subject:To:References:From:In-Reply-To:From;
 b=RGEVOD/Js1nIgnf+YG6CWbdsaybi6ogO/Dlwp/DBqCQfM3icb45VW5NiTkzL9mjmi
 Kq/4gsBvjXvD+rQ2luSdwSfAhdjkYHdpQIjl9xuoqNma/aiI+9dsUMmCyXvBkbXKCc
 0pLBfDXLhlPMnenSdQ0jE2GUTXMJEu7/OjEMR9BFrx5EYTdEVwzGr8RRLjoBqL9f0d
 btSI0eOV7ac6Pw2HGTVclRuDU5oK7n5BAu+encJluu0feymWfar4vB1if4iGJ78tJG
 wCbpoj6ysSGdJ5UPnD0FSMYgyivjwUm+Cy5RQ9O4gGcohxNNMtDNDd7p5Od56l/RfT
 Ti958cMIoVvAA==
Message-ID: <d788073e-d76a-eb75-25e8-6b8449ed42f8@slint.fr>
Date: Tue, 25 Jan 2022 00:21:56 +0100
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.5.0
Subject: Re: [PATCH 0/5] Automatic TPM Disk Unlock
Content-Language: en-US
To: grub-devel@gnu.org
References: <1643033538-19024-1-git-send-email-hegatta@linux.microsoft.com>
From: Didier Spaier <didier@slint.fr>
In-Reply-To: <1643033538-19024-1-git-send-email-hegatta@linux.microsoft.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=172.105.89.79; envelope-from=didier@slint.fr;
 helo=darkstar.slint.fr
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, NICE_REPLY_A=-0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 24 Jan 2022 23:22:04 -0000

Hi,

Le 24/01/2022 à 15:12, Hernan Gatta a écrit :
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

Sorry for a newbie question (I plan to allow installing Slint on a Secure Boot
enabled machine if/when I can but know almost nothing yet on this topic).

Currently we allow in the "auto" mode of installation to install Slint in a
fully encrypted drive (minus the ESP and the BIOS Boot partition), the user
typing then a passphrase only once when politely requested by GRUB before
displaying its menu (without using LVM as we store a LUKS key in the initramfs).

The main purpose is to forbid access to the system when the machine is powered
off, for instance in case of a laptop stolen during a travel.

Would the feature you describe possibly allow to circumvent this protection?

Thanks,
Didier
--
Didier Spaier
Slint maintainer

