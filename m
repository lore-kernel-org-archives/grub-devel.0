Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qCknD-00055U-SG
	for mharc-grub-devel@gnu.org; Fri, 23 Jun 2023 13:41:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1qCknA-000554-IB
 for grub-devel@gnu.org; Fri, 23 Jun 2023 13:41:52 -0400
Received: from dfw.source.kernel.org ([139.178.84.217])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1qCkn8-0001Wo-Gh
 for grub-devel@gnu.org; Fri, 23 Jun 2023 13:41:52 -0400
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits))
 (No client certificate requested)
 by dfw.source.kernel.org (Postfix) with ESMTPS id 9A1B561AED
 for <grub-devel@gnu.org>; Fri, 23 Jun 2023 17:41:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0ECC4C433C9
 for <grub-devel@gnu.org>; Fri, 23 Jun 2023 17:41:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1687542108;
 bh=/tmIGxwaPHHQ8z/nk1tt4jMnaosdhQsyvTXe3mA8La8=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=eBa7OKeQk7c1tSSEo9zMymp+QmQloaTnzq8QXH9Mmb6ORAZK1qloIOk158HuCwdux
 AJ2mtSGkvAc/3gOoNBLSppIIzX+jW5f60sDqoT58YmQZb8ODqhQ413j65vyku2qvMZ
 WNeQF3khmPuZ2zqTVLTbSMLzLnMpud7t+FziHNH18Q4UfVky5cs/WD0MwM4cPNNtmB
 C+bRf+r5OoxueAcmSqmbC4F622GLkJMEFbUdpK4HyPH+iQnqGA6fsRxPgLDGZePQgF
 N68oB955h4E4XFegNpcO5BjbjQBYf9iLpuePrLXgMDHkK0Ocg04HRTb6DzkH7n0xLT
 tzBgwxsSPuWjQ==
Received: by mail-lf1-f45.google.com with SMTP id
 2adb3069b0e04-4f4b2bc1565so1278313e87.2
 for <grub-devel@gnu.org>; Fri, 23 Jun 2023 10:41:47 -0700 (PDT)
X-Gm-Message-State: AC+VfDzO0VVMU2OO8na69O9JjhDEHD4/jfzdZaYLzjB3v74Z6PE4wI/m
 gVLgdq7MgMRRPdbC4VheMut2GTdCZDBELX5K4yE=
X-Google-Smtp-Source: ACHHUZ4/kulyB3zJetkCxsrGAPTcpUd445nBbW/suJg1J6fWv4o7kTYUbqug/10fK3N9uEKViN5FuwPU1oMMOBkZo9A=
X-Received: by 2002:a05:6512:340f:b0:4f5:1418:e230 with SMTP id
 i15-20020a056512340f00b004f51418e230mr15162312lfr.52.1687542106005; Fri, 23
 Jun 2023 10:41:46 -0700 (PDT)
MIME-Version: 1.0
References: <CAHfPjO9XLrVO-rDtdxN2MwwuruZ7dg3OsSFSeo8p6JRiAxJwxg@mail.gmail.com>
 <CAHfPjO8Lenvw9OmHQWVfT9BQei2GqJn8z0WH+nN28rWC+kgduA@mail.gmail.com>
 <CAHfPjO_DDmgyA33+3ie97+Bw+dCSL_k7AwSsgW=etSV7AS2kNQ@mail.gmail.com>
 <20230623140230.vjk7b72qe32gsi5e@tomti.i.net-space.pl>
 <CAHfPjO9dP4hO24M8qkhZO7w+HvB58RZYak268XZrenSx4jBpeQ@mail.gmail.com>
In-Reply-To: <CAHfPjO9dP4hO24M8qkhZO7w+HvB58RZYak268XZrenSx4jBpeQ@mail.gmail.com>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Fri, 23 Jun 2023 19:41:34 +0200
X-Gmail-Original-Message-ID: <CAMj1kXGhLgXWDBvMDOzxQVqtsdzVUPAKOkeObOuSWpjr8vFgTw@mail.gmail.com>
Message-ID: <CAMj1kXGhLgXWDBvMDOzxQVqtsdzVUPAKOkeObOuSWpjr8vFgTw@mail.gmail.com>
Subject: Re: Bad shim signature on kernel loading with patchset from
 25.05.2023 and up
To: Tobias Powalowski <tobias.powalowski@googlemail.com>
Cc: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org, 
 Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=139.178.84.217; envelope-from=ardb@kernel.org;
 helo=dfw.source.kernel.org
X-Spam_score_int: -70
X-Spam_score: -7.1
X-Spam_bar: -------
X-Spam_report: (-7.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_HI=-5, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Fri, 23 Jun 2023 17:41:52 -0000

On Fri, 23 Jun 2023 at 16:18, Tobias Powalowski
<tobias.powalowski@googlemail.com> wrote:
>
> Am Fr., 23. Juni 2023 um 16:02 Uhr schrieb Daniel Kiper <dkiper@net-space.pl>:
>>
>> On Thu, Jun 22, 2023 at 11:40:47AM +0200, Tobias Powalowski via Grub-devel wrote:
>> > Hi tackled it down to this commit:
>> > https://git.savannah.gnu.org/cgit/grub.git/commit/
>> > ?id=6a080b9cde0be5d08b71daf17a806067e32fc13f
>>
>> I hope you run the GRUB with this [1] patch. If not please use the
>> latest upstream master. It has the patch in.
>>
>> It would be nice if you could give us more information about your shim,
>> GRUB and kernel versions too.
>>
>> Daniel
>>
>> [1] https://lists.gnu.org/archive/html/grub-devel/2023-06/msg00092.html
>
> Hi,
> shim and mokmanager is from fedora's signed shim 15.4/15.6 (does not matter both versions don't work) from here:
> https://kojipkgs.fedoraproject.org/packages/shim/
>
> Kernel is our latest Arch Linux linux 6.3.9-arch1-1
> The kernel image is not signed. Enrolling the kernel hash through MOK manager does not make it bootable anymore,
> reverting back to grub version grub-2.06.r533.g78bc9a9b2 makes it bootable.
>
> Current broken grub is in our core repository:
> grub 2.06.r566.g857af0e17-1
> All git compiled versions after my mentioned commit are not working, Daniel your mentioned patch was always applied.

Could you please try applying the hunk below?

diff --git a/grub-core/loader/efi/linux.c b/grub-core/loader/efi/linux.c
index c1eef7c9865f5d0d..49b16933809dbf44 100644
--- a/grub-core/loader/efi/linux.c
+++ b/grub-core/loader/efi/linux.c
@@ -18,6 +18,7 @@

 #include <grub/charset.h>
 #include <grub/command.h>
+#include <grub/env.h>
 #include <grub/err.h>
 #include <grub/file.h>
 #include <grub/fdt.h>
@@ -458,6 +459,11 @@ grub_cmd_linux (grub_command_t cmd __attribute__
((unused)),

   grub_dl_ref (my_mod);

+#if defined(__i386__)  || defined(__x86_64__)
+  if (grub_env_get ("shim_lock") != NULL)
+    return grub_cmd_linux_x86_legacy (cmd, argc, argv);
+#endif
+
   if (argc == 0)
     {
       grub_error (GRUB_ERR_BAD_ARGUMENT, N_("filename expected"));

