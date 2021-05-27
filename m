Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lmL4j-0004zS-3O
	for mharc-grub-devel@gnu.org; Thu, 27 May 2021 14:49:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45290)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <luizluca@gmail.com>)
 id 1lmL4e-0004yu-Bt
 for grub-devel@gnu.org; Thu, 27 May 2021 14:49:40 -0400
Received: from mail-pg1-x52e.google.com ([2607:f8b0:4864:20::52e]:43753)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <luizluca@gmail.com>)
 id 1lmL4T-0003Dj-GR
 for grub-devel@gnu.org; Thu, 27 May 2021 14:49:34 -0400
Received: by mail-pg1-x52e.google.com with SMTP id e22so597350pgv.10
 for <grub-devel@gnu.org>; Thu, 27 May 2021 11:49:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=5g/6gGE0tuEa8izZPG81vCKpUoggYvujwhiiwJIFVoc=;
 b=P7aHH3K7fVYW2tI/ub0EcAtlALgBrREVnjYVIAanY/bvgKddTcqYJhL/IsQtILov5Q
 bMW+0iK2VsE+jqoXXpMj34tZx9KjbAePCsfHnRu2TbQRfBpfnVHULa5sAtIwfs0KV7TY
 omPZ30znxDbD6tuV8RNYtxO21s1QEDfWGLPdqTrtpIPXg3oZgYqQ3LmZgE67h/yP2Dk1
 MvTXI6Fl8Qtrjbd8BlXHFe9HzFojcoSsjEBMnbcnVmxHznczPbW9GfoBrk+niL2o+HK1
 VCSO9z2qy3Mww2pA38FV89wAVh1+NqvyIoXUWc+Q7bNdoNOvv5l4yTRIrZXVSXR39uVp
 DtuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=5g/6gGE0tuEa8izZPG81vCKpUoggYvujwhiiwJIFVoc=;
 b=IUTuBRbbyPOUSna4hl87A7XmOUoko3RUvssn+SLx8LRjhTYgGRRq6Q2x6LOm5aJT4z
 hnESPyvWnqGJn04kV9J9SCUPOR4A+dkOswh7WLarOMP6znT0x1A1qefdOA5pV1WeAULL
 qF95AMO1bK4hof7fVryemAQboddRQ/nZmtr5dRSOoc0QgXAVJ+aB7oUdmn8JEW4ZByFH
 tCxosC0adfln6yV9wC5LtUnvGzZYqWlBms1v/jyvEuOImofBDur810keH4OwM4BNhHv1
 +o9fqMw/FYYJ9uHm66IIEgYzX2RzDAkOYOgs1OV4ikue0In8y7TA6D7IA2P4cWmsihCi
 uP8g==
X-Gm-Message-State: AOAM532bt+IPKhoQjcwQNKaqOlCSrN4PFm5b/WhMV8LVNb3f7Ph1o8l4
 JpgS9ot+TUHJTTZt1QtFF/iBcTmqEv1gLFHuEr922c2+nHcT7Q==
X-Google-Smtp-Source: ABdhPJzapRuSKQv7cyLlXahtBjvBV3W8eNpujV8hUg90UVOtF+zUu41gXudKbr9b5AGKDnyDjZl9kPqzpnmxj9rD+zw=
X-Received: by 2002:a62:d0c2:0:b029:2d9:529f:f4ef with SMTP id
 p185-20020a62d0c20000b02902d9529ff4efmr5135736pfg.41.1622141365593; Thu, 27
 May 2021 11:49:25 -0700 (PDT)
MIME-Version: 1.0
References: <CAJCQCtRkJ+LJB2CMg=meqn4jsV08wWPwf26DtBFAvOFcGYfH5A@mail.gmail.com>
 <20210526091621.GB3985@mercury>
 <CAJCQCtS5yOvX3b232efi2OnmR7Ss4Sz5tjptnCnf=k-0d8pOTw@mail.gmail.com>
 <20210527085942.GA8422@mercury>
In-Reply-To: <20210527085942.GA8422@mercury>
From: Luiz Angelo Daros de Luca <luizluca@gmail.com>
Date: Thu, 27 May 2021 15:49:14 -0300
Message-ID: <CAJq09z6zjOgkWiTCrJ+rNa5V_qO2hdf1=MsjUX0uiUmVLM1S1g@mail.gmail.com>
Subject: Re: RFC: A partition for grubenv, etc.
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Chris Murphy <lists@colorremedies.com>, Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::52e;
 envelope-from=luizluca@gmail.com; helo=mail-pg1-x52e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Thu, 27 May 2021 18:49:42 -0000

This was already discussed in this ML a couple of times.

It is not uncommon for some FS to have an unused header space. This
happens for btrfs and SUSE patches grub2 to use it:
https://build.opensuse.org/package/view_file/openSUSE:Factory/grub2/grub2-grubenv-in-btrfs-header.patch?expand=1.
It is a "workaround", specific for a single FS that needs to be
redesigned for each FS where grub cannot write to.
Its complexity grows with each new FS.

I think that grub should offer an alternative way to store grubenv
independently from FS in use. Grub already requires some spare space
for stage 1.5 and grub could use the remaining space after that for
grubenv. For BIOS with DOS partitions, it uses the blocks between
MBR and the first partition (sector 63 or 2048 for recent disks). For
BIOS with GPT, grub already requires a grub-bios partition (normally
way bigger than needed). And for UEFI, as it was already mentioned,
there is an EFI partition. I know I'm not considering anything
but x86 but it is where this issue happens. A new dedicated partition
might be overkill and only mostly only useful for GPT, where there
are already partitions dedicated for booting (grub bios boot or EFI).

My proposal would be an additional source for grubenv. SUSE still uses
the FS /boot/grub2/grubenv to store a
env_block variable (as well as other variables) that, if present, will
point to where an additional grubenv should be. My proposal is quite
the same,
but not limited to BTRFS.

grub2-mkconfig could be opportunistic, using only /boot/grub2/grubenv
when it is writable by grub, /boot/EFI when present, btrfs first
blocks or stage1.5 data when everything
else fails. Grub and userland tools would only need to check if the
"normal" grubenv does define a "$grubenv_device", "$grubenv_block" or
"$grubenv_include".

As it was mentioned, grubenv should be grub.cfg specific, not image
specific. As /boot/grub2/grubenv is still in use, each grub.conf would
still point to a different grubenv file that would include
a different grubenv_{device,block,include}. grubenv could contain an
uuid variable to help grub2-mkconfig and grub iteratively look for a
matching grub_block or allocate a new slot.
Something like this:

/boot/grub2/grubenv
grubenv_device=(hd0,msdos4)
grubenv_block=0 # for btrfs
grubenv_maxblock=64 # for btrfs 0x10000 (btrfs header location) /
0x400 (grubenv size)
# grubenv_block=1234 for stage1.5 area where 1234 is the stage1.5 size in blocks
grubenv_uuid=3dfd5d2a-7314-47dc-ba5a-e02aa2b00749

(hd0,msdos4)@0
grubenv_uuid=3dfd5d2a-7314-47dc-ba5a-e02aa2b00749
next_boot=2

With a simple grub.cfg scriptlet (using not valid syntax):

if [ "$grubenv_include" ]; then
   # for EFI
   load_env $grubenv_include
fi
if [ "$grubenv_device" ] && [ "$grubenv_block" ]; then
  for n in {1..$grubenv_maxblock}; do
     if [ "$grubenv_uuid" ]; then
       expected_uuid=$grubenv_uuid
       load_env -d $grubend_device -b $grubenv_block grubenv_uuid
       if [ "$grubenv_uuid" != "$expected_uuid" ]; then
         grubenv_uuid=$expected_uuid
         grubenv_block++
         continue
       fi
     fi
     # I hope it checks the header...
     if ! load_env -d $grubend_device -b $grubenv_block; then
       # not found or failed
       grubenv_device=
       grubenv_block=
     fi
     break
  fi
...
if [ "$grubenv_device" ] && [ "$grubenv_block" ]; then
   save_env -d $grubend_device -b $grubenv_block grubenv_uuid
fi

The problem is that the location of every single /boot/grub2/grubenv
is not deterministic. It would be hard to safely garbage-collect
unused grubenv blocks.
I think that whenever grub2-editenv writes a block, it should
rightshift the available area ($grubenv_maxblock) and add or move the
modified grubenv to position 0
(the hottest block). Eventually all unused grubenv blocks will be
dropped during the rightshift.

I'm not trying to solve every single corner case but I'm suggesting
changes that would empower the OS to solve the issue (requiring a
partition with writable FS for grubenv).
For most cases where grubenv is not writable today, it could
automatically solve the issue. For others where multiple complex
grub.conf/grubenv are in use,
it would give tools to the advanced user to manually solve the issue.
I'm not worried about advanced users because they can today create a
dedicated fat32 partition with
manually defined grubenv path. I'm thinking about distributions and
the general user that marginally knows what grub is.

Regards,

---
     Luiz Angelo Daros de Luca
            luizluca@gmail.com

