Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oLmDB-00080R-8q
	for mharc-grub-devel@gnu.org; Wed, 10 Aug 2022 09:57:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34190)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oLmD9-0007sP-71
 for grub-devel@gnu.org; Wed, 10 Aug 2022 09:57:27 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:58526)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oLmD7-0002rc-A7
 for grub-devel@gnu.org; Wed, 10 Aug 2022 09:57:26 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:38838 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2153785AbiHJNzy (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 10 Aug 2022 15:55:54 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 10 Aug 2022 15:55:52 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Paul Menzel <pmenzel@molgen.mpg.de>,
 Gerd Hoffmann <kraxel@redhat.com>
Subject: Re: [PATCH v3] efi: Add efitextmode command for getting/setting the
 text mode resolution
Message-ID: <20220810135552.swkk7pvl3p6mgy6w@tomti.i.net-space.pl>
References: <20220722071633.1287796-1-development@efficientek.com>
 <20220802153913.t32t7dvkh4o7ssjc@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220802153913.t32t7dvkh4o7ssjc@tomti.i.net-space.pl>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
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
X-List-Received-Date: Wed, 10 Aug 2022 13:57:27 -0000

On Tue, Aug 02, 2022 at 05:39:13PM +0200, Daniel Kiper wrote:
> On Fri, Jul 22, 2022 at 02:16:33AM -0500, Glenn Washburn wrote:
> > This command is meant to behave similarly to the 'mode' command of the EFI
> > Shell application. In addition to allowing mode selection by giving the
> > number of columns and rows as arguments, the command allows specifying the
> > mode number to select the mode. Also supported are the arguments "min" and
> > "max", which set the mode to the minimum and maximum mode respectively as
> > calculated by the columns * rows of that mode.
> >
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
>
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

I had to add the following fix on top of your patch.

diff --git a/include/grub/efi/api.h b/include/grub/efi/api.h
index b1cd036f4..1ef404622 100644
--- a/include/grub/efi/api.h
+++ b/include/grub/efi/api.h
@@ -536,13 +536,13 @@ typedef char grub_efi_boolean_t;
 #if GRUB_CPU_SIZEOF_VOID_P == 8
 typedef grub_int64_t grub_efi_intn_t;
 typedef grub_uint64_t grub_efi_uintn_t;
-#define PRIxGRUB_EFI_UINTN_T "lx"
-#define PRIuGRUB_EFI_UINTN_T "lu"
+#define PRIxGRUB_EFI_UINTN_T	PRIxGRUB_UINT64_T
+#define PRIuGRUB_EFI_UINTN_T	PRIuGRUB_UINT64_T
 #else
 typedef grub_int32_t grub_efi_intn_t;
 typedef grub_uint32_t grub_efi_uintn_t;
-#define PRIxGRUB_EFI_UINTN_T "x"
-#define PRIuGRUB_EFI_UINTN_T "u"
+#define PRIxGRUB_EFI_UINTN_T	PRIxGRUB_UINT32_T
+#define PRIuGRUB_EFI_UINTN_T	PRIuGRUB_UINT32_T
 #endif
 typedef grub_int8_t grub_efi_int8_t;
 typedef grub_uint8_t grub_efi_uint8_t;
@@ -550,8 +550,8 @@ typedef grub_int16_t grub_efi_int16_t;
 typedef grub_uint16_t grub_efi_uint16_t;
 typedef grub_int32_t grub_efi_int32_t;
 typedef grub_uint32_t grub_efi_uint32_t;
-#define PRIxGRUB_EFI_UINT32_T "x"
-#define PRIuGRUB_EFI_UINT32_T "u"
+#define PRIxGRUB_EFI_UINT32_T	PRIxGRUB_UINT32_T
+#define PRIuGRUB_EFI_UINT32_T	PRIuGRUB_UINT32_T
 typedef grub_int64_t grub_efi_int64_t;
 typedef grub_uint64_t grub_efi_uint64_t;
 typedef grub_uint8_t grub_efi_char8_t;

Otherwise one of Windows builds has been broken.

Daniel

