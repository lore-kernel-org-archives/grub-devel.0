Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zk4u7-00058i-QD
	for mharc-grub-devel@gnu.org; Thu, 08 Oct 2015 02:42:15 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37891)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=709d50aec=Stefano.Stabellini@citrix.com>)
	id 1Zhgc8-0003Yt-Do
	for grub-devel@gnu.org; Thu, 01 Oct 2015 12:21:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=709d50aec=Stefano.Stabellini@citrix.com>)
	id 1Zhgc5-0006ZG-1g
	for grub-devel@gnu.org; Thu, 01 Oct 2015 12:21:48 -0400
Received: from smtp02.citrix.com ([66.165.176.63]:28378)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=709d50aec=Stefano.Stabellini@citrix.com>)
	id 1Zhgc4-0006Yu-Tl
	for grub-devel@gnu.org; Thu, 01 Oct 2015 12:21:44 -0400
X-IronPort-AV: E=Sophos;i="5.17,618,1437436800"; d="scan'208";a="307445564"
Date: Thu, 1 Oct 2015 17:19:21 +0100
From: Stefano Stabellini <stefano.stabellini@eu.citrix.com>
X-X-Sender: sstabellini@kaball.uk.xensource.com
To: Stefano Stabellini <stefano.stabellini@eu.citrix.com>
Subject: Re: [PATCH v3 0/4] arm64: Add Xen boot support (via fdt)
In-Reply-To: <alpine.DEB.2.02.1509301522450.14155@kaball.uk.xensource.com>
Message-ID: <alpine.DEB.2.02.1510011714390.14155@kaball.uk.xensource.com>
References: <=fu.wei@linaro.org>
	<1437628583-23667-1-git-send-email-fu.wei@linaro.org>
	<CADyBb7uXHPTHob=UTCbZ=zxKDZxycg3YM+PFu2nnn4D=Mo5a=w@mail.gmail.com>
	<CADyBb7vSU-So9+eGZNGOzg+SE8KpkmHCAwmkf1dCNnaa+tHQBg@mail.gmail.com>
	<alpine.DEB.2.02.1509301522450.14155@kaball.uk.xensource.com>
User-Agent: Alpine 2.02 (DEB 1266 2009-07-14)
MIME-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"
X-DLP: MIA1
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 66.165.176.63
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	xen-devel@lists.xensource.com, Ian Campbell <Ian.Campbell@citrix.com>,
	Andrei Borzenkov <arvidjaar@gmail.com>, Vladimir
	Serbinenko <phcoder@gmail.com>, Leif Lindholm <leif.lindholm@linaro.org>,
	Ryan Harkin <ryan.harkin@linaro.org>,
	Linaro UEFI Mailman List <linaro-uefi@lists.linaro.org>,
	Jon Masters <jcm@redhat.com>, Fu Wei <fu.wei@linaro.org>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 01 Oct 2015 16:21:53 -0000

On Wed, 30 Sep 2015, Stefano Stabellini wrote:
> Hi Fu,
> 
> I backported your patches to the CentOS aarch64 grub2 rpm.  I am testing
> it on X-Gene with EFI firmware. It works fine when booting Xen, but
> booting native kernels (no Xen) doesn't work anymore. Grub prints
> 
> error: out of memory.
> 
> Press any key to continue...
> 
> grub is still able to continue and load Linux, but then the kernel fails
> to boot with "Cannot open root device", even though the grub config is
> still same as before and the rootfs (which is xfs) hasn't changed.
> Reverting the patches solved the problem.
> 
> Do you have any ideas on what is causing the issue? Maybe the initramfs
> hasn't been properly loaded?

It looks like the following chunk of commit
f8451af8251a3866cb8b7307b9917dd5d34fbd0a "arm64: Export useful functions
from linux.c" causes troubles:


diff --git a/grub-core/loader/linux.c b/grub-core/loader/linux.c
index 117232f..a63a11a 100644
--- a/grub-core/loader/linux.c
+++ b/grub-core/loader/linux.c
@@ -205,7 +205,8 @@ grub_initrd_init (int argc, char *argv[],
       initrd_ctx->nfiles++;
       initrd_ctx->components[i].size
        = grub_file_size (initrd_ctx->components[i].file);
-      initrd_ctx->size += ALIGN_UP (initrd_ctx->components[i].size, 4);
+      if (argc != 1)
+       initrd_ctx->size += ALIGN_UP (initrd_ctx->components[i].size, 4);
     }
 
   if (newc)


Simply removing this change seems to fix the issue and Xen still boots
fine.

