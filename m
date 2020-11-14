Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kdn5x-0003gq-4O
	for mharc-grub-devel@gnu.org; Fri, 13 Nov 2020 23:23:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:39346)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kdn5v-0003gh-93
 for grub-devel@gnu.org; Fri, 13 Nov 2020 23:23:24 -0500
Received: from mail-oo1-xc42.google.com ([2607:f8b0:4864:20::c42]:39516)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kdn5p-0004pR-O5
 for grub-devel@gnu.org; Fri, 13 Nov 2020 23:23:21 -0500
Received: by mail-oo1-xc42.google.com with SMTP id l10so2663529oom.6
 for <grub-devel@gnu.org>; Fri, 13 Nov 2020 20:23:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=tTfNjaQ/AFKEYZXuUadu/SPQaOa9apq4TkRlVncUQJQ=;
 b=va6TmDB6mj9WVYjmjlFNXQVA0cIMLqSCPUycVGUVe13+GykXyGRmVNBIFdgP0EBEbb
 R8tjjoBeDSBUz2mupaF61YGW29nvkzH7D9C1uOr/kb5lHf7WfHQcsJk9QwV4InfzjxEL
 HFSlVHnLCVA6OeTmwAhIf9+RkZ5Y8iP03g1xQz418WTaTLJ1IGJpmJ8fi+Nq3UrwKkzR
 YXoaUrgZk+RZT5XBkfoUnrIY8JV8h6rxwopRgd3blbM9VqMGt1+JKpDOtonF+uxwwF8U
 7KWJTgKx0qSF+FeziCT2pXTgKali5hjdhA1DUhtKY5u8fZcpi4Gya+7RlyaSd7pVdSSn
 3bxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=tTfNjaQ/AFKEYZXuUadu/SPQaOa9apq4TkRlVncUQJQ=;
 b=ORa8uNPmRK3GprH3ycUAsMutAweBLMjRr5rFKqNaWRrYPEP/l/g0m9Wt0NdO0Z8QPt
 2BtuNhffc/Fqh2Lr1cxbL0RHMj+ol4IB9JiICVRItBFGD3Ao/S5jN6SM+zGwabeMStuN
 ctspC/eFDJXZ0E+1IBfx1M2G0/EbWppcyIbX3jnfGup6EN6rE2VROYJan+4qfzSOxusU
 zfOk1lZL/4XFxtPgVUYGqxwF1D3nPDWsYp/XVVwpLFB81ClOE71Q+LV58DyZci9pWbFU
 sZuHdCYtUIMo0mHtnuqcPDKoTo4f2u2Qbr/Nz3da5VjBm0y6HhCsuPyLrAztz/ZV0kfN
 lIUA==
X-Gm-Message-State: AOAM531OwL0sIOkHaFZ4yqtNZ8YO5/es0JR65obTF76QBipAtH+qeb+S
 Ai0J9fsJPuFMhjf20yY+ktujXw==
X-Google-Smtp-Source: ABdhPJzPEyDzWFStbVxQ47tVHDLPVTAZk34LLPNKO5dtL3tQAAE4N1o+B/w3sLV4Ke0YE0xqoOuTQg==
X-Received: by 2002:a4a:e80b:: with SMTP id b11mr3941142oob.1.1605327796021;
 Fri, 13 Nov 2020 20:23:16 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([136.49.182.175])
 by smtp.gmail.com with ESMTPSA id o7sm2419337otk.44.2020.11.13.20.23.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 13 Nov 2020 20:23:15 -0800 (PST)
Date: Fri, 13 Nov 2020 22:23:06 -0600
From: Glenn Washburn <development@efficientek.com>
To: James Bottomley <jejb@linux.ibm.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 dovmurik@linux.vnet.ibm.com, Dov.Murik1@il.ibm.com, ashish.kalra@amd.com,
 brijesh.singh@amd.com, tobin@ibm.com, david.kaplan@amd.com,
 jon.grimm@amd.com, thomas.lendacky@amd.com, frankeh@us.ibm.com, "Dr . David
 Alan Gilbert" <dgilbert@redhat.com>
Subject: Re: [PATCH v2 0/3] Add ability to use SEV provisioned secrets for
 disk decryption
Message-ID: <20201113222306.19be1b0f@crass-HP-ZBook-15-G2>
In-Reply-To: <09df2068181c996d4417b6fe3e4fa14df17f2997.camel@linux.ibm.com>
References: <20201113222510.16958-1-jejb@linux.ibm.com>
 <20201113195038.5d9dafa3@crass-HP-ZBook-15-G2>
 <09df2068181c996d4417b6fe3e4fa14df17f2997.camel@linux.ibm.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::c42;
 envelope-from=development@efficientek.com; helo=mail-oo1-xc42.google.com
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
X-List-Received-Date: Sat, 14 Nov 2020 04:23:24 -0000

On Fri, 13 Nov 2020 18:48:30 -0800
James Bottomley <jejb@linux.ibm.com> wrote:

> On Fri, 2020-11-13 at 19:50 -0600, Glenn Washburn wrote:
> > On Fri, 13 Nov 2020 14:25:07 -0800
> > James Bottomley <jejb@linux.ibm.com> wrote:
> > 
> > > v2: update geli.c to use conditional prompt and add callback for
> > >     variable message printing and secret destruction
> > > 
> > > To achieve encrypted disk images in the AMD SEV encrypted virtual
> > > machine, we need to add the ability for grub to retrieve the disk
> > > passphrase from the SEV launch secret.  To do this, we've modified
> > > OVMF to set aside an area for the injected secret and pass up a
> > > configuration table for it:
> > > 
> > > https://edk2.groups.io/g/devel/topic/78198617#67339
> > > 
> > > The patches in this series modify grub to look for the disk
> > > passphrase
> > > in the secret configuration table and use it to decrypt any disks
> > > in
> > > the system if they are found.  This is so an encrypted image with
> > > a properly injected password will boot without any user
> > > intervention.
> > > 
> > > The three patches firstly modify the cryptodisk consumers to allow
> > > arbitrary password getters instead of the current console based
> > > one.
> > 
> > I like this idea in general.
> > 
> > > The next patch adds a '-s' option to cryptodisk to allow it to use
> > > a
> > > saved password and the final one adds a sevsecret command to check
> > > for
> > > the secrets configuration table and provision the disk passphrase
> > > from
> > > it if an entry is found.
> > 
> > I'm not in favor of this approach.  This feels like a special case
> > of providing a key file to cryptomount.  We have working (and I
> > believe merge worthy) patches for adding key file support.
> > Unfortunately, due to the current position in the grub development
> > cycle, they have not been merged.  As a side note, it might be
> > interesting to re-work the key file patch series to use the
> > arbitrary password getter mechanism you've created.
> > 
> > What I would prefer, because it feels more generic, is to have the
> > sevsecret module create a procfs entry (perhaps (proc)/sevsecret),
> > which outputs the secret data when read (or NULL string if some
> > error in finding the secret).  Then to cryptomount all devices that
> > accept the sev secret do:
> > 
> >   cryptomount -a -k (proc)/sevsecret
> > 
> > In this case you could re-use most of the code in
> > grub_efi_sevsecret_find and creating the procfs entry would be
> > trivial (see bottom of cryptodisk.c for an example on how to do
> > this).
> 
> A file interface feels slightly wrong for this.  What we need is a
> use/release envelope ... effectively a way of enforcing the lifetime
> on the secret use.  This allows a wider variety of threat models than
> the simply file model because the latter assumes an infinite lifetime
> (even though that can be hacked around using temporary filesystems).

Yep, that's exactly what I'm proposing. I don't think the file model as
it exists as a concept in *NIX has any such assumption about data
lifetimes. Sockets, pipes, and character devices are accessed as files
in *NIX, and none of those have that assumption.  I think it makes a
lot of sense to expose the data through a file-like interface that is
read once.  After a read its wiped, which feels like a socket or pipe.

> From a generality point of view it feels better to implement a file
> interface as a special case of a use/release model because it simply
> has an empty release function.
> 
> If you follow this model, a file use case would have a special
> filesecret command and the use would go like:
> 
> filesecret <file>
> cryptomount -s

This feels like a clumsy way of passing data to the cryptodisk mounting
system.  Your approach might be akin to the kernel keyring in linux,
where you have a program to manage keys and other programs that can
access the kernel key ring.  This is done so that user space doesn't
have direct access to keys because its untrusted.  I don't think we
have that concern here.

If we were to go your route, I think there should be one secret
management command that manages a database of secrets.  Perhaps
something like:

# Actually don't need this, just have the module init for
# sevsecret do this.
# keys --load sev --name sevkey
cryptomount -a -k key:sevkey

Here the secrets command could take a list of arguments to send to a
registered loader (in this case named sev) and associate the loaded key
with a name (in this case sevkey).  The -k parameter to cryptomount
would take an argument that can be "key:" followed by the name of the
associated key and use that as key material.  For the file case,
something like:

cryptomount -a -k file:(dev1)/path/to/key

or

keys --load file --name mykey1 (dev1)/path/to/key
cryptomount -a -k key:mykey1

I know next to nothing about TPM, but my understanding is that it can
have key material.  Perhaps there could there be something like:

cryptomount -a -k tpm:key1

Glenn

