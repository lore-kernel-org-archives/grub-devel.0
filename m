Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pxGKt-0006Ml-Vj
	for mharc-grub-devel@gnu.org; Thu, 11 May 2023 20:08:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsorense@csclub.uwaterloo.ca>)
 id 1pxGKs-0006Ma-Cw
 for grub-devel@gnu.org; Thu, 11 May 2023 20:08:38 -0400
Received: from caffeine.csclub.uwaterloo.ca
 ([2620:101:f000:4901:c5c:0:caff:e12e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsorense@csclub.uwaterloo.ca>)
 id 1pxGKp-00043a-Pz
 for grub-devel@gnu.org; Thu, 11 May 2023 20:08:38 -0400
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
 id C9CB04604A9; Thu, 11 May 2023 20:08:13 -0400 (EDT)
Date: Thu, 11 May 2023 20:08:13 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: matoro <matoro_mailinglist_grub-devel@matoro.tk>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 dkiper@net-space.pl
Subject: Re: [PATCH v2 1/6] ia64: Remove support
Message-ID: <ZF2DbTABrqko6DVu@csclub.uwaterloo.ca>
References: <20230511120640.3518732-1-ardb@kernel.org>
 <20230511120640.3518732-2-ardb@kernel.org>
 <8b8ef9b94cb8ce54e24bb2d1954fa35af11636f4.camel@physik.fu-berlin.de>
 <CAMj1kXGTh531PL4sexOC2ERV=rAd=XBHc9fBdA0ZZq_6rVyPdA@mail.gmail.com>
 <d875f33881a025ad967fbbbe97db52c8504a4e52.camel@physik.fu-berlin.de>
 <CAMj1kXEy7d3WxP9ExR5puaVk0V9b7i9ezFY8QXBJEQnj-1PVEg@mail.gmail.com>
 <d76516a8f3e4191037f67dff04cb1e26@matoro.tk>
 <CAMj1kXFsy0afqfgmnnvEV7AdSQd+K39ZxUeU3s73BqEeqg5d1g@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAMj1kXFsy0afqfgmnnvEV7AdSQd+K39ZxUeU3s73BqEeqg5d1g@mail.gmail.com>
From: Lennart Sorensen <lsorense@csclub.uwaterloo.ca>
Received-SPF: pass client-ip=2620:101:f000:4901:c5c:0:caff:e12e;
 envelope-from=lsorense@csclub.uwaterloo.ca; helo=caffeine.csclub.uwaterloo.ca
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 12 May 2023 00:08:38 -0000

On Fri, May 12, 2023 at 12:09:14AM +0200, Ard Biesheuvel wrote:
> Thanks, this could be helpful if we manage to find people that have
> the bandwidth to keep working on this. Would you be willing to spend
> time and development effort yourself on building and installing GRUB
> from the upstream repository on this machine (which is a bit more
> complicated than running kernels or user space programs)? Which distro
> and version are you using btw?
> 
> And just out of curiosity, why does this matter to you? Given that the
> ia64 firmware, the hardware and the linux boot protocol have not
> changed in a decade, wouldn't it make much more sense to stick with a
> stable, current version of GRUB, assuming that these are machines that
> need to be kept in working order? What kind of workloads are you
> running on these machines?
> 
> For ia64, there are no upsides to running newer GRUB code with changes
> applied to the EFI layer, as these involve protocols and other
> functionality that the ia64 firmware simply does not implement. In the
> best case, it works exactly the same as it does today. In the worst
> case, it bricks your box and someone has to go down and reinstall the
> bootloader (or more) using some kind of rescue image. Future EFI work
> will be focused on tightening memory permissions and implementing
> other robustness and hardening improvements, and these changes might
> tickle bugs in older firmware in ways we cannot anticipate at this
> point.
> 
> So what exactly would we be trying to achieve by keeping ia64
> supported in upstream GRUB? Is it really important enough to justify
> asking contributors to spend time and effort on it rather than on
> something else?

I don't personally care about IA64 (I think the architecture was awful,
right from when it was announced), but I don't understand some people's
desire to delete code that is working.

If the code works, why not leave it alone?  Unless it gets in the way
of doing some big API change that affects lots of different parts of
the code, how does it add to anyone's effort?  You don't have to compile
test the code if it is only used on an architecture you don't work with.
The people that do use that architecture can take care to make sure it
still builds and fix it if needed.

Now if the code ends up broken and no one actually cares to fix it,
OK at that point you should probably remove it, but until it breaks or
actually gets in the way (not just in theory), there really doesn't seem
to be any reason to delete it.  Removing it in fact is work, and if
someone else still wants to work with it, you just made their effort
even higher.

The linux kernel I believe is considering dropping support for 486
recently because it was actually making it harder to maintain locking
code.  So in that case it is causing a maintenance problem and it seemed
quite justified to consider removing it.  I don't think they have actually
done so yet, but at least they are considering it.

-- 
Len Sorensen

