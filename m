Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1m1U4W-0001Ir-Nk
	for mharc-grub-devel@gnu.org; Thu, 08 Jul 2021 09:28:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52038)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1m1U4V-0001GR-8K
 for grub-devel@gnu.org; Thu, 08 Jul 2021 09:28:07 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:38628)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1m1U4T-0004xe-Ic
 for grub-devel@gnu.org; Thu, 08 Jul 2021 09:28:07 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:38042 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1968259AbhGHN15 (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 8 Jul 2021 15:27:57 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 8 Jul 2021 15:27:54 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Sayanta Pattanayak <Sayanta.Pattanayak@arm.com>
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>, nd <nd@arm.com>,
 "javierm@redhat.com" <javierm@redhat.com>,
 "xnox@ubuntu.com" <xnox@ubuntu.com>,
 "pjones@redhat.com" <pjones@redhat.com>,
 "leif@nuviainc.com" <leif@nuviainc.com>
Subject: Re: UEFI Secureboot not succeeding with Grub 2.06 and later version
Message-ID: <20210708132754.pknmrmxagargolgn@tomti.i.net-space.pl>
References: <VI1PR08MB4477494D36C2590032C9BA6798009@VI1PR08MB4477.eurprd08.prod.outlook.com>
 <20210707131447.os4pkb6jgyevhfd6@tomti.i.net-space.pl>
 <VI1PR08MB4477E7B4FCEB1C7B1A7DF63198199@VI1PR08MB4477.eurprd08.prod.outlook.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <VI1PR08MB4477E7B4FCEB1C7B1A7DF63198199@VI1PR08MB4477.eurprd08.prod.outlook.com>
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
X-List-Received-Date: Thu, 08 Jul 2021 13:28:07 -0000

On Thu, Jul 08, 2021 at 07:04:46AM +0000, Sayanta Pattanayak wrote:
> Hi Daniel,
>
> Thanks for your reply and hope you had a great vacation.

Yeah, I had nice time.

> We use Upstream 2.06 tagged version. Mentioning below the Build Commands and Console Output.

Thanks! Please look below.

[...]

> kern/disk.c:196: Opening `hd0,gpt2'...
> disk/efi/efidisk.c:482: opening hd0
> disk/efi/efidisk.c:511: m = 0xfe6e8dc0, last block = 6efff, block size = 200, io align = 0
> disk/efi/efidisk.c:531: opening hd0 succeeded
> partmap/gpt.c:93: Read a valid GPT header
> partmap/gpt.c:115: GPT entry 0: start=2048, length=40959
> partmap/gpt.c:115: GPT entry 1: start=43008, length=409599
> kern/fs.c:56: Detecting ext2...
> kern/verifiers.c:88: file: /Image type: 3

If you use LoadImage() interface this should not happen.

I think the following code in grub-core/loader/arm64/linux.c is a culprit:

  285 static grub_err_t
  286 grub_cmd_linux (grub_command_t cmd __attribute__ ((unused)),
  287                 int argc, char *argv[])
  288 {
  289   grub_file_t file = 0;
  290   struct linux_arch_kernel_header lh;
  291   grub_err_t err;
  292
  293   grub_dl_ref (my_mod);
  294
  295   if (argc == 0)
  296     {
  297       grub_error (GRUB_ERR_BAD_ARGUMENT, N_("filename expected"));
  298       goto fail;
  299     }
  300
  301   file = grub_file_open (argv[0], GRUB_FILE_TYPE_LINUX_KERNEL);
This ---------------------------------> ^^^^^^^^^^^^^^^^^^^^^^^^^^^

You can do test and replace GRUB_FILE_TYPE_LINUX_KERNEL with GRUB_FILE_TYPE_NONE.

Daniel

