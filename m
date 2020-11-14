Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kdkiN-0007VQ-4G
	for mharc-grub-devel@gnu.org; Fri, 13 Nov 2020 20:50:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:48726)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kdkiK-0007T7-MI
 for grub-devel@gnu.org; Fri, 13 Nov 2020 20:50:52 -0500
Received: from mail-ot1-x32e.google.com ([2607:f8b0:4864:20::32e]:45205)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kdkiF-0002h6-Fn
 for grub-devel@gnu.org; Fri, 13 Nov 2020 20:50:51 -0500
Received: by mail-ot1-x32e.google.com with SMTP id k3so10649858otp.12
 for <grub-devel@gnu.org>; Fri, 13 Nov 2020 17:50:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=k73sA8Ygwbog5vVAWBs6oXolX6F64MZQ9Lb9UIG2pj8=;
 b=kpB6MBAWhEi/LVPUJVkPXK+9kM7FPWKaQ3sBCjN3nvN3c3SlweGqLDoK0BJV2REVIM
 cs5HjcSLfI3niuImCu/q49wtxLFFMeDQA5gYOJguwuJOiqGW05dI8KBG3g8vL3YaQaxI
 2MzIyeNVJn9W1tWmLbhOBzX25mlSltwXLmqOhTrb6K37tEwlyvn9e+ioU1siZlZWjkSb
 p+ArIabfR3YXLx8PM37mK7qZSpW8KlVp+fgpXw8QeOTfXM/zIvWjMvryjEQsiIvWsZJA
 b8vj7767OebI3pbTkpU5YlI3VT/TgUqykEP6S/3W4vmk+G+N9XCEidbsth8/HmYPmEPg
 h/GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=k73sA8Ygwbog5vVAWBs6oXolX6F64MZQ9Lb9UIG2pj8=;
 b=e2ddBo8CzXCNSzrwbFykdDZp7TQ9EXIxRn1McDvuk/ZuQQIw4cH2Aq3LZIaV74z9SH
 3zsjfh1Djm3fjG58on5L1paUOUuqgZTEd+qGTkB6iNRz4Z7XgwWvpTgaHOuElev/K2b7
 /MX5ctuf4iM4J+A9PfRAo5dHP5CMiFRMoeaDLDQ+sHRTjeZ1ZHVpf5hcPhfCvXV9Y/aa
 Fr5szpFI5DW1XnmXGLlr0x9+FKRqXh3bhScqY4bVfy1VFCyK4pWj4k5EenZAV9JxHmS9
 TNfNvybMDakY5LV5wNBIT4S9F43PbtpdpAkuaOMsJky5OxiQEFrDwv5ZL7YkJsVZ5Y9S
 FLYw==
X-Gm-Message-State: AOAM533uEYszMW2ykw3jzT2GN7DDSlDP8xdjPEZraGGfqLO5OkcRDiXH
 CIRbVOzDYat/StiMhOdIhqmnaA==
X-Google-Smtp-Source: ABdhPJxUvlmd2m9ogxPILd7XL1pY1ll9L8KBH/VXhl0J2QOELB8551NVSs4/jLwWdcO0ur7znJ3zTg==
X-Received: by 2002:a9d:2206:: with SMTP id o6mr3724896ota.244.1605318644983; 
 Fri, 13 Nov 2020 17:50:44 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([136.49.182.175])
 by smtp.gmail.com with ESMTPSA id z19sm2339179otm.58.2020.11.13.17.50.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 13 Nov 2020 17:50:44 -0800 (PST)
Date: Fri, 13 Nov 2020 19:50:38 -0600
From: Glenn Washburn <development@efficientek.com>
To: James Bottomley <jejb@linux.ibm.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 dovmurik@linux.vnet.ibm.com, Dov.Murik1@il.ibm.com, ashish.kalra@amd.com,
 brijesh.singh@amd.com, tobin@ibm.com, david.kaplan@amd.com,
 jon.grimm@amd.com, thomas.lendacky@amd.com, frankeh@us.ibm.com, "Dr . David
 Alan Gilbert" <dgilbert@redhat.com>
Subject: Re: [PATCH v2 0/3] Add ability to use SEV provisioned secrets for
 disk decryption
Message-ID: <20201113195038.5d9dafa3@crass-HP-ZBook-15-G2>
In-Reply-To: <20201113222510.16958-1-jejb@linux.ibm.com>
References: <20201113222510.16958-1-jejb@linux.ibm.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::32e;
 envelope-from=development@efficientek.com; helo=mail-ot1-x32e.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Sat, 14 Nov 2020 01:50:53 -0000

On Fri, 13 Nov 2020 14:25:07 -0800
James Bottomley <jejb@linux.ibm.com> wrote:

> v2: update geli.c to use conditional prompt and add callback for
>     variable message printing and secret destruction
> 
> To achieve encrypted disk images in the AMD SEV encrypted virtual
> machine, we need to add the ability for grub to retrieve the disk
> passphrase from the SEV launch secret.  To do this, we've modified
> OVMF to set aside an area for the injected secret and pass up a
> configuration table for it:
> 
> https://edk2.groups.io/g/devel/topic/78198617#67339
> 
> The patches in this series modify grub to look for the disk passphrase
> in the secret configuration table and use it to decrypt any disks in
> the system if they are found.  This is so an encrypted image with a
> properly injected password will boot without any user intervention.
> 
> The three patches firstly modify the cryptodisk consumers to allow
> arbitrary password getters instead of the current console based one.

I like this idea in general.

> The next patch adds a '-s' option to cryptodisk to allow it to use a
> saved password and the final one adds a sevsecret command to check for
> the secrets configuration table and provision the disk passphrase from
> it if an entry is found.

I'm not in favor of this approach.  This feels like a special case of
providing a key file to cryptomount.  We have working (and I believe
merge worthy) patches for adding key file support. Unfortunately, due
to the current position in the grub development cycle, they have not
been merged.  As a side note, it might be interesting to re-work the
key file patch series to use the arbitrary password getter mechanism
you've created.

What I would prefer, because it feels more generic, is to have the
sevsecret module create a procfs entry (perhaps (proc)/sevsecret),
which outputs the secret data when read (or NULL string if some error
in finding the secret).  Then to cryptomount all devices that accept
the sev secret do:

  cryptomount -a -k (proc)/sevsecret

In this case you could re-use most of the code in
grub_efi_sevsecret_find and creating the procfs entry would be trivial
(see bottom of cryptodisk.c for an example on how to do this).

One potential issue could be getting error messages from
grub_efi_sevsecret_find back to the user and a solution could be to
replace the grub_error with grub_dprintf("sev", ...) statements and set
debug=sev unconditionally.  In most cases no output would be
generated, but some debug log messages should be generated on error.

Also, if this series does end up adding an option to cryptomount, a
documentation patch should be added.  I think we should start
documenting procfs paths as well.

Also, out of curiosity, is it possible that there are multiple
GRUB_EFI_DISKPASSWD_GUID entries defined?  You only get the first one,
but I'm wondering if the spec allows for more.

> With all this in place, the sequence to boot
> an encrypted volume without user intervention is:
> 
> sevsecret
> cryptomount -s
> source (crypto0)/boot/grub.cfg
> 
> Assuming there's a standard Linux root partition.
> 
> James

Glenn

