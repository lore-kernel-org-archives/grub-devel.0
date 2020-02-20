Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j4q7s-0001tp-IN
	for mharc-grub-devel@gnu.org; Thu, 20 Feb 2020 13:00:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:45726)
 by lists.gnu.org with esmtp (Exim 4.90_1) (envelope-from <ps@pks.im>)
 id 1j4q7q-0001tC-OA
 for grub-devel@gnu.org; Thu, 20 Feb 2020 13:00:39 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <ps@pks.im>) id 1j4q7p-0007D4-NY
 for grub-devel@gnu.org; Thu, 20 Feb 2020 13:00:38 -0500
Received: from wout3-smtp.messagingengine.com ([64.147.123.19]:56651)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <ps@pks.im>) id 1j4q7p-0007CS-C5
 for grub-devel@gnu.org; Thu, 20 Feb 2020 13:00:37 -0500
Received: from compute1.internal (compute1.nyi.internal [10.202.2.41])
 by mailout.west.internal (Postfix) with ESMTP id 254215D3;
 Thu, 20 Feb 2020 13:00:36 -0500 (EST)
Received: from mailfrontend1 ([10.202.2.162])
 by compute1.internal (MEProxy); Thu, 20 Feb 2020 13:00:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=from
 :to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding; s=fm3; bh=tyeSONiyBLGkU
 QC+9Te9H+krr8jCrPVJNycfyffQQLo=; b=NmoadtrYAYxpTtuV2TCjXZMH7A5BY
 wEW3TpgUhDi5Oq+mlrFEb7HlaWWcFMw/DlyZJBWVKvUbNsvnNH0/GpNaSEPt86ll
 K42vJv/O0+XrIfmvaezauyMxpvYxRbygI7jVPN6dq4iFx094JgPNI5OqmzxSpyA7
 gz3uhB8RjPkAOx4ejMXG7eY5splgj802kJwg7kBqACUM1VNibmpjq/2QBSAmTPN1
 frAkC21vfLV99IbjU1CLlqdU194QzrdnM/9mLJDiKw0fPRNpbH41NXWaz9eeFIXW
 +DWBpyl0LtziwL6OmB4q+v9npZGdx3C3C43NHThdPUX7oyCQQM9cz2Qeg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-transfer-encoding:date:from
 :in-reply-to:message-id:mime-version:references:subject:to
 :x-me-proxy:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
 fm2; bh=tyeSONiyBLGkUQC+9Te9H+krr8jCrPVJNycfyffQQLo=; b=t9oZcWNJ
 116WgWGf9HYcYjdS3P45dhL8cliB4ebrg3MKkNnobuoo8qjy+Zo2Ib9oLWJKh1XE
 ppzYr0hIrLOXO5kR/PcUBjej2ofTEfDDETXq/m5KO/8vlFYskf/9nYBhgqpNnUxN
 ejG9vH8mz615mqRObTUswwDd/2FL6iRtPnx6+ieYUMIvCWrz4cMNrrEJUzvYf/5d
 4QmBLtactipdGTb/4jzkpLx6XaZGjWp4IEnDQNfLq2/ucEfhzTnLYLmoO+sBThPU
 5atlYDXcQOfu7rigRqGTsUqDxgkh98t6c0zHNBsZBVUD++6ew0OEzRXSOg8eITfy
 ois0/2Xnj0Uptw==
X-ME-Sender: <xms:Q8lOXsADai5R5-yHiu_TkYR3iWTf1WUrTORoyFyZMrJGSyXPxZb0Mw>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedugedrkedvgddutdelucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhephffvufffkffojghfggfgsedtkeertdertddtnecuhfhrohhmpefrrghtrhhi
 tghkucfuthgvihhnhhgrrhguthcuoehpshesphhkshdrihhmqeenucfkphepjeekrdehhe
 drvddvrddujeenucevlhhushhtvghrufhiiigvpedtnecurfgrrhgrmhepmhgrihhlfhhr
 ohhmpehpshesphhkshdrihhm
X-ME-Proxy: <xmx:Q8lOXlU0vltB6J_FALnW91qyEWORPwQnMGWXat6-cBA-OmGI9AIPjA>
 <xmx:Q8lOXj0ZyJwTEeGNE9qT-ft9EjyGyzO-Dy8yGzeK6dxMiF2coDM8-w>
 <xmx:Q8lOXrgQCLkQKKbcIv0wsAYMIOu6IyRGTH3m8RdPPJ05X82-jMT1nA>
 <xmx:Q8lOXlFsT_2-YdoiUzzJuy06gDlvG9HbmTdL5WvFL1qCXhtXusRZ-w>
Received: from vm-mail (x4e371611.dyn.telefonica.de [78.55.22.17])
 by mail.messagingengine.com (Postfix) with ESMTPA id A30E0328005D;
 Thu, 20 Feb 2020 13:00:34 -0500 (EST)
Received: from localhost (ncase [10.192.0.11])
 by vm-mail (OpenSMTPD) with ESMTPSA id 5d4e9b6a
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Thu, 20 Feb 2020 18:00:31 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Patrick Steinhardt <ps@pks.im>, Daniel Kiper <daniel.kiper@oracle.com>,
 gmazyland@gmail.com, leif@nuviainc.com, agraf@csgraf.de, pjones@redhat.com,
 mjg59@google.com, phcoder@gmail.com
Subject: [PATCH v2 2/6] types.h: add UINT-related macros needed for Argon2
Date: Thu, 20 Feb 2020 19:00:50 +0100
Message-Id: <e81db7d95900fd325779fc01aba9ead317ab1ff5.1582221462.git.ps@pks.im>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1582221462.git.ps@pks.im>
References: <cover.1580998938.git.ps@pks.im> <cover.1582221462.git.ps@pks.im>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 64.147.123.19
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
X-List-Received-Date: Thu, 20 Feb 2020 18:00:39 -0000

For the upcoming import of the Argon2 library, we need the macros
GRUB_UINT32_MAX, GRUB_UINT32_C and GRUB_UINT64_C. Add them as a
preparatory step.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 include/grub/types.h | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/include/grub/types.h b/include/grub/types.h
index 035a4b528..35ba900dd 100644
--- a/include/grub/types.h
+++ b/include/grub/types.h
@@ -137,6 +137,7 @@ typedef grub_int32_t	grub_ssize_t;
 #define GRUB_SHRT_MAX 0x7fff
 #define GRUB_SHRT_MIN (-GRUB_SHRT_MAX - 1)
 #define GRUB_UINT_MAX 4294967295U
+#define GRUB_UINT32_MAX 4294967295U
 #define GRUB_INT_MAX 0x7fffffff
 #define GRUB_INT_MIN (-GRUB_INT_MAX - 1)
 #define GRUB_INT32_MAX 2147483647
@@ -151,6 +152,13 @@ typedef grub_int32_t	grub_ssize_t;
 #endif
 # define GRUB_LONG_MIN (-GRUB_LONG_MAX - 1)
 
+# define GRUB_UINT32_C(x) x ## U
+# if GRUB_ULONG_MAX >> 31 >> 31 >> 1 == 1
+#  define GRUB_UINT64_C(x) x##UL
+# elif 1
+#  define GRUB_UINT64_C(x) x##ULL
+# endif
+
 typedef grub_uint64_t grub_properly_aligned_t;
 
 #define GRUB_PROPERLY_ALIGNED_ARRAY(name, size) grub_properly_aligned_t name[((size) + sizeof (grub_properly_aligned_t) - 1) / sizeof (grub_properly_aligned_t)]
-- 
2.25.1


